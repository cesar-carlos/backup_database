import 'package:flutter_dotenv/flutter_dotenv.dart';

enum SingleInstanceLockFallbackMode {
  failOpen,
  failSafe,
}

/// Configuration for single instance behavior.
///
/// Controls whether the application should enforce single instance mode
/// and provides constants for IPC communication.
class SingleInstanceConfig {
  SingleInstanceConfig._();

  static String? _envValue(String key) {
    try {
      return dotenv.env[key];
    } on Object {
      return null;
    }
  }

  static bool isEnabledFromEnvValue(String? envValue) {
    if (envValue != null) {
      final normalizedValue = envValue.trim().toLowerCase();
      if (normalizedValue == 'true') {
        return true;
      }
      if (normalizedValue == 'false') {
        return false;
      }
    }
    return true;
  }

  static SingleInstanceLockFallbackMode lockFallbackModeFromEnvValue(
    String? envValue,
  ) {
    if (envValue != null) {
      final normalizedValue = envValue.trim().toLowerCase();
      if (normalizedValue == 'fail_open') {
        return SingleInstanceLockFallbackMode.failOpen;
      }
      if (normalizedValue == 'fail_safe') {
        return SingleInstanceLockFallbackMode.failSafe;
      }
    }
    return SingleInstanceLockFallbackMode.failSafe;
  }

  /// Whether single instance enforcement is enabled.
  ///
  /// Priority:
  /// 1. Environment variable `SINGLE_INSTANCE_ENABLED` (true/false)
  /// 2. Default: true (enabled)
  static bool get isEnabled {
    return isEnabledFromEnvValue(_envValue('SINGLE_INSTANCE_ENABLED'));
  }

  static SingleInstanceLockFallbackMode get lockFallbackMode {
    return lockFallbackModeFromEnvValue(
      _envValue('SINGLE_INSTANCE_LOCK_FALLBACK_MODE'),
    );
  }

  static SingleInstanceLockFallbackMode lockFallbackModeFor({
    required bool isServiceMode,
  }) {
    if (isServiceMode) {
      return SingleInstanceLockFallbackMode.failSafe;
    }
    return lockFallbackMode;
  }

  static Duration durationFromSecondsEnvValue({
    required String? envValue,
    required Duration fallback,
    int minSeconds = 1,
    int? maxSeconds,
  }) {
    final parsed = int.tryParse(envValue?.trim() ?? '');
    if (parsed == null || parsed < minSeconds) {
      return fallback;
    }
    if (maxSeconds != null && parsed > maxSeconds) {
      return fallback;
    }
    return Duration(seconds: parsed);
  }

  static const String instanceMutexName =
      r'Global\BackupDatabase_InstanceMutex_{A1B2C3D4-E5F6-4A5B-8C9D-0E1F2A3B4C5D}';
  static const String uiMutexName = instanceMutexName;
  static const String serviceMutexName = instanceMutexName;

  /// A standalone UI owns the executor lock. With a service installed, an
  /// administrative UI owns only a session-scoped lock and never executes.
  static const bool coexistsWithUi = true;

  static String administrativeMutex(int sessionId) =>
      '${instanceMutexName}_Admin_$sessionId';
  static String administrativePipe(int sessionId) =>
      '${ipcPipeName}_Admin_$sessionId';

  static const String lockScopeMachineGlobal = 'machine_global';

  static const String coexistenceLogToken = 'coexists_with_ui=true';

  static const String lockScopeLogToken = 'lock_scope=$lockScopeMachineGlobal';

  static const String ipcPipeName =
      r'\\.\pipe\BackupDatabase_Ipc_{A1B2C3D4-E5F6-4A5B-8C9D-0E1F2A3B4C5D}';
  static const int ipcMaxPipeInstances = 8;
  static const int ipcMaxLineBytes = 8192;
  static const int ipcPipeBufferBytes = 4096;

  // Retry configuration
  ///
  /// Each attempt bounds connection and window restoration separately.
  static const int maxRetryAttempts = 3;
  static const Duration retryDelay = Duration(milliseconds: 100);

  // Timeout configuration
  static const Duration connectionTimeout = Duration(seconds: 1);
  static const Duration defaultIpcConnectTimeout = Duration(seconds: 5);
  static const Duration defaultExecutorReadyTimeout = Duration(seconds: 30);
  static const Duration defaultExecutorReadyPollInterval = Duration(
    milliseconds: 500,
  );
  static const Duration defaultScheduledDelegationTimeout = Duration(hours: 24);
  static const Duration quickConnectionTimeout = Duration(milliseconds: 500);

  /// Connecting to a local pipe should be fast, but restoring the native
  /// window can take longer than one second (including fallback animations).
  static const Duration showWindowConnectTimeout = Duration(seconds: 1);
  static const Duration showWindowResponseTimeout = Duration(seconds: 5);

  static Duration get ipcConnectTimeout => durationFromSecondsEnvValue(
    envValue: _envValue('SINGLE_INSTANCE_IPC_CONNECT_TIMEOUT_SECONDS'),
    fallback: defaultIpcConnectTimeout,
    maxSeconds: 300,
  );

  static Duration get scheduledDelegationTimeout => durationFromSecondsEnvValue(
    envValue: _envValue('SCHEDULED_DELEGATION_TIMEOUT_SECONDS'),
    fallback: defaultScheduledDelegationTimeout,
  );

  static const String ipcProtocolId = 'BACKUP_DATABASE_IPC_V1';
  static const int ipcProtocolVersion = 1;
  static const String ipcInstanceRoleUi = 'ui';
  static const String ipcInstanceRoleService = 'service';

  static String get ipcPingMessage => '$ipcProtocolId|PING';
  static String get ipcPongLinePrefix => '$ipcProtocolId|PONG|';
  static String get ipcUserInfoLinePrefix => '$ipcProtocolId|USER_INFO|';
  static String get ipcGetUserInfoMessage => '$ipcProtocolId|GET_USER_INFO';
  static String get ipcShowWindowMessage => '$ipcProtocolId|SHOW_WINDOW';
  static String get ipcOkAckMessage => '$ipcProtocolId|OK';
  static String get ipcShowWindowUnavailableMessage =>
      '$ipcProtocolId|WINDOW_UNAVAILABLE';
  static const String ipcRunScheduleCommand = 'RUN_SCHEDULE';
  static const String ipcRunScheduleResultCommand = 'RUN_SCHEDULE_RESULT';
  static const String ipcRunScheduleMessageOk = 'ok';
  static const String ipcRunScheduleMessageInvalidScheduleId =
      'invalid_schedule_id';
  static const String ipcRunScheduleMessageOwnerCannotRunSchedule =
      'owner_cannot_run_schedule';
  static const String ipcRunScheduleMessageExecutionFailed = 'execution_failed';
  static const String ipcRunScheduleMessageDelegationTimeout =
      'delegation_timeout';
  static String ipcRunScheduleMessage(String scheduleId) =>
      '$ipcProtocolId|$ipcRunScheduleCommand|'
      'v=$ipcProtocolVersion|scheduleId=$scheduleId';
  static String get ipcRunScheduleResultLinePrefix =>
      '$ipcProtocolId|$ipcRunScheduleResultCommand|';

  // CLI arguments
  static const String minimizedArgument = '--minimized';

  static const String launchOriginArgumentPrefix = '--launch-origin=';

  static const String windowsStartupLaunchOriginValue = 'windows-startup';

  static String get windowsStartupLaunchOriginArgument =>
      '$launchOriginArgumentPrefix$windowsStartupLaunchOriginValue';

  static const String startupLaunchArgument = '--startup-launch';

  static bool machineStartupArgsNeedProtocolMigration(String arguments) {
    final trimmed = arguments.trim();
    if (trimmed.isEmpty) {
      return true;
    }
    if (trimmed.contains(startupLaunchArgument)) {
      return true;
    }
    if (!trimmed.contains(windowsStartupLaunchOriginArgument)) {
      return true;
    }
    return false;
  }
}

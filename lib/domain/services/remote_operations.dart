import 'package:backup_database/domain/entities/connection_status.dart';
import 'package:backup_database/domain/entities/remote/capabilities.dart';
import 'package:backup_database/domain/entities/remote/database_config.dart';
import 'package:backup_database/domain/entities/remote/diagnostics.dart';
import 'package:backup_database/domain/entities/remote/error_codes.dart';
import 'package:backup_database/domain/entities/remote/execution.dart';
import 'package:backup_database/domain/entities/remote/execution_queue.dart';
import 'package:backup_database/domain/entities/remote/execution_status.dart';
import 'package:backup_database/domain/entities/remote/health.dart';
import 'package:backup_database/domain/entities/remote/preflight.dart';
import 'package:backup_database/domain/entities/remote/queue_events.dart';
import 'package:backup_database/domain/entities/remote/remote_backup_types.dart';
import 'package:backup_database/domain/entities/remote/schedule.dart';
import 'package:backup_database/domain/entities/remote/session.dart';
import 'package:backup_database/domain/entities/remote_file_entry.dart';
import 'package:backup_database/domain/entities/schedule.dart';
import 'package:result_dart/result_dart.dart' as rd;

abstract interface class IRemoteMetrics {
  bool get isConnected;
  Future<rd.Result<Map<String, dynamic>>> getServerMetrics();
}

abstract interface class IRemoteDatabases {
  bool get isConnected;
  bool get isFirebirdSupported;
  Future<rd.Result<DatabaseConfigListResult>> listRemoteDatabaseConfigs(
    RemoteDatabaseType databaseType,
  );
  Future<rd.Result<DatabaseConfigMutationResult>> createRemoteDatabaseConfig({
    required RemoteDatabaseType databaseType,
    required Map<String, dynamic> config,
    String? idempotencyKey,
  });
  Future<rd.Result<DatabaseConfigMutationResult>> updateRemoteDatabaseConfig({
    required RemoteDatabaseType databaseType,
    required Map<String, dynamic> config,
    String? idempotencyKey,
  });
  Future<rd.Result<DatabaseConfigMutationResult>> deleteRemoteDatabaseConfig({
    required RemoteDatabaseType databaseType,
    required String configId,
    String? idempotencyKey,
  });
  Future<rd.Result<TestDatabaseConnectionResult>> testRemoteDatabaseConnection({
    required RemoteDatabaseType databaseType,
    String? databaseConfigId,
    Map<String, dynamic>? config,
    Duration? timeout,
  });
}

abstract interface class IRemoteFiles {
  bool get isConnected;
  Future<rd.Result<List<RemoteFileEntry>>> listAvailableFiles();
  Future<rd.Result<void>> requestFile({
    required String filePath,
    required String outputPath,
    String? scheduleId,
    String? runId,
    void Function(int currentChunk, int totalChunks)? onProgress,
  });
  Future<rd.Result<CleanupStagingResult>> cleanupRemoteStaging({
    required String runId,
    String? idempotencyKey,
  });
}

abstract interface class IRemoteSession {
  bool get isConnected;
  String? get activeHost;
  int? get activePort;
  Future<void> connect({
    required String host,
    required int port,
    String? serverId,
    String? password,
    bool enableAutoReconnect = false,
    bool refreshCapabilitiesOnConnect = true,
  });
  Future<void> connectToSavedConnection(
    String connectionId, {
    bool enableAutoReconnect = false,
  });
  Future<void> disconnect();
  Future<rd.Result<ServerHealth>> getServerHealth();
  Future<rd.Result<ServerSession>> getServerSession();
  bool get isArtifactRetentionSupported;
  bool get isChunkAckSupported;
  bool get isExecutionQueueSupported;
  bool get isFirebirdSupported;
  bool get isRunIdSupported;
  ErrorCode? get lastErrorCode;
  String? get lastErrorMessage;
  ServerCapabilities? get serverCapabilities;
  ConnectionStatus get status;
  Stream<ConnectionStatus>? get statusStream;
}

abstract interface class IRemoteSchedules {
  bool get isConnected;
  bool get isExecutionQueueSupported;
  bool get isRunIdSupported;
  bool get isArtifactRetentionSupported;
  Stream<ConnectionStatus>? get statusStream;
  Stream<QueueEvent> get queueEvents;
  Future<rd.Result<List<Schedule>>> listSchedules();
  Future<rd.Result<ScheduleMutationResult>> createRemoteSchedule({
    required Schedule schedule,
    String? idempotencyKey,
  });
  Future<rd.Result<Schedule>> updateSchedule(Schedule schedule);
  Future<rd.Result<ScheduleMutationResult>> deleteRemoteSchedule({
    required String scheduleId,
    String? idempotencyKey,
  });
  Future<rd.Result<ScheduleMutationResult>> pauseRemoteSchedule({
    required String scheduleId,
    String? idempotencyKey,
  });
  Future<rd.Result<ScheduleMutationResult>> resumeRemoteSchedule({
    required String scheduleId,
    String? idempotencyKey,
  });
  Future<rd.Result<ServerHealth>> getServerHealth();
  Future<rd.Result<PreflightResult>> validateServerBackupPrerequisites();
  Future<rd.Result<ExecutionQueueResult>> getExecutionQueue();
  Future<rd.Result<CancelQueuedBackupResult>> cancelQueuedRemoteBackup({
    required String runId,
    String? idempotencyKey,
  });
  Future<rd.Result<RunErrorDetailsResult>> getRunErrorDetails({
    required String runId,
  });
  Future<rd.Result<RunLogsResult>> getRunLogs({
    required String runId,
    int? maxLines,
  });
  void attachRemoteBackupListener({
    required String runId,
    required BackupProgressCallback? onProgress,
  });
  Future<rd.Result<ArtifactMetadataResult>> getArtifactMetadata({
    required String runId,
  });
  Future<rd.Result<ExecutionStatusResult>> getExecutionStatus(String runId);
  Future<rd.Result<String>> waitForRemoteBackupCompletion(String runId);
  Future<rd.Result<CancelBackupResult>> cancelRemoteBackup({
    String? runId,
    String? scheduleId,
    String? idempotencyKey,
  });
  Future<rd.Result<void>> cancelSchedule(String scheduleId);
  Future<rd.Result<String>> executeRemoteBackup({
    required String scheduleId,
    String? idempotencyKey,
    bool queueIfBusy = true,
    BackupProgressCallback? onProgress,
    void Function(String runId)? onRunIdKnown,
  });
  @Deprecated('Use executeRemoteBackup com acompanhamento por runId.')
  Future<rd.Result<String>> executeSchedule(
    String scheduleId, {
    BackupProgressCallback? onProgress,
  });
}

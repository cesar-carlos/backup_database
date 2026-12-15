import 'package:backup_database/domain/entities/remote/error_codes.dart';
import 'package:backup_database/domain/entities/remote/execution_status.dart';

/// Snapshot tipado da resposta de `startBackup`.
class StartBackupResult {
  const StartBackupResult({
    required this.runId,
    required this.state,
    required this.scheduleId,
    required this.serverTimeUtc,
    this.queuePosition,
    this.message,
  });

  final String runId;
  final ExecutionState state;
  final String scheduleId;
  final DateTime serverTimeUtc;
  final int? queuePosition;
  final String? message;

  bool get isAccepted =>
      state == ExecutionState.running || state == ExecutionState.queued;
  bool get isRunning => state == ExecutionState.running;
  bool get isQueued => state == ExecutionState.queued;
}

/// Snapshot tipado da resposta de `cancelBackup`.
class CancelBackupResult {
  const CancelBackupResult({
    required this.state,
    required this.serverTimeUtc,
    this.runId,
    this.scheduleId,
    this.message,
    this.errorCode,
  });

  final ExecutionState state;
  final DateTime serverTimeUtc;
  final String? runId;
  final String? scheduleId;
  final String? message;
  final ErrorCode? errorCode;

  bool get isCancelled => state == ExecutionState.cancelled;
  bool get hasNoActiveExecution => errorCode == ErrorCode.noActiveExecution;
}

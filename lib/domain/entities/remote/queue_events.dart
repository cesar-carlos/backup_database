import 'package:backup_database/domain/entities/remote/error_codes.dart';
import 'package:backup_database/domain/entities/remote/execution_status.dart';
import 'package:backup_database/domain/entities/remote/message_types.dart';

/// Snapshot tipado de qualquer evento de fila — cliente usa para
/// reordenar e deduplicar.
class QueueEvent {
  const QueueEvent({
    required this.type,
    required this.runId,
    required this.scheduleId,
    required this.eventId,
    required this.sequence,
    required this.serverTimeUtc,
    this.queuePosition,
    this.reason,
    this.requestedBy,
    this.message,
  });

  final MessageType type;
  final String runId;
  final String scheduleId;
  final String eventId;
  final int sequence;
  final DateTime serverTimeUtc;
  final int? queuePosition;
  final String? reason;
  final String? requestedBy;
  final String? message;

  bool get isQueued => type == MessageType.backupQueued;
  bool get isDequeued => type == MessageType.backupDequeued;
  bool get isStarted => type == MessageType.backupStarted;
}

class CancelQueuedBackupResult {
  const CancelQueuedBackupResult({
    required this.state,
    required this.runId,
    required this.serverTimeUtc,
    this.scheduleId,
    this.message,
    this.errorCode,
  });

  final ExecutionState state;
  final String runId;
  final DateTime serverTimeUtc;
  final String? scheduleId;
  final String? message;
  final ErrorCode? errorCode;

  bool get isCancelled => state == ExecutionState.cancelled;
  bool get isNotFound => state == ExecutionState.notFound;
}

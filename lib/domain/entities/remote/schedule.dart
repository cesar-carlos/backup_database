import 'package:backup_database/domain/entities/schedule.dart';

/// Snapshot tipado da resposta de mutacao.
class ScheduleMutationResult {
  const ScheduleMutationResult({
    required this.operation,
    required this.scheduleId,
    this.schedule,
  });

  final String operation;
  final String scheduleId;
  final Schedule? schedule;

  bool get isCreated => operation == 'created';
  bool get isDeleted => operation == 'deleted';
  bool get isPaused => operation == 'paused';
  bool get isResumed => operation == 'resumed';
}

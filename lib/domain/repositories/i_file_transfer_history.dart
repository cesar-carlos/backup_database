import 'package:backup_database/domain/entities/destination_delivery.dart';

typedef PendingDelivery = ({
  String scheduleId,
  String relativePath,
  String path,
  String runId,
  String checksum,
  String? stagingKey,
  String? serverKey,
});

abstract interface class IFileTransferHistory {
  Future<List<PendingDelivery>> pendingDeliveries();
  Future<void> savePending(PendingDelivery item);
  Future<void> removePending(PendingDelivery item);
  Future<List<DestinationDelivery>> confirmedDeliveries({
    required String runId,
    required String checksum,
  });
  Future<List<FileTransferHistoryEntry>> recent({required int limit});
  Future<void> record(
    FileTransferHistoryEntry entry, {
    required DateTime startedAt,
    required int totalChunks,
    required String? runId,
  });
}

class FileTransferHistoryEntry {
  const FileTransferHistoryEntry({
    required this.id,
    required this.fileName,
    required this.fileSize,
    required this.status,
    required this.sourcePath,
    required this.destinationPath,
    this.completedAt,
    this.delivery,
    this.checksum = '',
    this.errorMessage,
  });

  final DestinationDelivery? delivery;
  final String checksum;
  final String id;
  final String fileName;
  final int fileSize;
  final String status;
  final DateTime? completedAt;
  final String sourcePath;
  final String destinationPath;
  final String? errorMessage;
}

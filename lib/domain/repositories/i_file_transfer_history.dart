abstract interface class IFileTransferHistory {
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
    this.errorMessage,
  });

  final String id;
  final String fileName;
  final int fileSize;
  final String status;
  final DateTime? completedAt;
  final String sourcePath;
  final String destinationPath;
  final String? errorMessage;
}

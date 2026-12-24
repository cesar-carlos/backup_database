import 'package:backup_database/domain/entities/remote/error_codes.dart';

class RunLogsResult {
  const RunLogsResult({
    required this.runId,
    required this.lines,
    required this.truncated,
    required this.totalLines,
    required this.serverTimeUtc,
  });

  final String runId;
  final List<String> lines;
  final bool truncated;
  final int totalLines;
  final DateTime serverTimeUtc;

  bool get isEmpty => lines.isEmpty;
}

class RunErrorDetailsResult {
  const RunErrorDetailsResult({
    required this.runId,
    required this.found,
    required this.serverTimeUtc,
    this.errorMessage,
    this.errorCode,
    this.stackTrace,
    this.context,
  });

  final String runId;
  final bool found;
  final DateTime serverTimeUtc;
  final String? errorMessage;
  final ErrorCode? errorCode;
  final String? stackTrace;
  final Map<String, dynamic>? context;
}

class ArtifactMetadataResult {
  const ArtifactMetadataResult({
    required this.runId,
    required this.found,
    required this.serverTimeUtc,
    this.sizeBytes,
    this.hashAlgorithm,
    this.hashValue,
    this.stagingPath,
    this.expiresAt,
  });

  final String runId;
  final bool found;
  final DateTime serverTimeUtc;
  final int? sizeBytes;
  final String? hashAlgorithm;
  final String? hashValue;
  final String? stagingPath;
  final DateTime? expiresAt;

  bool get isExpired =>
      expiresAt != null && expiresAt!.isBefore(DateTime.now().toUtc());
}

class CleanupStagingResult {
  const CleanupStagingResult({
    required this.runId,
    required this.cleaned,
    required this.serverTimeUtc,
    this.bytesFreed,
    this.message,
  });

  final String runId;
  final bool cleaned;
  final DateTime serverTimeUtc;
  final int? bytesFreed;
  final String? message;
}

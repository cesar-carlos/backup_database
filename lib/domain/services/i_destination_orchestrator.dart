import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/services/upload_progress_callback.dart';
import 'package:result_dart/result_dart.dart';

/// Service for orchestrating backup uploads to multiple destinations.
///
/// This service handles the complexity of uploading backup files
/// to various destination types (Local, FTP, Google Drive, Dropbox, Nextcloud),
/// including license verification, configuration parsing, and error handling.
abstract class IDestinationOrchestrator {
  /// Uploads a backup file to a single destination.
  ///
  /// Parameters:
  /// - [sourceFilePath]: Path to the backup file to upload
  /// - [destination]: Destination configuration
  /// - [isCancelled]: Optional callback to check if operation was cancelled
  /// - [backupId]: When set, embeds short ID in path for chain-aware retention
  /// - [onProgress]: Optional callback for upload progress (0.0 to 1.0)
  ///
  /// Returns [Success] if upload succeeded, [Failure] otherwise.
  Future<Result<void>> uploadToDestination({
    required String sourceFilePath,
    required BackupDestination destination,
    String? runId,
    bool Function()? isCancelled,
    String? backupId,
    UploadProgressCallback? onProgress,
    void Function()? onAttempt,
  });

  /// Uploads a backup file to multiple destinations.
  ///
  /// Parameters:
  /// - [sourceFilePath]: Path to the backup file to upload
  /// - [destinations]: List of destination configurations
  /// - [isCancelled]: Optional callback to check if operation was cancelled
  /// - [backupId]: When set (e.g. Sybase schedules), embeds short ID in path
  ///   for chain-aware retention during cleanup
  /// - [onProgress]: Optional callback for upload progress (0.0 to 1.0)
  ///
  /// Returns exactly one result per destination, in input order. Retention
  /// relies on this order to identify confirmed uploads.
  Future<List<Result<void>>> uploadToAllDestinations({
    required String sourceFilePath,
    required List<BackupDestination> destinations,
    bool Function()? isCancelled,
    String? backupId,
    UploadProgressCallback? onProgress,
    void Function(String id, int attempts, Duration elapsed, bool confirmed)?
    onDelivery,
  });
}

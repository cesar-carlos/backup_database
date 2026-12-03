import 'dart:io';

import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/core/utils/backup_artifact_utils.dart';
import 'package:backup_database/core/utils/file_hash_utils.dart';
import 'package:backup_database/core/utils/logger_service.dart';

class LocalCopyIntegrity {
  const LocalCopyIntegrity();

  Future<FileSystemFailure?> rejectCorruptCopy({
    required File sourceFile,
    required File destinationFile,
    required bool enableHashValidation,
  }) async {
    final copiedSize = await destinationFile.length();
    final sourceSize = await sourceFile.length();
    LoggerService.info('Tamanho do arquivo de origem: $sourceSize bytes');
    LoggerService.info('Tamanho do arquivo de destino: $copiedSize bytes');

    if (copiedSize != sourceSize) {
      await BackupArtifactUtils.safeDeletePartial(destinationFile.path);
      return FileSystemFailure(
        message:
            'Falha de integridade no destino local: tamanho divergente '
            'após cópia (origem: $sourceSize bytes, '
            'destino: $copiedSize bytes).',
        code: FailureCodes.integrityValidationFailed,
        originalError: Exception(
          'Local copy size mismatch: source=$sourceSize '
          'destination=$copiedSize',
        ),
      );
    }

    if (!enableHashValidation) return null;

    final sourceSha256 = await FileHashUtils.computeSha256(sourceFile);
    final destinationSha256 = await FileHashUtils.computeSha256(
      destinationFile,
    );
    if (destinationSha256.toLowerCase() == sourceSha256.toLowerCase()) {
      return null;
    }

    await BackupArtifactUtils.safeDeletePartial(destinationFile.path);
    return FileSystemFailure(
      message:
          'Falha de integridade no destino local: hash SHA-256 do '
          'arquivo copiado difere do arquivo de origem.',
      code: FailureCodes.integrityValidationFailed,
      originalError: Exception(
        'Local copy SHA-256 mismatch: source=$sourceSha256 '
        'destination=$destinationSha256',
      ),
    );
  }
}

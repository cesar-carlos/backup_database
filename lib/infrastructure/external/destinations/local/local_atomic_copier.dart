import 'dart:io';
import 'dart:typed_data';

import 'package:backup_database/core/constants/destination_retry_constants.dart';
import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/retry_utils.dart';
import 'package:backup_database/core/utils/upload_cancellation.dart';
import 'package:backup_database/domain/services/upload_progress_callback.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_copy_integrity.dart';
import 'package:uuid/uuid.dart';

class LocalAtomicCopier {
  const LocalAtomicCopier();

  Future<void> copyWithRetry({
    required File sourceFile,
    required String destinationPath,
    bool enableHashValidation = true,
    UploadProgressCallback? onProgress,
    bool Function()? isCancelled,
    void Function()? onAttempt,
  }) async {
    const maxRetries = DestinationRetryConstants.maxAttempts;
    var attempt = 0;
    Object? lastError;

    while (attempt < maxRetries) {
      attempt++;
      try {
        if (attempt > 1) {
          LoggerService.info(
            'Tentativa de cópia $attempt/$maxRetries para $destinationPath...',
          );

          if (!await waitForUploadRetry(
            attempt - 1,
            isCancelled,
            base: const Duration(seconds: 1),
          )) {
            throw const UploadCancelledException();
          }
        }

        UploadCancellation.throwIfCancelled(isCancelled);
        onAttempt?.call();
        await _copy(
          isCancelled: isCancelled,
          enableHashValidation: enableHashValidation,
          sourceFile: sourceFile,
          destinationPath: destinationPath,
          onProgress: onProgress,
        );
        return;
      } on FileSystemFailure {
        rethrow;
      } on UploadCancelledException {
        rethrow;
      } on Object catch (e) {
        UploadCancellation.throwIfCancelled(isCancelled);
        lastError = e;
        LoggerService.warning(
          'Falha na tentativa $attempt/$maxRetries de copiar arquivo: $e',
        );

        if (e is FileSystemException && (e.osError?.errorCode == 5)) {
          rethrow;
        }
      }
    }

    if (lastError is Exception) throw lastError;
    if (lastError is Error) throw lastError;
    throw FileSystemException(
      'Falha ao copiar arquivo após $maxRetries tentativas',
      destinationPath,
    );
  }

  Future<void> _copy({
    required File sourceFile,
    required String destinationPath,
    bool enableHashValidation = true,
    UploadProgressCallback? onProgress,
    bool Function()? isCancelled,
  }) async {
    final tempDestinationPath = '$destinationPath.${const Uuid().v4()}.tmp';
    final tempFile = File(tempDestinationPath);

    try {
      await sourceFile.copyToWithBugFix(
        tempDestinationPath,
        isCancelled: isCancelled,
        onProgress: onProgress,
      );

      UploadCancellation.throwIfCancelled(isCancelled);
      final failure = await const LocalCopyIntegrity().rejectCorruptCopy(
        sourceFile: sourceFile,
        destinationFile: tempFile,
        enableHashValidation: enableHashValidation,
      );
      if (failure != null) throw failure;
      // A última cópia válida permanece intacta até a substituição no mesmo volume.
      UploadCancellation.throwIfCancelled(isCancelled);
      await tempFile.rename(destinationPath);
    } on Object catch (e) {
      if (await tempFile.exists()) {
        try {
          await tempFile.delete();
        } on Object catch (_) {}
      }
      rethrow;
    }
  }
}

extension FileCopyWithProgress on File {
  static int get _chunkSize => UploadChunkConstants.localCopyChunkSize;

  Future<void> copyToWithBugFix(
    String newPath, {
    UploadProgressCallback? onProgress,
    bool Function()? isCancelled,
  }) async {
    LoggerService.debug(
      '[CopyDebug] Iniciando copyToWithBugFix: $path -> $newPath',
    );

    final sourceRaf = await _openWithRetry();
    RandomAccessFile? destRaf;

    try {
      LoggerService.debug('[CopyDebug] Source aberto. Abrindo destino...');
      destRaf = await File(newPath).open(mode: FileMode.write);
      LoggerService.debug(
        '[CopyDebug] Destino aberto (RAF). Iniciando loop...',
      );

      final fileSize = await sourceRaf.length();
      var bytesCopied = 0;
      var loopCount = 0;
      final buffer = Uint8List(_chunkSize);

      while (bytesCopied < fileSize) {
        UploadCancellation.throwIfCancelled(isCancelled);
        loopCount++;
        final bytesToRead = _chunkSize < (fileSize - bytesCopied)
            ? _chunkSize
            : (fileSize - bytesCopied);

        final bytesRead = await sourceRaf.readInto(buffer, 0, bytesToRead);

        if (bytesRead == 0 && bytesToRead > 0) {
          throw FileSystemException(
            'Leitura interrompida inesperadamente (0 bytes lidos) na posição $bytesCopied',
            newPath,
          );
        }

        UploadCancellation.throwIfCancelled(isCancelled);
        await destRaf.writeFrom(buffer, 0, bytesRead);
        bytesCopied += bytesRead;

        if (loopCount % 10 == 0 || bytesCopied == fileSize) {
          LoggerService.debug(
            '[CopyDebug] Loop $loopCount: $bytesCopied/$fileSize bytes copiados',
          );
        }

        if (onProgress != null && fileSize > 0) {
          final progress = bytesCopied / fileSize;
          onProgress(progress * 0.98);
        }
      }
      LoggerService.debug('[CopyDebug] Loop finalizado. Efetuando flush...');
      await destRaf.flush();
      LoggerService.debug('[CopyDebug] Flush OK.');
    } on Object catch (e, st) {
      LoggerService.error('[CopyDebug] Erro durante cópia: $e', e, st);
      rethrow;
    } finally {
      LoggerService.debug('[CopyDebug] Fechando arquivos...');
      try {
        await sourceRaf.close();
        LoggerService.debug('[CopyDebug] Source fechado.');
      } on Object catch (e) {
        LoggerService.warning('[CopyDebug] Erro ao fechar source: $e');
      }
      try {
        await destRaf?.close();
        LoggerService.debug('[CopyDebug] Destino fechado.');
      } on Object catch (e) {
        LoggerService.warning('[CopyDebug] Erro ao fechar destino: $e');
      }
    }
  }

  Future<RandomAccessFile> _openWithRetry([int retries = 3]) async {
    var attempt = 0;
    while (true) {
      try {
        attempt++;
        return await open();
      } catch (e) {
        if (attempt >= retries) rethrow;
        await Future.delayed(Duration(milliseconds: 300 * attempt));
      }
    }
  }
}

import 'dart:async';
import 'dart:io';

import 'package:backup_database/core/constants/destination_retry_constants.dart';
import 'package:backup_database/core/encryption/encryption_service.dart';
import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/core/errors/nextcloud_failure.dart';
import 'package:backup_database/core/utils/backup_artifact_utils.dart';
import 'package:backup_database/core/utils/file_hash_utils.dart';
import 'package:backup_database/core/utils/file_stream_utils.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/remote_upload_staging.dart';
import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:backup_database/core/utils/retry_utils.dart';
import 'package:backup_database/core/utils/upload_cancellation.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/services/i_nextcloud_destination_service.dart';
import 'package:backup_database/domain/services/upload_progress_callback.dart';
import 'package:backup_database/infrastructure/external/dio_upload_cancellation.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_errors.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_folder_ops.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_http_client.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_integrity_verifier.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_webdav_utils.dart';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;
import 'package:result_dart/result_dart.dart' as rd;

class NextcloudUploader {
  NextcloudUploader(this._httpClient, this._folderOps, this._integrity);

  final NextcloudHttpClient _httpClient;
  final NextcloudFolderOps _folderOps;
  final NextcloudIntegrityVerifier _integrity;

  Future<rd.Result<NextcloudUploadResult>> upload({
    required String sourceFilePath,
    required NextcloudDestinationConfig config,
    String? customFileName,
    int maxRetries = DestinationRetryConstants.maxAttempts,
    UploadProgressCallback? onProgress,
    void Function()? onAttempt,
    bool Function()? isCancelled,
  }) async {
    final stopwatch = Stopwatch()..start();
    final cancellation = DioUploadCancellation(isCancelled);
    Dio? activeDio;
    Uri? uploadUrl;

    try {
      LoggerService.info('Enviando para Nextcloud: ${config.serverUrl}');
      UploadCancellation.throwIfCancelled(isCancelled);

      if (config.enableStrongIntegrityValidation &&
          !config.enableReadBackValidation) {
        return const rd.Failure(
          NextcloudFailure(
            message: 'A validação forte do Nextcloud exige leitura de retorno. Revise o destino antes de enviar.',
            code: FailureCodes.validationFailed,
          ),
        );
      }
      final missingSource = await BackupArtifactUtils.missingSourceFileFailure(
        sourceFilePath,
      );
      if (missingSource != null) return rd.Failure(missingSource);
      final sourceFile = File(sourceFilePath);

      final password = EncryptionService.decrypt(config.appPassword);

      final dio = _httpClient.create(config: config, password: password);
      activeDio = dio;

      final baseFolderPath = NextcloudWebdavUtils.buildBaseFolderPath(
        remotePath: config.remotePath,
        folderName: config.folderName,
      );

      final dateFolderName = RetentionCutoff.dateFolderName();
      final dateFolderPath = NextcloudWebdavUtils.joinRemote(
        baseFolderPath,
        dateFolderName,
      );

      final fileName = customFileName ?? p.basename(sourceFilePath);
      final fileSize = await sourceFile.length();
      final localSha256 =
          config.enableStrongIntegrityValidation &&
              config.enableReadBackValidation
          ? await FileHashUtils.computeSha256(sourceFile)
          : '';
      UploadCancellation.throwIfCancelled(isCancelled);
      final remoteFilePath = NextcloudWebdavUtils.joinRemote(
        dateFolderPath,
        fileName,
      );
      final stagingFilePath = RemoteUploadStaging.nameFor(remoteFilePath);
      final resolvedFinalUrl = NextcloudWebdavUtils.buildDavUrl(
        serverUrl: config.serverUrl,
        username: config.username,
        path: remoteFilePath,
      );
      final resolvedStagingUrl = NextcloudWebdavUtils.buildDavUrl(
        serverUrl: config.serverUrl,
        username: config.username,
        path: stagingFilePath,
      );
      uploadUrl = resolvedStagingUrl;

      Exception? lastError;
      for (var attempt = 1; attempt <= maxRetries; attempt++) {
        UploadCancellation.throwIfCancelled(isCancelled);
        onAttempt?.call();
        try {
          await _folderOps.ensureFolderExists(
            dio: dio,
            config: config,
            path: baseFolderPath,
          );
          await _folderOps.ensureFolderExists(
            dio: dio,
            config: config,
            path: dateFolderPath,
          );
          UploadCancellation.throwIfCancelled(isCancelled);

          final uploadStream =
              chunkedFileStream(
                sourceFile,
                UploadChunkConstants.httpUploadChunkSize,
              ).transform(
                StreamTransformer<List<int>, List<int>>.fromHandlers(
                  handleData: (data, sink) {
                    if (isCancelled != null && isCancelled()) {
                      sink.addError(const UploadCancelledException());
                      sink.close();
                      return;
                    }
                    sink.add(data);
                  },
                ),
              );

          final response = await dio.putUri(
            resolvedStagingUrl,
            cancelToken: cancellation.token,
            data: uploadStream,
            onSendProgress: onProgress != null
                ? (sent, total) {
                    if (total > 0) {
                      onProgress(sent / total);
                    }
                  }
                : null,
            options: Options(
              headers: {
                'Content-Type': 'application/octet-stream',
                'Content-Length': fileSize,
              },
            ),
          );

          if (response.statusCode != null &&
              response.statusCode! >= 200 &&
              response.statusCode! < 300) {
            UploadCancellation.throwIfCancelled(isCancelled);
            final integrityResult = await _integrity.validateUploadedFile(
              dio: dio,
              uploadUrl: resolvedStagingUrl,
              fileSize: fileSize,
              localSha256: localSha256,
              enableStrongIntegrityValidation:
                  config.enableStrongIntegrityValidation,
              enableReadBackValidation: config.enableReadBackValidation,
            );
            UploadCancellation.throwIfCancelled(isCancelled);
            if (integrityResult.isError()) {
              final failure = integrityResult.exceptionOrNull()!;
              if (failure is NextcloudFailure &&
                  failure.code == FailureCodes.integrityValidationFailed) {
                await _safeDeleteRemote(
                  dio,
                  resolvedStagingUrl,
                  'Erro ao deletar arquivo inválido no Nextcloud',
                );
              }
              throw failure;
            }

            await _publishStagedUpload(
              dio: dio,
              stagingUrl: resolvedStagingUrl,
              finalUrl: resolvedFinalUrl,
            );

            stopwatch.stop();
            return rd.Success(
              NextcloudUploadResult(
                remotePath: remoteFilePath,
                fileSize: fileSize,
                duration: stopwatch.elapsed,
              ),
            );
          }

          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
          );
        } on UploadCancelledException {
          stopwatch.stop();
          LoggerService.info('Upload Nextcloud cancelado pelo usuário');
          await _safeDeleteRemote(
            dio,
            resolvedStagingUrl,
            'Erro ao remover upload Nextcloud incompleto após cancelamento',
          );
          return UploadCancellation.cancelledResult();
        } on Object catch (e) {
          // `addError(UploadCancelledException())` num stream
          // single-subscription chega aqui embrulhado em
          // `DioException` — propaga a sentinel pra fora via
          // `UploadCancellation.isCancellation`.
          if (UploadCancellation.isCancellation(e) ||
              (isCancelled?.call() ?? false)) {
            stopwatch.stop();
            LoggerService.info('Upload Nextcloud cancelado pelo usuário');
            await _safeDeleteRemote(
              dio,
              resolvedStagingUrl,
              'Erro ao remover upload Nextcloud incompleto após cancelamento',
            );
            return UploadCancellation.cancelledResult();
          }
          if (e is NextcloudFailure &&
              (e.code == FailureCodes.integrityValidationFailed ||
                  e.code == FailureCodes.uploadFailed)) {
            return rd.Failure(e);
          }
          lastError = e is Exception ? e : Exception(e.toString());
          LoggerService.warning(
            'Nextcloud: tentativa $attempt falhou: $e',
          );
          if (e is DioException &&
              (e.type == DioExceptionType.badCertificate ||
                  e.response != null &&
                      !retryableHttpStatus(e.response!.statusCode ?? 0))) {
            break;
          }
          if (attempt < maxRetries &&
              !await waitForUploadRetry(attempt, isCancelled)) {
            throw const UploadCancelledException();
          }
        }
      }

      stopwatch.stop();
      if (lastError is NextcloudFailure) {
        return rd.Failure(lastError);
      }
      return rd.Failure(
        NextcloudFailure(
          message: NextcloudErrors.describe(lastError),
          originalError: lastError,
        ),
      );
    } on UploadCancelledException {
      stopwatch.stop();
      LoggerService.info('Upload Nextcloud cancelado pelo usuário');
      await _safeDeleteRemote(
        activeDio,
        uploadUrl,
        'Erro ao remover upload Nextcloud incompleto após cancelamento',
      );
      return UploadCancellation.cancelledResult();
    } on Object catch (e) {
      stopwatch.stop();
      if (e is NextcloudFailure) {
        return rd.Failure(e);
      }
      return rd.Failure(
        NextcloudFailure(
          message: NextcloudErrors.describe(e),
          originalError: e,
        ),
      );
    } finally {
      cancellation.dispose();
      activeDio?.close(force: true);
    }
  }

  static Future<void> _publishStagedUpload({
    required Dio dio,
    required Uri stagingUrl,
    required Uri finalUrl,
  }) async {
    final response = await dio.requestUri(
      stagingUrl,
      options: Options(
        method: 'MOVE',
        headers: {
          'Destination': finalUrl.toString(),
          'Overwrite': 'T',
        },
      ),
    );
    final status = response.statusCode;
    // RFC 4918 section 9.9.4. A Multi-Status can contain failed resources.
    if (status != 201 && status != 204) {
      if (status != null && status >= 200 && status < 300) {
        throw const NextcloudFailure(
          message: 'O servidor WebDAV não confirmou a publicação do arquivo.',
          code: FailureCodes.uploadFailed,
        );
      }
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
      );
    }
  }

  static Future<void> _safeDeleteRemote(
    Dio? dio,
    Uri? uploadUrl,
    String warningMessage,
  ) async {
    if (dio == null || uploadUrl == null) return;
    try {
      await dio.deleteUri(uploadUrl);
    } on Object catch (e, s) {
      LoggerService.warning(warningMessage, e, s);
    }
  }
}

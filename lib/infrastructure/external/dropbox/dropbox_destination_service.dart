import 'dart:io';

import 'package:backup_database/core/constants/app_constants.dart';
import 'package:backup_database/core/constants/destination_retry_constants.dart';
import 'package:backup_database/core/errors/dropbox_failure.dart';
import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/core/utils/backup_artifact_utils.dart';
import 'package:backup_database/core/utils/file_hash_utils.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/remote_upload_staging.dart';
import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:backup_database/core/utils/retry_utils.dart';
import 'package:backup_database/core/utils/upload_cancellation.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/services/i_dropbox_destination_service.dart';
import 'package:backup_database/domain/services/upload_progress_callback.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_auth_client.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_auth_service.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_errors.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_folder_ops.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_resumable_uploader.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_retention.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_simple_uploader.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_upload_recovery.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:result_dart/result_dart.dart' as rd;

class DropboxDestinationService implements IDropboxDestinationService {
  factory DropboxDestinationService(DropboxAuthService authService) {
    final authClient = DropboxAuthClient(authService);
    return DropboxDestinationService.withDependencies(
      authClient,
      DropboxFolderOps(authClient),
      const DropboxSimpleUploader(),
      const DropboxResumableUploader(),
      DropboxRetention(authClient),
    );
  }

  @visibleForTesting
  DropboxDestinationService.withDependencies(
    this._authClient,
    this._folderOps,
    this._simpleUploader,
    this._resumableUploader,
    this._retention,
  );

  final DropboxAuthClient _authClient;
  final DropboxFolderOps _folderOps;
  final DropboxSimpleUploader _simpleUploader;
  final DropboxResumableUploader _resumableUploader;
  final DropboxRetention _retention;

  @override
  Future<rd.Result<DropboxUploadResult>> upload({
    required String sourceFilePath,
    required DropboxDestinationConfig config,
    String? customFileName,
    int maxRetries = DestinationRetryConstants.maxAttempts,
    UploadProgressCallback? onProgress,
    void Function()? onAttempt,
    bool Function()? isCancelled,
  }) async {
    final stopwatch = Stopwatch()..start();

    try {
      LoggerService.info('Enviando para Dropbox: ${config.folderName}');
      UploadCancellation.throwIfCancelled(isCancelled);

      final missingSource = await BackupArtifactUtils.missingSourceFileFailure(
        sourceFilePath,
      );
      if (missingSource != null) return rd.Failure(missingSource);
      final sourceFile = File(sourceFilePath);

      final mainFolderPath = config.folderPath.isEmpty
          ? '/${config.folderName}'
          : '${config.folderPath}/${config.folderName}';

      final dateFolder = RetentionCutoff.dateFolderName();
      final dateFolderPath = '$mainFolderPath/$dateFolder';
      final fileName = customFileName ?? p.basename(sourceFilePath);
      final fileSize = await sourceFile.length();
      final localContentHash = await FileHashUtils.computeDropboxContentHash(
        sourceFile,
      );
      UploadCancellation.throwIfCancelled(isCancelled);
      final filePath = '$dateFolderPath/$fileName';
      final stagingPath = RemoteUploadStaging.resumableName(
        filePath,
        localContentHash,
      );
      var committedStagingThisAttempt = false;

      Future<rd.Result<DropboxUploadResult>> finishCancelled() async {
        stopwatch.stop();
        LoggerService.info('Upload Dropbox cancelado pelo usuário');
        if (committedStagingThisAttempt) {
          await _safeDeleteCommittedFile(stagingPath);
        }
        return UploadCancellation.cancelledResult();
      }

      final useResumableUpload =
          fileSize >= AppConstants.dropboxSimpleUploadLimit;

      var foldersReady = false;
      Exception? lastError;
      for (var attempt = 1; attempt <= maxRetries; attempt++) {
        try {
          UploadCancellation.throwIfCancelled(isCancelled);
          onAttempt?.call();
          committedStagingThisAttempt = false;
          if (!foldersReady) {
            for (final path in [mainFolderPath, dateFolderPath]) {
              final folder = await _folderOps.getOrCreateFolder(path);
              UploadCancellation.throwIfCancelled(isCancelled);
              if (folder.isError()) {
                final error = folder.exceptionOrNull()!;
                final cause = error is DropboxFailure
                    ? error.originalError
                    : error;
                if (cause is DioException) throw cause;
                if (cause is SocketException) throw cause;
                return rd.Failure(error);
              }
            }
            foldersReady = true;
          }
          final result = await _authClient.executeWithTokenRefresh(() async {
            final dioResult = await _authClient.getAuthenticatedDio();
            if (dioResult.isError()) {
              throw dioResult.exceptionOrNull()!;
            }

            final dio = dioResult.getOrNull()!;

            final completed = await const DropboxUploadRecovery()
                .findCompletedUpload(
                  dio: dio,
                  filePath: filePath,
                  fileSize: fileSize,
                  contentHash: localContentHash,
                  isCancelled: isCancelled,
                );
            if (completed != null) return completed;

            if (!useResumableUpload) {
              final staged = await const DropboxUploadRecovery()
                  .findCompletedUpload(
                    dio: dio,
                    filePath: stagingPath,
                    fileSize: fileSize,
                    contentHash: localContentHash,
                    isCancelled: isCancelled,
                  );
              if (staged != null) {
                UploadCancellation.throwIfCancelled(isCancelled);
                return _publishStagedFile(
                  dio: dio,
                  stagingPath: stagingPath,
                  filePath: filePath,
                  size: fileSize,
                  hash: localContentHash,
                  isCancelled: isCancelled,
                );
              }
            }
            String? accountId;
            if (useResumableUpload) {
              final account = await dio.post<dynamic>(
                '/2/users/get_current_account',
              );
              accountId = (account.data as Map)['account_id'] as String?;
              if (accountId == null || accountId.isEmpty) {
                throw StateError('Conta Dropbox não identificada.');
              }
              UploadCancellation.throwIfCancelled(isCancelled);
            }

            void markCommitted() {
              committedStagingThisAttempt = true;
            }

            final uploadResult = useResumableUpload
                ? await _resumableUploader.upload(
                    dio: dio,
                    sourceFile: sourceFile,
                    filePath: stagingPath,
                    checkpointPath: filePath + RemoteUploadStaging.suffix,
                    fileSize: fileSize,
                    accountId: accountId,
                    contentHash: localContentHash,
                    onProgress: onProgress,
                    isCancelled: isCancelled,
                    onFileCommitted: markCommitted,
                  )
                : await _simpleUploader.upload(
                    dio: dio,
                    sourceFile: sourceFile,
                    filePath: stagingPath,
                    onProgress: onProgress,
                    isCancelled: isCancelled,
                    onFileCommitted: markCommitted,
                  );

            if (uploadResult.containsKey('size')) {
              final remoteSize = uploadResult['size'] as int;
              if (remoteSize != fileSize) {
                try {
                  await dio.post(
                    '/2/files/delete_v2',
                    data: {'path': stagingPath},
                  );
                } on Object catch (e, s) {
                  LoggerService.error(
                    'Falha ao remover arquivo corrompido do Dropbox: '
                    '$stagingPath',
                    e,
                    s,
                  );
                }

                throw Exception(
                  'Arquivo corrompido no Dropbox. '
                  'Local: $fileSize, Remoto: $remoteSize',
                );
              }
            }

            final remoteContentHash = uploadResult['content_hash'] as String?;
            if (remoteContentHash == null || remoteContentHash.isEmpty) {
              throw DropboxFailure(
                message:
                    'Não foi possível confirmar integridade no Dropbox '
                    '(content_hash ausente).',
                code: FailureCodes.integrityValidationInconclusive,
                originalError: Exception('Dropbox content_hash ausente'),
              );
            }

            if (remoteContentHash.toLowerCase() !=
                localContentHash.toLowerCase()) {
              try {
                await dio.post(
                  '/2/files/delete_v2',
                  data: {'path': stagingPath},
                );
              } on Object catch (e, s) {
                LoggerService.error(
                  'Falha ao remover arquivo Dropbox com hash divergente: '
                  '$stagingPath',
                  e,
                  s,
                );
              }
              throw DropboxFailure(
                message:
                    'Falha de integridade no Dropbox: content_hash remoto '
                    'difere do arquivo local.',
                code: FailureCodes.integrityValidationFailed,
                originalError: Exception(
                  'Dropbox content_hash mismatch: '
                  'local=$localContentHash remote=$remoteContentHash',
                ),
              );
            }

            UploadCancellation.throwIfCancelled(isCancelled);
            final published = await _publishStagedFile(
              isCancelled: isCancelled,
              dio: dio,
              stagingPath: stagingPath,
              filePath: filePath,
              size: fileSize,
              hash: localContentHash,
            );
            committedStagingThisAttempt = false;
            return published;
          });

          stopwatch.stop();

          return rd.Success(
            DropboxUploadResult(
              fileId: result['id'] as String,
              fileName: fileName,
              fileSize: fileSize,
              duration: stopwatch.elapsed,
            ),
          );
        } on UploadCancelledException {
          return finishCancelled();
        } on Object catch (e) {
          if (UploadCancellation.isCancellation(e)) {
            return finishCancelled();
          }
          if (e is DropboxFailure &&
              e.code == FailureCodes.integrityValidationFailed) {
            return rd.Failure(e);
          }
          lastError = e is Exception ? e : Exception(e.toString());
          LoggerService.warning('Dropbox: tentativa $attempt falhou: $e');

          if (e is DioException &&
              (e.type == DioExceptionType.badCertificate ||
                  e.response != null &&
                      !retryableHttpStatus(e.response!.statusCode ?? 0))) {
            break;
          }
          if (attempt < maxRetries &&
              !await waitForUploadRetry(
                attempt,
                isCancelled,
                base: AppConstants.retryDelay,
              )) {
            return finishCancelled();
          }
        }
      }

      stopwatch.stop();
      if (lastError is DropboxFailure) {
        return rd.Failure(lastError);
      }
      return rd.Failure(
        DropboxFailure(
          message: DropboxErrors.describe(lastError),
          originalError: lastError,
        ),
      );
    } on UploadCancelledException {
      stopwatch.stop();
      LoggerService.info('Upload Dropbox cancelado pelo usuário');
      return UploadCancellation.cancelledResult();
    } on Object catch (e) {
      stopwatch.stop();
      if (e is DropboxFailure) {
        return rd.Failure(e);
      }
      return rd.Failure(
        DropboxFailure(
          message: DropboxErrors.describe(e),
          originalError: e,
        ),
      );
    }
  }

  Future<Map<String, dynamic>> _publishStagedFile({
    required Dio dio,
    required String stagingPath,
    required String filePath,
    required int size,
    required String hash,
    required bool Function()? isCancelled,
  }) async {
    Future<Map<String, dynamic>> move(String from, String to) async {
      final response = await dio.post<dynamic>(
        '/2/files/move_v2',
        data: {
          'from_path': from,
          'to_path': to,
          'autorename': false,
        },
      );
      final data = response.data;
      if (data is Map && data['metadata'] is Map) {
        return Map<String, dynamic>.from(data['metadata'] as Map);
      }
      if (data is Map<String, dynamic>) return data;
      if (data is Map) return Map<String, dynamic>.from(data);
      return <String, dynamic>{};
    }

    Future<Map<String, dynamic>> publish() async {
      final result = await move(stagingPath, filePath);
      if (result['id'] is String &&
          (result['id'] as String).isNotEmpty &&
          result['size'] == size &&
          result['content_hash'] == hash) {
        return result;
      }
      final confirmed = await const DropboxUploadRecovery().findCompletedUpload(
        dio: dio,
        filePath: filePath,
        fileSize: size,
        contentHash: hash,
      );
      if (confirmed == null) {
        throw const DropboxFailure(
          message: 'Publicação no Dropbox não confirmada.',
          code: FailureCodes.integrityValidationInconclusive,
        );
      }
      return confirmed;
    }

    try {
      return await publish();
    } on DioException catch (error) {
      if (!_isToConflict(error)) rethrow;
      UploadCancellation.throwIfCancelled(isCancelled);
      // Keep the previous version recoverable until the publish is confirmed.
      final previous = '${RemoteUploadStaging.nameFor(filePath)}.previous';
      late final Map<String, dynamic> published;
      try {
        await move(filePath, previous);
        UploadCancellation.throwIfCancelled(isCancelled);
        published = await publish();
      } on Object {
        try {
          // A lost response may mean the new file already exists. Never overwrite it.
          await move(previous, filePath);
        } on Object {
          LoggerService.warning(
            'Dropbox: restauração não confirmada. Verifique a versão anterior em $previous',
          );
        }
        rethrow;
      }
      try {
        await dio.post<dynamic>('/2/files/delete_v2', data: {'path': previous});
      } on Object {
        LoggerService.warning('Dropbox: limpeza da versão anterior pendente.');
      }
      return published;
    }
  }

  static bool _isToConflict(DioException error) {
    if (error.response?.statusCode != 409) return false;
    final data = error.response?.data;
    final detail = data is Map ? data['error'] : null;
    if (detail is! Map) return false;
    if (detail['.tag'] != 'to') return false;
    final to = detail['to'];
    if (to is! Map || to['.tag'] != 'conflict') return false;
    final conflict = to['conflict'];
    return conflict is Map && conflict['.tag'] == 'file';
  }

  Future<void> _safeDeleteCommittedFile(String filePath) async {
    try {
      await _authClient.executeWithTokenRefresh(() async {
        final dioResult = await _authClient.getAuthenticatedDio();
        if (dioResult.isError()) return;
        final dio = dioResult.getOrNull();
        if (dio == null) return;
        await dio.post('/2/files/delete_v2', data: {'path': filePath});
      });
    } on Object catch (e, s) {
      LoggerService.warning(
        'Não foi possível remover upload Dropbox após cancelamento: '
        '$filePath',
        e,
        s,
      );
    }
  }

  @visibleForTesting
  static String getDropboxErrorMessage(Object? e) => DropboxErrors.describe(e);

  @override
  Future<rd.Result<bool>> testConnection(
    DropboxDestinationConfig config,
  ) async {
    try {
      final dioResult = await _authClient.getAuthenticatedDio();
      if (dioResult.isError()) {
        return rd.Failure(dioResult.exceptionOrNull()!);
      }

      final dio = dioResult.getOrNull()!;
      final mainFolderPath = config.folderPath.isEmpty
          ? '/${config.folderName}'
          : '${config.folderPath}/${config.folderName}';

      await _authClient.executeWithTokenRefresh(() async {
        final response = await dio.post(
          '/2/files/get_metadata',
          data: {'path': mainFolderPath},
        );
        return response.data;
      });

      return const rd.Success(true);
    } on Object catch (e, s) {
      LoggerService.error('Erro ao testar conexão com Dropbox', e, s);
      return rd.Failure(
        DropboxFailure(
          message: DropboxErrors.describe(e),
          originalError: e,
        ),
      );
    }
  }

  @override
  Future<rd.Result<int>> cleanOldBackups({
    required DropboxDestinationConfig config,
  }) {
    return _retention.cleanOldBackups(config: config);
  }
}

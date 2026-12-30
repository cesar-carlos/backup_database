import 'dart:io';

import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/utils/backup_artifact_utils.dart';
import 'package:backup_database/core/utils/directory_permission_check.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:backup_database/core/utils/upload_cancellation.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/services/i_local_destination_service.dart';
import 'package:backup_database/domain/services/upload_progress_callback.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_atomic_copier.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_backup_retention.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_destination_errors.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_destination_path_lock.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_source_validator.dart';
import 'package:path/path.dart' as p;
import 'package:result_dart/result_dart.dart' as rd;

class LocalDestinationService implements ILocalDestinationService {
  final LocalDestinationPathLock _pathLock = LocalDestinationPathLock();
  final LocalAtomicCopier _atomicCopier = const LocalAtomicCopier();
  final LocalSourceValidator _sourceValidator = const LocalSourceValidator();
  final LocalBackupRetention _retention = LocalBackupRetention();

  @override
  Future<rd.Result<LocalUploadResult>> upload({
    required String sourceFilePath,
    required LocalDestinationConfig config,
    String? customFileName,
    UploadProgressCallback? onProgress,
    bool Function()? isCancelled,
    void Function()? onAttempt,
  }) {
    // Mantém o upload e o cleanup mutuamente exclusivos por destino
    // (mesmo `config.path`). Sem o lock, `cleanOldBackups` poderia
    // tentar apagar um `.tmp` em uso.
    return _pathLock.withLock(config.path, () async {
      return _uploadInternal(
        sourceFilePath: sourceFilePath,
        config: config,
        customFileName: customFileName,
        isCancelled: isCancelled,
        onAttempt: onAttempt,
        onProgress: onProgress,
      );
    });
  }

  Future<rd.Result<LocalUploadResult>> _uploadInternal({
    required String sourceFilePath,
    required LocalDestinationConfig config,
    String? customFileName,
    UploadProgressCallback? onProgress,
    bool Function()? isCancelled,
    void Function()? onAttempt,
  }) async {
    final stopwatch = Stopwatch()..start();

    try {
      UploadCancellation.throwIfCancelled(isCancelled);
      LoggerService.info('Copiando para destino local: ${config.path}');

      final missingSource = await BackupArtifactUtils.missingSourceFileFailure(
        sourceFilePath,
      );
      if (missingSource != null) return rd.Failure(missingSource);
      final sourceFile = File(sourceFilePath);

      final sizeValidation = await _sourceValidator.validateWithRetry(
        sourceFile,
      );
      if (sizeValidation.isError()) {
        final error = sizeValidation.exceptionOrNull();
        final message = error is Failure
            ? error.message
            : error?.toString() ?? 'Erro desconhecido';
        return rd.Failure(
          FileSystemFailure(
            message:
                'Arquivo de origem inválido: $sourceFilePath\n'
                'O arquivo pode estar ainda sendo baixado ou travado pelo sistema.\n'
                'Detalhes: $message',
          ),
        );
      }

      var destinationDir = config.path;
      if (config.createSubfoldersByDate) {
        final dateFolder = RetentionCutoff.dateFolderName();
        destinationDir = p.join(config.path, dateFolder);
      }

      final directory = Directory(destinationDir);
      try {
        if (!await directory.exists()) {
          await directory.create(recursive: true);
          LoggerService.debug('Diretório criado: $destinationDir');
        }
      } on FileSystemException catch (e) {
        stopwatch.stop();
        final errorMessage = LocalDestinationErrors.permissionMessage(
          e,
          destinationDir,
        );
        LoggerService.error('Erro ao criar diretório', e);
        return rd.Failure(
          FileSystemFailure(
            message: errorMessage,
            originalError: e,
          ),
        );
      }

      final canWrite = await DirectoryPermissionCheck.hasWritePermissionForPath(
        destinationDir,
      );
      if (!canWrite) {
        stopwatch.stop();
        return rd.Failure(
          FileSystemFailure(
            message:
                'Sem permissão de escrita no diretório: $destinationDir\n'
                'Verifique as permissões ou escolha outro diretório.',
          ),
        );
      }

      final fileName = customFileName ?? p.basename(sourceFilePath);
      final destinationPath = p.join(destinationDir, fileName);

      try {
        final normalizedSource = p.normalize(p.absolute(sourceFilePath));
        final normalizedDest = p.normalize(p.absolute(destinationPath));
        final samePath =
            normalizedSource.toLowerCase() == normalizedDest.toLowerCase();
        if (samePath ||
            (await File(destinationPath).exists() &&
                await FileSystemEntity.identical(
                  sourceFilePath,
                  destinationPath,
                ))) {
          stopwatch.stop();
          LoggerService.warning(
            'Origem e destino são o mesmo arquivo (pasta temp = pasta final). '
            'Configure um destino final diferente da pasta temp.',
          );
          return const rd.Failure(
            FileSystemFailure(
              message:
                  'O destino final não pode ser a mesma pasta do arquivo temporário. '
                  'Configure em "Destinos" um caminho final diferente da pasta temp '
                  r'(ex.: temp = C:\Temp, destino final = D:\Backups).',
            ),
          );
        }

        LoggerService.info(
          'Iniciando cópia: $sourceFilePath -> $destinationPath',
        );

        final sourceFile = File(sourceFilePath);
        if (!await sourceFile.exists()) {
          throw FileSystemException(
            sourceFilePath,
            'Arquivo de origem não encontrado',
          );
        }

        final destinationFile = File(destinationPath);
        if (await destinationFile.exists()) {
          LoggerService.info(
            'Arquivo de destino já existe; será substituído após a cópia',
          );
        }

        LoggerService.info(
          'Executando cópia segura: $sourceFilePath -> $destinationPath',
        );

        await _atomicCopier.copyWithRetry(
          sourceFile: sourceFile,
          destinationPath: destinationPath,
          enableHashValidation: config.enableHashValidation,
          isCancelled: isCancelled,
          onAttempt: onAttempt,
          onProgress: onProgress,
        );

        LoggerService.info('Cópia atômica concluída com sucesso');

        stopwatch.stop();

        if (!await destinationFile.exists()) {
          throw FileSystemException(
            destinationPath,
            'Arquivo de destino não encontrado após cópia atômica',
          );
        }

        final copiedSize = await destinationFile.length();
        LoggerService.info(
          'Arquivo copiado com sucesso: $destinationPath ($copiedSize bytes)',
        );

        onProgress?.call(1);

        return rd.Success(
          LocalUploadResult(
            destinationPath: destinationPath,
            fileSize: copiedSize,
            duration: stopwatch.elapsed,
          ),
        );
      } on FileSystemException catch (e) {
        stopwatch.stop();
        final errorMessage = LocalDestinationErrors.permissionMessage(
          e,
          destinationPath,
        );
        LoggerService.error('Erro ao copiar arquivo', e);
        return rd.Failure(
          FileSystemFailure(
            message: errorMessage,
            originalError: e,
          ),
        );
      }
    } on UploadCancelledException {
      return UploadCancellation.cancelledResult();
    } on FileSystemFailure catch (failure) {
      return rd.Failure(failure);
    } on Object catch (e, stackTrace) {
      stopwatch.stop();
      LoggerService.error('Erro ao copiar para destino local', e, stackTrace);
      return rd.Failure(
        FileSystemFailure(
          message:
              'Erro ao copiar arquivo para destino local: ${LocalDestinationErrors.userFriendly(e)}',
          originalError: e,
        ),
      );
    }
  }

  @override
  Future<rd.Result<bool>> testConnection(LocalDestinationConfig config) async {
    try {
      final directory = Directory(config.path);
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }
      final canWrite = await DirectoryPermissionCheck.hasWritePermissionForPath(
        config.path,
      );
      if (!canWrite) {
        return rd.Failure(
          FileSystemFailure(
            message:
                'Sem permissão de escrita no diretório: ${config.path}\n'
                'Verifique as permissões ou escolha outro diretório.',
          ),
        );
      }
      return const rd.Success(true);
    } on Object catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao testar conexão com diretório local',
        e,
        stackTrace,
      );
      return rd.Failure(
        FileSystemFailure(
          message:
              'Erro ao acessar diretório: ${LocalDestinationErrors.userFriendly(e)}',
          originalError: e,
        ),
      );
    }
  }

  @override
  Future<rd.Result<int>> cleanOldBackups({
    required LocalDestinationConfig config,
  }) {
    // Adquire o mesmo lock usado pelo `upload` para evitar race entre
    // limpeza por retenção e upload em andamento (apagar `.tmp` em uso).
    return _pathLock.withLock(
      config.path,
      () => _retention.cleanOldBackups(
        config: config,
      ),
    );
  }
}

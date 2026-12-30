import 'package:backup_database/core/encryption/encryption_service.dart';
import 'package:backup_database/core/errors/nextcloud_failure.dart';
import 'package:backup_database/core/utils/backup_retention_artifacts.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/destinations/protected_backup_file.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_folder_ops.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_http_client.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_webdav_utils.dart';
import 'package:result_dart/result_dart.dart' as rd;

class NextcloudRetention {
  NextcloudRetention(
    this._httpClient,
    this._folderOps, {
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final NextcloudHttpClient _httpClient;
  final NextcloudFolderOps _folderOps;
  final DateTime Function() _clock;

  Future<rd.Result<int>> cleanOldBackups({
    required NextcloudDestinationConfig config,
  }) async {
    try {
      if (RetentionCutoff.isUnlimited(config.retentionDays)) {
        LoggerService.info(
          'Retenção Nextcloud ilimitada; nenhum arquivo será removido',
        );
        return const rd.Success(0);
      }

      final password = EncryptionService.decrypt(config.appPassword);
      final dio = _httpClient.create(config: config, password: password);

      final baseFolderPath = NextcloudWebdavUtils.buildBaseFolderPath(
        remotePath: config.remotePath,
        folderName: config.folderName,
      );

      final cutoffDate = RetentionCutoff.calendarDay(
        config.retentionDays,
        now: _clock(),
      );
      LoggerService.info(
        'Retenção Nextcloud: ${config.retentionDays} dia(s), '
        'excluindo anteriores a ${RetentionCutoff.formatIsoDate(cutoffDate)}',
      );

      final root = await _withRetry<List<NextcloudPropfindChild>>(
        attempts: 3,
        delay: const Duration(seconds: 2),
        label: 'list Nextcloud',
        operation: () => _folderOps.listChildren(
          dio: dio,
          config: config,
          path: baseFolderPath,
        ),
      );
      final folders = root.where((e) => e.isCollection).map((e) => e.name);
      final files = root.where((e) => !e.isCollection).map((e) => e.name);
      final folderChildren = <String, List<NextcloudPropfindChild>>{};
      Future<void> delete(Uri url) async {
        final result = await dio.deleteUri(url);
        // Multi-Status and Accepted do not confirm the whole deletion.
        if (result.statusCode != 204 && result.statusCode != 200) {
          throw const NextcloudFailure(
            message: 'Exclusão WebDAV não confirmada.',
          );
        }
      }

      final chainArtifacts = <BackupRetentionArtifact>[];
      for (final fileName in files) {
        final fileDate = RetentionCutoff.resolveArtifactDate(name: fileName);
        if (fileDate != null) {
          chainArtifacts.add(
            BackupRetentionArtifact(name: fileName, date: fileDate),
          );
        }
      }
      for (final folderName in folders) {
        final folderDate = RetentionCutoff.parseIsoDate(folderName);
        if (folderDate == null) continue;
        final folderPath = NextcloudWebdavUtils.joinRemote(
          baseFolderPath,
          folderName,
        );
        final children = await _folderOps.listChildren(
          dio: dio,
          config: config,
          path: folderPath,
        );
        folderChildren[folderName] = children;
        for (final child in children) {
          if (child.isCollection) continue;
          final childName = child.name;
          chainArtifacts.add(
            BackupRetentionArtifact(name: childName, date: folderDate),
          );
        }
      }
      final protectedChain = BackupRetentionArtifacts.protectedNames(
        artifacts: chainArtifacts,
        cutoff: cutoffDate,
      );

      var deletedCount = 0;
      Object? cleanupError;
      for (final fileName in files) {
        if (!BackupRetentionArtifacts.looksLikeBackupArtifact(fileName)) {
          continue;
        }
        if (ProtectedBackupFile.matchesName(
          fileName,
          config.protectedBackupIdShortPrefixes,
        )) {
          LoggerService.debug(
            'Arquivo Nextcloud protegido (retenção Sybase): $fileName',
          );
          continue;
        }
        if (BackupRetentionArtifacts.isProtectedName(
          fileName,
          protectedChain,
        )) {
          LoggerService.debug(
            'Arquivo Nextcloud protegido (cadeia de restore): $fileName',
          );
          continue;
        }

        final fileDate = RetentionCutoff.resolveArtifactDate(name: fileName);
        if (fileDate == null || !fileDate.isBefore(cutoffDate)) continue;

        try {
          final filePath = NextcloudWebdavUtils.joinRemote(
            baseFolderPath,
            fileName,
          );
          final deleteUrl = NextcloudWebdavUtils.buildDavUrl(
            serverUrl: config.serverUrl,
            username: config.username,
            path: filePath,
          );
          await delete(deleteUrl);
          deletedCount++;
        } on Object catch (e, s) {
          cleanupError = e;
          LoggerService.warning(
            'Falha na retenção Nextcloud de $fileName',
            e,
            s,
          );
        }
      }

      for (final folderName in folders) {
        final folderDate = RetentionCutoff.parseIsoDate(folderName);
        if (folderDate == null || !folderDate.isBefore(cutoffDate)) continue;

        try {
          final folderPath = NextcloudWebdavUtils.joinRemote(
            baseFolderPath,
            folderName,
          );

          var keepFolder = false;
          for (final child in folderChildren[folderName]!) {
            if (child.isCollection) {
              keepFolder = true;
              continue;
            }
            final childName = child.name;
            if (!BackupRetentionArtifacts.looksLikeBackupArtifact(
              childName,
              parentName: folderName,
            )) {
              keepFolder = true;
              continue;
            }
            if (ProtectedBackupFile.matchesName(
              childName,
              config.protectedBackupIdShortPrefixes,
            )) {
              keepFolder = true;
              continue;
            }
            if (BackupRetentionArtifacts.isProtectedName(
              childName,
              protectedChain,
            )) {
              keepFolder = true;
              continue;
            }

            final childPath = NextcloudWebdavUtils.joinRemote(
              folderPath,
              childName,
            );
            final deleteUrl = NextcloudWebdavUtils.buildDavUrl(
              serverUrl: config.serverUrl,
              username: config.username,
              path: childPath,
            );
            await delete(deleteUrl);
            deletedCount++;
          }
          if (keepFolder ||
              (await _folderOps.listChildren(
                dio: dio,
                config: config,
                path: folderPath,
              )).isNotEmpty) {
            LoggerService.debug(
              'Pasta Nextcloud mantida (conteúdo protegido ou não-backup): '
              '$folderName',
            );
            continue;
          }

          final deleteUrl = NextcloudWebdavUtils.buildDavUrl(
            serverUrl: config.serverUrl,
            username: config.username,
            path: folderPath,
          );

          await delete(deleteUrl);
          deletedCount++;
        } on Object catch (e, s) {
          cleanupError = e;
          LoggerService.warning(
            'Falha na retenção Nextcloud de $folderName',
            e,
            s,
          );
        }
      }

      if (cleanupError != null) {
        return rd.Failure(
          NextcloudFailure(
            message:
                'Retenção Nextcloud incompleta: $deletedCount item(ns) '
                'removido(s); houve falhas ao verificar ou excluir outros.',
            originalError: cleanupError,
          ),
        );
      }
      return rd.Success(deletedCount);
    } on Object catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao limpar backups Nextcloud',
        e,
        stackTrace,
      );
      return rd.Failure(
        NextcloudFailure(
          message: 'Erro ao limpar backups Nextcloud: $e',
          originalError: e,
        ),
      );
    }
  }

  /// Retry com delay constante para operações pontuais (lista de pastas,
  /// HEAD de integridade). Não usado no upload propriamente dito, que já
  /// tem retry no loop principal.
  Future<T> _withRetry<T>({
    required int attempts,
    required Duration delay,
    required String label,
    required Future<T> Function() operation,
  }) async {
    Object? lastError;
    StackTrace? lastStack;
    for (var i = 1; i <= attempts; i++) {
      try {
        return await operation();
      } on Object catch (e, s) {
        lastError = e;
        lastStack = s;
        LoggerService.warning(
          'Nextcloud: $label falhou na tentativa $i/$attempts: $e',
        );
        if (i < attempts) await Future.delayed(delay);
      }
    }
    Error.throwWithStackTrace(
      lastError ?? StateError('Nextcloud retry sem erro registrado'),
      lastStack ?? StackTrace.current,
    );
  }
}

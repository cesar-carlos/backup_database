import 'package:backup_database/core/errors/dropbox_failure.dart';
import 'package:backup_database/core/utils/backup_retention_artifacts.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/destinations/protected_backup_file.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_auth_client.dart';
import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart' as rd;

class DropboxRetention {
  DropboxRetention(
    this._authClient, {
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DropboxAuthClient _authClient;
  final DateTime Function() _clock;

  Future<rd.Result<int>> cleanOldBackups({
    required DropboxDestinationConfig config,
  }) async {
    try {
      if (RetentionCutoff.isUnlimited(config.retentionDays)) {
        LoggerService.info(
          'Retenção Dropbox ilimitada; nenhum arquivo será removido',
        );
        return const rd.Success(0);
      }

      final dioResult = await _authClient.getAuthenticatedDio();
      if (dioResult.isError()) {
        return rd.Failure(dioResult.exceptionOrNull()!);
      }

      final mainFolderPath = config.folderPath.isEmpty
          ? '/${config.folderName}'
          : '${config.folderPath}/${config.folderName}';

      final cutoffDate = RetentionCutoff.calendarDay(
        config.retentionDays,
        now: _clock(),
      );
      LoggerService.info(
        'Retenção Dropbox: ${config.retentionDays} dia(s), '
        'excluindo anteriores a ${RetentionCutoff.formatIsoDate(cutoffDate)}',
      );

      final dio = dioResult.getOrNull()!;
      final entries = await _listFolderEntries(dio, mainFolderPath);
      final folderChildren = <String, List<Map<String, dynamic>>>{};
      final chainArtifacts = <BackupRetentionArtifact>[];
      for (final entry in entries) {
        final name = entry['name'] as String?;
        final path =
            entry['path_display'] as String? ?? entry['path_lower'] as String?;
        if (name == null || path == null) continue;
        if (entry['.tag'] == 'folder' &&
            RetentionCutoff.isDateFolderName(name)) {
          final children = await _listFolderEntries(dio, path);
          folderChildren[path] = children;
          final folderDate = RetentionCutoff.parseIsoDate(name);
          for (final child in children) {
            _collectChainArtifact(
              chainArtifacts,
              child,
              folderDate: folderDate,
            );
          }
          continue;
        }
        if (entry['.tag'] == 'file') {
          _collectChainArtifact(chainArtifacts, entry);
        }
      }
      final protectedChain = BackupRetentionArtifacts.protectedNames(
        artifacts: chainArtifacts,
        cutoff: cutoffDate,
      );

      var deletedCount = 0;
      Object? cleanupError;
      for (final entry in entries) {
        final name = entry['name'] as String?;
        final path =
            entry['path_display'] as String? ?? entry['path_lower'] as String?;
        if (name == null || path == null) continue;

        try {
          final result = await _cleanEntry(
            dio: dio,
            entry: entry,
            name: name,
            path: path,
            cutoffDate: cutoffDate,
            protectedShortIds: config.protectedBackupIdShortPrefixes,
            protectedChainNames: protectedChain,
            preloadedChildren: folderChildren[path],
          );
          deletedCount += result.deleted;
        } on Object catch (e, s) {
          cleanupError = e;
          LoggerService.error(
            'Falha na retenção Dropbox de $path',
            e,
            s,
          );
        }
      }

      if (cleanupError != null) {
        return rd.Failure(
          DropboxFailure(
            message:
                'Retenção Dropbox incompleta: $deletedCount item(ns) '
                'removido(s); houve falhas ao verificar ou excluir outros.',
            originalError: cleanupError,
          ),
        );
      }
      return rd.Success(deletedCount);
    } on Object catch (e, stackTrace) {
      LoggerService.error('Erro ao limpar backups Dropbox', e, stackTrace);
      return rd.Failure(
        DropboxFailure(
          message: 'Erro ao limpar backups Dropbox: $e',
          originalError: e,
        ),
      );
    }
  }

  Future<({int deleted, bool removed})> _cleanEntry({
    required Dio dio,
    required Map<String, dynamic> entry,
    required String name,
    required String path,
    required DateTime cutoffDate,
    required Set<String> protectedShortIds,
    required Set<String> protectedChainNames,
    List<Map<String, dynamic>>? preloadedChildren,
    String? parentName,
  }) async {
    final tag = entry['.tag'] as String?;
    if (tag == 'folder') {
      final folderDate = RetentionCutoff.parseIsoDate(name);
      if (folderDate == null || !folderDate.isBefore(cutoffDate)) {
        return (deleted: 0, removed: false);
      }

      final children = preloadedChildren ?? await _listFolderEntries(dio, path);
      final protectedHere = {...protectedChainNames};
      if (preloadedChildren == null) {
        final nested = <BackupRetentionArtifact>[];
        for (final child in children) {
          _collectChainArtifact(nested, child, folderDate: folderDate);
        }
        protectedHere.addAll(
          BackupRetentionArtifacts.protectedNames(
            artifacts: nested,
            cutoff: cutoffDate,
          ),
        );
      }
      var deletedCount = 0;
      var keepFolder = false;
      for (final child in children) {
        final childName = child['name'] as String?;
        final childPath =
            child['path_display'] as String? ?? child['path_lower'] as String?;
        if (childName == null || childPath == null) {
          keepFolder = true;
          continue;
        }
        final removed = await _cleanEntry(
          dio: dio,
          entry: child,
          name: childName,
          path: childPath,
          cutoffDate: cutoffDate,
          protectedShortIds: protectedShortIds,
          protectedChainNames: protectedHere,
          parentName: name,
        );
        if (!removed.removed) keepFolder = true;
        deletedCount += removed.deleted;
      }
      if (keepFolder) {
        LoggerService.debug(
          'Pasta Dropbox mantida (conteúdo protegido ou não-backup): $name',
        );
        return (deleted: deletedCount, removed: false);
      }

      // A descendant may have been removed while its parent survived.
      if ((await _listFolderEntries(dio, path)).isNotEmpty) {
        return (deleted: deletedCount, removed: false);
      }
      await _deletePath(dio, path);
      LoggerService.debug('Pasta Dropbox removida: $name');
      return (deleted: deletedCount + 1, removed: true);
    }

    if (tag != 'file') return (deleted: 0, removed: false);
    if (!BackupRetentionArtifacts.looksLikeBackupArtifact(
      name,
      parentName: parentName,
    )) {
      return (deleted: 0, removed: false);
    }
    if (ProtectedBackupFile.matchesName(name, protectedShortIds)) {
      LoggerService.debug(
        'Arquivo Dropbox protegido (retenção Sybase): $name',
      );
      return (deleted: 0, removed: false);
    }
    if (BackupRetentionArtifacts.isProtectedName(name, protectedChainNames)) {
      LoggerService.debug(
        'Arquivo Dropbox protegido (cadeia de restore): $name',
      );
      return (deleted: 0, removed: false);
    }

    final fileDate = parentName != null
        ? RetentionCutoff.parseIsoDate(parentName) ??
              RetentionCutoff.resolveArtifactDate(
                name: name,
                modified: _entryModifiedAt(entry),
              )
        : RetentionCutoff.resolveArtifactDate(
            name: name,
            modified: _entryModifiedAt(entry),
          );
    if (fileDate == null || !fileDate.isBefore(cutoffDate)) {
      return (deleted: 0, removed: false);
    }

    await _deletePath(dio, path);
    LoggerService.debug('Arquivo Dropbox removido: $name');
    return (deleted: 1, removed: true);
  }

  Future<void> _deletePath(Dio dio, String path) {
    return _authClient.executeWithTokenRefresh(() async {
      await dio.post<dynamic>('/2/files/delete_v2', data: {'path': path});
    });
  }

  Future<List<Map<String, dynamic>>> _listFolderEntries(
    Dio dio,
    String path,
  ) async {
    final entries = <Map<String, dynamic>>[];
    final seenCursors = <String>{};
    var hasMore = true;
    String? cursor;

    while (hasMore) {
      final data = await _authClient.executeWithTokenRefresh(() async {
        final response = cursor == null
            ? await dio.post<dynamic>(
                '/2/files/list_folder',
                data: {
                  'path': path,
                  'recursive': false,
                  'limit': 2000,
                },
              )
            : await dio.post<dynamic>(
                '/2/files/list_folder/continue',
                data: {'cursor': cursor},
              );
        return response.data as Map<String, dynamic>;
      });

      final page = data['entries'] as List<dynamic>;
      for (final entry in page) {
        if (entry is! Map<String, dynamic>) {
          throw const DropboxFailure(message: 'Listagem Dropbox incompleta.');
        }
        entries.add(entry);
      }

      hasMore = data['has_more'] as bool;
      cursor = data['cursor'] as String?;
      if (hasMore) {
        if (cursor == null || cursor.isEmpty) {
          throw const DropboxFailure(
            message: 'Dropbox list_folder sem cursor de continuação.',
          );
        }
        if (!seenCursors.add(cursor)) {
          throw const DropboxFailure(
            message: 'Dropbox repetiu o cursor de paginação.',
          );
        }
      }
    }

    return entries;
  }

  void _collectChainArtifact(
    List<BackupRetentionArtifact> artifacts,
    Map<String, dynamic> entry, {
    DateTime? folderDate,
  }) {
    if (entry['.tag'] != 'file') return;
    final name = entry['name'] as String?;
    if (name == null || name.isEmpty) return;
    final date =
        folderDate ??
        RetentionCutoff.resolveArtifactDate(
          name: name,
          modified: _entryModifiedAt(entry),
        );
    if (date == null) return;
    artifacts.add(BackupRetentionArtifact(name: name, date: date));
  }

  static DateTime? _entryModifiedAt(Map<String, dynamic> entry) {
    final raw =
        entry['client_modified'] as String? ??
        entry['server_modified'] as String?;
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw);
  }
}

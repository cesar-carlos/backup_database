import 'package:backup_database/core/errors/google_drive_failure.dart';
import 'package:backup_database/core/utils/backup_retention_artifacts.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/destinations/google_drive/google_drive_auth_client.dart';
import 'package:backup_database/infrastructure/external/destinations/google_drive/google_drive_file_listing.dart';
import 'package:backup_database/infrastructure/external/destinations/google_drive/google_drive_folder_ops.dart';
import 'package:backup_database/infrastructure/external/destinations/protected_backup_file.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:result_dart/result_dart.dart' as rd;

class GoogleDriveRetention {
  GoogleDriveRetention(
    this._authClient,
    this._folderOps, {
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final GoogleDriveAuthClient _authClient;
  final GoogleDriveFolderOps _folderOps;
  final DateTime Function() _clock;

  static const String _folderMimeType = 'application/vnd.google-apps.folder';
  static const String _childFields =
      'id,name,mimeType,createdTime,modifiedTime';

  Future<rd.Result<int>> cleanOldBackups({
    required GoogleDriveDestinationConfig config,
  }) async {
    try {
      if (RetentionCutoff.isUnlimited(config.retentionDays)) {
        LoggerService.info(
          'Retenção Google Drive ilimitada; nenhum arquivo será removido',
        );
        return const rd.Success(0);
      }

      LoggerService.info('Limpando backups antigos no Google Drive');

      final authResult = await _authClient.getAuthenticatedClient();
      if (authResult.isError()) {
        return rd.Failure(authResult.exceptionOrNull()!);
      }

      final mainFolderId = await _folderOps.getOrCreateFolder(
        config.folderName,
        config.folderId,
      );

      final cutoffDate = RetentionCutoff.calendarDay(
        config.retentionDays,
        now: _clock(),
      );
      LoggerService.info(
        'Retenção Google Drive: ${config.retentionDays} dia(s), '
        'excluindo anteriores a ${RetentionCutoff.formatIsoDate(cutoffDate)}',
      );

      final items = await _listChildren(mainFolderId);
      final folderChildren = <String, List<drive.File>>{};
      final chainArtifacts = <BackupRetentionArtifact>[];
      for (final item in items) {
        final name = item.name;
        if (name == null || name.isEmpty) continue;
        if (RetentionCutoff.isDateFolderName(name) &&
            (item.mimeType == null || _isFolder(item))) {
          final folderId = item.id;
          if (folderId == null || folderId.isEmpty) continue;
          final children = await _listChildren(folderId);
          folderChildren[folderId] = children;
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
        if (!_isFolder(item)) {
          _collectChainArtifact(chainArtifacts, item);
        }
      }
      final protectedChain = BackupRetentionArtifacts.protectedNames(
        artifacts: chainArtifacts,
        cutoff: cutoffDate,
      );

      var deletedCount = 0;
      Object? cleanupError;

      for (final item in items) {
        try {
          deletedCount += await _cleanItem(
            item: item,
            cutoffDate: cutoffDate,
            protectedShortIds: config.protectedBackupIdShortPrefixes,
            protectedChainNames: protectedChain,
            preloadedChildren: folderChildren[item.id ?? ''],
          );
        } on Object catch (e) {
          cleanupError = e;
          LoggerService.warning(
            'Falha na retenção Google Drive de ${item.name ?? item.id}',
            e,
          );
        }
      }

      LoggerService.info(
        '$deletedCount item(ns) antigo(s) removido(s) do Google Drive',
      );
      if (cleanupError != null) {
        return rd.Failure(
          GoogleDriveFailure(
            message:
                'Retenção Google Drive incompleta: $deletedCount item(ns) '
                'removido(s); houve falhas ao verificar ou excluir outros.',
            originalError: cleanupError,
          ),
        );
      }
      return rd.Success(deletedCount);
    } on Object catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao limpar backups Google Drive',
        e,
        stackTrace,
      );
      return rd.Failure(
        GoogleDriveFailure(
          message: 'Erro ao limpar backups Google Drive: $e',
          originalError: e,
        ),
      );
    }
  }

  Future<int> _cleanItem({
    required drive.File item,
    required DateTime cutoffDate,
    required Set<String> protectedShortIds,
    required Set<String> protectedChainNames,
    List<drive.File>? preloadedChildren,
  }) async {
    final name = item.name;
    if (name == null || name.isEmpty) return 0;
    final itemId = item.id;
    if (itemId == null || itemId.isEmpty) return 0;

    final treatAsDateFolder =
        RetentionCutoff.isDateFolderName(name) &&
        (item.mimeType == null || _isFolder(item));
    if (treatAsDateFolder) {
      final folderDate = RetentionCutoff.parseIsoDate(name);
      if (folderDate == null || !folderDate.isBefore(cutoffDate)) return 0;
      final result = await _deleteExpiredFolder(
        folderId: itemId,
        folderName: name,
        folderDate: folderDate,
        cutoffDate: cutoffDate,
        protectedShortIds: protectedShortIds,
        protectedChainNames: protectedChainNames,
        preloadedChildren: preloadedChildren,
      );
      return result.deleted;
    }

    if (_isFolder(item)) return 0;

    return _deleteExpiredFile(
      file: item,
      parentName: null,
      cutoffDate: cutoffDate,
      protectedShortIds: protectedShortIds,
      protectedChainNames: protectedChainNames,
    );
  }

  Future<int> _deleteExpiredFile({
    required drive.File file,
    required String? parentName,
    required DateTime cutoffDate,
    required Set<String> protectedShortIds,
    required Set<String> protectedChainNames,
  }) async {
    final name = file.name;
    final fileId = file.id;
    if (name == null || name.isEmpty || fileId == null || fileId.isEmpty) {
      return 0;
    }
    if (!BackupRetentionArtifacts.looksLikeBackupArtifact(
      name,
      parentName: parentName,
    )) {
      return 0;
    }
    if (ProtectedBackupFile.matchesName(name, protectedShortIds)) {
      LoggerService.debug(
        'Arquivo Google Drive protegido (retenção Sybase): $name',
      );
      return 0;
    }
    if (BackupRetentionArtifacts.isProtectedName(name, protectedChainNames)) {
      LoggerService.debug(
        'Arquivo Google Drive protegido (cadeia de restore): $name',
      );
      return 0;
    }

    final fileDate = parentName != null
        ? RetentionCutoff.parseIsoDate(parentName) ?? _fileDate(file)
        : _fileDate(file);
    if (fileDate == null || !fileDate.isBefore(cutoffDate)) return 0;

    await _deleteById(fileId);
    LoggerService.debug('Arquivo Google Drive removido: $name');
    return 1;
  }

  Future<({int deleted, bool removed})> _deleteExpiredFolder({
    required String folderId,
    required String folderName,
    required DateTime folderDate,
    required DateTime cutoffDate,
    required Set<String> protectedShortIds,
    required Set<String> protectedChainNames,
    List<drive.File>? preloadedChildren,
  }) async {
    final children = preloadedChildren ?? await _listChildren(folderId);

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
      final childId = child.id;
      if (childId == null || childId.isEmpty) {
        keepFolder = true;
        continue;
      }
      if (_isFolder(child)) {
        final nestedDeleted = await _deleteExpiredFolder(
          folderId: childId,
          folderName: child.name ?? childId,
          folderDate: folderDate,
          cutoffDate: cutoffDate,
          protectedShortIds: protectedShortIds,
          protectedChainNames: protectedHere,
        );
        // A positive count may only represent a removed descendant.
        if (!nestedDeleted.removed) keepFolder = true;
        deletedCount += nestedDeleted.deleted;
        continue;
      }
      final removed = await _deleteExpiredFile(
        file: child,
        parentName: folderName,
        cutoffDate: cutoffDate,
        protectedShortIds: protectedShortIds,
        protectedChainNames: protectedHere,
      );
      if (removed == 0) keepFolder = true;
      deletedCount += removed;
    }

    if (keepFolder) {
      LoggerService.debug(
        'Pasta Google Drive mantida (conteúdo protegido): $folderName',
      );
      return (deleted: deletedCount, removed: false);
    }

    // Re-list even after a successful child removal: DELETE is recursive.
    if ((await _listChildren(folderId)).isNotEmpty) {
      return (deleted: deletedCount, removed: false);
    }
    await _deleteById(folderId);
    deletedCount++;
    LoggerService.debug('Pasta deletada: $folderName');
    return (deleted: deletedCount, removed: true);
  }

  void _collectChainArtifact(
    List<BackupRetentionArtifact> artifacts,
    drive.File file, {
    DateTime? folderDate,
  }) {
    final name = file.name;
    if (name == null || name.isEmpty) return;
    if (_isFolder(file)) return;
    final date = folderDate ?? _fileDate(file);
    if (date == null) return;
    artifacts.add(BackupRetentionArtifact(name: name, date: date));
  }

  Future<List<drive.File>> _listChildren(String folderId) {
    return _withApi(
      (api) => listAllGoogleDriveFiles(
        api,
        query: "'$folderId' in parents and trashed = false",
        fields: _childFields,
      ),
    );
  }

  Future<void> _deleteById(String fileId) {
    return _withApi((api) async {
      try {
        await api.files.delete(fileId, supportsAllDrives: true);
      } on drive.DetailedApiRequestError catch (e) {
        if (e.status == 404) return;
        if (e.status != 403) rethrow;
        // drive.file cannot recursively delete a non-empty folder.
        await api.files.update(
          drive.File()..trashed = true,
          fileId,
          supportsAllDrives: true,
        );
      }
    });
  }

  Future<T> _withApi<T>(Future<T> Function(drive.DriveApi api) action) {
    return _authClient.executeWithTokenRefresh(() async {
      final clientResult = await _authClient.getAuthenticatedClient();
      if (clientResult.isError()) {
        throw clientResult.exceptionOrNull()!;
      }
      return action(drive.DriveApi(clientResult.getOrNull()!.client));
    });
  }

  DateTime? _fileDate(drive.File file) {
    return RetentionCutoff.resolveArtifactDate(
      name: file.name,
      modified: file.createdTime ?? file.modifiedTime,
    );
  }

  bool _isFolder(drive.File file) => file.mimeType == _folderMimeType;
}

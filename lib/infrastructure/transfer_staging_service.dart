import 'dart:io';

import 'package:backup_database/core/utils/byte_format.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/domain/services/i_transfer_staging_service.dart';
import 'package:backup_database/infrastructure/socket/server/remote_staging_artifact_ttl.dart';
import 'package:path/path.dart' as p;

class TransferStagingService implements ITransferStagingService {
  TransferStagingService({
    required String transferBasePath,
    DateTime Function()? clock,
  }) : _transferBasePath = p.normalize(p.absolute(transferBasePath)),
       _clock = clock ?? DateTime.now;

  final String _transferBasePath;
  final DateTime Function() _clock;

  @override
  Future<String?> copyToStaging(
    String backupPath,
    String scheduleId, {
    String? remoteFolderKey,
  }) async {
    final key = remoteFolderKey ?? scheduleId;
    if (backupPath.trim().isEmpty) return null;
    Directory? work;
    try {
      final folder = await stagingDirectory(_transferBasePath, key);
      if (folder == null) return null;
      final normalized = p.normalize(p.absolute(backupPath));
      final type = await FileSystemEntity.type(normalized, followLinks: false);
      if (type != FileSystemEntityType.file &&
          type != FileSystemEntityType.directory) {
        return null;
      }
      final source = await File(normalized).resolveSymbolicLinks();
      final base = Directory(_transferBasePath);
      if (!await base.exists()) await base.create(recursive: true);
      final physicalBase = await base.resolveSymbolicLinks();
      final remote = p.join(physicalBase, 'remote');
      if (p.equals(remote, source) ||
          p.isWithin(remote, source) ||
          p.isWithin(source, remote)) {
        LoggerService.warning('Origem e pasta de transferência sobrepostas.');
        return null;
      }

      // Um arquivo parcial não deve aparecer como disponível para download.
      work = await base.createTemp('.staging-');
      final pending = p.join(work.path, 'pending');
      final name = p.basename(normalized);
      final target = p.join(folder.path, name);
      if (type == FileSystemEntityType.file) {
        await _copyFile(File(source), pending);
      } else {
        final tree = await Directory(pending).create();
        await _copyDirectoryTree(Directory(source), tree);
      }
      if (await stagingDirectory(_transferBasePath, key) == null) return null;
      await folder.create(recursive: true);
      final existing = await FileSystemEntity.type(target, followLinks: false);
      if (existing != FileSystemEntityType.notFound && existing != type) {
        return null;
      }
      if (type == FileSystemEntityType.file) {
        await File(pending).rename(target);
      } else {
        Directory? previous;
        if (existing == FileSystemEntityType.directory) {
          previous = await Directory(target)
              .rename(p.join(work.path, 'previous'));
        }
        try {
          await Directory(pending).rename(target);
        } on Object {
          if (previous != null) {
            final recovery = work;
            work = null; // Se a restauração falhar, preserve a cópia anterior.
            await previous.rename(target);
            work = recovery;
          }
          rethrow;
        }
      }
      return p.posix.join('remote', key, name);
    } on FileSystemException catch (e, st) {
      LoggerService.warning('Falha ao preparar transferência', e, st);
      return null;
    } finally {
      if (work != null) {
        try {
          await work.delete(recursive: true);
        } on FileSystemException {
          LoggerService.warning(
            'Falha ao limpar pasta de trabalho da transferência.',
          );
        }
      }
    }
  }

  Future<void> _copyFile(File source, String path) async {
    final before = await source.stat();
    final copy = await source.copy(path);
    final after = await source.stat();
    if (before.size != after.size ||
        before.modified != after.modified ||
        await copy.length() != before.size) {
      throw const FileSystemException(
        'Arquivo alterado durante a transferência.',
      );
    }
    // O prazo de download começa na cópia, mesmo para arquivos antigos.
    await copy.setLastModified(_clock());
  }

  Future<void> _copyDirectoryTree(
    Directory source,
    Directory destination,
  ) async {
    await for (final FileSystemEntity entity in source.list(
      followLinks: false,
    )) {
      final name = p.basename(entity.path);
      final destPath = p.join(destination.path, name);
      if (entity is File) {
        await _copyFile(entity, destPath);
      } else if (entity is Directory) {
        await Directory(destPath).create(recursive: true);
        await _copyDirectoryTree(Directory(entity.path), Directory(destPath));
      } else {
        throw const FileSystemException(
          'Item não suportado na pasta de backup.',
        );
      }
    }
  }

  @override
  Future<void> cleanupStaging(
    String scheduleId, {
    String? remoteFolderKey,
  }) async {
    final key = remoteFolderKey ?? scheduleId;
    final targetDir = await stagingDirectory(_transferBasePath, key);
    if (targetDir == null) return;
    if (!await targetDir.exists()) {
      LoggerService.debug(
        'TransferStagingService: remote staging directory not found for cleanup: $key',
      );
      return;
    }

    try {
      await targetDir.delete(recursive: true);
      LoggerService.info(
        'TransferStagingService: cleaned up staging for remote key: $key',
      );
    } on Object catch (e, st) {
      LoggerService.warning(
        'TransferStagingService: cleanup failed for remote key: $key',
        e,
        st,
      );
    }
  }

  @override
  Future<void> cleanupOldBackups({
    Duration maxAge = const Duration(hours: 24),
  }) async {
    if (maxAge <= Duration.zero) throw ArgumentError.value(maxAge, 'maxAge');
    final remoteDir = Directory(p.join(_transferBasePath, 'remote'));
    if (!await remoteDir.exists()) {
      LoggerService.debug(
        'TransferStagingService: remote directory not found for cleanup',
      );
      return;
    }

    try {
      final ttl = RemoteStagingArtifactTtl(
        retention: maxAge,
        clock: _clock,
      );
      var removedDirs = 0;
      var totalBytes = 0;

      await for (final entity in remoteDir.list(followLinks: false)) {
        if (entity is! Directory) {
          continue;
        }
        final child = await stagingDirectory(
          _transferBasePath,
          p.basename(entity.path),
        );
        if (child == null) continue;
        final newest = await RemoteStagingArtifactTtl.newestFileInTree(child);
        if (newest == null) {
          try {
            if (!await _directoryHasAnyFile(child)) {
              await child.delete();
              LoggerService.debug(
                'TransferStagingService: removed empty remote folder '
                '${p.basename(child.path)}',
              );
            }
          } on Object catch (e, st) {
            LoggerService.debug(
              'TransferStagingService: skip empty dir: $e',
              e,
              st,
            );
          }
          continue;
        }
        if (!await ttl.isFileExpiredByRetention(newest)) {
          continue;
        }
        final bytes = await _directoryByteSize(child);
        if (!await ttl.isDirectoryExpiredByNewestFile(child)) continue;
        await child.delete(recursive: true);
        removedDirs++;
        totalBytes += bytes;
      }

      if (removedDirs > 0) {
        LoggerService.info(
          'TransferStagingService: removed $removedDirs remote staging folder(s) '
          '(${ByteFormat.format(totalBytes)}) past retention $maxAge',
        );
      }
    } on Object catch (e, st) {
      LoggerService.warning(
        'TransferStagingService: cleanupOldBackups failed',
        e,
        st,
      );
    }
  }

  static Future<int> _directoryByteSize(Directory dir) async {
    var n = 0;
    await for (final e in dir.list(recursive: true, followLinks: false)) {
      if (e is File) {
        n += await e.length();
      }
    }
    return n;
  }

  static Future<bool> _directoryHasAnyFile(Directory dir) async {
    await for (final e in dir.list(recursive: true, followLinks: false)) {
      if (e is File) {
        return true;
      }
    }
    return false;
  }
}

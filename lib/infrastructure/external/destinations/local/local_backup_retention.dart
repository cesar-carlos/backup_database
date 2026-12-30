import 'dart:io';

import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/utils/backup_retention_artifacts.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:backup_database/core/utils/sybase_backup_path_suffix.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:path/path.dart' as p;
import 'package:result_dart/result_dart.dart' as rd;

class LocalBackupRetention {
  LocalBackupRetention({DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;

  Future<rd.Result<int>> cleanOldBackups({
    required LocalDestinationConfig config,
  }) async {
    try {
      LoggerService.info('Limpando backups antigos em: ${config.path}');

      if (RetentionCutoff.isUnlimited(config.retentionDays)) {
        LoggerService.info(
          'Retenção local ilimitada em ${config.path}; '
          'nenhum arquivo será removido',
        );
        return const rd.Success(0);
      }

      final directory = Directory(config.path);
      if (!await directory.exists()) {
        return const rd.Success(0);
      }

      final cutoffDate = RetentionCutoff.calendarDay(
        config.retentionDays,
        now: _clock(),
      );
      LoggerService.info(
        'Retenção local: ${config.retentionDays} dia(s), '
        'excluindo anteriores a ${RetentionCutoff.formatIsoDate(cutoffDate)}',
      );
      final protectedIds = config.protectedBackupIdShortPrefixes;

      final files = <File>[];
      final backupDirs = <Directory>[];
      var skippedNonBackup = 0;
      await for (final entity in directory.list(
        recursive: true,
        followLinks: false,
      )) {
        if (entity is File) {
          if (!BackupRetentionArtifacts.looksLikeBackupArtifact(
            p.basename(entity.path),
          )) {
            skippedNonBackup++;
            continue;
          }
          files.add(entity);
          continue;
        }
        if (entity is Directory &&
            BackupRetentionArtifacts.looksLikeBackupDirectory(
              p.basename(entity.path),
            ) &&
            await FileSystemEntity.type(
                  p.join(entity.path, 'backup_manifest'),
                  followLinks: false,
                ) ==
                FileSystemEntityType.file) {
          backupDirs.add(entity);
        }
      }

      files.removeWhere(
        (file) => backupDirs.any((dir) => p.isWithin(dir.path, file.path)),
      );

      final chainArtifacts = <BackupRetentionArtifact>[];
      final fileDates = <String, DateTime?>{};
      for (final file in files) {
        final stat = await file.stat();
        final date = _artifactDate(file, stat);
        fileDates[file.path] = date;
        if (date != null && !_isTempCopy(file.path)) {
          chainArtifacts.add(
            BackupRetentionArtifact(name: p.basename(file.path), date: date),
          );
        }
      }
      final dirDates = <String, DateTime?>{};
      for (final dir in backupDirs) {
        final stat = await dir.stat();
        final date = _directoryArtifactDate(dir, stat);
        dirDates[dir.path] = date;
        if (date != null) {
          chainArtifacts.add(
            BackupRetentionArtifact(name: p.basename(dir.path), date: date),
          );
        }
      }
      final protectedChain = BackupRetentionArtifacts.protectedNames(
        artifacts: chainArtifacts,
        cutoff: cutoffDate,
      );

      final touchedTrees = <String>{};
      String rootOf(String path) =>
          p.split(p.relative(path, from: directory.path)).first;
      var deletedCount = 0;
      for (final file in files) {
        if (protectedIds.isNotEmpty &&
            SybaseBackupPathSuffix.isPathProtected(file.path, protectedIds)) {
          LoggerService.debug(
            'Arquivo protegido (cadeia Sybase): ${file.path}',
          );
          continue;
        }
        if (!_isTempCopy(file.path) &&
            BackupRetentionArtifacts.isProtectedName(
              p.basename(file.path),
              protectedChain,
            )) {
          LoggerService.debug(
            'Arquivo protegido (cadeia de restore): ${file.path}',
          );
          continue;
        }
        final artifactDate = fileDates[file.path];
        if (artifactDate == null || !artifactDate.isBefore(cutoffDate)) {
          continue;
        }
        await file.delete();
        touchedTrees.add(rootOf(file.path));
        deletedCount++;
        LoggerService.debug('Arquivo deletado: ${file.path}');
      }

      backupDirs.sort((a, b) => b.path.length.compareTo(a.path.length));
      for (final dir in backupDirs) {
        if (!await dir.exists()) continue;
        if (protectedIds.isNotEmpty &&
            SybaseBackupPathSuffix.isPathProtected(dir.path, protectedIds)) {
          LoggerService.debug(
            'Diretório protegido (cadeia Sybase): ${dir.path}',
          );
          continue;
        }
        if (BackupRetentionArtifacts.isProtectedName(
          p.basename(dir.path),
          protectedChain,
        )) {
          LoggerService.debug(
            'Diretório protegido (cadeia de restore): ${dir.path}',
          );
          continue;
        }
        final artifactDate = dirDates[dir.path];
        if (artifactDate == null || !artifactDate.isBefore(cutoffDate)) {
          continue;
        }
        await dir.delete(recursive: true);
        touchedTrees.add(rootOf(dir.path));
        deletedCount++;
        LoggerService.debug('Diretório de backup deletado: ${dir.path}');
      }

      // Only prune expired date trees managed by this destination.
      // Empty directories inside a retained physical backup are part of it.
      final emptyDirs = <Directory>[];
      await for (final entity in directory.list(
        recursive: true,
        followLinks: false,
      )) {
        if (entity is! Directory) continue;
        final rootName = rootOf(entity.path);
        if (!touchedTrees.contains(rootName)) continue;
        final date = RetentionCutoff.parseIsoDate(rootName);
        if (date == null || !date.isBefore(cutoffDate)) continue;
        if (backupDirs.any(
          (d) =>
              p.equals(d.path, entity.path) || p.isWithin(d.path, entity.path),
        )) {
          continue;
        }
        emptyDirs.add(entity);
      }
      emptyDirs.sort((a, b) => b.path.length.compareTo(a.path.length));
      for (final dir in emptyDirs) {
        final contents = await dir.list(followLinks: false).toList();
        if (contents.isEmpty) {
          if (protectedIds.isNotEmpty &&
              SybaseBackupPathSuffix.isPathProtected(dir.path, protectedIds)) {
            LoggerService.debug(
              'Diretório protegido (cadeia Sybase): ${dir.path}',
            );
            continue;
          }
          await dir.delete();
          LoggerService.debug('Diretório vazio removido: ${dir.path}');
        }
      }

      LoggerService.info(
        '$deletedCount arquivo(s) antigo(s) removido(s) '
        '($skippedNonBackup arquivo(s) não-backup preservado(s))',
      );
      return rd.Success(deletedCount);
    } on Object catch (e, stackTrace) {
      LoggerService.error('Erro ao limpar backups antigos', e, stackTrace);
      return rd.Failure(
        FileSystemFailure(
          message: 'Erro ao limpar backups antigos: $e',
          originalError: e,
        ),
      );
    }
  }

  static bool _isTempCopy(String path) =>
      p.basename(path).toLowerCase().endsWith('.tmp');

  static DateTime? _artifactDate(File entity, FileStat stat) {
    if (_isTempCopy(entity.path) &&
        RegExp(r'\.[a-fA-F0-9-]{36}\.tmp$').hasMatch(entity.path)) {
      return stat.modified;
    }
    final fromFolder = RetentionCutoff.parseIsoDate(
      p.basename(p.dirname(entity.path)),
    );
    if (fromFolder != null) return fromFolder;
    return RetentionCutoff.resolveArtifactDate(
      name: p.basename(entity.path),
      modified: stat.modified,
    );
  }

  static DateTime? _directoryArtifactDate(Directory entity, FileStat stat) {
    final fromFolder = RetentionCutoff.parseIsoDate(
      p.basename(p.dirname(entity.path)),
    );
    if (fromFolder != null) return fromFolder;
    return RetentionCutoff.resolveArtifactDate(
      name: p.basename(entity.path),
      modified: stat.modified,
    );
  }
}

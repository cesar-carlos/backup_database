import 'dart:io';

import 'package:backup_database/core/errors/failure.dart';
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

  /// Extensões reconhecidas como "arquivos de backup" (ou seus
  /// derivados). Apenas arquivos cuja extensão termine com um destes
  /// sufixos serão considerados pelo `cleanOldBackups`. Antes, o cleanup
  /// apagava QUALQUER arquivo antigo na pasta — se o usuário tinha
  /// outros arquivos lá, eram perdidos.
  static const Set<String> _backupFileExtensions = {
    '.bak', // SQL Server
    '.trn', // SQL Server transaction log
    '.dump', // PostgreSQL pg_dump
    '.backup', // PostgreSQL backup
    '.tar', // PostgreSQL pg_basebackup tar
    '.db', // Sybase SA database file (usado em backups full)
    '.log', // Sybase transaction log
    '.sql', // SQL dump genérico
    '.fbk', // Firebird gbak
    '.nbk', // Firebird nbackup
    '.gbk', // Firebird gbak (legado)
    '.zip',
    '.7z',
    '.gz',
    '.rar',
    '.bz2',
    '.xz',
    '.zst',
  };

  /// Extensões fortemente associadas a dumps de SGBD. Sem data no nome
  /// ainda podem expirar pelo mtime — um `.bak` legado sem timestamp
  /// precisa ser limpo. Extensões ambíguas (`.sql`, `.log`, `.zip`…)
  /// só entram na retenção com data no nome ou dentro de pasta
  /// `yyyy-MM-dd`; senão um `schema.sql` / `error.log` no destino
  /// seria apagado só porque é antigo.
  static const Set<String> _strongBackupExtensions = {
    '.bak',
    '.trn',
    '.dump',
    '.backup',
    '.fbk',
    '.nbk',
    '.gbk',
  };

  /// Identifica se o arquivo parece ser um artefato de backup (por
  /// extensão). Cópias atômicas usam `arquivo.bak.tmp`; o lock do
  /// destino já impede cleanup durante o upload, então leftovers
  /// `.tmp` antigos devem entrar na retenção. `notes.txt.tmp` continua
  /// fora (não termina com extensão de backup).
  static bool _looksLikeBackupArtifact(String filePath) {
    final fileName = p.basename(filePath);
    var lower = fileName.toLowerCase();
    if (lower.endsWith('.tmp')) {
      lower = lower.substring(0, lower.length - 4);
    }
    if (lower.isEmpty) return false;
    if (!_backupFileExtensions.any(lower.endsWith)) return false;

    final parentIsDateFolder = RetentionCutoff.isDateFolderName(
      p.basename(p.dirname(filePath)),
    );
    if (parentIsDateFolder) return true;
    if (_strongBackupExtensions.any(lower.endsWith)) return true;
    return RetentionCutoff.dateFromFileName(fileName) != null;
  }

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
      final protected = config.protectedBackupIdShortPrefixes;

      var deletedCount = 0;
      var skippedNonBackup = 0;
      await for (final entity in directory.list(
        recursive: true,
        followLinks: false,
      )) {
        if (entity is! File) continue;
        // Filtro por extensão: protege arquivos do usuário que estejam
        // na mesma pasta (configurações, anotações, etc.).
        if (!_looksLikeBackupArtifact(entity.path)) {
          skippedNonBackup++;
          continue;
        }
        if (protected.isNotEmpty &&
            SybaseBackupPathSuffix.isPathProtected(entity.path, protected)) {
          LoggerService.debug(
            'Arquivo protegido (cadeia Sybase): ${entity.path}',
          );
          continue;
        }
        final stat = await entity.stat();
        final artifactDate = _artifactDate(entity, stat);
        if (artifactDate == null || !artifactDate.isBefore(cutoffDate)) {
          continue;
        }
        await entity.delete();
        deletedCount++;
        LoggerService.debug('Arquivo deletado: ${entity.path}');
      }

      final emptyDirs = <Directory>[];
      await for (final entity in directory.list(
        recursive: true,
        followLinks: false,
      )) {
        if (entity is Directory) emptyDirs.add(entity);
      }
      emptyDirs.sort((a, b) => b.path.length.compareTo(a.path.length));
      for (final dir in emptyDirs) {
        final contents = await dir.list().toList();
        if (contents.isEmpty) {
          if (protected.isNotEmpty &&
              SybaseBackupPathSuffix.isPathProtected(dir.path, protected)) {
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

  static DateTime? _artifactDate(File entity, FileStat stat) {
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

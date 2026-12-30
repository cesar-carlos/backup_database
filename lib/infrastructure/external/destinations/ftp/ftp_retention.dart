import 'package:backup_database/core/errors/ftp_failure.dart';
import 'package:backup_database/core/utils/backup_retention_artifacts.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:backup_database/core/utils/sybase_backup_path_suffix.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:flutter/foundation.dart';
import 'package:ftpconnect/ftpconnect.dart';
import 'package:result_dart/result_dart.dart' as rd;

class FtpRetention {
  FtpRetention({
    this._clientFactory,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final FTPConnect Function(FtpDestinationConfig)? _clientFactory;
  final DateTime Function() _clock;

  Future<rd.Result<int>> cleanOldBackups({
    required FtpDestinationConfig config,
  }) async {
    FTPConnect? ftp;
    try {
      if (RetentionCutoff.isUnlimited(config.retentionDays)) {
        LoggerService.info(
          'Retenção FTP ilimitada em ${config.host}; '
          'nenhum arquivo será removido',
        );
        return const rd.Success(0);
      }

      LoggerService.info('Limpando backups antigos no FTP: ${config.host}');

      ftp =
          _clientFactory?.call(config) ??
          FTPConnect(
            config.host,
            port: config.port,
            user: config.username,
            pass: config.password,
            timeout: config.effectiveUploadTimeoutSeconds,
            securityType: config.useFtps ? SecurityType.ftps : SecurityType.ftp,
            allowInvalidCertificates: config.allowInvalidCertificates,
            showLog: config.enableVerboseLog || kDebugMode,
          );

      final connected = await ftp.connect();
      if (!connected) {
        return const rd.Failure(
          FtpFailure(message: 'Falha ao conectar ao FTP'),
        );
      }

      if (config.remotePath.isNotEmpty) {
        try {
          if (!await ftp.changeDirectory(config.remotePath)) {
            throw const FtpFailure(
              message: 'Diretório FTP de retenção inacessível.',
            );
          }
        } on Object catch (e) {
          LoggerService.debug(
            'Não foi possível acessar o diretório FTP de retenção: ${config.remotePath} — $e',
          );
          rethrow;
        }
      }

      final cutoffDate = RetentionCutoff.calendarDay(
        config.retentionDays,
        now: _clock(),
      );
      LoggerService.info(
        'Retenção FTP: ${config.retentionDays} dia(s), '
        'excluindo anteriores a ${RetentionCutoff.formatIsoDate(cutoffDate)}',
      );

      var deletedCount = 0;
      Object? cleanupError;
      final items = await ftp.listDirectoryContent();
      final folderChildren = <String, List<FTPEntry>>{};
      final chainArtifacts = <BackupRetentionArtifact>[];
      for (final item in items) {
        if (_isDateFolderEntry(item)) {
          if (!await ftp.changeDirectory(item.name)) {
            throw FtpFailure(
              message: 'Diretório FTP de retenção inacessível: ${item.name}',
            );
          }
          var restored = false;
          try {
            final children = await ftp.listDirectoryContent();
            folderChildren[item.name] = children;
            final folderDate = RetentionCutoff.parseIsoDate(item.name);
            if (folderDate != null) {
              for (final child in children) {
                if (_isDotEntry(child.name) || !_isFileEntry(child)) continue;
                chainArtifacts.add(
                  BackupRetentionArtifact(
                    name: child.name,
                    date: folderDate,
                  ),
                );
              }
            }
          } finally {
            restored = await ftp.changeDirectory('..');
          }
          if (!restored) {
            throw FtpFailure(
              message: 'Falha ao voltar do diretório FTP: ${item.name}',
            );
          }
          continue;
        }
        if (_isDotEntry(item.name) || !_isFileEntry(item)) continue;
        final date = RetentionCutoff.resolveArtifactDate(
          name: item.name,
          modified: item.modifyTime,
        );
        if (date != null) {
          chainArtifacts.add(
            BackupRetentionArtifact(name: item.name, date: date),
          );
        }
      }
      final protectedChain = BackupRetentionArtifacts.protectedNames(
        artifacts: chainArtifacts,
        cutoff: cutoffDate,
      );

      final processed = <String>{};
      for (final item in items) {
        // Both the backup and its checksum are entries in this listing.
        if (!processed.add(item.name)) continue;
        try {
          deletedCount += await _cleanListedItem(
            ftp: ftp,
            item: item,
            cutoffDate: cutoffDate,
            protectedShortIds: config.protectedBackupIdShortPrefixes,
            protectedChainNames: protectedChain,
            preloadedChildren: folderChildren[item.name],
          );
        } on Object catch (e) {
          cleanupError = e;
          LoggerService.warning(
            'Não foi possível processar a retenção de ${item.name}',
            e,
          );
          // A failed CWD (including the return in finally) makes every
          // subsequent relative path unsafe on this connection.
          if (_isDateFolderEntry(item)) break;
        }
      }

      LoggerService.info('$deletedCount arquivos antigos removidos do FTP');
      if (cleanupError != null) {
        return rd.Failure(
          FtpFailure(
            message:
                'Retenção FTP incompleta: $deletedCount arquivo(s) '
                'removido(s); houve falhas ao verificar ou excluir outros.',
            originalError: cleanupError,
          ),
        );
      }
      return rd.Success(deletedCount);
    } on Object catch (e, stackTrace) {
      LoggerService.error('Erro ao limpar backups FTP', e, stackTrace);
      return rd.Failure(
        FtpFailure(message: 'Erro ao limpar backups FTP: $e', originalError: e),
      );
    } finally {
      ftp?.abort();
    }
  }

  Future<int> _cleanListedItem({
    required FTPConnect ftp,
    required FTPEntry item,
    required DateTime cutoffDate,
    required Set<String> protectedShortIds,
    required Set<String> protectedChainNames,
    List<FTPEntry>? preloadedChildren,
  }) async {
    final name = item.name;
    if (_isDotEntry(name)) return 0;

    if (_isDateFolderEntry(item)) {
      return _cleanExpiredDateFolder(
        ftp: ftp,
        folderName: name,
        cutoffDate: cutoffDate,
        protectedShortIds: protectedShortIds,
        protectedChainNames: protectedChainNames,
        preloadedChildren: preloadedChildren,
      );
    }

    if (!_isFileEntry(item)) return 0;
    return _cleanExpiredFile(
      ftp: ftp,
      item: item,
      cutoffDate: cutoffDate,
      protectedShortIds: protectedShortIds,
      protectedChainNames: protectedChainNames,
    );
  }

  Future<int> _cleanExpiredFile({
    required FTPConnect ftp,
    required FTPEntry item,
    required DateTime cutoffDate,
    required Set<String> protectedShortIds,
    required Set<String> protectedChainNames,
  }) async {
    final fileName = item.name;
    const sidecarSuffix = '.sha256';
    final isSidecar = fileName.toLowerCase().endsWith(sidecarSuffix);
    final artifactName = isSidecar
        ? fileName.substring(0, fileName.length - sidecarSuffix.length)
        : fileName;
    if (fileName.toLowerCase().endsWith('.part')) {
      if (!_expiredPart(item, cutoffDate)) return 0;
    } else if (!BackupRetentionArtifacts.looksLikeBackupArtifact(
      artifactName,
    )) {
      return 0;
    }

    if (SybaseBackupPathSuffix.isPathProtected(
      artifactName,
      protectedShortIds,
    )) {
      LoggerService.debug(
        'Arquivo FTP protegido (retenção Sybase): $fileName',
      );
      return 0;
    }
    if (BackupRetentionArtifacts.isProtectedName(
      artifactName,
      protectedChainNames,
    )) {
      LoggerService.debug(
        'Arquivo FTP protegido (cadeia de restore): $fileName',
      );
      return 0;
    }

    final fileDate = RetentionCutoff.resolveArtifactDate(
      name: artifactName,
      modified: item.modifyTime,
    );
    if (fileDate == null || !fileDate.isBefore(cutoffDate)) return 0;

    if (!await ftp.deleteFile(fileName)) {
      throw const FtpFailure(
        message: 'FTP recusou a exclusão na retenção.',
      );
    }
    LoggerService.debug('Arquivo FTP removido: $fileName');
    return 1;
  }

  Future<int> _cleanExpiredDateFolder({
    required FTPConnect ftp,
    required String folderName,
    required DateTime cutoffDate,
    required Set<String> protectedShortIds,
    required Set<String> protectedChainNames,
    List<FTPEntry>? preloadedChildren,
  }) async {
    final folderDate = RetentionCutoff.parseIsoDate(folderName);
    if (folderDate == null || !folderDate.isBefore(cutoffDate)) return 0;

    final preview = preloadedChildren;
    if (preview != null &&
        _childrenHaveProtectedFile(
          preview,
          protectedShortIds,
          protectedChainNames,
        )) {
      LoggerService.debug(
        'Pasta FTP protegida (retenção de cadeia): $folderName',
      );
      return 0;
    }

    if (!await ftp.changeDirectory(folderName)) {
      throw FtpFailure(
        message: 'Diretório FTP de retenção inacessível: $folderName',
      );
    }

    var deletedCount = 0;
    var hasProtected = false;
    var restored = false;
    try {
      final children = preview ?? await ftp.listDirectoryContent();
      for (final child in children) {
        final childName = child.name;
        if (_isDotEntry(childName)) continue;
        if (SybaseBackupPathSuffix.isPathProtected(
          childName,
          protectedShortIds,
        )) {
          hasProtected = true;
          continue;
        }
        if (BackupRetentionArtifacts.isProtectedName(
          childName,
          protectedChainNames,
        )) {
          hasProtected = true;
          continue;
        }
        const suffix = '.sha256';
        final name = childName.toLowerCase().endsWith(suffix)
            ? childName.substring(0, childName.length - suffix.length)
            : childName;
        final partial = name.toLowerCase().endsWith('.part');
        if (child.type != FTPEntryType.file ||
            (partial
                ? !_expiredPart(child, cutoffDate)
                : !BackupRetentionArtifacts.looksLikeBackupArtifact(name))) {
          hasProtected = true;
          continue;
        }
        if (!await ftp.deleteFile(childName)) {
          throw const FtpFailure(
            message: 'FTP recusou a exclusão na retenção.',
          );
        }
        deletedCount++;
      }
    } finally {
      restored = await ftp.changeDirectory('..');
    }
    if (!restored) {
      throw FtpFailure(
        message: 'Falha ao voltar do diretório FTP: $folderName',
      );
    }

    if (hasProtected) {
      LoggerService.debug(
        'Pasta FTP protegida (retenção Sybase): $folderName',
      );
      return deletedCount;
    }

    if (await ftp.deleteEmptyDirectory(folderName)) {
      deletedCount++;
      LoggerService.debug('Pasta FTP removida: $folderName');
    }
    return deletedCount;
  }

  static bool _childrenHaveProtectedFile(
    List<FTPEntry> children,
    Set<String> protectedShortIds,
    Set<String> protectedChainNames,
  ) {
    for (final child in children) {
      if (_isDotEntry(child.name) || !_isFileEntry(child)) continue;
      if (SybaseBackupPathSuffix.isPathProtected(
        child.name,
        protectedShortIds,
      )) {
        return true;
      }
      if (BackupRetentionArtifacts.isProtectedName(
        child.name,
        protectedChainNames,
      )) {
        return true;
      }
    }
    return false;
  }

  static bool _expiredPart(FTPEntry entry, DateTime cutoff) {
    final modified = entry.modifyTime;
    if (modified == null || !modified.isBefore(cutoff)) return false;
    final match = RegExp(
      r'^(.+)\.[\w-]+\.part$',
      caseSensitive: false,
    ).firstMatch(entry.name);
    if (match == null) return false;
    final original = match.group(1)!;
    return BackupRetentionArtifacts.looksLikeBackupArtifact(original) ||
        RetentionCutoff.dateFromFileName(original) != null;
  }

  static bool _isDotEntry(String name) => name == '.' || name == '..';

  static bool _isDateFolderEntry(FTPEntry item) {
    if (!RetentionCutoff.isDateFolderName(item.name)) return false;
    return item.type == FTPEntryType.dir || item.type == FTPEntryType.unknown;
  }

  static bool _isFileEntry(FTPEntry item) {
    return item.type == FTPEntryType.file || item.type == FTPEntryType.unknown;
  }
}

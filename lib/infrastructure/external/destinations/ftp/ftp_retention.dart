import 'package:backup_database/core/errors/ftp_failure.dart';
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

      for (final item in items) {
        try {
          deletedCount += await _cleanListedItem(
            ftp: ftp,
            item: item,
            cutoffDate: cutoffDate,
            protectedShortIds: config.protectedBackupIdShortPrefixes,
          );
        } on Object catch (e) {
          cleanupError = e;
          LoggerService.warning(
            'Não foi possível processar a retenção de ${item.name}',
            e,
          );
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
  }) async {
    final name = item.name;
    if (_isDotEntry(name)) return 0;

    if (_isDateFolderEntry(item)) {
      return _cleanExpiredDateFolder(
        ftp: ftp,
        folderName: name,
        cutoffDate: cutoffDate,
        protectedShortIds: protectedShortIds,
      );
    }

    if (!_isFileEntry(item)) return 0;
    return _cleanExpiredFile(
      ftp: ftp,
      item: item,
      cutoffDate: cutoffDate,
      protectedShortIds: protectedShortIds,
    );
  }

  Future<int> _cleanExpiredFile({
    required FTPConnect ftp,
    required FTPEntry item,
    required DateTime cutoffDate,
    required Set<String> protectedShortIds,
  }) async {
    final fileName = item.name;
    if (fileName.toLowerCase().endsWith('.part')) {
      final modified = item.modifyTime;
      if (modified == null || !modified.isBefore(cutoffDate)) return 0;
    }

    if (SybaseBackupPathSuffix.isPathProtected(fileName, protectedShortIds)) {
      LoggerService.debug(
        'Arquivo FTP protegido (retenção Sybase): $fileName',
      );
      return 0;
    }

    final fileDate = RetentionCutoff.resolveArtifactDate(
      name: fileName,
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
  }) async {
    final folderDate = RetentionCutoff.parseIsoDate(folderName);
    if (folderDate == null || !folderDate.isBefore(cutoffDate)) return 0;

    if (!await ftp.changeDirectory(folderName)) {
      throw FtpFailure(
        message: 'Diretório FTP de retenção inacessível: $folderName',
      );
    }

    var deletedCount = 0;
    var hasProtected = false;
    var restored = false;
    try {
      final children = await ftp.listDirectoryContent();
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
        if (!_isFileEntry(child)) continue;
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

  static bool _isDotEntry(String name) => name == '.' || name == '..';

  static bool _isDateFolderEntry(FTPEntry item) {
    if (!RetentionCutoff.isDateFolderName(item.name)) return false;
    return item.type == FTPEntryType.dir || item.type == FTPEntryType.unknown;
  }

  static bool _isFileEntry(FTPEntry item) {
    return item.type == FTPEntryType.file || item.type == FTPEntryType.unknown;
  }
}

import 'dart:convert';
import 'dart:io';

import 'package:backup_database/application/providers/transfer/remote_file_destination_uploader.dart';
import 'package:backup_database/application/providers/transfer/transfer_retry.dart';
import 'package:backup_database/core/constants/socket_config.dart';
import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/services/temp_directory_service.dart';
import 'package:backup_database/core/utils/file_hash_utils.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/domain/repositories/i_file_transfer_history.dart';
import 'package:backup_database/domain/services/remote_operations.dart';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:result_dart/result_dart.dart' as rd;
import 'package:uuid/uuid.dart';

class RemoteFileTransferUiHooks {
  const RemoteFileTransferUiHooks({
    required this.beginTransfer,
    required this.onChunkProgress,
    required this.endTransfer,
    required this.notify,
  });

  final void Function() beginTransfer;
  final void Function(int currentChunk, int totalChunks) onChunkProgress;
  final void Function({String? error}) endTransfer;
  final void Function() notify;
}

class RemoteFileDownloadCoordinator {
  RemoteFileDownloadCoordinator({
    required this._connectionManager,
    required this._tempDirectoryService,
    required this._uploader,
    required this._ui,
    this._history,
  });

  final IFileTransferHistory? _history;
  final IRemoteFiles _connectionManager;
  final TempDirectoryService _tempDirectoryService;
  final RemoteFileDestinationUploader _uploader;
  final RemoteFileTransferUiHooks _ui;
  Directory? _downloadRoot;
  final _pending = <String, PendingDelivery>{};
  List<PendingDelivery> get pending => List.unmodifiable(_pending.values);

  static String _workKey(
    String? serverKey,
    String scheduleId,
    String runId,
    String relativePath,
  ) => sha256
      .convert(
        utf8.encode(jsonEncode([serverKey, scheduleId, runId, relativePath])),
      )
      .toString();

  static String? _fileName(String relativePath) {
    final name = p.basename(relativePath);
    if (name.isEmpty || name == '.' || name == '..' || name.contains(':')) {
      return null;
    }
    return p.extension(name).isEmpty ? '$name.zip' : name;
  }

  static Future<bool> _validPath(Directory root, PendingDelivery item) async {
    final name = _fileName(item.relativePath);
    if (name == null) return false;
    final folder = p.join(
      root.path,
      _workKey(item.serverKey, item.scheduleId, item.runId, item.relativePath),
    );
    if (!p.equals(item.path, p.join(folder, name))) return false;
    final directoryType = await FileSystemEntity.type(
      folder,
      followLinks: false,
    );
    if (directoryType == FileSystemEntityType.notFound) return true;
    if (directoryType != FileSystemEntityType.directory) return false;
    final type = await FileSystemEntity.type(item.path, followLinks: false);
    return type == FileSystemEntityType.file ||
        type == FileSystemEntityType.notFound;
  }

  Future<bool> discard(PendingDelivery item) async {
    if (_pending[item.runId] != item) return false;
    // Removing a queue entry must never remove either copy of a backup.
    await _history?.removePending(item);
    _pending.remove(item.runId);
    _ui.notify();
    return true;
  }

  Future<void> restorePending(
    String? Function(String) stagingDirectoryKey,
  ) async {
    final items = await _history?.pendingDeliveries();
    if (items == null || items.isEmpty) return;
    final root = _downloadRoot = await _tempDirectoryService
        .getDownloadsDirectory();
    for (final item in items) {
      final staging = stagingDirectoryKey(item.relativePath);
      if ((item.stagingKey != staging &&
              (staging != null || item.stagingKey != item.runId)) ||
          !await _validPath(root, item)) {
        continue;
      }
      _pending[item.runId] = item;
    }
  }

  String? get _serverKey {
    final connection = _connectionManager;
    if (connection is! IRemoteSession) return null;
    final session = connection as IRemoteSession;
    if (session.activeHost == null) return null;
    return sha256
        .convert(
          utf8.encode(jsonEncode([session.activeHost, session.activePort])),
        )
        .toString();
  }

  Future<bool> retry(
    PendingDelivery item,
    List<String> ids,
    TransferProgressCallback? progress,
  ) async {
    if (_pending[item.runId] != item) return false;
    if (_connectionManager.isConnected && _serverKey != item.serverKey) {
      _ui.endTransfer(
        error: 'Conecte-se ao servidor de origem para retomar esta entrega.',
      );
      _ui.notify();
      return false;
    }
    final source = File(item.path);
    final root = _downloadRoot ??= await _tempDirectoryService
        .getDownloadsDirectory();
    if (await _validPath(root, item) &&
        !await source.exists() &&
        _connectionManager.isConnected &&
        _serverKey == item.serverKey) {
      if (!await _recover(item, root, progress)) return false;
    }
    if (!await _validPath(root, item) ||
        !await source.exists() ||
        await FileHashUtils.computeSha256(source) != item.checksum) {
      _ui.endTransfer(
        error: 'O arquivo pendente mudou ou não foi encontrado. A entrega foi interrompida.',
      );
      _ui.notify();
      return false;
    }
    return _deliver(item, ids, progress);
  }

  Future<bool> _recover(
    PendingDelivery item,
    Directory root,
    TransferProgressCallback? progress,
  ) async {
    final source = File(item.path);
    await source.parent.create();
    if (!await _validPath(root, item)) return false;
    final recovery = File('${item.path}.${const Uuid().v4()}.tmp');
    _ui.beginTransfer();
    var restored = false;
    try {
      final result = await downloadFile(
        filePath: item.relativePath,
        outputPath: recovery.path,
        runId: item.runId,
        scheduleId: item.scheduleId,
        onTransferProgress: progress,
      );
      if (result.isError() ||
          !await recovery.exists() ||
          await FileHashUtils.computeSha256(recovery) != item.checksum ||
          !_connectionManager.isConnected ||
          _serverKey != item.serverKey ||
          !await _validPath(root, item) ||
          await source.exists()) {
        return false;
      }
      await recovery.rename(item.path);
      restored = true;
      return true;
    } finally {
      if (!restored) await _safeDeleteTempFile(recovery.path);
      _ui.endTransfer(
        error: restored ? null : 'Não foi possível recuperar o mesmo backup do servidor de origem. A entrega continua pendente.',
      );
      _ui.notify();
    }
  }

  Future<rd.Result<void>> downloadFile({
    required String filePath,
    required String outputPath,
    String? scheduleId,
    String? runId,
    String? operationName,
    TransferProgressCallback? onTransferProgress,
  }) {
    return TransferRetry.execute(
      () => _connectionManager.requestFile(
        filePath: filePath,
        outputPath: outputPath,
        scheduleId: scheduleId,
        runId: runId,
        onProgress: (currentChunk, totalChunks) {
          _ui.onChunkProgress(currentChunk, totalChunks);
          if (onTransferProgress != null && totalChunks > 0) {
            final progress = currentChunk / totalChunks;
            onTransferProgress(
              'Baixando arquivo do servidor',
              'Transferindo: ${(progress * 100).toStringAsFixed(1)}%',
              progress,
            );
          }
        },
      ),
      operationName: operationName ?? 'Download file $filePath',
    );
  }

  Future<bool> transferCompletedBackupToClient({
    required String scheduleId,
    required String relativePath,
    required List<String> linkedIds,
    required String? Function(String relativePath) stagingDirectoryKey,
    String? runId,
    TransferProgressCallback? onTransferProgress,
  }) async {
    LoggerService.info(
      'Iniciando transferência de backup: scheduleId=$scheduleId, '
      'relativePath=$relativePath',
    );

    if (!_connectionManager.isConnected) {
      LoggerService.error('Cliente não está conectado ao servidor');
      return false;
    }

    LoggerService.debug(
      'Destinos vinculados: ${linkedIds.length} '
      '${linkedIds.isEmpty ? '' : '(${linkedIds.join(', ')})'}',
    );

    final serverKey = _serverKey;
    final deliveryId = runId != null && runId.isNotEmpty
        ? runId
        : const Uuid().v4();
    final pendingItem = _pending[deliveryId];
    if (pendingItem != null) {
      if (pendingItem.scheduleId != scheduleId ||
          pendingItem.relativePath != relativePath ||
          pendingItem.serverKey != serverKey) {
        return false;
      }
      return retry(pendingItem, linkedIds, onTransferProgress);
    }
    final downloadsDir = _downloadRoot = await _tempDirectoryService
        .getDownloadsDirectory();
    final identity = _workKey(serverKey, scheduleId, deliveryId, relativePath);
    final work = await Directory(p.join(downloadsDir.path, identity)).create();
    final destDir = work.path;
    final outputFileName = _fileName(relativePath);
    if (outputFileName == null ||
        await FileSystemEntity.type(destDir, followLinks: false) !=
            FileSystemEntityType.directory) {
      _ui.endTransfer(error: 'Nome inválido para o arquivo de backup.');
      _ui.notify();
      return false;
    }
    final outputFilePath = p.join(destDir, outputFileName);
    if (await FileSystemEntity.isLink(outputFilePath)) return false;
    LoggerService.debug('Caminho de download: $outputFilePath');

    _ui.beginTransfer();

    onTransferProgress?.call(
      'Baixando arquivo do servidor',
      'Iniciando transferência...',
      0,
    );

    final result = await downloadFile(
      filePath: relativePath,
      outputPath: outputFilePath,
      scheduleId: scheduleId,
      runId: runId,
      operationName: 'Download backup $scheduleId',
      onTransferProgress: onTransferProgress,
    );

    final success = result.fold(
      (_) {
        _ui.endTransfer();
        LoggerService.info('Download de backup concluído: $outputFilePath');
        return true;
      },
      (failure) {
        _ui.endTransfer(
          error:
              'Falha ao baixar backup após ${SocketConfig.maxRetries} '
              'tentativas: ${failureUserMessage(failure)}',
        );
        LoggerService.error('Falha no download de backup', failure);
        return false;
      },
    );

    if (success) {
      final downloadedFile = File(outputFilePath);
      if (!await downloadedFile.exists()) {
        final error =
            'Arquivo baixado não encontrado após transferência: '
            '$outputFilePath';
        _ui.endTransfer(error: error);
        LoggerService.error(error);
        _ui.notify();
        return false;
      }
      final downloadedSize = await downloadedFile.length();
      if (downloadedSize == 0) {
        const error =
            'Arquivo baixado está vazio (0 bytes). Não é possível enviar '
            'para destinos. Verifique o backup no servidor.';
        _ui.endTransfer(error: error);
        LoggerService.error(error);
        _ui.notify();
        return false;
      }
      LoggerService.info(
        'Arquivo baixado verificado: $outputFilePath ($downloadedSize bytes)',
      );

      final item = (
        scheduleId: scheduleId,
        path: outputFilePath,
        relativePath: relativePath,
        runId: deliveryId,
        serverKey: serverKey,
        checksum: await FileHashUtils.computeSha256(downloadedFile),
        stagingKey: stagingDirectoryKey(relativePath) ?? runId,
      );
      return _deliver(item, linkedIds, onTransferProgress);
    }
    _ui.notify();
    return false;
  }

  Future<bool> _deliver(
    PendingDelivery item,
    List<String> linkedIds,
    TransferProgressCallback? onTransferProgress,
  ) async {
    final outputFilePath = item.path;
    final stagingKey = item.stagingKey;
    _pending[item.runId] = item;
    await _history?.savePending(item);
    if (linkedIds.isEmpty) {
      _ui.endTransfer(
        error:
            'Nenhum destino válido vinculado. Configure os destinos do agendamento. Cópia mantida em $outputFilePath',
      );
      _ui.notify();
      return false;
    }
    final uploadHadErrors = await _uploader.uploadToLinked(
      outputFilePath: outputFilePath,
      linkedIds: linkedIds,
      runId: item.runId,
      checksum: item.checksum,
      onTransferProgress: onTransferProgress,
    );
    if (uploadHadErrors) {
      _ui.notify();
      return false;
    }
    await _history?.removePending(item);
    _pending.remove(item.runId);
    if (_connectionManager.isConnected &&
        _serverKey == item.serverKey &&
        stagingKey != null &&
        stagingKey.isNotEmpty) {
      try {
        final remoteCleanup = await _connectionManager.cleanupRemoteStaging(
          runId: stagingKey,
        );
        remoteCleanup.fold(
          (_) {
            LoggerService.debug('Limpeza do staging no servidor: $stagingKey');
          },
          (failure) {
            LoggerService.warning(
              'Falha ao solicitar limpeza do staging remoto (não crítico): '
              '${failureUserMessage(failure)}',
            );
          },
        );
      } on Object catch (e) {
        LoggerService.warning('Limpeza remota pendente (${e.runtimeType}).');
      }
    }

    await _safeDeleteTempFile(outputFilePath);
    try {
      await File(outputFilePath).parent.delete();
    } on FileSystemException {
      // A partial download or resume metadata can still be present.
    }
    _ui.notify();
    return true;
  }

  Future<void> _safeDeleteTempFile(String path) async {
    try {
      final tempFile = File(path);
      if (await tempFile.exists()) {
        await tempFile.delete();
        LoggerService.debug('Arquivo temporário removido: $path');
      }
    } on Object catch (e) {
      LoggerService.warning('Não foi possível remover arquivo temporário: $e');
    }
  }
}

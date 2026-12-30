import 'dart:convert';

import 'package:backup_database/application/providers/transfer/remote_file_destination_uploader.dart';
import 'package:backup_database/application/providers/transfer/remote_file_download_coordinator.dart';
import 'package:backup_database/core/constants/socket_config.dart';
import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/services/temp_directory_service.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/domain/entities/remote_file_entry.dart';
import 'package:backup_database/domain/repositories/i_backup_destination_repository.dart';
import 'package:backup_database/domain/repositories/i_file_transfer_history.dart';
import 'package:backup_database/domain/repositories/i_machine_settings_repository.dart';
import 'package:backup_database/domain/services/i_send_file_to_destination_service.dart';
import 'package:backup_database/domain/services/remote_operations.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

export 'package:backup_database/application/providers/transfer/remote_file_destination_uploader.dart'
    show TransferProgressCallback;
export 'package:backup_database/domain/repositories/i_file_transfer_history.dart'
    show FileTransferHistoryEntry;

class RemoteFileTransferProvider extends ChangeNotifier {
  RemoteFileTransferProvider(
    this._connectionManager,
    this._destinationRepository,
    this._sendFileToDestinationService,
    this._tempDirectoryService,
    this._machineSettings, {
    this._history,
  }) {
    _uploader = RemoteFileDestinationUploader(
      destinationRepository: _destinationRepository,
      sendFileToDestinationService: _sendFileToDestinationService,
      notifyListeners: notifyListeners,
      history: _history,
      setUploading: (isUploading) => _isUploadingToRemotes = isUploading,
      setUploadError: (error) => _uploadError = error,
    );
    _download = RemoteFileDownloadCoordinator(
      history: _history,
      connectionManager: _connectionManager,
      tempDirectoryService: _tempDirectoryService,
      uploader: _uploader,
      ui: RemoteFileTransferUiHooks(
        beginTransfer: () {
          _isTransferring = true;
          _uploadError = null;
          _error = null;
          _transferCurrentChunk = null;
          _transferTotalChunks = null;
          notifyListeners();
        },
        onChunkProgress: (currentChunk, totalChunks) {
          _transferCurrentChunk = currentChunk;
          _transferTotalChunks = totalChunks;
          notifyListeners();
        },
        endTransfer: ({String? error}) {
          _isTransferring = false;
          _transferCurrentChunk = null;
          _transferTotalChunks = null;
          _error = error;
        },
        notify: notifyListeners,
      ),
    );
    pendingReady = _restorePending();
  }

  late final Future<void> pendingReady;
  Future<void> _restorePending() async {
    try {
      await _download.restorePending(_remoteStagingDirectoryKey);
      if (_download.pending.isNotEmpty && hasListeners) notifyListeners();
    } on Object catch (e) {
      LoggerService.warning(
        'Falha ao recuperar entregas pendentes (${e.runtimeType}).',
      );
      _error = 'Não foi possível carregar as entregas pendentes.';
    }
  }

  final IRemoteFiles _connectionManager;
  final IBackupDestinationRepository _destinationRepository;
  final ISendFileToDestinationService _sendFileToDestinationService;
  final TempDirectoryService _tempDirectoryService;
  final IMachineSettingsRepository _machineSettings;
  final IFileTransferHistory? _history;
  late final RemoteFileDestinationUploader _uploader;
  late final RemoteFileDownloadCoordinator _download;

  List<RemoteFileEntry> _files = [];
  RemoteFileEntry? _selectedFile;
  String _outputPath = '';
  bool _isLoading = false;
  bool _isTransferring = false;
  int? _transferCurrentChunk;
  int? _transferTotalChunks;
  List<FileTransferHistoryEntry> _transferHistory = [];
  String? _error;
  Set<String> _selectedDestinationIds = {};
  bool _isUploadingToRemotes = false;
  String? _uploadError;

  List<RemoteFileEntry> get files => _files;
  List<FileTransferHistoryEntry> get transferHistory => _transferHistory;
  RemoteFileEntry? get selectedFile => _selectedFile;
  String get outputPath => _outputPath;
  bool get isLoading => _isLoading;
  bool get isTransferring => _isTransferring;
  int? get transferCurrentChunk => _transferCurrentChunk;
  int? get transferTotalChunks => _transferTotalChunks;
  double? get transferProgress =>
      _transferTotalChunks != null &&
          _transferTotalChunks! > 0 &&
          _transferCurrentChunk != null
      ? (_transferCurrentChunk! / _transferTotalChunks!).clamp(0.0, 1.0)
      : null;
  String? get error => _error;
  Set<String> get selectedDestinationIds =>
      Set<String>.unmodifiable(_selectedDestinationIds);
  bool get isUploadingToRemotes => _isUploadingToRemotes;
  String? get uploadError => _uploadError;
  bool get isConnected => _connectionManager.isConnected;

  String? _remoteStagingDirectoryKey(String relativePath) {
    final norm = p.normalize(relativePath).replaceAll(r'\', '/');
    final segs = norm.split('/').where((s) => s.isNotEmpty).toList();
    if (segs.length >= 2 && segs[0] == 'remote') {
      return segs[1];
    }
    return null;
  }

  void setSelectedFile(RemoteFileEntry? entry) {
    _selectedFile = entry;
    notifyListeners();
  }

  void setOutputPath(String path) {
    _outputPath = path;
    notifyListeners();
  }

  void setSelectedDestinationIds(Set<String> ids) {
    _selectedDestinationIds = Set<String>.from(ids);
    notifyListeners();
  }

  void toggleSelectedDestination(String id) {
    if (_selectedDestinationIds.contains(id)) {
      _selectedDestinationIds = {..._selectedDestinationIds}..remove(id);
    } else {
      _selectedDestinationIds = {..._selectedDestinationIds, id};
    }
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearUploadError() {
    _uploadError = null;
    notifyListeners();
  }

  Future<String?> getDefaultOutputPath() async =>
      _machineSettings.getReceivedBackupsDefaultPath();

  Future<void> setDefaultOutputPath(String path) async {
    final trimmed = path.trim();
    if (trimmed.isEmpty) return;
    await _machineSettings.setReceivedBackupsDefaultPath(trimmed);
  }

  Future<List<String>> getLinkedDestinationIds(String scheduleId) async {
    if (scheduleId.isEmpty) return [];
    final json = await _machineSettings.getScheduleTransferDestinationsJson();
    if (json == null || json.isEmpty) return [];
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      final list = map[scheduleId];
      if (list == null) return [];
      if (list is! List ||
          list.any((id) => id is! String || id.trim().isEmpty)) {
        return [];
      }
      return list.cast<String>().toSet().toList();
    } on Object catch (_) {
      return [];
    }
  }

  Future<void> setLinkedDestinationIds(
    String scheduleId,
    List<String> destinationIds,
  ) async {
    if (scheduleId.isEmpty) return;
    final json = await _machineSettings.getScheduleTransferDestinationsJson();
    var map = <String, dynamic>{};
    if (json != null && json.isNotEmpty) {
      try {
        map = Map<String, dynamic>.from(
          jsonDecode(json) as Map<String, dynamic>,
        );
      } on Object catch (_) {
        map = {};
      }
    }
    map[scheduleId] = destinationIds;
    await _machineSettings.setScheduleTransferDestinationsJson(
      jsonEncode(map),
    );
    notifyListeners();
  }

  Future<void> loadAvailableFiles() async {
    if (!_connectionManager.isConnected) {
      _error = 'Não conectado ao servidor';
      notifyListeners();
      return;
    }

    if (_outputPath.isEmpty) {
      final defaultPath = await getDefaultOutputPath();
      if (defaultPath != null && defaultPath.isNotEmpty) {
        _outputPath = defaultPath;
        notifyListeners();
      }
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _connectionManager.listAvailableFiles();

    result.fold(
      (list) {
        _files = list;
        _isLoading = false;
      },
      (failure) {
        _error = failureUserMessage(failure);
        _isLoading = false;
      },
    );

    notifyListeners();
  }

  Future<void> loadTransferHistory() async {
    if (_history == null) return;
    _transferHistory = await _history.recent(limit: 50);
    notifyListeners();
  }

  Future<bool> requestFile() async {
    if (delivering) return false;
    final selected = _selectedFile;
    if (selected == null || _outputPath.trim().isEmpty) {
      _error = 'Selecione um arquivo e o destino';
      notifyListeners();
      return false;
    }
    if (!_connectionManager.isConnected) {
      _error = 'Não conectado ao servidor';
      notifyListeners();
      return false;
    }

    _isTransferring = true;
    _error = null;
    _transferCurrentChunk = null;
    _transferTotalChunks = null;
    notifyListeners();

    final startedAt = DateTime.now();
    final destDir = _outputPath.trim();
    final outputFilePath = p.join(destDir, p.basename(selected.path));

    final result = await _download.downloadFile(
      filePath: selected.path,
      outputPath: outputFilePath,
      operationName: 'Download file ${selected.path}',
    );

    final totalChunks = _transferTotalChunks ?? 0;
    _isTransferring = false;
    _transferCurrentChunk = null;
    _transferTotalChunks = null;

    final success = result.fold(
      (_) {
        _error = null;
        return true;
      },
      (failure) {
        _error =
            'Falha ao baixar arquivo após ${SocketConfig.maxRetries} '
            'tentativas: ${failureUserMessage(failure)}';
        return false;
      },
    );

    if (_history != null) {
      try {
        final stagingKey = _remoteStagingDirectoryKey(selected.path);
        await _history.record(
          FileTransferHistoryEntry(
            id: const Uuid().v4(),
            fileName: p.basename(selected.path),
            fileSize: selected.size,
            status: success ? 'completed' : 'failed',
            errorMessage: success ? null : _error,
            completedAt: DateTime.now(),
            sourcePath: selected.path,
            destinationPath: outputFilePath,
          ),
          startedAt: startedAt,
          totalChunks: totalChunks,
          runId: stagingKey,
        );
      } on Object catch (e, st) {
        LoggerService.debug(
          'RemoteFileTransferProvider: insertTransfer history failed: $e',
          e,
          st,
        );
      }
    }

    if (success && _selectedDestinationIds.isNotEmpty) {
      await _uploader.uploadToSelected(
        localFilePath: outputFilePath,
        destinationIds: _selectedDestinationIds,
      );
      if (_uploadError != null) {
        await _refreshHistory();
        return false;
      }
    }

    await _refreshHistory();
    notifyListeners();
    return success;
  }

  Future<void> _refreshHistory() async {
    try {
      await loadTransferHistory();
    } on Object catch (e) {
      LoggerService.warning(
        'Falha ao atualizar o histórico de transferência (${e.runtimeType}).',
      );
    }
  }

  bool _delivering = false;
  bool get delivering =>
      _delivering || _isTransferring || _isUploadingToRemotes;
  List<PendingDelivery> get pendingDeliveries => _download.pending;
  String? _retryProgress;
  String? get retryProgress => _retryProgress;

  Future<bool> discardDelivery(PendingDelivery item) =>
      _guardDelivery(() => _download.discard(item));

  Future<bool> retryDelivery(PendingDelivery item) => _guardDelivery(() async {
    final ids = await getLinkedDestinationIds(item.scheduleId);
    return _download.retry(item, ids, (step, message, progress) {
      _retryProgress = '$step · $message';
      notifyListeners();
    });
  });

  Future<bool> _guardDelivery(Future<bool> Function() action) async {
    if (delivering) return false;
    _delivering = true;
    _error = null;
    _uploadError = null;
    notifyListeners();
    try {
      await pendingReady;
      return await action();
    } on Object catch (e) {
      _error =
          'Erro ao concluir a entrega (${e.runtimeType}). Verifique o arquivo e os destinos.';
      return false;
    } finally {
      await _refreshHistory();
      _delivering = false;
      _isTransferring = false;
      _retryProgress = null;
      notifyListeners();
    }
  }

  Future<bool> transferCompletedBackupToClient(
    String scheduleId,
    String relativePath, {
    String? runId,
    TransferProgressCallback? onTransferProgress,
  }) => _guardDelivery(() async {
    final linkedIds = await getLinkedDestinationIds(scheduleId);
    return _download.transferCompletedBackupToClient(
      scheduleId: scheduleId,
      relativePath: relativePath,
      runId: runId,
      linkedIds: linkedIds,
      stagingDirectoryKey: _remoteStagingDirectoryKey,
      onTransferProgress: onTransferProgress,
    );
  });
}

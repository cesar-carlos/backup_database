import 'dart:io';

import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/domain/entities/destination_delivery.dart';
import 'package:backup_database/domain/repositories/i_backup_destination_repository.dart';
import 'package:backup_database/domain/repositories/i_file_transfer_history.dart';
import 'package:backup_database/domain/services/i_send_file_to_destination_service.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

typedef TransferProgressCallback = void Function(
  String step,
  String message,
  double progress,
);

class RemoteFileDestinationUploader {
  RemoteFileDestinationUploader({
    required this._destinationRepository,
    required this._sendFileToDestinationService,
    required this._notifyListeners,
    required this._setUploading,
    required this._setUploadError,
    this._history,
  });

  final IBackupDestinationRepository _destinationRepository;
  final ISendFileToDestinationService _sendFileToDestinationService;
  final VoidCallback _notifyListeners;
  final void Function(bool isUploading) _setUploading;
  final void Function(String? error) _setUploadError;

  final IFileTransferHistory? _history;

  Future<void> uploadToSelected({
    required String localFilePath,
    required Set<String> destinationIds,
  }) async {
    if (destinationIds.isEmpty) return;
    await uploadToLinked(
      outputFilePath: localFilePath,
      linkedIds: destinationIds.toList(),
      onTransferProgress: null,
    );
  }

  Future<bool> uploadToLinked({
    required String outputFilePath,
    required List<String> linkedIds,
    required TransferProgressCallback? onTransferProgress,
    String? runId,
    String checksum = '',
  }) async {
    _setUploading(true);
    _setUploadError(null);
    _notifyListeners();
    final errors = <String>[];
    try {
      final source = File(outputFilePath);
      final size = await source.length();
      final history = _history;
      final confirmed = <(String, int?)>{};
      if (history != null && runId != null && runId.isNotEmpty) {
        final previous = await history.confirmedDeliveries(
          runId: runId,
          checksum: checksum,
        );
        confirmed.addAll(previous.map((d) => (d.id, d.revision)));
      }
      final ids = linkedIds.toSet();
      for (final (index, id) in ids.indexed) {
        final destination = (await _destinationRepository.getById(id))
            .getOrNull();
        final name = destination?.name ?? id;
        void report(String message, double progress) {
          onTransferProgress?.call(
            'Enviando para $name',
            message,
            (index + progress) / ids.length,
          );
        }

        final revision = destination?.updatedAt.microsecondsSinceEpoch;
        if (destination != null &&
            destination.enabled &&
            confirmed.contains((id, revision))) {
          report('Entrega já confirmada', 1);
          continue;
        }
        final start = DateTime.now();
        final watch = Stopwatch()..start();
        var attempts = 0;
        String? error;
        if (destination == null) {
          error = 'Destino não encontrado';
        } else if (!destination.enabled) {
          error = 'Destino desabilitado';
        } else {
          report('Iniciando envio', 0);
          try {
            final result = await _sendFileToDestinationService.sendFile(
              localFilePath: outputFilePath,
              destination: destination,
              onAttempt: () {
                attempts++;
                report('Tentativa $attempts', 0);
              },
              onProgress: (value, [step]) {
                final fraction = value.clamp(0.0, 0.99);
                report(
                  '${step ?? "Enviando"} · ${(fraction * 100).truncate()}%',
                  fraction,
                );
              },
            );
            if (result.isError()) {
              error = failureUserMessage(result.exceptionOrNull());
            }
          } on Object catch (e) {
            error = 'Envio interrompido (${e.runtimeType})';
          }
        }
        watch.stop();
        if (error != null) errors.add('$name: $error');
        report(error ?? 'Entrega confirmada', 1);
        if (history != null) {
          final delivery = DestinationDelivery(
            id: id,
            name: name,
            revision: revision,
            attempts: attempts,
            elapsedMs: watch.elapsedMilliseconds,
            confirmed: error == null,
            bytes: size,
          );
          await history.record(
            FileTransferHistoryEntry(
              id: const Uuid().v4(),
              fileName: p.basename(outputFilePath),
              fileSize: size,
              status: error == null ? 'completed' : 'failed',
              completedAt: DateTime.now(),
              sourcePath: outputFilePath,
              destinationPath: name,
              checksum: checksum,
              delivery: delivery,
              errorMessage: error == null ? null : 'Entrega não confirmada',
            ),
            startedAt: start,
            totalChunks: 0,
            runId: runId,
          );
        }
      }
    } on Object catch (e) {
      LoggerService.warning(
        'Falha na distribuição do backup (${e.runtimeType})',
      );
      errors.add('Não foi possível concluir ou registrar as entregas.');
    } finally {
      _setUploading(false);
      _setUploadError(
        errors.isEmpty
            ? null
            : '${errors.join("; ")}. Cópia mantida em $outputFilePath',
      );
      _notifyListeners();
    }
    return errors.isNotEmpty;
  }
}

import 'dart:convert';
import 'dart:io';

import 'package:backup_database/core/constants/destination_retry_constants.dart';
import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/core/logging/log_context.dart';
import 'package:backup_database/core/utils/byte_format.dart';
import 'package:backup_database/core/utils/circuit_breaker.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/retry_utils.dart';
import 'package:backup_database/core/utils/sybase_backup_path_suffix.dart';
import 'package:backup_database/core/utils/upload_cancellation.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/services/i_destination_orchestrator.dart';
import 'package:backup_database/domain/services/i_dropbox_destination_service.dart';
import 'package:backup_database/domain/services/i_ftp_service.dart';
import 'package:backup_database/domain/services/i_google_drive_destination_service.dart';
import 'package:backup_database/domain/services/i_license_policy_service.dart';
import 'package:backup_database/domain/services/i_local_destination_service.dart';
import 'package:backup_database/domain/services/i_nextcloud_destination_service.dart';
import 'package:backup_database/domain/services/upload_progress_callback.dart';
import 'package:backup_database/domain/use_cases/destinations/send_to_dropbox.dart';
import 'package:backup_database/domain/use_cases/destinations/send_to_ftp.dart';
import 'package:backup_database/domain/use_cases/destinations/send_to_google_drive.dart';
import 'package:backup_database/domain/use_cases/destinations/send_to_nextcloud.dart';
import 'package:path/path.dart' as p;
import 'package:result_dart/result_dart.dart' as rd;
import 'package:uuid/uuid.dart';

class DestinationOrchestratorImpl implements IDestinationOrchestrator {
  const DestinationOrchestratorImpl({
    required this._localDestinationService,
    required this._sendToFtp,
    required this._sendToGoogleDrive,
    required this._sendToDropbox,
    required this._sendToNextcloud,
    required this._licensePolicyService,
    required this._circuitBreakerRegistry,
  });

  final ILocalDestinationService _localDestinationService;
  final SendToFtp _sendToFtp;
  final SendToGoogleDrive _sendToGoogleDrive;
  final SendToDropbox _sendToDropbox;
  final SendToNextcloud _sendToNextcloud;
  final ILicensePolicyService _licensePolicyService;
  final CircuitBreakerRegistry _circuitBreakerRegistry;

  static String _uploadStepLabel(BackupDestination destination) {
    switch (destination.type) {
      case DestinationType.local:
        return 'Copiando para pasta local: ${destination.name}';
      case DestinationType.ftp:
        return 'Enviando para FTP: ${destination.name}';
      case DestinationType.googleDrive:
        return 'Enviando para Google Drive: ${destination.name}';
      case DestinationType.dropbox:
        return 'Enviando para Dropbox: ${destination.name}';
      case DestinationType.nextcloud:
        return 'Enviando para Nextcloud: ${destination.name}';
    }
  }

  @override
  Future<rd.Result<void>> uploadToDestination({
    required String sourceFilePath,
    required BackupDestination destination,
    bool Function()? isCancelled,
    String? backupId,
    UploadProgressCallback? onProgress,
    void Function()? onAttempt,
  }) async {
    CircuitBreaker? acquiredBreaker;
    try {
      if (isCancelled != null && isCancelled()) {
        return UploadCancellation.cancelledResult();
      }

      if (!destination.enabled) {
        return const rd.Failure(
          ValidationFailure(message: 'Destino desabilitado.'),
        );
      }
      final licenseCheck = await _licensePolicyService
          .validateDestinationCapabilities(destination);
      if (licenseCheck.isError()) {
        final failure = licenseCheck.exceptionOrNull()!;
        LoggerService.warning(
          'Envio bloqueado por licença: ${destination.name}',
          failure,
        );
        return rd.Failure(failure);
      }

      final defaultStep = _uploadStepLabel(destination);
      final wrappedOnProgress = onProgress != null
          ? (double p, [String? stepOverride]) {
              onProgress(p, stepOverride ?? defaultStep);
            }
          : null;

      final configResult = _parseConfigJson(destination);
      if (configResult.isError()) {
        return rd.Failure(configResult.exceptionOrNull()!);
      }
      final configJson = configResult.getOrNull()!;

      if (destination.type != DestinationType.local) {
        final breakerFailure = _circuitBreakerGuard(destination);
        if (breakerFailure != null) return breakerFailure;
        acquiredBreaker = _circuitBreakerRegistry.getBreaker(destination.id);
      }

      switch (destination.type) {
        case DestinationType.local:
          return await _uploadToLocal(
            sourceFilePath,
            destination,
            configJson,
            isCancelled,
            backupId,
            wrappedOnProgress,
            onAttempt,
          );

        case DestinationType.ftp:
          return await _uploadToFtp(
            sourceFilePath,
            destination,
            configJson,
            isCancelled,
            backupId,
            wrappedOnProgress,
            onAttempt,
          );

        case DestinationType.googleDrive:
          return await _uploadToGoogleDrive(
            sourceFilePath,
            destination,
            configJson,
            isCancelled,
            backupId,
            wrappedOnProgress,
            onAttempt,
          );

        case DestinationType.dropbox:
          return await _uploadToDropbox(
            sourceFilePath,
            destination,
            configJson,
            isCancelled,
            backupId,
            wrappedOnProgress,
            onAttempt,
          );

        case DestinationType.nextcloud:
          return await _uploadToNextcloud(
            sourceFilePath,
            destination,
            configJson,
            isCancelled,
            backupId,
            wrappedOnProgress,
            onAttempt,
          );
      }
    } on Object catch (e) {
      acquiredBreaker?.recordFailure(e);
      LoggerService.error('Erro ao enviar para ${destination.name}: $e', e);
      return rd.Failure(
        BackupFailure(
          message: 'Erro ao enviar para ${destination.name}: $e',
          originalError: e,
        ),
      );
    }
  }

  @override
  Future<List<rd.Result<void>>> uploadToAllDestinations({
    required String sourceFilePath,
    required List<BackupDestination> destinations,
    bool Function()? isCancelled,
    String? backupId,
    UploadProgressCallback? onProgress,
    void Function(String id, int attempts, Duration elapsed, bool confirmed)?
    onDelivery,
  }) async {
    if (destinations.isEmpty) {
      return [];
    }

    final maxParallel = _resolveMaxParallelUploads();
    final fractions = List<double>.filled(destinations.length, 0);
    var total = 0.0;

    Future<rd.Result<void>> send(int index) async {
      final destination = destinations[index];
      final watch = Stopwatch()..start();
      var attempts = 0;
      void report(double progress, String label) {
        final next = progress.clamp(fractions[index], 1.0);
        total += next - fractions[index];
        fractions[index] = next;
        onProgress?.call((total / destinations.length).clamp(0.0, 1.0), label);
      }

      final result = await uploadToDestination(
        sourceFilePath: sourceFilePath,
        destination: destination,
        isCancelled: isCancelled,
        backupId: backupId,
        onAttempt: () {
          attempts++;
          onDelivery?.call(destination.id, attempts, watch.elapsed, false);
          report(0, 'Enviando para ${destination.name} · tentativa $attempts');
        },
        onProgress: (value, [step]) {
          final percent = (value.clamp(0.0, 0.99) * 100).truncate();
          final label = step != null && step.contains(destination.name)
              ? step
              : '${destination.name} · ${step ?? "Enviando"}';
          report(value.clamp(0.0, 0.99), '$label · $percent%');
        },
      );
      watch.stop();
      final confirmed = result.isSuccess();
      onDelivery?.call(destination.id, attempts, watch.elapsed, confirmed);
      report(
        confirmed ? 1 : 0,
        '${destination.name} · ${confirmed ? "confirmado" : "não confirmado"}',
      );
      return result;
    }

    final results = List<rd.Result<void>>.filled(
      destinations.length,
      const rd.Success(()),
    );

    for (var i = 0; i < destinations.length; i += maxParallel) {
      if (isCancelled != null && isCancelled()) {
        for (var j = i; j < destinations.length; j++) {
          results[j] = UploadCancellation.cancelledResult();
        }
        break;
      }

      final end = i + maxParallel < destinations.length
          ? i + maxParallel
          : destinations.length;
      final batchResults = await Future.wait([
        for (var j = i; j < end; j++) send(j),
      ]);
      for (var j = 0; j < batchResults.length; j++) {
        results[i + j] = batchResults[j];
      }
    }

    return results;
  }

  Future<rd.Result<void>> _uploadToLocal(
    String sourceFilePath,
    BackupDestination destination,
    Map<String, dynamic> configJson,
    bool Function()? isCancelled,
    String? backupId,
    UploadProgressCallback? onProgress,
    void Function()? onAttempt,
  ) async {
    final config = LocalDestinationConfig.fromJson(configJson);

    if (config.path.isEmpty) {
      final errorMessage =
          'Caminho do destino local está vazio para o destino: '
          '${destination.name}';
      LoggerService.error(errorMessage);
      return rd.Failure(ValidationFailure(message: errorMessage));
    }

    LoggerService.info(
      'Copiando backup para destino local: ${destination.name} '
      '(${config.path})',
    );

    onProgress?.call(
      0,
      'Preparando cópia para pasta local: ${destination.name}',
    );

    final uploadResult = await _localDestinationService.upload(
      sourceFilePath: sourceFilePath,
      config: config,
      customFileName: _buildCustomFileName(sourceFilePath, backupId),
      onProgress: onProgress,
      isCancelled: isCancelled,
      onAttempt: onAttempt,
    );

    return uploadResult.fold(
      (result) {
        LoggerService.info(
          'Upload local concluído com sucesso: '
          '${result.destinationPath} '
          '(${ByteFormat.format(result.fileSize)} em '
          '${result.duration.inSeconds}s)',
        );
        return const rd.Success(());
      },
      (failure) {
        LoggerService.error(
          'Erro ao copiar backup para destino local ${destination.name}',
          failure,
        );
        return rd.Failure(failure);
      },
    );
  }

  Future<rd.Result<void>> _uploadToFtp(
    String sourceFilePath,
    BackupDestination destination,
    Map<String, dynamic> configJson,
    bool Function()? isCancelled,
    String? backupId,
    UploadProgressCallback? onProgress,
    void Function()? onAttempt,
  ) async {
    final breaker = _circuitBreakerRegistry.getBreaker(destination.id);

    final config = FtpDestinationConfig.fromJson(configJson);

    LoggerService.info(
      'Enviando backup para FTP: ${destination.name} (${config.host})',
    );

    final scheduledRunId = LogContext.runId;
    final ftpRunId = (scheduledRunId != null && scheduledRunId.isNotEmpty)
        ? scheduledRunId
        : const Uuid().v4();

    final uploadResult = await executeResultWithRetry<FtpUploadResult>(
      maxAttempts: config.effectiveMaxAttempts,
      isCancelled: isCancelled,
      operation: () async {
        if (isCancelled != null && isCancelled()) {
          return _cancelledFailure();
        }
        onAttempt?.call();
        return _sendToFtp.call(
          sourceFilePath: sourceFilePath,
          config: config,
          customFileName: _buildCustomFileName(sourceFilePath, backupId),
          isCancelled: isCancelled,
          onProgress: onProgress,
          runId: ftpRunId,
          destinationId: destination.id,
        );
      },
      operationName: 'Upload FTP ${destination.name}',
    );

    return uploadResult.fold(
      (FtpUploadResult result) {
        breaker.recordSuccess();
        LoggerService.info(
          'Upload FTP concluído com sucesso: ${result.remotePath} '
          '(${ByteFormat.format(result.fileSize)} em '
          '${result.duration.inSeconds}s)',
        );
        return const rd.Success(());
      },
      (failure) {
        breaker.recordFailure(failure);
        LoggerService.error(
          'Erro ao enviar backup para FTP ${destination.name}',
          failure,
        );
        return rd.Failure(failure);
      },
    );
  }

  Future<rd.Result<void>> _uploadToGoogleDrive(
    String sourceFilePath,
    BackupDestination destination,
    Map<String, dynamic> configJson,
    bool Function()? isCancelled,
    String? backupId,
    UploadProgressCallback? onProgress,
    void Function()? onAttempt,
  ) async {
    final breaker = _circuitBreakerRegistry.getBreaker(destination.id);

    final config = GoogleDriveDestinationConfig.fromJson(configJson);
    final result = await executeResultWithRetry<GoogleDriveUploadResult>(
      isCancelled: isCancelled,
      operation: () async {
        if (isCancelled != null && isCancelled()) {
          return _cancelledFailure();
        }
        return _sendToGoogleDrive.call(
          onAttempt: onAttempt,
          sourceFilePath: sourceFilePath,
          config: config,
          customFileName: _buildCustomFileName(sourceFilePath, backupId),
          onProgress: onProgress,
          isCancelled: isCancelled,
        );
      },
      operationName: 'Upload Google Drive ${destination.name}',
    );
    return result.fold(
      (_) {
        breaker.recordSuccess();
        return const rd.Success(());
      },
      (failure) {
        breaker.recordFailure(failure);
        return rd.Failure(failure);
      },
    );
  }

  Future<rd.Result<void>> _uploadToDropbox(
    String sourceFilePath,
    BackupDestination destination,
    Map<String, dynamic> configJson,
    bool Function()? isCancelled,
    String? backupId,
    UploadProgressCallback? onProgress,
    void Function()? onAttempt,
  ) async {
    final breaker = _circuitBreakerRegistry.getBreaker(destination.id);

    final config = DropboxDestinationConfig.fromJson(configJson);
    final result = await executeResultWithRetry<DropboxUploadResult>(
      isCancelled: isCancelled,
      operation: () async {
        if (isCancelled != null && isCancelled()) {
          return _cancelledFailure();
        }
        return _sendToDropbox.call(
          onAttempt: onAttempt,
          sourceFilePath: sourceFilePath,
          config: config,
          customFileName: _buildCustomFileName(sourceFilePath, backupId),
          onProgress: onProgress,
          isCancelled: isCancelled,
        );
      },
      operationName: 'Upload Dropbox ${destination.name}',
    );
    return result.fold(
      (_) {
        breaker.recordSuccess();
        return const rd.Success(());
      },
      (failure) {
        breaker.recordFailure(failure);
        return rd.Failure(failure);
      },
    );
  }

  Future<rd.Result<void>> _uploadToNextcloud(
    String sourceFilePath,
    BackupDestination destination,
    Map<String, dynamic> configJson,
    bool Function()? isCancelled,
    String? backupId,
    UploadProgressCallback? onProgress,
    void Function()? onAttempt,
  ) async {
    final breaker = _circuitBreakerRegistry.getBreaker(destination.id);

    final config = NextcloudDestinationConfig.fromJson(configJson);
    final result = await executeResultWithRetry<NextcloudUploadResult>(
      isCancelled: isCancelled,
      operation: () async {
        if (isCancelled != null && isCancelled()) {
          return _cancelledFailure();
        }
        return _sendToNextcloud.call(
          onAttempt: onAttempt,
          sourceFilePath: sourceFilePath,
          config: config,
          customFileName: _buildCustomFileName(sourceFilePath, backupId),
          onProgress: onProgress,
          isCancelled: isCancelled,
        );
      },
      operationName: 'Upload Nextcloud ${destination.name}',
    );
    return result.fold(
      (_) {
        breaker.recordSuccess();
        return const rd.Success(());
      },
      (failure) {
        breaker.recordFailure(failure);
        return rd.Failure(failure);
      },
    );
  }

  /// Faz parse defensivo do JSON de configuração da destination. Antes
  /// um JSON inválido virava `BackupFailure` genérica vinda do
  /// `try/catch` externo, sem indicar a causa real para o usuário. Agora
  /// devolvemos uma `ValidationFailure` com mensagem clara.
  rd.Result<Map<String, dynamic>> _parseConfigJson(
    BackupDestination destination,
  ) {
    try {
      final decoded = jsonDecode(destination.config);
      if (decoded is! Map<String, dynamic>) {
        return rd.Failure(
          ValidationFailure(
            message:
                'Configuração da destination "${destination.name}" não é '
                'um objeto JSON válido.',
          ),
        );
      }
      return rd.Success(decoded);
    } on FormatException catch (e) {
      return rd.Failure(
        ValidationFailure(
          message:
              'Configuração JSON da destination "${destination.name}" está '
              'malformada: ${e.message}',
          originalError: e,
        ),
      );
    } on Object catch (e) {
      return rd.Failure(
        ValidationFailure(
          message:
              'Erro inesperado ao ler configuração de "${destination.name}": '
              '$e',
          originalError: e,
        ),
      );
    }
  }

  /// Verifica se o circuit breaker permite o request. Retorna `null` se
  /// permite, ou uma `Failure` pré-construída se está aberto. Centraliza
  /// o bloco de 12 linhas que era duplicado em FTP/Drive/Dropbox/Nextcloud.
  rd.Failure<void, Exception>? _circuitBreakerGuard(
    BackupDestination destination,
  ) {
    final breaker = _circuitBreakerRegistry.getBreaker(destination.id);
    // tryAcquire (em vez de allowsRequest) reserva o slot em half-open
    // para evitar saturar o destino com requests paralelas durante o
    // probe period. O slot é liberado em recordSuccess/recordFailure.
    if (breaker.tryAcquire()) return null;
    LoggerService.warning(
      'Circuit breaker aberto para ${destination.name}, pulando upload',
    );
    return rd.Failure(
      BackupFailure(
        message:
            'Destino ${destination.name} temporariamente indisponível '
            '(circuit breaker aberto). Tente novamente mais tarde.',
        code: FailureCodes.circuitBreakerOpen,
      ),
    );
  }

  /// Constrói o nome customizado para a destination quando há `backupId`.
  /// Antes essa lógica estava duplicada em 5 pontos do orchestrator.
  String? _buildCustomFileName(String sourceFilePath, String? backupId) {
    if (backupId == null) return null;
    return SybaseBackupPathSuffix.buildDestinationName(
      p.basename(sourceFilePath),
      backupId,
    );
  }

  /// Falha pré-construída para upload cancelado pelo usuário. Delega
  /// para [UploadCancellation.cancelledResult] (helper compartilhado
  /// com os destination services). Mantemos esta camada fina aqui
  /// porque vários sites neste arquivo já chamam `_cancelledFailure()`
  /// — trocar todos pelo helper externo é puro renomear cosmético.
  rd.Result<T> _cancelledFailure<T extends Object>() =>
      UploadCancellation.cancelledResult<T>();
}

/// Resolve o paralelismo máximo de uploads simultâneos a partir da
/// variável `BACKUP_DATABASE_MAX_PARALLEL_UPLOADS`, com clamp em [1, 16].
/// Antes valores inválidos caíam silenciosamente no default — agora
/// emitimos warning para facilitar diagnóstico de typos.
int _resolveMaxParallelUploads() {
  const envKey = 'BACKUP_DATABASE_MAX_PARALLEL_UPLOADS';
  const hardCap = 16;

  final raw = Platform.environment[envKey]?.trim();
  if (raw == null || raw.isEmpty) {
    return UploadParallelismConstants.maxParallelUploads;
  }

  final parsed = int.tryParse(raw);
  if (parsed == null) {
    LoggerService.warning(
      '[destination_orchestrator] $envKey="$raw" não é um inteiro válido. '
      'Usando default ${UploadParallelismConstants.maxParallelUploads}.',
    );
    return UploadParallelismConstants.maxParallelUploads;
  }
  if (parsed < 1) {
    LoggerService.warning(
      '[destination_orchestrator] $envKey=$parsed inválido (precisa ser '
      '>= 1). Usando default ${UploadParallelismConstants.maxParallelUploads}.',
    );
    return UploadParallelismConstants.maxParallelUploads;
  }
  if (parsed > hardCap) {
    LoggerService.warning(
      '[destination_orchestrator] $envKey=$parsed excede o teto de '
      '$hardCap (proteção contra exaustão de conexões). Limitando.',
    );
    return hardCap;
  }
  return parsed;
}

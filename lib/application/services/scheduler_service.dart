import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:backup_database/application/services/backup_orchestrator_service.dart';
import 'package:backup_database/application/services/scheduler/scheduler_execution_lock.dart';
import 'package:backup_database/application/services/scheduler/scheduler_failure_helpers.dart';
import 'package:backup_database/application/services/scheduler/scheduler_watchdog.dart';
import 'package:backup_database/core/constants/backup_constants.dart';
import 'package:backup_database/core/constants/log_step_constants.dart';
import 'package:backup_database/core/constants/observability_metrics.dart';
import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/core/errors/failure_diagnostics.dart';
import 'package:backup_database/core/logging/log_context.dart';
import 'package:backup_database/core/utils/directory_permission_check.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/entities/backup_history.dart';
import 'package:backup_database/domain/entities/backup_log.dart';
import 'package:backup_database/domain/entities/backup_metrics.dart';
import 'package:backup_database/domain/entities/backup_progress_snapshot.dart';
import 'package:backup_database/domain/entities/destination_delivery.dart';
import 'package:backup_database/domain/entities/execution_origin.dart';
import 'package:backup_database/domain/entities/schedule.dart'
    show DatabaseType, Schedule;
import 'package:backup_database/domain/repositories/repositories.dart';
import 'package:backup_database/domain/services/i_backup_cancellation_service.dart';
import 'package:backup_database/domain/services/i_backup_cleanup_service.dart';
import 'package:backup_database/domain/services/i_backup_progress_notifier.dart';
import 'package:backup_database/domain/services/i_destination_orchestrator.dart';
import 'package:backup_database/domain/services/i_license_policy_service.dart';
import 'package:backup_database/domain/services/i_metrics_collector.dart';
import 'package:backup_database/domain/services/i_notification_service.dart';
import 'package:backup_database/domain/services/i_schedule_calculator.dart';
import 'package:backup_database/domain/services/i_scheduler_service.dart';
import 'package:backup_database/domain/services/i_storage_checker.dart';
import 'package:backup_database/domain/services/i_transfer_staging_service.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:result_dart/result_dart.dart' as rd;
import 'package:uuid/uuid.dart';

class SchedulerService
    implements
        ISchedulerService,
        IScopedBackupCancellation,
        IScopedBackupProgress {
  String? _progressRunId;

  @override
  BackupProgressSnapshot? progressForRun(String scheduleId, String runId) {
    if (_progressRunId != runId || _lock.runningRunIds[scheduleId] != runId) {
      return null;
    }
    return _progressNotifier.currentSnapshot;
  }

  SchedulerService({
    required this._scheduleRepository,
    required this._destinationRepository,
    required this._backupHistoryRepository,
    required this._backupOrchestratorService,
    required this._destinationOrchestrator,
    required this._cleanupService,
    required this._notificationService,
    required this._scheduleCalculator,
    required this._storageChecker,
    required this._progressNotifier,
    required this._licensePolicyService,
    this._transferStagingService,
    this._metricsCollector,
    this._cancellationService,
    this._userPreferencesRepository,
    this._uploadTimeout = const Duration(hours: 4),
  }) {
    _lock = SchedulerExecutionLock();
    _watchdog = SchedulerWatchdog(
      progressNotifier: _progressNotifier,
      lock: _lock,
      cancelExecution: cancelExecution,
      isRunning: () => _isRunning,
    );
    _failures = SchedulerFailureHelpers(
      backupHistoryRepository: _backupHistoryRepository,
      progressNotifier: _progressNotifier,
      lock: _lock,
    );
  }

  final IScheduleRepository _scheduleRepository;
  final IBackupDestinationRepository _destinationRepository;
  final IBackupHistoryRepository _backupHistoryRepository;
  final BackupOrchestratorService _backupOrchestratorService;
  final IDestinationOrchestrator _destinationOrchestrator;
  final IBackupCleanupService _cleanupService;
  final INotificationService _notificationService;
  final IScheduleCalculator _scheduleCalculator;
  // Mantido como dependência opcional do construtor para compatibilidade
  // com testes/wiring existente, embora o uso interno tenha sido movido
  // para `BackupOrchestratorService._estimateRequiredSpaceBytes`.
  // ignore: unused_field
  final IStorageChecker _storageChecker;
  final IBackupProgressNotifier _progressNotifier;
  final ILicensePolicyService _licensePolicyService;
  final ITransferStagingService? _transferStagingService;
  final IMetricsCollector? _metricsCollector;

  /// Opcional para preservar compatibilidade com testes que constroem o
  /// scheduler sem o serviço de cancelamento. Em produção é injetado via
  /// DI e usado para matar processos do SGBD imediatamente quando o
  /// usuário pede para cancelar (antes a flag só interrompia no próximo
  /// checkpoint).
  final IBackupCancellationService? _cancellationService;
  final IUserPreferencesRepository? _userPreferencesRepository;

  /// Timeout aplicado a todo o ciclo de upload para evitar que destinos
  /// travados (FTP lento, Drive offline) bloqueiem o backup
  /// indefinidamente. Configurável via construtor.
  final Duration _uploadTimeout;

  Timer? _checkTimer;
  Timer? _initialTimer;
  int _startGeneration = 0;
  bool _executionsSuspended = false;

  @override
  void suspendExecutions() => _executionsSuspended = true;

  @override
  void resumeExecutions() => _executionsSuspended = false;

  late final SchedulerExecutionLock _lock;
  late final SchedulerWatchdog _watchdog;
  late final SchedulerFailureHelpers _failures;

  bool _isRunning = false;

  Set<String> get _executingSchedules => _lock.executingSchedules;
  Set<String> get _cancelRequestedSchedules => _lock.cancelRequestedSchedules;
  Map<String, String> get _runningHistoryIds => _lock.runningHistoryIds;

  @override
  bool get isExecutingBackup => _executingSchedules.isNotEmpty;

  /// `true` quando o servidor ainda tem slot livre para iniciar um backup
  /// novo. Hoje `BackupConstants.maxConcurrentBackups = 1`, mas a chamada
  /// usa a constante explicitamente para evitar reintroducao do magic
  /// number `.isEmpty` quando o limite mudar (ver ADR + backlog PR-6+).
  bool get hasAvailableExecutionSlot => _lock.hasAvailableSlot;

  @override
  Future<void> start() async {
    if (_isRunning) return;

    LoggerService.info('Iniciando serviço de agendamento');
    _isRunning = true;
    final generation = ++_startGeneration;

    await _updateAllNextRuns();
    await _reconcileStaleRunningBackups();
    if (!_isRunning || generation != _startGeneration) return;

    // PR-6: watchdog roda independente do timer local de agendamento.
    // Mesmo quando o operador desabilita `local_schedule_timer_enabled`
    // (modo 100% remoto), backups disparados por comando remoto ainda
    // precisam de protecao contra orchestrator travado.
    _watchdog.start();

    final localTimerEnabled =
        await _userPreferencesRepository?.getLocalScheduleTimerEnabled() ??
        true;
    if (!_isRunning || generation != _startGeneration) return;
    if (!localTimerEnabled) {
      LoggerService.info(
        'Timer de agendamento local desativado (preferência); '
        'execuções apenas por comando remoto ou manual.',
      );
      return;
    }

    // Jitter inicial (0-30s) antes do primeiro tick para evitar que
    // todos os servidores em um cluster batam o banco no mesmo segundo.
    // Sem o jitter, vários SchedulerService.start() simultâneos (ex.: ao
    // reiniciar uma frota de máquinas) consultariam `getEnabledDueForExecution`
    // todos no segundo zero, causando picos de I/O previsíveis.
    final jitterSeconds = Random().nextInt(30);
    _initialTimer = Timer(Duration(seconds: jitterSeconds), () {
      if (!_isRunning || generation != _startGeneration) return;
      unawaited(_checkSchedules());
      _checkTimer = Timer.periodic(
        const Duration(minutes: 1),
        (_) => unawaited(_checkSchedules()),
      );
    });

    LoggerService.info(
      'Serviço de agendamento iniciado (jitter inicial: ${jitterSeconds}s)',
    );
  }

  @override
  void stop() {
    LoggerService.info('Parando serviço de agendamento');
    _isRunning = false;
    _startGeneration++;
    _initialTimer?.cancel();
    _initialTimer = null;
    _checkTimer?.cancel();
    _checkTimer = null;
    _watchdog.stop();
  }

  @visibleForTesting
  Future<void> runWatchdogCheckNow() => _watchdog.checkNow();

  @visibleForTesting
  void setLastProgressAtForSchedule(String scheduleId, DateTime when) {
    _lock.lastProgressAtByScheduleId[scheduleId] = when;
  }

  @visibleForTesting
  void setStartedAtForSchedule(String scheduleId, DateTime when) {
    _lock.startedAtByScheduleId[scheduleId] = when;
  }

  Future<void> _updateAllNextRuns() async {
    final result = await _scheduleRepository.getEnabled();

    // Bug histórico: usar `result.fold((schedules) async { ... })` aqui não
    // aguardava o callback assíncrono — `start()` retornava enquanto os
    // updates aconteciam em background. Usamos `getOrNull/exceptionOrNull`
    // para ficar com `await` de fato no fluxo principal.
    if (result.isError()) {
      final exception = result.exceptionOrNull();
      LoggerService.error(
        'Erro ao atualizar schedules: ${_failureMessage(exception)}',
      );
      return;
    }

    final schedules = result.getOrThrow();
    for (final schedule in schedules) {
      final nextRunAt = _scheduleCalculator.getNextRunTime(schedule);
      if (nextRunAt == null) continue;
      LoggerService.info(
        'Atualizando schedule ${schedule.name}: '
        'nextRunAt atual = ${schedule.nextRunAt}, '
        'novo nextRunAt = $nextRunAt',
      );
      await _scheduleRepository.update(
        schedule.copyWith(nextRunAt: nextRunAt),
      );
    }
    LoggerService.info('${schedules.length} schedules atualizados');
  }

  /// Helper centralizado para extrair mensagem amigável de um failure
  /// retornado por `result_dart`. Antes era reimplementado inline com
  /// `failure as Failure` (cast direto, crashava com tipos inesperados).
  String _failureMessage(Object? failure) {
    if (failure == null) return 'Erro desconhecido';
    if (failure is Failure) return failure.message;
    return failure.toString();
  }

  Future<void> _checkSchedules() async {
    if (!_isRunning) return;
    if (!hasAvailableExecutionSlot) return;

    final now = DateTime.now();
    final result = await _scheduleRepository.getEnabledDueForExecution(now);

    result.fold(
      (schedules) {
        if (schedules.isEmpty) return;
        // Política: executa SOMENTE o primeiro vencido por tick. O lock
        // global em `_executeScheduledBackup` garante que não há dois
        // backups simultâneos. Os agendamentos restantes serão pegos no
        // próximo tick (1 minuto). Isso evita pico de I/O quando vários
        // schedules vencem ao mesmo tempo.
        final schedule = schedules.first;
        unawaited(_runDueScheduleFromTimer(schedule));
      },
      (failure) {
        LoggerService.error(
          'Falha ao buscar agendamentos vencidos para execução: '
          '${_failureMessage(failure)}',
        );
      },
    );
  }

  Future<void> _runDueScheduleFromTimer(Schedule schedule) async {
    final result = await _runScheduleWithLock(schedule);
    if (result.isError()) {
      await _tryAdvanceScheduleNextRunOnFailure(schedule);
    }
  }

  Future<void> _tryAdvanceScheduleNextRunOnFailure(Schedule schedule) async {
    try {
      final nextRunAt = _scheduleCalculator.getNextRunTime(schedule);
      if (nextRunAt != null) {
        await _scheduleRepository.update(
          schedule.copyWith(nextRunAt: nextRunAt),
        );
        LoggerService.info(
          'Próxima execução de ${schedule.name} reagendada após falha '
          '(timer): $nextRunAt',
        );
      }
    } on Object catch (e, st) {
      LoggerService.warning(
        'Falha ao reagendar nextRunAt após backup com erro (timer)',
        e,
        st,
      );
    }
  }

  Future<void> _reconcileStaleRunningBackups() async {
    final result = await _backupHistoryRepository.reconcileStaleRunning(
      maxAge: BackupConstants.staleRunningBackupMaxAge,
    );
    result.fold(
      (count) {
        if (count > 0) {
          LoggerService.warning(
            'Reconciliados $count histórico(s) em execução órfãos '
            '(possível encerramento abrupto anterior).',
          );
        }
      },
      (failure) {
        LoggerService.warning(
          'Não foi possível reconciliar históricos running antigos: '
          '${_failureMessage(failure)}',
        );
      },
    );
  }

  Future<rd.Result<void>> _executeScheduledBackup(
    Schedule schedule, {
    ExecutionOrigin executionOrigin = ExecutionOrigin.local,
    String? runId,
  }) async {
    final isRemoteCommand = executionOrigin == ExecutionOrigin.remoteCommand;

    LoggerService.info(
      'Executando backup agendado: ${schedule.name} '
      '(nextRunAt: ${schedule.nextRunAt}, now: ${DateTime.now()}, '
      'executionOrigin: ${executionOrigin.name})',
    );

    // Elevado para o escopo externo para que o `catch` no fim do método
    // possa atualizar o histórico para `error` caso uma exceção
    // pós-`executeBackup` (staging/upload/notify) caia no catch sem ter
    // passado pelos helpers `_failScheduledBackupAfterArtifactError` /
    // `_failIfCancellationRequested`. Antes, esse caminho deixava o
    // histórico em `running` ou (após `executeBackup` Success) em
    // `success`, gerando UI/notificações inconsistentes com a falha real.
    BackupHistory? backupHistoryRef;
    final effectiveRunId = runId ?? '${schedule.id}_${const Uuid().v4()}';

    try {
      final prepared = await _prepareScheduledBackupContext(
        schedule: schedule,
        isRemoteCommand: isRemoteCommand,
        effectiveRunId: effectiveRunId,
        onHistoryCreated: (history) {
          backupHistoryRef = history;
        },
      );
      if (prepared.isError()) {
        return rd.Failure(prepared.exceptionOrNull()!);
      }
      final context = prepared.getOrNull()!;

      final uploadResult = await _uploadScheduledBackupDestinations(context);
      if (uploadResult.isError()) {
        return rd.Failure(uploadResult.exceptionOrNull()!);
      }
      final uploadDuration = uploadResult.getOrNull()!;

      final finalizeResult = await _finalizeScheduledBackup(
        context: context,
        uploadDuration: uploadDuration,
      );
      return finalizeResult;
    } on Object catch (e, stackTrace) {
      LoggerService.error('Erro no backup agendado', e, stackTrace);
      final friendlyMessage = _failureMessage(e);

      // Se já tínhamos um histórico criado pelo orchestrator, garante
      // que ele saia do estado `running`/`success` (este último caso é
      // o cenário mais perigoso: `executeBackup` retornou Success, mas
      // uma exceção em staging/upload/notify deixou o histórico
      // falsamente como sucesso para o usuário).
      final historyToFail = backupHistoryRef;
      if (historyToFail != null) {
        await _failScheduledBackupAfterArtifactError(
          backupHistory: historyToFail,
          errorMessage: 'Erro no backup agendado: $friendlyMessage',
          logStep: LogStepConstants.backupError,
          failure: BackupFailure(
            message: 'Erro no backup agendado: $friendlyMessage',
            code: FailureCodes.backupFailed,
            originalError: e,
          ),
        );
      } else {
        _safeFailBackup(friendlyMessage);
      }

      return rd.Failure(
        BackupFailure(
          message: 'Erro no backup agendado: $friendlyMessage',
          code: FailureCodes.backupFailed,
          originalError: e,
        ),
      );
    } finally {
      _licensePolicyService.clearRunContext();
      LogContext.clearContext();
    }
  }

  Future<rd.Result<_ScheduledBackupContext>> _prepareScheduledBackupContext({
    required Schedule schedule,
    required bool isRemoteCommand,
    required String effectiveRunId,
    required void Function(BackupHistory history) onHistoryCreated,
  }) async {
    _licensePolicyService.setRunContext(effectiveRunId);
    LogContext.setContext(runId: effectiveRunId, scheduleId: schedule.id);

    // Garante que o BackupProgressProvider está em estado "running" para
    // que `setCurrentHistoryId` (chamado pelo orchestrator) consiga
    // publicar o historyId. Sem isso, o botão Cancelar do
    // BackupProgressDialog ficaria permanentemente desabilitado quando
    // o backup foi iniciado pela UI local. Retorno `false` é benigno —
    // significa que outro caller (ex.: socket handler) já reservou o
    // slot, o que é o comportamento desejado.
    _progressNotifier.tryStartBackup(schedule.name);
    _progressRunId = effectiveRunId;
    _progressNotifier.setCurrentBackupName(schedule.name);

    final canceledAtStart = await _failIfCancellationRequested(
      schedule: schedule,
    );
    if (canceledAtStart != null) {
      return rd.Failure(canceledAtStart.exceptionOrNull()!);
    }

    late List<BackupDestination> destinations;
    if (isRemoteCommand) {
      // ADR-001: destinos do servidor nao sao usados no fluxo
      // server-first; validacao/lookup ignorados para permitir
      // execucao remota mesmo com IDs obsoletos.
      destinations = const <BackupDestination>[];
    } else {
      destinations = await _getDestinations(schedule.destinationIds);
      if (destinations.length != schedule.destinationIds.length) {
        final foundIds = destinations.map((d) => d.id).toSet();
        final missingIds = schedule.destinationIds
            .where((id) => !foundIds.contains(id))
            .toList();

        final errorMessage =
            'Destinos vinculados ao agendamento nao foram encontrados: '
            '${missingIds.join(", ")}';
        LoggerService.error(errorMessage);
        return rd.Failure(ValidationFailure(message: errorMessage));
      }

      final disabledDestinations = destinations
          .where((destination) => !destination.enabled)
          .toList();
      if (disabledDestinations.isNotEmpty) {
        LoggerService.info(
          'Ignorando destinos desabilitados em ${schedule.name}: '
          '${disabledDestinations.map((d) => d.name).join(", ")}',
        );
        destinations = destinations
            .where((destination) => destination.enabled)
            .toList();
      }
      if (destinations.isEmpty && schedule.destinationIds.isNotEmpty) {
        const errorMessage =
            'Todos os destinos vinculados ao agendamento estão '
            'desabilitados. Reative um destino ou altere o agendamento.';
        LoggerService.error(errorMessage);
        return const rd.Failure(ValidationFailure(message: errorMessage));
      }
    }

    if (schedule.backupFolder.isEmpty) {
      final errorMessage =
          'Pasta de backup não configurada para o agendamento: '
          '${schedule.name}';
      LoggerService.error(errorMessage);
      return rd.Failure(ValidationFailure(message: errorMessage));
    }

    final backupDir = Directory(schedule.backupFolder);
    if (!await backupDir.exists()) {
      try {
        await backupDir.create(recursive: true);
      } on Object catch (e) {
        final errorMessage =
            'Erro ao criar pasta de backup: ${schedule.backupFolder}';
        LoggerService.error(errorMessage, e);
        return rd.Failure(ValidationFailure(message: errorMessage));
      }
    }

    final hasPermission = await _checkWritePermission(backupDir);
    if (!hasPermission) {
      final errorMessage =
          'Sem permissão de escrita na pasta de backup: '
          '${schedule.backupFolder}';
      LoggerService.error(errorMessage);
      return rd.Failure(ValidationFailure(message: errorMessage));
    }

    // A validação de espaço livre vive agora dentro do
    // BackupOrchestratorService._estimateRequiredSpaceBytes (usa
    // tamanho real do banco × safetyFactor). Antes existia uma
    // checagem duplicada aqui com mínimo fixo de 500 MB que dava
    // false-positive em bancos grandes (passava no scheduler e
    // falhava no orchestrator).

    final outputDirectory = backupDir.path;
    LoggerService.info(
      'Usando pasta temporária de backup: $outputDirectory',
    );

    if (outputDirectory.isEmpty) {
      final errorMessage =
          'Caminho de saída do backup está vazio para o agendamento: '
          '${schedule.name}';
      LoggerService.error(errorMessage);
      return rd.Failure(ValidationFailure(message: errorMessage));
    }

    final policyResult = await _licensePolicyService
        .validateExecutionCapabilities(schedule, destinations);
    if (policyResult.isError()) {
      final failure = policyResult.exceptionOrNull()!;
      LoggerService.error(
        'Execução bloqueada por licença: ${_failureMessage(failure)}',
        failure,
      );
      return rd.Failure(failure);
    }

    final backupResult = await _backupOrchestratorService.executeBackup(
      schedule: schedule,
      outputDirectory: outputDirectory,
      notifyOnComplete: !isRemoteCommand,
      scheduledOrigin: isRemoteCommand
          ? ExecutionOrigin.remoteCommand
          : ExecutionOrigin.local,
    );

    if (backupResult.isError()) {
      final error = backupResult.exceptionOrNull()!;
      _safeFailBackup(_failureMessage(error));
      return rd.Failure(error);
    }

    final backupHistory = backupResult.getOrNull()!;
    onHistoryCreated(backupHistory);
    final tempBackupPath = backupHistory.backupPath;
    // Registra o mapeamento scheduleId → historyId para que
    // `cancelExecution` consiga matar o processo do SGBD imediatamente
    // via `IBackupCancellationService.cancelByHistoryId`.
    _runningHistoryIds[schedule.id] = backupHistory.id;

    final canceledAfterBackup = await _failIfCancellationRequested(
      schedule: schedule,
      backupHistory: backupHistory,
    );
    if (canceledAfterBackup != null) {
      return rd.Failure(canceledAfterBackup.exceptionOrNull()!);
    }

    final missingArtifactResultBefore = await _failIfArtifactMissing(
      backupHistory,
    );
    if (missingArtifactResultBefore != null) {
      return rd.Failure(missingArtifactResultBefore.exceptionOrNull()!);
    }

    final hasDestinations = destinations.isNotEmpty;
    // Remoto: sem upload para destinos, mas ainda exigimos artefato
    // "arquivo unico" para o staging/download pelo cliente.
    final mustEnforceFileArtifact = hasDestinations || isRemoteCommand;

    if (mustEnforceFileArtifact) {
      final artifactType = await FileSystemEntity.type(
        backupHistory.backupPath,
      );
      if (artifactType == FileSystemEntityType.directory) {
        const errorMessage =
            'O backup resultou em uma pasta; os destinos configurados '
            'esperam um arquivo único. Ative compactação no agendamento ou '
            'remova os destinos até haver suporte a envio de pastas.';
        LoggerService.error(errorMessage);
        final failResult = await _failScheduledBackupAfterArtifactError(
          backupHistory: backupHistory,
          errorMessage: errorMessage,
          logStep: LogStepConstants.backupDirectoryUploadNotSupported,
          failure: const ValidationFailure(message: errorMessage),
        );
        return rd.Failure(failResult.exceptionOrNull()!);
      }
    }

    return rd.Success(
      _ScheduledBackupContext(
        schedule: schedule,
        destinations: destinations,
        backupHistory: backupHistory,
        tempBackupPath: tempBackupPath,
        isRemoteCommand: isRemoteCommand,
        effectiveRunId: effectiveRunId,
      ),
    );
  }

  Future<rd.Result<Duration>> _uploadScheduledBackupDestinations(
    _ScheduledBackupContext context,
  ) async {
    final schedule = context.schedule;
    final destinations = context.destinations;
    var backupHistory = context.backupHistory;
    final isRemoteCommand = context.isRemoteCommand;
    final hasDestinations = destinations.isNotEmpty;

    late final Duration uploadDuration;
    if (!isRemoteCommand) {
      if (hasDestinations) {
        _safeUpdateProgress(
          step: 'Enviando para destino',
          message: 'Enviando para destinos...',
          progress: 0.85,
        );
      }

      final uploadErrors = <String>[];
      final uploadDetails = <String>[];
      final confirmedDestinations = <BackupDestination>[];

      final canceledBeforeUpload = await _failIfCancellationRequested(
        schedule: schedule,
        backupHistory: backupHistory,
      );
      if (canceledBeforeUpload != null) {
        return rd.Failure(canceledBeforeUpload.exceptionOrNull()!);
      }

      final missingArtifactResultBeforeUpload = await _failIfArtifactMissing(
        backupHistory,
      );
      if (missingArtifactResultBeforeUpload != null) {
        return rd.Failure(missingArtifactResultBeforeUpload.exceptionOrNull()!);
      }

      final uploadStopwatch = Stopwatch()..start();
      final backupIdForPath = schedule.databaseType == DatabaseType.sybase
          ? backupHistory.id
          : null;
      // Aplica timeout global ao ciclo de upload para evitar que destinos
      // travados (FTP lento, Drive offline) mantenham o backup pendurado
      // indefinidamente. Em timeout, mantemos as confirmações recebidas.
      List<rd.Result<void>> sendResults;
      var uploadTimedOut = false;
      final reports =
          <String, ({int attempts, Duration elapsed, bool confirmed})>{};
      final progress = _createThrottledUploadProgressCallback(
        destinations.length,
      );
      bool stopped() =>
          uploadTimedOut || _cancelRequestedSchedules.contains(schedule.id);
      try {
        sendResults = await _destinationOrchestrator
            .uploadToAllDestinations(
              sourceFilePath: backupHistory.backupPath,
              destinations: destinations,
              isCancelled: stopped,
              backupId: backupIdForPath,
              onProgress: (value, [step]) {
                if (!stopped()) progress(value, step);
              },
              onDelivery: (id, attempts, elapsed, confirmed) {
                if (uploadTimedOut) return;
                reports[id] = (
                  attempts: attempts,
                  elapsed: elapsed,
                  confirmed: confirmed,
                );
              },
            )
            .timeout(_uploadTimeout);
      } on TimeoutException {
        uploadTimedOut = true;
        LoggerService.error(
          'Upload para destinos excedeu o timeout de '
          '${_uploadTimeout.inMinutes} minutos para ${schedule.name}',
        );
        sendResults = List.generate(
          destinations.length,
          (index) => (reports[destinations[index].id]?.confirmed ?? false)
              ? const rd.Success(())
              : rd.Failure(
                  BackupFailure(
                    message:
                        'Upload excedeu timeout de ${_uploadTimeout.inMinutes} '
                        'minutos. Verifique conectividade ou aumente '
                        'uploadTimeout no scheduler.',
                    code: FailureCodes.uploadFailed,
                  ),
                ),
        );
      }
      uploadStopwatch.stop();
      uploadDuration = uploadStopwatch.elapsed;
      if (hasDestinations) {
        final deliveries = <DestinationDelivery>[];
        for (final (index, dest) in destinations.indexed) {
          final report = reports[dest.id];
          final confirmed =
              sendResults.length == destinations.length &&
              sendResults[index].isSuccess();
          deliveries.add(
            DestinationDelivery(
              id: dest.id,
              name: dest.name,
              attempts: report?.attempts ?? (confirmed ? 1 : 0),
              elapsedMs:
                  (uploadTimedOut && report != null && !confirmed
                          ? uploadDuration
                          : report?.elapsed ?? Duration.zero)
                      .inMilliseconds,
              confirmed: confirmed,
              bytes: backupHistory.fileSize,
            ),
          );
        }
        final metrics =
            backupHistory.metrics ??
            BackupMetrics.forDelivery(
              backupType: backupHistory.backupType,
              fileSize: backupHistory.fileSize,
            );
        backupHistory = backupHistory.copyWith(
          metrics: metrics.copyWith(
            uploadDuration: uploadDuration,
            deliveries: deliveries,
          ),
        );
        context.backupHistory = backupHistory;
      }
      _metricsCollector?.recordHistogram(
        ObservabilityMetrics.destinationUploadDurationMs,
        uploadDuration.inMilliseconds.toDouble(),
      );

      final cancelled = await _failIfCancellationRequested(
        schedule: schedule,
        backupHistory: backupHistory,
      );
      if (cancelled != null) return rd.Failure(cancelled.exceptionOrNull()!);

      // Se faltar ou sobrar um resultado, a associação por índice é incerta.
      if (sendResults.length != destinations.length) {
        final mismatch =
            'Resultados de envio inconsistentes '
            '(${sendResults.length} para ${destinations.length} destinos). '
            'Não foi possível confirmar os envios.';
        uploadErrors.add(mismatch);
        uploadDetails.add(mismatch);
      } else {
        for (var index = 0; index < sendResults.length; index++) {
          final destination = destinations[index];
          final sendResult = sendResults[index];
          sendResult.fold(
            (_) {
              confirmedDestinations.add(destination);
            },
            (failure) {
              _metricsCollector?.incrementCounter(
                ObservabilityMetrics.destinationUploadFailureTotal,
              );
              final errorMessage =
                  'Falha ao enviar para ${destination.name}: '
                  '${_failureMessage(failure)}';
              uploadErrors.add(errorMessage);
              uploadDetails.add(
                'Destino: ${destination.name} (${destination.id})\n'
                '${failureDiagnostics(failure)}',
              );
              LoggerService.error(errorMessage, failure);
            },
          );
        }
      }

      if (uploadTimedOut && uploadErrors.isEmpty) {
        uploadErrors.add('Prazo global excedido ao finalizar as entregas.');
      }
      if (uploadErrors.isNotEmpty) {
        final errorMessage = uploadErrors.join('\n');
        final finishedAt = DateTime.now();
        final failedHistory = backupHistory.copyWith(
          status: BackupStatus.error,
          errorMessage:
              'Backup concluído na pasta temporária, mas falhou ao enviar '
              'para destinos:\n$errorMessage',
          finishedAt: finishedAt,
          durationSeconds: finishedAt
              .difference(backupHistory.startedAt)
              .inSeconds,
        );
        final updateResult = await _backupHistoryRepository
            .updateHistoryAndLogIfRunning(
              history: failedHistory,
              logStep: LogStepConstants.uploadFailed,
              logDetails: uploadDetails.join('\n\n'),
              logLevel: LogLevel.error,
              logMessage:
                  'Falha ao enviar backup para destinos:\n$errorMessage',
            );
        updateResult.fold(
          (_) {},
          (e) => LoggerService.warning('Erro ao atualizar histórico e log: $e'),
        );

        await _notifyScheduledResult(failedHistory);

        final failure = BackupFailure(
          message: 'Falha ao enviar backup para destinos:\n$errorMessage',
          code: FailureCodes.uploadFailed,
        );
        LoggerService.error(
          'Backup marcado como erro devido a falhas no upload',
          failure,
        );

        _safeFailBackup(errorMessage);
        LoggerService.info(
          uploadTimedOut
              ? 'Retenção adiada em todos os destinos após timeout.'
              : 'Retenção adiada em ${destinations.length - confirmedDestinations.length} '
                    'destino(s) sem envio confirmado. Execução: ${backupHistory.id}',
        );
        if (!uploadTimedOut) {
          await _cleanOldBackupsForContext(
            context,
            confirmedDestinations: confirmedDestinations,
          );
        }
        return rd.Failure(failure);
      }

      if (hasDestinations) {
        _safeUpdateProgress(
          step: 'Enviando para destino',
          message: 'Upload para destinos concluído.',
          progress: 0.95,
        );
      }
    } else {
      uploadDuration = Duration.zero;
      LoggerService.info(
        'Origem remota: upload para destinos finais e e-mail de '
        'conclusao do servidor ignorados (ADR-001).',
      );
    }

    return rd.Success(uploadDuration);
  }

  Future<void> _notifyScheduledResult(BackupHistory history) async {
    try {
      final result = await _notificationService.notifyBackupComplete(history);
      result.fold(
        (sent) => LoggerService.info(
          'Notificação de backup ${sent ? "enviada" : "ignorada"} '
          '(execução ${history.id})',
        ),
        (_) =>
            LoggerService.warning('Falha ao notificar execução ${history.id}'),
      );
    } on Object {
      LoggerService.warning('Exceção ao notificar execução ${history.id}');
    }
  }

  Future<rd.Result<void>> _finalizeScheduledBackup({
    required _ScheduledBackupContext context,
    required Duration uploadDuration,
  }) async {
    final schedule = context.schedule;
    var backupHistory = context.backupHistory;
    final tempBackupPath = context.tempBackupPath;
    final isRemoteCommand = context.isRemoteCommand;
    final effectiveRunId = context.effectiveRunId;

    // Copiar para staging ANTES de deletar o arquivo temporário
    // para que o cliente possa baixar o arquivo
    String? stagingRelativePath;
    try {
      stagingRelativePath = await _transferStagingService?.copyToStaging(
        backupHistory.backupPath,
        schedule.id,
        remoteFolderKey: isRemoteCommand ? effectiveRunId : null,
      );
    } on Object catch (error) {
      LoggerService.warning(
        'Erro ao preparar transferência (${error.runtimeType}, execução $effectiveRunId)',
      );
    }

    final cancelled = await _failIfCancellationRequested(
      schedule: schedule,
      backupHistory: backupHistory,
    );
    if (cancelled != null) return cancelled;
    if (stagingRelativePath == null || stagingRelativePath.trim().isEmpty) {
      stagingRelativePath = null;
      if (isRemoteCommand) {
        const message =
            'Não foi possível disponibilizar o backup para download. '
            'O arquivo original foi mantido no servidor.';
        return _failScheduledBackupAfterArtifactError(
          backupHistory: backupHistory,
          errorMessage: message,
          logStep: LogStepConstants.stagingFailed,
          failure: const BackupFailure(
            message: message,
            code: FailureCodes.uploadFailed,
          ),
        );
      }
      LoggerService.warning(
        'Cópia auxiliar indisponível para download (execução $effectiveRunId)',
      );
    }
    final finishedAt = DateTime.now();
    backupHistory = backupHistory.copyWith(
      finishedAt: finishedAt,
      durationSeconds: finishedAt.difference(backupHistory.startedAt).inSeconds,
    );
    final completed = await _backupHistoryRepository.recordCompletedBackup(
      backupHistory,
    );
    if (completed.isError()) {
      const message =
          'Falha ao registrar a conclusão do backup. Arquivo preservado.';
      LoggerService.error(message, completed.exceptionOrNull());
      return _failScheduledBackupAfterArtifactError(
        backupHistory: backupHistory,
        errorMessage: message,
        logStep: LogStepConstants.backupError,
        failure: BackupFailure(
          message: message,
          code: FailureCodes.databaseError,
          originalError: completed.exceptionOrNull(),
        ),
      );
    }
    if (!isRemoteCommand) {
      await _notifyScheduledResult(backupHistory);
    }

    // O staging expira. Sem destino local configurado, preserve o original.
    if (context.destinations.isNotEmpty || isRemoteCommand) {
      await _deleteTempBackupArtifact(tempBackupPath);
    }

    final now = DateTime.now();
    final scheduleWithLastRun = schedule.copyWith(lastRunAt: now);
    final nextRunAt = _scheduleCalculator.getNextRunTime(scheduleWithLastRun);
    final updatedSchedule = scheduleWithLastRun.copyWith(
      nextRunAt: nextRunAt,
    );
    await _scheduleRepository.update(updatedSchedule);

    LoggerService.info(
      'Próxima execução de ${schedule.name} agendada para: $nextRunAt '
      '(baseado em lastRunAt: $now, tipo: ${schedule.scheduleType})',
    );

    final cleanupDuration = await _cleanOldBackupsForContext(
      context,
      confirmedDestinations: context.destinations,
    );

    final updatedMetrics = _mergeUploadAndCleanupMetrics(
      backupHistory.metrics,
      uploadDuration,
      cleanupDuration,
    );
    if (updatedMetrics != null) {
      final historyWithMetrics = backupHistory.copyWith(
        metrics: updatedMetrics,
      );
      final updateResult = await _backupHistoryRepository.update(
        historyWithMetrics,
      );
      updateResult.fold(
        (_) {},
        (e) => LoggerService.warning(
          'Erro ao atualizar métricas de upload/cleanup: $e',
        ),
      );
    }

    LoggerService.info('Backup agendado concluído: ${schedule.name}');

    final backupRunDurationMs = DateTime.now()
        .difference(backupHistory.startedAt)
        .inMilliseconds
        .toDouble();
    _metricsCollector?.recordHistogram(
      ObservabilityMetrics.backupRunDurationMs,
      backupRunDurationMs,
    );

    try {
      // Não anuncie o caminho temporário de um arquivo já excluído.
      final pathToSend =
          stagingRelativePath ??
          (context.destinations.isEmpty ? backupHistory.backupPath : null);
      _progressNotifier.completeBackup(
        message: 'Backup concluído com sucesso!',
        backupPath: pathToSend,
      );
    } on Object catch (e, s) {
      LoggerService.warning(
        'Erro ao atualizar progresso completeBackup',
        e,
        s,
      );
    }

    return const rd.Success(rd.unit);
  }

  Future<rd.Result<void>> _runScheduleWithLock(
    Schedule schedule, {
    ExecutionOrigin executionOrigin = ExecutionOrigin.local,
    String? runId,
  }) {
    if (_executionsSuspended) {
      return Future.value(
        const rd.Failure(
          ValidationFailure(
            message: 'Novas execuções bloqueadas durante encerramento ou atualização.',
          ),
        ),
      );
    }
    return _lock.run(
      schedule,
      executionOrigin: executionOrigin,
      runId: runId,
      execute: _executeScheduledBackup,
    );
  }

  /// Apaga o arquivo ou diretório temporário do backup. Operação
  /// best-effort: erros são logados mas não interrompem o fluxo. Antes
  /// vivia inline no `_executeScheduledBackup`; extrair facilita reuso
  /// caso outros caminhos precisem fazer cleanup.
  Future<void> _deleteTempBackupArtifact(String path) async {
    try {
      final entityType = FileSystemEntity.typeSync(path);
      switch (entityType) {
        case FileSystemEntityType.file:
          final tempFile = File(path);
          if (tempFile.existsSync()) {
            await tempFile.delete();
            LoggerService.info('Arquivo temporário deletado: $path');
          }
        case FileSystemEntityType.directory:
          final tempDir = Directory(path);
          if (tempDir.existsSync()) {
            await tempDir.delete(recursive: true);
            LoggerService.info('Diretório temporário deletado: $path');
          }
        default:
          LoggerService.debug(
            'Arquivo temporário não encontrado para exclusão: $path',
          );
      }
    } on Object catch (e) {
      LoggerService.warning('Erro ao deletar arquivo temporário: $e');
    }
  }

  Future<rd.Result<void>?> _failIfCancellationRequested({
    required Schedule schedule,
    BackupHistory? backupHistory,
  }) {
    return _failures.failIfCancellationRequested(
      schedule: schedule,
      backupHistory: backupHistory,
    );
  }

  Future<Duration> _cleanOldBackupsForContext(
    _ScheduledBackupContext context, {
    required List<BackupDestination> confirmedDestinations,
  }) async {
    if (context.isRemoteCommand || confirmedDestinations.isEmpty) {
      return Duration.zero;
    }

    final cleanupStopwatch = Stopwatch()..start();
    final cleanupResult = await _cleanupService.cleanOldBackups(
      destinations: confirmedDestinations,
      backupHistoryId: context.backupHistory.id,
      schedule: context.schedule,
    );
    cleanupResult.fold(
      (_) {},
      (failure) => LoggerService.warning(
        'Limpeza de retenção incompleta após '
        '${context.schedule.name}: ${_failureMessage(failure)}',
      ),
    );
    cleanupStopwatch.stop();
    return cleanupStopwatch.elapsed;
  }

  Future<List<BackupDestination>> _getDestinations(List<String> ids) async {
    if (ids.isEmpty) return [];
    final result = await _destinationRepository.getByIds(ids);
    return result.fold(
      (list) => list,
      (_) => <BackupDestination>[],
    );
  }

  /// Runs the scheduled backup immediately. Used both by local UI (Run now)
  /// and by remote client (ScheduleMessageHandler). Same flow in both cases;
  /// when triggered remotely, progress is streamed to the client via BackupProgressProvider.
  @override
  Future<rd.Result<void>> executeNow(
    String scheduleId, {
    ExecutionOrigin executionOrigin = ExecutionOrigin.local,
    String? runId,
  }) async {
    if (_executionsSuspended) {
      return const rd.Failure(
        ValidationFailure(
          message:
              'Novas execuções bloqueadas durante encerramento ou atualização.',
        ),
      );
    }
    final result = await _scheduleRepository.getById(scheduleId);

    return result.fold(
      (schedule) async => _runScheduleWithLock(
        schedule,
        executionOrigin: executionOrigin,
        runId: runId,
      ),
      rd.Failure.new,
    );
  }

  @override
  Future<rd.Result<void>> cancelExecution(String scheduleId) async {
    if (scheduleId.isEmpty) {
      return const rd.Failure(
        ValidationFailure(
          message: 'ID do agendamento nao pode ser vazio',
          code: FailureCodes.validationFailed,
        ),
      );
    }

    if (!_executingSchedules.contains(scheduleId)) {
      return const rd.Failure(
        ValidationFailure(
          message: 'Não há backup em execução para este schedule',
          code: FailureCodes.scheduleNotFound,
        ),
      );
    }

    _cancelRequestedSchedules.add(scheduleId);

    // Mata o processo do SGBD imediatamente em vez de esperar o próximo
    // checkpoint do `_failIfCancellationRequested`. Sem isso, um backup
    // travado em `pg_basebackup` ou `dbbackup` continuaria rodando até
    // terminar sozinho, ignorando o pedido de cancelamento.
    final historyId = _runningHistoryIds[scheduleId];
    final cancellationService = _cancellationService;
    if (historyId != null && cancellationService != null) {
      LoggerService.info(
        'Cancelando processo do backup historyId=$historyId '
        '(scheduleId=$scheduleId) via IBackupCancellationService',
      );
      cancellationService.cancelByHistoryId(historyId);
    } else {
      LoggerService.info(
        'Cancelamento marcado para scheduleId=$scheduleId. Processo '
        'do SGBD será interrompido no próximo checkpoint '
        '(historyId ou IBackupCancellationService indisponível).',
      );
    }

    return const rd.Success(rd.unit);
  }

  @override
  Future<rd.Result<void>> cancelRun(String scheduleId, String runId) {
    if (_lock.runningRunIds[scheduleId] != runId) {
      return Future.value(
        const rd.Failure(
          ValidationFailure(
            message: 'A execução indicada não está mais ativa. Nenhum outro backup foi cancelado.',
          ),
        ),
      );
    }
    // No await between identity validation and marking cancellation.
    return cancelExecution(scheduleId);
  }

  @override
  Future<rd.Result<void>> refreshSchedule(String scheduleId) async {
    final result = await _scheduleRepository.getById(scheduleId);

    return result.fold((schedule) async {
      final nextRunAt = _scheduleCalculator.getNextRunTime(schedule);
      if (nextRunAt != null) {
        await _scheduleRepository.update(
          schedule.copyWith(nextRunAt: nextRunAt),
        );
      }
      return const rd.Success(rd.unit);
    }, rd.Failure.new);
  }

  @override
  bool get isRunning => _isRunning;

  /// Reporta falha ao progress notifier de forma resiliente. Centraliza o
  /// padrão `try { _progressNotifier.failBackup(msg); } catch ...` que
  /// antes era repetido em 4+ pontos do `_executeScheduledBackup`.
  void _safeFailBackup(String message) {
    _failures.safeFailBackup(message);
  }

  void _safeUpdateProgress({
    required String step,
    required String message,
    double? progress,
  }) {
    _failures.safeUpdateProgress(
      step: step,
      message: message,
      progress: progress,
    );
  }

  Future<bool> _checkWritePermission(Directory directory) =>
      DirectoryPermissionCheck.hasWritePermission(directory);

  BackupMetrics? _mergeUploadAndCleanupMetrics(
    BackupMetrics? base,
    Duration uploadDuration,
    Duration cleanupDuration,
  ) {
    if (base == null) return null;
    return base.copyWith(
      uploadDuration: uploadDuration,
      cleanupDuration: cleanupDuration,
    );
  }

  Future<rd.Result<void>?> _failIfArtifactMissing(
    BackupHistory backupHistory,
  ) {
    return _failures.failIfArtifactMissing(backupHistory);
  }

  Future<rd.Result<void>> _failScheduledBackupAfterArtifactError({
    required BackupHistory backupHistory,
    required String errorMessage,
    required String logStep,
    required Failure failure,
  }) {
    return _failures.failScheduledBackupAfterArtifactError(
      backupHistory: backupHistory,
      errorMessage: errorMessage,
      logStep: logStep,
      failure: failure,
    );
  }

  static const _progressThrottleInterval = Duration(milliseconds: 250);
  static const _progressMinChangePercent = 2.0;

  void Function(double, [String?]) _createThrottledUploadProgressCallback(
    int totalDestinations,
  ) {
    DateTime? lastUpdateTime;
    var lastProgress = -1.0;

    void onProgress(double p, [String? stepOverride]) {
      try {
        final now = DateTime.now();
        final progress = 0.85 + p * 0.10;
        final pct = (p * 100).toInt();
        final shouldUpdate =
            lastUpdateTime == null ||
            (stepOverride?.endsWith('confirmado') ?? false) ||
            p >= 0.99 ||
            p <= 0 ||
            now.difference(lastUpdateTime!) >= _progressThrottleInterval ||
            (p - lastProgress).abs() * 100 >= _progressMinChangePercent;

        if (!shouldUpdate) return;

        lastUpdateTime = now;
        lastProgress = p;

        var step = stepOverride ?? 'Enviando para destino';
        if (totalDestinations > 1) {
          step = 'Enviando para $totalDestinations destinos: $step';
        }
        final message = '$step · total $pct%';

        _progressNotifier.updateProgress(
          step: 'Enviando para destino',
          message: message,
          progress: progress,
        );
      } on Object catch (e, s) {
        LoggerService.debug('Erro ao atualizar progresso: $e', e, s);
      }
    }

    return onProgress;
  }

  /// Aguarda todos os backups em execução terminarem.
  ///
  /// Útil para graceful shutdown - garante que backups em andamento
  /// tenham chance de completar antes do serviço encerrar.
  ///
  /// [timeout] Tempo máximo para aguardar (padrão: 5 minutos).
  /// Retorna `true` se todos os backups terminaram, `false` se timeout.
  @override
  Future<bool> waitForRunningBackups({
    Duration timeout = const Duration(minutes: 5),
  }) async {
    if (_executingSchedules.isEmpty) {
      LoggerService.info('✅ Nenhum backup em execução');
      return true;
    }

    LoggerService.info(
      '⏳ Aguardando ${_executingSchedules.length} backup(s) em execução '
      '(timeout: ${timeout.inSeconds}s)',
    );
    LoggerService.info(
      'Schedules em execução: ${_executingSchedules.join(', ')}',
    );

    final startTime = DateTime.now();
    const checkInterval = Duration(seconds: 2);
    const progressLogInterval = Duration(seconds: 10);
    var lastProgressLog = startTime;

    while (_executingSchedules.isNotEmpty) {
      final elapsed = DateTime.now().difference(startTime);

      if (elapsed >= timeout) {
        final remaining = _executingSchedules.toList();
        LoggerService.warning(
          '⚠️ Timeout atingido aguardando backups. '
          '${remaining.length} schedule(s) ainda em execução: ${remaining.join(', ')}',
        );
        return false;
      }

      // Bug histórico: usar `elapsed.inSeconds % 10 == 0` dependia de
      // que a checagem caísse exatamente no segundo 10/20/30, o que com
      // `checkInterval=2s` podia ser pulado (10 → próximo tick em 12s).
      // Agora rastreamos timestamp do último log e comparamos diferença.
      final now = DateTime.now();
      if (now.difference(lastProgressLog) >= progressLogInterval) {
        lastProgressLog = now;
        LoggerService.info(
          '⏳ Aguardando... ${_executingSchedules.length} restante '
          '(${elapsed.inSeconds}s / ${timeout.inSeconds}s)',
        );
      }

      await Future.delayed(checkInterval);
    }

    final totalElapsed = DateTime.now().difference(startTime);
    LoggerService.info(
      '✅ Todos os backups concluídos em ${totalElapsed.inSeconds}s',
    );
    return true;
  }
}

class _ScheduledBackupContext {
  _ScheduledBackupContext({
    required this.schedule,
    required this.destinations,
    required this.backupHistory,
    required this.tempBackupPath,
    required this.isRemoteCommand,
    required this.effectiveRunId,
  });

  final Schedule schedule;
  final List<BackupDestination> destinations;
  BackupHistory backupHistory;
  final String tempBackupPath;
  final bool isRemoteCommand;
  final String effectiveRunId;
}

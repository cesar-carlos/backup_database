import 'dart:async';
import 'dart:io';

import 'package:backup_database/application/services/backup_orchestrator_service.dart';
import 'package:backup_database/application/services/scheduler_service.dart';
import 'package:backup_database/core/constants/backup_constants.dart';
import 'package:backup_database/core/constants/log_step_constants.dart';
import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/entities/backup_history.dart';
import 'package:backup_database/domain/entities/backup_log.dart';
import 'package:backup_database/domain/entities/backup_progress_snapshot.dart';
import 'package:backup_database/domain/entities/disk_space_info.dart';
import 'package:backup_database/domain/entities/execution_origin.dart';
import 'package:backup_database/domain/entities/schedule.dart';
import 'package:backup_database/domain/repositories/i_backup_destination_repository.dart';
import 'package:backup_database/domain/repositories/i_backup_history_repository.dart';
import 'package:backup_database/domain/repositories/i_schedule_repository.dart';
import 'package:backup_database/domain/services/i_backup_cleanup_service.dart';
import 'package:backup_database/domain/services/i_backup_progress_notifier.dart';
import 'package:backup_database/domain/services/i_destination_orchestrator.dart';
import 'package:backup_database/domain/services/i_license_policy_service.dart';
import 'package:backup_database/domain/services/i_notification_service.dart';
import 'package:backup_database/domain/services/i_schedule_calculator.dart';
import 'package:backup_database/domain/services/i_storage_checker.dart';
import 'package:backup_database/domain/services/i_transfer_staging_service.dart';
import 'package:backup_database/infrastructure/external/process/process_service.dart';
import 'package:backup_database/infrastructure/transfer_staging_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path/path.dart' as p;
import 'package:result_dart/result_dart.dart' as rd;

class _MockStorageChecker extends Mock implements IStorageChecker {}

class _MockScheduleRepository extends Mock implements IScheduleRepository {}

class _MockDestinationRepository extends Mock
    implements IBackupDestinationRepository {}

class _MockBackupHistoryRepository extends Mock
    implements IBackupHistoryRepository {}

class _MockBackupOrchestratorService extends Mock
    implements BackupOrchestratorService {}

class _MockDestinationOrchestrator extends Mock
    implements IDestinationOrchestrator {}

class _MockBackupCleanupService extends Mock implements IBackupCleanupService {}

class _MockNotificationService extends Mock implements INotificationService {}

class _MockScheduleCalculator extends Mock implements IScheduleCalculator {}

class _MockBackupProgressNotifier extends Mock
    implements IBackupProgressNotifier {}

class _MockProcessService extends Mock implements ProcessService {}

class _MockLicensePolicyService extends Mock implements ILicensePolicyService {}

class _MockTransferStagingService extends Mock
    implements ITransferStagingService {}

void main() {
  late _MockScheduleRepository scheduleRepository;
  late _MockDestinationRepository destinationRepository;
  late _MockBackupHistoryRepository backupHistoryRepository;
  late _MockBackupOrchestratorService backupOrchestratorService;
  late _MockDestinationOrchestrator destinationOrchestrator;
  late _MockBackupCleanupService cleanupService;
  late _MockNotificationService notificationService;
  late _MockScheduleCalculator scheduleCalculator;
  late _MockBackupProgressNotifier progressNotifier;
  late _MockStorageChecker storageChecker;
  late _MockProcessService processService;
  late _MockLicensePolicyService licensePolicyService;
  late SchedulerService service;
  late Directory tempDir;

  const scheduleId = 'schedule-1';

  setUpAll(() {
    registerFallbackValue(
      Schedule(
        id: 'fallback-schedule',
        name: 'Fallback',
        databaseConfigId: 'db-fallback',
        databaseType: DatabaseType.sqlServer,
        scheduleType: ScheduleType.daily.name,
        scheduleConfig: '{"hour": 0, "minute": 0}',
        destinationIds: const [],
        backupFolder: r'C:\temp',
      ),
    );
    registerFallbackValue(
      BackupHistory(
        id: 'fallback-history',
        scheduleId: 'fallback-schedule',
        databaseName: 'Fallback',
        databaseType: DatabaseType.sqlServer.name,
        backupPath: r'C:\temp\fallback.bak',
        fileSize: 1,
        status: BackupStatus.running,
        startedAt: DateTime(2026),
      ),
    );
    registerFallbackValue(
      BackupDestination(
        id: 'fallback-destination',
        name: 'Destino',
        type: DestinationType.local,
        config: '{"path":"C:/tmp"}',
      ),
    );
    registerFallbackValue(
      BackupLog(
        backupHistoryId: 'fallback-history',
        level: LogLevel.info,
        category: LogCategory.execution,
        message: 'fallback',
      ),
    );
  });

  Schedule buildSchedule() {
    return Schedule(
      id: scheduleId,
      name: 'Backup Diario',
      databaseConfigId: 'db-1',
      databaseType: DatabaseType.sqlServer,
      scheduleType: ScheduleType.daily.name,
      scheduleConfig: '{"hour": 0, "minute": 0}',
      destinationIds: const [],
      backupFolder: tempDir.path,
    );
  }

  BackupHistory buildHistory() {
    return BackupHistory(
      id: 'history-1',
      scheduleId: scheduleId,
      databaseName: 'Backup Diario',
      databaseType: DatabaseType.sqlServer.name,
      backupPath: r'C:\temp\backup.bak',
      fileSize: 1024,
      status: BackupStatus.success,
      startedAt: DateTime.now().subtract(const Duration(seconds: 5)),
    );
  }

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('scheduler_service_test_');

    scheduleRepository = _MockScheduleRepository();
    destinationRepository = _MockDestinationRepository();
    backupHistoryRepository = _MockBackupHistoryRepository();
    when(() => backupHistoryRepository.update(any())).thenAnswer(
      (invocation) async =>
          rd.Success(invocation.positionalArguments.single as BackupHistory),
    );
    when(
      () => backupHistoryRepository.updateHistoryAndLogIfRunning(
        history: any(named: 'history'),
        logStep: LogStepConstants.backupSuccess,
        logLevel: LogLevel.info,
        logMessage: any(named: 'logMessage'),
      ),
    ).thenAnswer(
      (call) async =>
          rd.Success(call.namedArguments[#history] as BackupHistory),
    );
    backupOrchestratorService = _MockBackupOrchestratorService();
    destinationOrchestrator = _MockDestinationOrchestrator();
    cleanupService = _MockBackupCleanupService();
    notificationService = _MockNotificationService();
    scheduleCalculator = _MockScheduleCalculator();
    progressNotifier = _MockBackupProgressNotifier();
    storageChecker = _MockStorageChecker();
    processService = _MockProcessService();

    when(
      () => storageChecker.checkSpace(any()),
    ).thenAnswer(
      (_) async => const rd.Success(
        DiskSpaceInfo(
          totalBytes: 10 * 1024 * 1024 * 1024,
          freeBytes: 5 * 1024 * 1024 * 1024,
          usedBytes: 5 * 1024 * 1024 * 1024,
          usedPercentage: 50,
        ),
      ),
    );
    when(() => processService.cancelByTag(any())).thenReturn(null);
    // Stubs do progress notifier que o SchedulerService agora invoca
    // sempre que executa um backup local (antes só o socket handler
    // chamava `tryStartBackup`). Fornecer defaults aqui mantém os testes
    // de cenário focados em validar a lógica do scheduler, não o
    // notifier.
    when(() => progressNotifier.tryStartBackup(any())).thenReturn(true);
    when(() => progressNotifier.setCurrentBackupName(any())).thenReturn(null);
    when(
      () => progressNotifier.updateProgress(
        step: any(named: 'step'),
        message: any(named: 'message'),
        progress: any(named: 'progress'),
      ),
    ).thenReturn(null);
    when(() => progressNotifier.failBackup(any())).thenReturn(null);
    when(
      () => progressNotifier.completeBackup(
        message: any(named: 'message'),
        backupPath: any(named: 'backupPath'),
      ),
    ).thenReturn(null);

    licensePolicyService = _MockLicensePolicyService();
    when(
      () => licensePolicyService.validateExecutionCapabilities(
        any(),
        any(),
      ),
    ).thenAnswer((_) async => const rd.Success(rd.unit));
    when(
      () => backupHistoryRepository.reconcileStaleRunning(
        maxAge: BackupConstants.staleRunningBackupMaxAge,
      ),
    ).thenAnswer((_) async => const rd.Success(0));

    service = SchedulerService(
      scheduleRepository: scheduleRepository,
      destinationRepository: destinationRepository,
      backupHistoryRepository: backupHistoryRepository,
      backupOrchestratorService: backupOrchestratorService,
      destinationOrchestrator: destinationOrchestrator,
      cleanupService: cleanupService,
      notificationService: notificationService,
      scheduleCalculator: scheduleCalculator,
      progressNotifier: progressNotifier,
      storageChecker: storageChecker,
      licensePolicyService: licensePolicyService,
    );
  });

  tearDown(() {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  test('progress is exposed only for the active schedule and run', () async {
    const snapshot = BackupProgressSnapshot(
      step: 'Compactando',
      message: 'Compressing',
      progress: 0.6,
    );
    final entered = Completer<void>();
    final pending = Completer<rd.Result<BackupHistory>>();
    when(() => progressNotifier.currentSnapshot).thenReturn(snapshot);
    when(() => scheduleRepository.getById(scheduleId))
        .thenAnswer((_) async => rd.Success(buildSchedule()));
    when(
      () => backupOrchestratorService.executeBackup(
        schedule: any(named: 'schedule'),
        outputDirectory: any(named: 'outputDirectory'),
        scheduledOrigin: ExecutionOrigin.local,
      ),
    ).thenAnswer((_) {
      entered.complete();
      return pending.future;
    });
    expect(service.progressForRun(scheduleId, 'active'), isNull);
    final work = service.executeNow(scheduleId, runId: 'active');
    await entered.future;
    expect(service.progressForRun(scheduleId, 'active'), same(snapshot));
    expect(service.progressForRun(scheduleId, 'old'), isNull);
    expect(service.progressForRun('other-schedule', 'active'), isNull);
    pending.complete(const rd.Failure(DatabaseFailure(message: 'failed')));
    await work;
    expect(service.progressForRun(scheduleId, 'active'), isNull);
  });

  group('SchedulerService concurrency and cancellation', () {
    test(
      'shutdown rejects new local and remote executions before lookup',
      () async {
        service.suspendExecutions();
        for (final origin in ExecutionOrigin.values) {
          expect(
            (await service.executeNow(
              scheduleId,
              executionOrigin: origin,
            )).isError(),
            isTrue,
          );
        }
        verifyNever(() => scheduleRepository.getById(any()));
      },
    );

    test('shutdown also rejects a lookup already in flight', () async {
      final pending = Completer<rd.Result<Schedule>>();
      when(() => scheduleRepository.getById(scheduleId))
          .thenAnswer((_) => pending.future);
      final execution = service.executeNow(scheduleId);
      service.suspendExecutions();
      pending.complete(rd.Success(buildSchedule()));
      expect((await execution).isError(), isTrue);
      verifyZeroInteractions(backupOrchestratorService);
    });

    test('ordinary pause and install recovery allow manual lookup', () async {
      when(() => scheduleRepository.getById(scheduleId)).thenAnswer(
        (_) async => const rd.Failure(ValidationFailure(message: 'not found')),
      );
      service.stop();
      await service.executeNow(scheduleId);
      service.suspendExecutions();
      service.resumeExecutions();
      await service.executeNow(scheduleId);
      verify(() => scheduleRepository.getById(scheduleId)).called(2);
    });
    test('isExecutingBackup is false when idle', () {
      expect(service.isExecutingBackup, isFalse);
    });

    test('rejects second executeNow while first is running', () async {
      final schedule = buildSchedule();
      final backupCompleter = Completer<rd.Result<BackupHistory>>();

      when(
        () => scheduleRepository.getById(scheduleId),
      ).thenAnswer((_) async => rd.Success(schedule));
      when(
        () => backupOrchestratorService.executeBackup(
          schedule: any(named: 'schedule'),
          outputDirectory: any(named: 'outputDirectory'),
          scheduledOrigin: ExecutionOrigin.local,
        ),
      ).thenAnswer((_) => backupCompleter.future);

      final firstExecution = service.executeNow(scheduleId);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final secondResult = await service.executeNow(scheduleId);

      expect(secondResult.isError(), isTrue);
      expect(
        secondResult.exceptionOrNull().toString(),
        contains('Já existe um backup em execução'),
      );

      backupCompleter.complete(
        const rd.Failure(DatabaseFailure(message: 'falha forçada')),
      );
      await firstExecution;
    });

    test(
      'scoped cancellation refuses a stale run for the same schedule',
      () async {
        final pending = Completer<rd.Result<BackupHistory>>();
        when(() => scheduleRepository.getById(scheduleId))
            .thenAnswer((_) async => rd.Success(buildSchedule()));
        when(
          () => backupOrchestratorService.executeBackup(
            schedule: any(named: 'schedule'),
            outputDirectory: any(named: 'outputDirectory'),
            scheduledOrigin: ExecutionOrigin.local,
          ),
        ).thenAnswer((_) => pending.future);
        final running = service.executeNow(scheduleId, runId: 'new-run');
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(
          (await service.cancelRun(scheduleId, 'old-run')).isError(),
          isTrue,
        );
        expect(service.isExecutingBackup, isTrue);
        expect(
          (await service.cancelRun(scheduleId, 'new-run')).isSuccess(),
          isTrue,
        );
        pending.complete(
          const rd.Failure(DatabaseFailure(message: 'cancelled')),
        );
        await running;
        expect(
          (await service.cancelRun(scheduleId, 'new-run')).isError(),
          isTrue,
        );
      },
    );

    test(
      'cancelExecution marks running schedule and execution ends as cancelled',
      () async {
        final schedule = buildSchedule();
        final history = buildHistory();
        final backupCompleter = Completer<rd.Result<BackupHistory>>();

        when(
          () => scheduleRepository.getById(scheduleId),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(
          () => backupOrchestratorService.executeBackup(
            schedule: any(named: 'schedule'),
            outputDirectory: any(named: 'outputDirectory'),
            scheduledOrigin: ExecutionOrigin.local,
          ),
        ).thenAnswer((_) => backupCompleter.future);
        when(
          () => backupHistoryRepository.updateHistoryAndLogIfRunning(
            history: any(named: 'history'),
            logStep: any(named: 'logStep'),
            logLevel: LogLevel.warning,
            logMessage: any(named: 'logMessage'),
          ),
        ).thenAnswer((_) async => rd.Success(history));
        when(() => progressNotifier.failBackup(any())).thenReturn(null);

        final execution = service.executeNow(scheduleId);
        await Future<void>.delayed(const Duration(milliseconds: 50));

        final cancelResult = await service.cancelExecution(scheduleId);
        expect(cancelResult.isSuccess(), isTrue);

        backupCompleter.complete(rd.Success(history));
        final executionResult = await execution;

        expect(executionResult.isError(), isTrue);
        expect(
          executionResult.exceptionOrNull().toString(),
          contains('Backup cancelado pelo usuario'),
        );
        verify(
          () => backupHistoryRepository.updateHistoryAndLogIfRunning(
            history: any(named: 'history'),
            logStep: any(named: 'logStep'),
            logLevel: LogLevel.warning,
            logMessage: any(named: 'logMessage'),
          ),
        ).called(1);
        // PR-6: cancelamento agora delega para `cancelBackup` (em vez
        // de `failBackup`) para que `ScheduleMessageHandler` emita
        // `backupCancelled` distinto de `backupFailed`.
        verify(() => progressNotifier.cancelBackup(any())).called(1);
        verifyNever(() => progressNotifier.failBackup(any()));
      },
    );

    test('cancelExecution fails when schedule is not running', () async {
      final result = await service.cancelExecution(scheduleId);

      expect(result.isError(), isTrue);
      expect(
        result.exceptionOrNull().toString(),
        contains('Não há backup em execução'),
      );
    });

    test(
      'executeNow forwards Firebird schedule to BackupOrchestratorService',
      () async {
        final schedule = buildSchedule().copyWith(
          databaseType: DatabaseType.firebird,
        );
        Schedule? scheduleSeen;
        when(
          () => scheduleRepository.getById(scheduleId),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(
          () => backupOrchestratorService.executeBackup(
            schedule: any(named: 'schedule'),
            outputDirectory: any(named: 'outputDirectory'),
            scheduledOrigin: ExecutionOrigin.local,
          ),
        ).thenAnswer((invocation) async {
          scheduleSeen = invocation.namedArguments[#schedule] as Schedule;
          return const rd.Failure(
            ValidationFailure(message: 'early stop'),
          );
        });

        final result = await service.executeNow(scheduleId);

        expect(result.isError(), isTrue);
        expect(scheduleSeen, isNotNull);
        expect(scheduleSeen!.databaseType, DatabaseType.firebird);
        expect(scheduleSeen!.id, scheduleId);
      },
    );

    test(
      'executeNow propaga ValidationFailure de espaço insuficiente vinda '
      'do BackupOrchestratorService',
      () async {
        // A validação de espaço livre foi movida do SchedulerService
        // para o BackupOrchestratorService._estimateRequiredSpaceBytes
        // (usa tamanho real do banco × safetyFactor em vez do mínimo
        // fixo de 500 MB que dava false-positive em bancos grandes).
        // O teste agora valida apenas que o scheduler propaga
        // corretamente uma falha de validação retornada pelo orchestrator.
        final schedule = buildSchedule();

        when(
          () => scheduleRepository.getById(scheduleId),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(
          () => backupOrchestratorService.executeBackup(
            schedule: any(named: 'schedule'),
            outputDirectory: any(named: 'outputDirectory'),
            scheduledOrigin: ExecutionOrigin.local,
          ),
        ).thenAnswer(
          (_) async => const rd.Failure(
            ValidationFailure(
              message: 'Espaço livre insuficiente na pasta de backup',
            ),
          ),
        );

        final result = await service.executeNow(scheduleId);

        expect(result.isError(), isTrue);
        expect(
          result.exceptionOrNull().toString(),
          contains('Espaço livre insuficiente na pasta de backup'),
        );
      },
    );

    test(
      'executeNow skips upload when artifact is directory and schedule has '
      'destinations',
      () async {
        final artifactDir = Directory(
          '${tempDir.path}${Platform.pathSeparator}backup_dir',
        )..createSync();
        File(
          '${artifactDir.path}${Platform.pathSeparator}data.bin',
        ).writeAsStringSync('x');

        final destination = BackupDestination(
          id: 'dest-1',
          name: 'Local',
          type: DestinationType.local,
          config: '{"path":"D:/dest"}',
        );
        final schedule = buildSchedule().copyWith(
          destinationIds: [destination.id],
        );
        final startedAt = DateTime.now().subtract(const Duration(seconds: 2));
        final history = BackupHistory(
          id: 'history-dir',
          scheduleId: schedule.id,
          databaseName: schedule.name,
          databaseType: schedule.databaseType.name,
          backupPath: artifactDir.path,
          fileSize: 0,
          status: BackupStatus.running,
          startedAt: startedAt,
        );

        when(
          () => scheduleRepository.getById(scheduleId),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(
          () => destinationRepository.getByIds(any()),
        ).thenAnswer((_) async => rd.Success([destination]));
        when(
          () => backupOrchestratorService.executeBackup(
            schedule: any(named: 'schedule'),
            outputDirectory: any(named: 'outputDirectory'),
            scheduledOrigin: ExecutionOrigin.local,
          ),
        ).thenAnswer((_) async => rd.Success(history));
        when(
          () => backupHistoryRepository.updateHistoryAndLogIfRunning(
            history: any(named: 'history'),
            logStep: LogStepConstants.backupDirectoryUploadNotSupported,
            logLevel: LogLevel.error,
            logMessage: any(named: 'logMessage'),
            logDetails: any(named: 'logDetails'),
          ),
        ).thenAnswer((_) async => rd.Success(history));
        when(() => progressNotifier.failBackup(any())).thenReturn(null);

        final result = await service.executeNow(scheduleId);

        expect(result.isError(), isTrue);
        expect(
          result.exceptionOrNull().toString(),
          contains('pasta'),
        );
        verifyNever(
          () => destinationOrchestrator.uploadToAllDestinations(
            onDelivery: any(named: 'onDelivery'),
            sourceFilePath: any(named: 'sourceFilePath'),
            destinations: any(named: 'destinations'),
            isCancelled: any(named: 'isCancelled'),
            backupId: any(named: 'backupId'),
            onProgress: any(named: 'onProgress'),
          ),
        );
      },
    );
  });

  group('SchedulerService remoteCommand (ADR-001)', () {
    for (final scenario in ['unavailable', 'null', 'empty', 'exception']) {
      test(
        'should keep original and fail remote execution when staging is $scenario',
        () async {
          final staging = _MockTransferStagingService();
          when(
            () => staging.copyToStaging(
              any(),
              any(),
              remoteFolderKey: any(named: 'remoteFolderKey'),
            ),
          ).thenAnswer((_) async {
            if (scenario == 'exception') {
              throw const FileSystemException('copy failed');
            }
            return scenario == 'empty' ? ' ' : null;
          });
          final remoteService = SchedulerService(
            scheduleRepository: scheduleRepository,
            destinationRepository: destinationRepository,
            backupHistoryRepository: backupHistoryRepository,
            backupOrchestratorService: backupOrchestratorService,
            destinationOrchestrator: destinationOrchestrator,
            cleanupService: cleanupService,
            notificationService: notificationService,
            scheduleCalculator: scheduleCalculator,
            storageChecker: storageChecker,
            progressNotifier: progressNotifier,
            licensePolicyService: licensePolicyService,
            transferStagingService: scenario == 'unavailable' ? null : staging,
          );
          when(
            () => backupHistoryRepository.updateHistoryAndLogIfRunning(
              history: any(named: 'history'),
              logStep: LogStepConstants.stagingFailed,
              logLevel: LogLevel.error,
              logMessage: any(named: 'logMessage'),
              logDetails: any(named: 'logDetails'),
            ),
          ).thenAnswer(
            (call) async =>
                rd.Success(call.namedArguments[#history] as BackupHistory),
          );
          final destination = BackupDestination(
            id: 'dest-1',
            name: 'Local',
            type: DestinationType.local,
            config: '{"path":"D:/dest"}',
          );
          final schedule = buildSchedule().copyWith(
            destinationIds: [destination.id],
          );
          final backupPath =
              '${tempDir.path}${Platform.pathSeparator}remote.bak';
          final backupFile = File(backupPath)..writeAsStringSync('backup');
          final history = BackupHistory(
            id: 'history-remote',
            scheduleId: schedule.id,
            databaseName: schedule.name,
            databaseType: schedule.databaseType.name,
            backupPath: backupFile.path,
            fileSize: 1024,
            status: BackupStatus.success,
            startedAt: DateTime.now().subtract(const Duration(seconds: 3)),
          );

          when(
            () => scheduleRepository.getById(scheduleId),
          ).thenAnswer((_) async => rd.Success(schedule));
          when(
            () => backupOrchestratorService.executeBackup(
              schedule: any(named: 'schedule'),
              outputDirectory: any(named: 'outputDirectory'),
              notifyOnComplete: false,
              scheduledOrigin: ExecutionOrigin.remoteCommand,
            ),
          ).thenAnswer((_) async => rd.Success(history));
          when(
            () => scheduleCalculator.getNextRunTime(any()),
          ).thenReturn(DateTime.now().add(const Duration(days: 1)));
          when(
            () => scheduleRepository.update(any()),
          ).thenAnswer((_) async => rd.Success(schedule));

          final result = await remoteService.executeNow(
            scheduleId,
            executionOrigin: ExecutionOrigin.remoteCommand,
          );

          expect(result.isError(), isTrue);
          expect(await backupFile.readAsString(), 'backup');
          final failed =
              verify(
                    () => backupHistoryRepository.updateHistoryAndLogIfRunning(
                      history: captureAny(named: 'history'),
                      logStep: LogStepConstants.stagingFailed,
                      logLevel: LogLevel.error,
                      logMessage: any(named: 'logMessage'),
                      logDetails: any(named: 'logDetails'),
                    ),
                  ).captured.single
                  as BackupHistory;
          expect(failed.status, BackupStatus.error);
          expect(failed.backupPath, backupFile.path);
          verifyNever(
            () => progressNotifier.completeBackup(
              message: any(named: 'message'),
              backupPath: any(named: 'backupPath'),
            ),
          );
          verifyNever(
            () => destinationRepository.getByIds(any()),
          );
          verifyNever(
            () => destinationOrchestrator.uploadToAllDestinations(
              onDelivery: any(named: 'onDelivery'),
              sourceFilePath: any(named: 'sourceFilePath'),
              destinations: any(named: 'destinations'),
              isCancelled: any(named: 'isCancelled'),
              backupId: any(named: 'backupId'),
              onProgress: any(named: 'onProgress'),
            ),
          );
          verifyNever(
            () => notificationService.notifyBackupComplete(any()),
          );
          verifyNever(
            () => cleanupService.cleanOldBackups(
              destinations: any(named: 'destinations'),
              backupHistoryId: any(named: 'backupHistoryId'),
              schedule: any(named: 'schedule'),
            ),
          );
        },
      );
    }
    test(
      'executeNow uses provided runId for remoteCommand staging key',
      () async {
        const fixedRunId = 'schedule-1_aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee';
        final stagingMock = _MockTransferStagingService();
        when(
          () => stagingMock.copyToStaging(
            any(),
            any(),
            remoteFolderKey: any(named: 'remoteFolderKey'),
          ),
        ).thenAnswer((_) async => 'remote/$fixedRunId/remote.bak');

        final schedule = buildSchedule();
        final backupPath = '${tempDir.path}${Platform.pathSeparator}remote.bak';
        final backupFile = File(backupPath)..writeAsStringSync('backup');
        final history = BackupHistory(
          id: 'history-runid',
          scheduleId: schedule.id,
          databaseName: schedule.name,
          databaseType: schedule.databaseType.name,
          backupPath: backupFile.path,
          fileSize: 1024,
          status: BackupStatus.success,
          startedAt: DateTime.now().subtract(const Duration(seconds: 3)),
        );

        when(
          () => scheduleRepository.getById(scheduleId),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(
          () => backupOrchestratorService.executeBackup(
            schedule: any(named: 'schedule'),
            outputDirectory: any(named: 'outputDirectory'),
            notifyOnComplete: false,
            scheduledOrigin: ExecutionOrigin.remoteCommand,
          ),
        ).thenAnswer((_) async => rd.Success(history));
        when(
          () => scheduleCalculator.getNextRunTime(any()),
        ).thenReturn(DateTime.now().add(const Duration(days: 1)));
        when(
          () => scheduleRepository.update(any()),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(() => licensePolicyService.setRunContext(any())).thenReturn(null);
        when(() => licensePolicyService.clearRunContext()).thenReturn(null);

        final remoteService = SchedulerService(
          scheduleRepository: scheduleRepository,
          destinationRepository: destinationRepository,
          backupHistoryRepository: backupHistoryRepository,
          backupOrchestratorService: backupOrchestratorService,
          destinationOrchestrator: destinationOrchestrator,
          cleanupService: cleanupService,
          notificationService: notificationService,
          scheduleCalculator: scheduleCalculator,
          storageChecker: storageChecker,
          progressNotifier: progressNotifier,
          licensePolicyService: licensePolicyService,
          transferStagingService: stagingMock,
        );

        final result = await remoteService.executeNow(
          scheduleId,
          executionOrigin: ExecutionOrigin.remoteCommand,
          runId: fixedRunId,
        );

        expect(result.isSuccess(), isTrue);
        verify(
          () => stagingMock.copyToStaging(
            backupFile.path,
            scheduleId,
            remoteFolderKey: fixedRunId,
          ),
        ).called(1);
        verify(() => licensePolicyService.setRunContext(fixedRunId)).called(1);
      },
    );

    test(
      'executeNow copies remote staging under runId folder (integration)',
      () async {
        final transferBase = Directory(
          p.join(tempDir.path, 'transfer_staging'),
        )..createSync();
        final staging = TransferStagingService(
          transferBasePath: transferBase.path,
        );
        const fixedRunId = 'schedule-1_bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb';

        final schedule = buildSchedule();
        final backupPath = '${tempDir.path}${Platform.pathSeparator}x.bak';
        File(backupPath).writeAsStringSync('z');
        final history = BackupHistory(
          id: 'history-staging-int',
          scheduleId: schedule.id,
          databaseName: schedule.name,
          databaseType: schedule.databaseType.name,
          backupPath: backupPath,
          fileSize: 1,
          status: BackupStatus.success,
          startedAt: DateTime.now().subtract(const Duration(seconds: 1)),
        );

        when(
          () => scheduleRepository.getById(scheduleId),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(
          () => backupOrchestratorService.executeBackup(
            schedule: any(named: 'schedule'),
            outputDirectory: any(named: 'outputDirectory'),
            notifyOnComplete: false,
            scheduledOrigin: ExecutionOrigin.remoteCommand,
          ),
        ).thenAnswer((_) async => rd.Success(history));
        when(
          () => scheduleCalculator.getNextRunTime(any()),
        ).thenReturn(DateTime.now().add(const Duration(days: 1)));
        when(
          () => scheduleRepository.update(any()),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(() => licensePolicyService.setRunContext(any())).thenReturn(null);
        when(() => licensePolicyService.clearRunContext()).thenReturn(null);

        final remoteService = SchedulerService(
          scheduleRepository: scheduleRepository,
          destinationRepository: destinationRepository,
          backupHistoryRepository: backupHistoryRepository,
          backupOrchestratorService: backupOrchestratorService,
          destinationOrchestrator: destinationOrchestrator,
          cleanupService: cleanupService,
          notificationService: notificationService,
          scheduleCalculator: scheduleCalculator,
          storageChecker: storageChecker,
          progressNotifier: progressNotifier,
          licensePolicyService: licensePolicyService,
          transferStagingService: staging,
        );

        final result = await remoteService.executeNow(
          scheduleId,
          executionOrigin: ExecutionOrigin.remoteCommand,
          runId: fixedRunId,
        );

        expect(result.isSuccess(), isTrue);
        expect(await File(backupPath).exists(), isFalse);
        final staged = File(
          p.join(transferBase.path, 'remote', fixedRunId, 'x.bak'),
        );
        expect(await staged.readAsString(), 'z');
        verifyNever(() => notificationService.notifyBackupComplete(any()));
      },
    );
  });

  group('SchedulerService notifications', () {
    for (final scenario in [
      'success',
      'history-failure',
      'notification-failure',
    ]) {
      test(
        'should preserve the only copy and report the backup result on $scenario',
        () async {
          final schedule = buildSchedule();
          final backupPath = '${tempDir.path}${Platform.pathSeparator}ok.bak';
          final backupFile = File(backupPath)..writeAsStringSync('backup');
          final history = BackupHistory(
            id: 'history-ok',
            scheduleId: schedule.id,
            databaseName: schedule.name,
            databaseType: schedule.databaseType.name,
            backupPath: backupFile.path,
            fileSize: 1024,
            status: BackupStatus.success,
            startedAt: DateTime.now().subtract(const Duration(seconds: 5)),
          );

          when(
            () => scheduleRepository.getById(scheduleId),
          ).thenAnswer((_) async => rd.Success(schedule));
          when(
            () => backupOrchestratorService.executeBackup(
              schedule: any(named: 'schedule'),
              outputDirectory: any(named: 'outputDirectory'),
              scheduledOrigin: ExecutionOrigin.local,
            ),
          ).thenAnswer((_) async => rd.Success(history));
          when(
            () => notificationService.notifyBackupComplete(any()),
          ).thenAnswer((_) async => const rd.Success(true));
          when(
            () => destinationOrchestrator.uploadToAllDestinations(
              onDelivery: any(named: 'onDelivery'),
              sourceFilePath: any(named: 'sourceFilePath'),
              destinations: any(named: 'destinations'),
              isCancelled: any(named: 'isCancelled'),
              backupId: any(named: 'backupId'),
              onProgress: any(named: 'onProgress'),
            ),
          ).thenAnswer((invocation) async {
            final dests =
                invocation.namedArguments[#destinations]
                    as List<BackupDestination>;
            return List.generate(
              dests.length,
              (_) => const rd.Success(()),
            );
          });
          when(
            () => cleanupService.cleanOldBackups(
              destinations: any(named: 'destinations'),
              backupHistoryId: any(named: 'backupHistoryId'),
              schedule: any(named: 'schedule'),
            ),
          ).thenAnswer((_) async => const rd.Success(rd.unit));
          when(
            () => scheduleCalculator.getNextRunTime(any()),
          ).thenReturn(DateTime.now().add(const Duration(days: 1)));
          when(
            () => scheduleRepository.update(any()),
          ).thenAnswer((_) async => rd.Success(schedule));

          if (scenario == 'notification-failure') {
            when(() => notificationService.notifyBackupComplete(any()))
                .thenThrow(StateError('SMTP unavailable'));
          }
          if (scenario == 'history-failure') {
            when(
              () => backupHistoryRepository.updateHistoryAndLogIfRunning(
                history: any(named: 'history'),
                logStep: LogStepConstants.backupSuccess,
                logLevel: LogLevel.info,
                logMessage: any(named: 'logMessage'),
              ),
            ).thenAnswer(
              (_) async =>
                  const rd.Failure(DatabaseFailure(message: 'write failed')),
            );
            when(
              () => backupHistoryRepository.updateHistoryAndLogIfRunning(
                history: any(named: 'history'),
                logStep: LogStepConstants.backupError,
                logLevel: LogLevel.error,
                logMessage: any(named: 'logMessage'),
                logDetails: any(named: 'logDetails'),
              ),
            ).thenAnswer((_) async => rd.Success(history));
          }
          final result = await service.executeNow(scheduleId);

          expect(backupFile.existsSync(), isTrue);
          if (scenario == 'history-failure') {
            expect(result.isError(), isTrue);
            verifyNever(() => notificationService.notifyBackupComplete(any()));
            return;
          }
          expect(result.isSuccess(), isTrue);
          verifyInOrder([
            () => backupHistoryRepository.updateHistoryAndLogIfRunning(
              history: any(named: 'history'),
              logStep: LogStepConstants.backupSuccess,
              logLevel: LogLevel.info,
              logMessage: any(named: 'logMessage'),
            ),
            () => notificationService.notifyBackupComplete(history),
          ]);
          verifyNever(() => notificationService.notifyBackupComplete(any()));
          verify(() => licensePolicyService.setRunContext(any())).called(1);
          verify(() => licensePolicyService.clearRunContext()).called(1);
        },
      );
    }

    Future<void> checkFailedUpload(
      Future<List<rd.Result<void>>> Function() upload, {
      bool includeLocal = false,
      bool expectLocalCleanup = false,
      bool driveConfirmed = false,
      bool cancelled = false,
    }) async {
      final drive = BackupDestination(
        id: 'drive',
        name: 'Google Drive',
        type: DestinationType.googleDrive,
        config: '{"folderName":"Backups"}',
      );
      final local = BackupDestination(
        id: 'dest-1',
        name: 'Local',
        type: DestinationType.local,
        config: '{"path":"D:/dest"}',
      );
      final destinations = [drive, if (includeLocal) local];
      final schedule = buildSchedule().copyWith(
        destinationIds: destinations.map((d) => d.id).toList(),
      );
      final backupPath = '${tempDir.path}${Platform.pathSeparator}error.bak';
      final backupFile = File(backupPath)..writeAsStringSync('backup');
      final history = BackupHistory(
        id: 'history-error',
        scheduleId: schedule.id,
        databaseName: schedule.name,
        databaseType: schedule.databaseType.name,
        backupPath: backupFile.path,
        fileSize: 2048,
        status: BackupStatus.success,
        startedAt: DateTime.now().subtract(const Duration(seconds: 10)),
      );

      when(
        () => scheduleRepository.getById(scheduleId),
      ).thenAnswer((_) async => rd.Success(schedule));
      when(
        () => destinationRepository.getByIds(any()),
      ).thenAnswer((_) async => rd.Success(destinations));
      when(
        () => backupOrchestratorService.executeBackup(
          schedule: any(named: 'schedule'),
          outputDirectory: any(named: 'outputDirectory'),
          scheduledOrigin: ExecutionOrigin.local,
        ),
      ).thenAnswer((_) async => rd.Success(history));
      when(
        () => destinationOrchestrator.uploadToAllDestinations(
          onDelivery: any(named: 'onDelivery'),
          sourceFilePath: any(named: 'sourceFilePath'),
          destinations: any(named: 'destinations'),
          isCancelled: any(named: 'isCancelled'),
          backupId: any(named: 'backupId'),
          onProgress: any(named: 'onProgress'),
        ),
      ).thenAnswer((invocation) {
        if (driveConfirmed) {
          (invocation.namedArguments[#onDelivery]
              as void Function(String, int, Duration, bool))(
            'drive',
            1,
            const Duration(seconds: 1),
            true,
          );
        }
        return upload();
      });
      when(
        () => backupHistoryRepository.updateHistoryAndLogIfRunning(
          history: any(named: 'history'),
          logStep: any(named: 'logStep'),
          logLevel: LogLevel.error,
          logMessage: any(named: 'logMessage'),
          logDetails: any(named: 'logDetails'),
        ),
      ).thenAnswer((_) async => rd.Success(history));
      when(
        () => notificationService.notifyBackupComplete(any()),
      ).thenAnswer((_) async => const rd.Success(true));
      when(() => progressNotifier.failBackup(any())).thenReturn(null);
      when(
        () => backupHistoryRepository.updateHistoryAndLogIfRunning(
          history: any(named: 'history'),
          logStep: LogStepConstants.backupCancelled,
          logLevel: LogLevel.warning,
          logMessage: any(named: 'logMessage'),
        ),
      ).thenAnswer((_) async => rd.Success(history));
      when(
        () => cleanupService.cleanOldBackups(
          destinations: any(named: 'destinations'),
          backupHistoryId: any(named: 'backupHistoryId'),
          schedule: any(named: 'schedule'),
        ),
      ).thenAnswer((_) async => const rd.Success(rd.unit));

      final result = await service.executeNow(scheduleId);

      expect(result.isError(), isTrue);
      expect(backupFile.existsSync(), isTrue);
      verifyNever(
        () => backupHistoryRepository.updateHistoryAndLogIfRunning(
          history: any(named: 'history'),
          logStep: LogStepConstants.backupSuccess,
          logLevel: LogLevel.info,
          logMessage: any(named: 'logMessage'),
        ),
      );
      if (cancelled) {
        verify(
          () => backupHistoryRepository.updateHistoryAndLogIfRunning(
            history: any(named: 'history'),
            logStep: LogStepConstants.backupCancelled,
            logLevel: LogLevel.warning,
            logMessage: any(named: 'logMessage'),
          ),
        ).called(1);
        verifyNever(() => notificationService.notifyBackupComplete(any()));
        verifyNever(
          () => cleanupService.cleanOldBackups(
            destinations: any(named: 'destinations'),
            backupHistoryId: any(named: 'backupHistoryId'),
            schedule: any(named: 'schedule'),
          ),
        );
        return;
      }
      final capturedHistory =
          verify(
                () => notificationService.notifyBackupComplete(captureAny()),
              ).captured.single
              as BackupHistory;
      expect(capturedHistory.status, BackupStatus.error);
      expect(
        capturedHistory.errorMessage,
        contains('falhou ao enviar para destinos'),
      );
      if (driveConfirmed) {
        expect(capturedHistory.errorMessage, isNot(contains('Google Drive')));
        expect(capturedHistory.errorMessage, contains('Local'));
        expect(capturedHistory.metrics!.deliveries.map((d) => d.confirmed), [
          true,
          false,
        ]);
      }
      if (!expectLocalCleanup) {
        verifyNever(
          () => cleanupService.cleanOldBackups(
            destinations: any(named: 'destinations'),
            backupHistoryId: any(named: 'backupHistoryId'),
            schedule: any(named: 'schedule'),
          ),
        );
        return;
      }
      final cleaned = verify(
        () => cleanupService.cleanOldBackups(
          destinations: captureAny(named: 'destinations'),
          backupHistoryId: 'history-error',
          schedule: any(named: 'schedule'),
        ),
      ).captured.single;
      expect(cleaned, [local]);
    }

    const rejected = rd.Failure(ValidationFailure(message: 'invalid_grant'));
    test(
      'should notify once and skip cleanup when Drive rejects upload',
      () async {
        await checkFailedUpload(() async => [rejected]);
      },
    );

    test(
      'should clean only local when Drive fails and local succeeds',
      () async {
        await checkFailedUpload(
          () async => [rejected, const rd.Success(())],
          includeLocal: true,
          expectLocalCleanup: true,
        );
      },
    );

    test(
      'timeout reports only unfinished deliveries and skips retention',
      () async {
        await checkFailedUpload(
          () async => throw TimeoutException('timeout'),
          includeLocal: true,
          driveConfirmed: true,
        );
      },
    );

    test('should skip cleanup when upload times out', () async {
      await checkFailedUpload(() async => throw TimeoutException('timeout'));
    });

    test('should preserve the file when cancelled during upload', () async {
      await checkFailedUpload(() async {
        expect((await service.cancelExecution(scheduleId)).isSuccess(), isTrue);
        return [const rd.Success(())];
      }, cancelled: true);
    });

    test('should skip cleanup when upload results are incomplete', () async {
      await checkFailedUpload(
        () async => [const rd.Success(())],
        includeLocal: true,
      );
    });

    test(
      'executeNow skips disabled destinations for upload and cleanup',
      () async {
        final enabled = BackupDestination(
          id: 'dest-on',
          name: 'Local on',
          type: DestinationType.local,
          config: '{"path":"D:/on"}',
        );
        final disabled = BackupDestination(
          id: 'dest-off',
          name: 'Local off',
          type: DestinationType.local,
          enabled: false,
          config: '{"path":"D:/off"}',
        );
        final schedule = buildSchedule().copyWith(
          destinationIds: [enabled.id, disabled.id],
        );
        final backupPath = '${tempDir.path}${Platform.pathSeparator}ok.bak';
        final backupFile = File(backupPath)..writeAsStringSync('backup');
        final history = BackupHistory(
          id: 'history-disabled',
          scheduleId: schedule.id,
          databaseName: schedule.name,
          databaseType: schedule.databaseType.name,
          backupPath: backupFile.path,
          fileSize: 1024,
          status: BackupStatus.success,
          startedAt: DateTime.now().subtract(const Duration(seconds: 5)),
        );

        when(
          () => scheduleRepository.getById(scheduleId),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(
          () => destinationRepository.getByIds(any()),
        ).thenAnswer((_) async => rd.Success([enabled, disabled]));
        when(
          () => backupOrchestratorService.executeBackup(
            schedule: any(named: 'schedule'),
            outputDirectory: any(named: 'outputDirectory'),
            scheduledOrigin: ExecutionOrigin.local,
          ),
        ).thenAnswer((_) async => rd.Success(history));
        when(
          () => notificationService.notifyBackupComplete(any()),
        ).thenAnswer((_) async => const rd.Success(true));
        when(
          () => destinationOrchestrator.uploadToAllDestinations(
            onDelivery: any(named: 'onDelivery'),
            sourceFilePath: any(named: 'sourceFilePath'),
            destinations: any(named: 'destinations'),
            isCancelled: any(named: 'isCancelled'),
            backupId: any(named: 'backupId'),
            onProgress: any(named: 'onProgress'),
          ),
        ).thenAnswer((invocation) async {
          final dests =
              invocation.namedArguments[#destinations]
                  as List<BackupDestination>;
          return List.generate(dests.length, (_) => const rd.Success(()));
        });
        when(
          () => cleanupService.cleanOldBackups(
            destinations: any(named: 'destinations'),
            backupHistoryId: any(named: 'backupHistoryId'),
            schedule: any(named: 'schedule'),
          ),
        ).thenAnswer((_) async => const rd.Success(rd.unit));
        when(
          () => scheduleCalculator.getNextRunTime(any()),
        ).thenReturn(DateTime.now().add(const Duration(days: 1)));
        when(
          () => scheduleRepository.update(any()),
        ).thenAnswer((_) async => rd.Success(schedule));

        final result = await service.executeNow(scheduleId);

        expect(result.isSuccess(), isTrue);
        verify(
          () => progressNotifier.completeBackup(
            message: any(named: 'message'),
          ),
        ).called(1);
        final uploaded =
            verify(
                  () => destinationOrchestrator.uploadToAllDestinations(
                    onDelivery: any(named: 'onDelivery'),
                    sourceFilePath: any(named: 'sourceFilePath'),
                    destinations: captureAny(named: 'destinations'),
                    isCancelled: any(named: 'isCancelled'),
                    backupId: any(named: 'backupId'),
                    onProgress: any(named: 'onProgress'),
                  ),
                ).captured.single
                as List<BackupDestination>;
        expect(uploaded.map((d) => d.id), ['dest-on']);
        final recorded =
            verify(() => backupHistoryRepository.update(captureAny()))
                    .captured
                    .single
                as BackupHistory;
        expect(recorded.metrics!.deliveries.single.id, 'dest-on');
        expect(recorded.metrics!.deliveries.single.confirmed, isTrue);
        final cleaned =
            verify(
                  () => cleanupService.cleanOldBackups(
                    destinations: captureAny(named: 'destinations'),
                    backupHistoryId: any(named: 'backupHistoryId'),
                    schedule: any(named: 'schedule'),
                  ),
                ).captured.single
                as List<BackupDestination>;
        expect(cleaned.map((d) => d.id), ['dest-on']);
      },
    );

    test(
      'executeNow fails when every linked destination is disabled',
      () async {
        final disabled = BackupDestination(
          id: 'dest-off',
          name: 'Local off',
          type: DestinationType.local,
          enabled: false,
          config: '{"path":"D:/off"}',
        );
        final schedule = buildSchedule().copyWith(
          destinationIds: [disabled.id],
        );

        when(
          () => scheduleRepository.getById(scheduleId),
        ).thenAnswer((_) async => rd.Success(schedule));
        when(
          () => destinationRepository.getByIds(any()),
        ).thenAnswer((_) async => rd.Success([disabled]));
        when(() => licensePolicyService.setRunContext(any())).thenReturn(null);
        when(() => licensePolicyService.clearRunContext()).thenReturn(null);

        final result = await service.executeNow(scheduleId);

        expect(result.isError(), isTrue);
        expect(
          result.exceptionOrNull().toString(),
          contains('desabilitados'),
        );
        verifyNever(
          () => backupOrchestratorService.executeBackup(
            schedule: any(named: 'schedule'),
            outputDirectory: any(named: 'outputDirectory'),
            scheduledOrigin: ExecutionOrigin.local,
          ),
        );
        verifyNever(
          () => cleanupService.cleanOldBackups(
            destinations: any(named: 'destinations'),
            backupHistoryId: any(named: 'backupHistoryId'),
            schedule: any(named: 'schedule'),
          ),
        );
      },
    );
  });
}

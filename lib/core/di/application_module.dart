import 'dart:io';

import 'package:backup_database/application/services/initial_setup_service.dart';
import 'package:backup_database/application/services/service_health_checker.dart';
import 'package:backup_database/application/services/service_scheduler_proxy.dart';
import 'package:backup_database/application/services/services.dart';
import 'package:backup_database/core/config/execution_ownership.dart';
import 'package:backup_database/domain/repositories/repositories.dart';
import 'package:backup_database/domain/services/services.dart';
import 'package:backup_database/domain/use_cases/use_cases.dart';
import 'package:backup_database/infrastructure/external/external.dart';
import 'package:get_it/get_it.dart';

/// Sets up application layer dependencies.
///
/// This module registers application services like
/// orchestrators, initial setup, and health checkers.
Future<void> setupApplicationModule(GetIt getIt) async {
  // ========================================================================
  // APPLICATION SERVICES
  // ========================================================================

  getIt.registerLazySingleton<AlertService>(AlertService.new);

  getIt.registerLazySingleton<INotificationService>(
    () => NotificationService(
      emailConfigRepository: getIt<IEmailConfigRepository>(),
      emailNotificationTargetRepository:
          getIt<IEmailNotificationTargetRepository>(),
      emailTestAuditRepository: getIt<IEmailTestAuditRepository>(),
      backupLogRepository: getIt<IBackupLogRepository>(),
      emailService: getIt<IEmailService>(),
      licenseValidationService: getIt<ILicenseValidationService>(),
      metricsCollector: getIt<IMetricsCollector>(),
    ),
  );

  getIt.registerLazySingleton<ISendFileToDestinationService>(
    () => SendFileToDestinationService(
      destinationOrchestrator: getIt<IDestinationOrchestrator>(),
    ),
  );

  getIt.registerLazySingleton<BackupOrchestratorService>(
    () => BackupOrchestratorService(
      sqlServerConfigRepository: getIt<ISqlServerConfigRepository>(),
      sybaseConfigRepository: getIt<ISybaseConfigRepository>(),
      postgresConfigRepository: getIt<IPostgresConfigRepository>(),
      firebirdConfigRepository: getIt<IFirebirdConfigRepository>(),
      backupHistoryRepository: getIt<IBackupHistoryRepository>(),
      backupLogRepository: getIt<IBackupLogRepository>(),
      sqlServerBackupService: getIt<ISqlServerBackupService>(),
      sybaseBackupService: getIt<ISybaseBackupService>(),
      postgresBackupService: getIt<IPostgresBackupService>(),
      firebirdBackupService: getIt<IFirebirdBackupService>(),
      compressionOrchestrator: getIt<IBackupCompressionOrchestrator>(),
      scriptOrchestrator: getIt<IBackupScriptOrchestrator>(),
      sqlScriptExecutionService: getIt<ISqlScriptExecutionService>(),
      notificationService: getIt<INotificationService>(),
      progressNotifier: getIt<IBackupProgressNotifier>(),
      getDatabaseConfig: getIt<GetDatabaseConfig>(),
      validateBackupDirectory: getIt<ValidateBackupDirectory>(),
      validateSybaseLogBackupPreflight:
          getIt<ValidateSybaseLogBackupPreflight>(),
      storageChecker: getIt<IStorageChecker>(),
      cancellationService: getIt<IBackupCancellationService>(),
    ),
  );

  getIt.registerLazySingleton<ISchedulerService>(
    () => ExecutionOwnership.administrativeUi
        ? ServiceSchedulerProxy(
            IpcService().schedulerRequest,
            progressNotifier: getIt<IBackupProgressNotifier>(),
            windowsService: getIt<IWindowsServiceService>(),
          )
        : SchedulerService(
            scheduleRepository: getIt<IScheduleRepository>(),
            destinationRepository: getIt<IBackupDestinationRepository>(),
            backupHistoryRepository: getIt<IBackupHistoryRepository>(),
            backupOrchestratorService: getIt<BackupOrchestratorService>(),
            destinationOrchestrator: getIt<IDestinationOrchestrator>(),
            cleanupService: getIt<IBackupCleanupService>(),
            notificationService: getIt<INotificationService>(),
            scheduleCalculator: getIt<IScheduleCalculator>(),
            storageChecker: getIt<IStorageChecker>(),
            progressNotifier: getIt<IBackupProgressNotifier>(),
            licensePolicyService: getIt<ILicensePolicyService>(),
            transferStagingService: getIt<ITransferStagingService>(),
            metricsCollector: getIt<IMetricsCollector>(),
            cancellationService: getIt<IBackupCancellationService>(),
            userPreferencesRepository: getIt<IUserPreferencesRepository>(),
          ),
  );

  getIt.registerLazySingleton<IMetricsAnalysisService>(
    () => MetricsAnalysisService(getIt<IBackupHistoryRepository>()),
  );

  // ========================================================================
  // SETUP & HEALTH
  // ========================================================================

  getIt.registerLazySingleton<InitialSetupService>(
    () => InitialSetupService(
      getIt<IServerCredentialRepository>(),
      getIt<ISecureCredentialService>(),
    ),
  );

  getIt.registerLazySingleton<LegacySqliteFolderImportService>(
    LegacySqliteFolderImportService.new,
  );

  getIt.registerLazySingleton<ServiceHealthChecker>(
    () => ServiceHealthChecker(
      backupHistoryRepository: getIt<IBackupHistoryRepository>(),
      processService: getIt<ProcessService>(),
      postgresConfigRepository: getIt<IPostgresConfigRepository>(),
      logService: getIt<LogService>(),
      alertService: getIt<AlertService>(),
      // S1 da auditoria: checa drives onde o app realmente grava em vez
      // de `Directory.current` (que em Session 0 vira System32).
      // - appDir: onde ferramentas auxiliares (sqlcmd, pg_dump) ficam.
      // - %ProgramData%\BackupDatabase: logs, config e staging temporário.
      // Drives duplicados são deduplicados internamente por root.
      diskCheckPaths: _resolveHealthCheckDiskPaths(),
    ),
  );
}

/// Retorna paths a checar pelo `_checkDiskSpace`. Mantido em função
/// separada para facilitar override em testes.
List<String> _resolveHealthCheckDiskPaths() {
  final programData = Platform.environment['ProgramData'] ?? r'C:\ProgramData';
  return <String>[
    File(Platform.resolvedExecutable).parent.path,
    '$programData\\BackupDatabase',
  ];
}

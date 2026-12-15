import 'package:backup_database/application/providers/providers.dart';
import 'package:backup_database/application/services/services.dart';
import 'package:backup_database/core/services/temp_directory_service.dart';
import 'package:backup_database/domain/repositories/repositories.dart';
import 'package:backup_database/domain/services/services.dart';
import 'package:backup_database/domain/use_cases/use_cases.dart';
import 'package:backup_database/infrastructure/datasources/local/database.dart';
import 'package:backup_database/infrastructure/external/external.dart';
import 'package:backup_database/infrastructure/socket/client/connection_manager.dart';
import 'package:backup_database/infrastructure/socket/server/socket_server_service.dart';
import 'package:get_it/get_it.dart';

/// Sets up presentation layer dependencies.
///
/// This module registers UI state management providers. Providers que
/// guardam estado compartilhado (OAuth tokens, conexão socket cliente,
/// transferências de arquivo) ficam como `lazySingleton`; providers
/// stateless ou por-tela ficam como `factory`.
Future<void> setupPresentationModule(GetIt getIt) async {
  // ========================================================================
  // PROVIDERS (State Management)
  // ========================================================================

  getIt.registerFactory<SchedulerProvider>(
    () => SchedulerProvider(
      repository: getIt<IScheduleRepository>(),
      schedulerService: getIt<ISchedulerService>(),
      createSchedule: getIt<CreateSchedule>(),
      updateSchedule: getIt<UpdateSchedule>(),
      deleteSchedule: getIt<DeleteSchedule>(),
      executeBackup: getIt<ExecuteScheduledBackup>(),
      progressProvider: getIt<BackupProgressProvider>(),
    ),
  );

  getIt.registerFactory<LogProvider>(() => LogProvider(getIt<LogService>()));

  getIt.registerFactory<NotificationProvider>(
    () => NotificationProvider(
      emailConfigRepository: getIt<IEmailConfigRepository>(),
      emailNotificationTargetRepository:
          getIt<IEmailNotificationTargetRepository>(),
      emailTestAuditRepository: getIt<IEmailTestAuditRepository>(),
      oauthSmtpService: getIt<IOAuthSmtpService>(),
      testEmailConfiguration: getIt<TestEmailConfiguration>(),
    ),
  );

  getIt.registerFactory<DestinationProvider>(
    () => DestinationProvider(
      getIt<IBackupDestinationRepository>(),
      getIt<IScheduleRepository>(),
      getIt<ILicensePolicyService>(),
    ),
  );

  getIt.registerFactory<DashboardProvider>(
    () => DashboardProvider(
      getIt<IBackupHistoryRepository>(),
      getIt<IScheduleRepository>(),
      connectionManager: getIt<ConnectionManager>(),
      metricsAnalysisService: getIt<IMetricsAnalysisService>(),
    ),
  );

  getIt.registerLazySingleton<GoogleAuthProvider>(
    () => GoogleAuthProvider(getIt<GoogleAuthService>()),
  );

  getIt.registerLazySingleton<DropboxAuthProvider>(
    () => DropboxAuthProvider(getIt<DropboxAuthService>()),
  );

  getIt.registerFactory<AutoUpdateProvider>(
    () => AutoUpdateProvider(autoUpdateService: getIt<AutoUpdateService>()),
  );

  getIt.registerFactory<LicenseProvider>(
    () => LicenseProvider(
      validationService: getIt<ILicenseValidationService>(),
      generationService: getIt<LicenseGenerationService>(),
      licenseRepository: getIt<ILicenseRepository>(),
      deviceKeyService: getIt<IDeviceKeyService>(),
      cacheInvalidator: getIt<ILicenseCacheInvalidator>(),
      decoder: getIt<LicenseDecoder>(),
      trialPolicy: getIt<LicenseTrialPolicy>(),
    ),
  );

  getIt.registerFactory<WindowsServiceProvider>(
    () => WindowsServiceProvider(
      getIt<IWindowsServiceService>(),
      getIt<IWindowsServiceEventLogger>(),
      metricsCollector: getIt<IMetricsCollector>(),
    ),
  );

  getIt.registerFactory<ServerCredentialProvider>(
    () => ServerCredentialProvider(
      getIt<IServerCredentialRepository>(),
      getIt<ISecureCredentialService>(),
    ),
  );

  getIt.registerFactory<ConnectedClientProvider>(
    () => ConnectedClientProvider(getIt<SocketServerService>()),
  );

  getIt.registerFactory<ConnectionLogProvider>(
    () => ConnectionLogProvider(getIt<IConnectionLogRepository>()),
  );

  getIt.registerLazySingleton<RemoteFileTransferProvider>(
    () => RemoteFileTransferProvider(
      getIt<ConnectionManager>(),
      getIt<IBackupDestinationRepository>(),
      getIt<ISendFileToDestinationService>(),
      getIt<TempDirectoryService>(),
      getIt<IMachineSettingsRepository>(),
      history: getIt<AppDatabase>().fileTransferDao,
    ),
  );

  getIt.registerLazySingleton<RemoteSchedulesProvider>(
    () => RemoteSchedulesProvider(
      getIt<ConnectionManager>(),
      transferProvider: getIt<RemoteFileTransferProvider>(),
      tempDirectoryService: getIt<TempDirectoryService>(),
      // §audit-2026-05-28 wave 3 (P2): permite o provider persistir
      // `runId/scheduleId` da execução remota em andamento — assim
      // crash / auto-update entre o início do backup e o final ainda
      // é recuperável pela rotina de resume após reconnect.
      machineSettings: getIt<IMachineSettingsRepository>(),
      ensureServerHealthy: () async {
        final connectionProvider = getIt<ServerConnectionProvider>();
        await connectionProvider.refreshServerStatus();
        return connectionProvider.isServerHealthy;
      },
    ),
  );

  getIt.registerLazySingleton<RemoteDatabaseConfigProvider>(
    () => RemoteDatabaseConfigProvider(getIt<ConnectionManager>()),
  );

  getIt.registerLazySingleton<ServerConnectionProvider>(
    () => ServerConnectionProvider(
      getIt<IServerConnectionRepository>(),
      getIt<ConnectionManager>(),
      getIt<IConnectionLogRepository>(),
      onExecutionResumeAfterReconnect:
          getIt<RemoteSchedulesProvider>().tryResumeExecutionAfterReconnect,
    ),
  );
}

import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/entities/backup_history.dart';
import 'package:backup_database/domain/entities/backup_log.dart';
import 'package:backup_database/domain/entities/schedule.dart';
import 'package:backup_database/domain/repositories/i_backup_history_repository.dart';
import 'package:backup_database/domain/repositories/i_backup_log_repository.dart';
import 'package:backup_database/domain/services/i_dropbox_destination_service.dart';
import 'package:backup_database/domain/services/i_ftp_service.dart';
import 'package:backup_database/domain/services/i_google_drive_destination_service.dart';
import 'package:backup_database/domain/services/i_license_policy_service.dart';
import 'package:backup_database/domain/services/i_local_destination_service.dart';
import 'package:backup_database/domain/services/i_nextcloud_destination_service.dart';
import 'package:backup_database/domain/services/i_notification_service.dart';
import 'package:backup_database/infrastructure/cleanup/backup_cleanup_service_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart' as rd;

class _MockLocal extends Mock implements ILocalDestinationService {}

class _MockFtp extends Mock implements IFtpService {}

class _MockDrive extends Mock implements IGoogleDriveDestinationService {}

class _MockDropbox extends Mock implements IDropboxDestinationService {}

class _MockNextcloud extends Mock implements INextcloudDestinationService {}

class _MockLicense extends Mock implements ILicensePolicyService {}

class _MockNotifications extends Mock implements INotificationService {}

class _MockLogs extends Mock implements IBackupLogRepository {}

class _MockHistory extends Mock implements IBackupHistoryRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      BackupDestination(
        name: 'fallback',
        type: DestinationType.googleDrive,
        config: '{}',
      ),
    );
    registerFallbackValue(
      const GoogleDriveDestinationConfig(
        folderId: 'root',
        folderName: 'Backups',
        accessToken: '',
        refreshToken: '',
      ),
    );
    registerFallbackValue(const LocalDestinationConfig(path: 'C:/backups'));
    registerFallbackValue(
      const FtpDestinationConfig(
        host: 'ftp.example.com',
        username: 'u',
        password: 'p',
        remotePath: '/',
      ),
    );
    registerFallbackValue(LogLevel.error);
    registerFallbackValue(LogCategory.execution);
  });

  test(
    'Google Drive cleanup uses retentionDays from the destination definition',
    () async {
      final drive = _MockDrive();
      final license = _MockLicense();
      when(
        () => license.validateDestinationCapabilities(any()),
      ).thenAnswer((_) async => const rd.Success(rd.unit));
      when(
        () => drive.cleanOldBackups(config: any(named: 'config')),
      ).thenAnswer((_) async => const rd.Success(1));

      final service = BackupCleanupServiceImpl(
        localDestinationService: _MockLocal(),
        ftpDestinationService: _MockFtp(),
        googleDriveDestinationService: drive,
        dropboxDestinationService: _MockDropbox(),
        nextcloudDestinationService: _MockNextcloud(),
        licensePolicyService: license,
        notificationService: _MockNotifications(),
        backupLogRepository: _MockLogs(),
        backupHistoryRepository: _MockHistory(),
      );

      final destination = BackupDestination(
        name: 'Google Drive',
        type: DestinationType.googleDrive,
        config: '{"folderId":"root","folderName":"Backups","retentionDays":5}',
      );

      final result = await service.cleanOldBackups(
        destinations: [destination],
        backupHistoryId: 'history-1',
      );

      expect(result.isSuccess(), isTrue);
      final config =
          verify(
                () =>
                    drive.cleanOldBackups(config: captureAny(named: 'config')),
              ).captured.single
              as GoogleDriveDestinationConfig;
      expect(config.retentionDays, 5);
      expect(config.folderName, 'Backups');
    },
  );

  test(
    'local cleanup uses retentionDays from the destination definition',
    () async {
      final local = _MockLocal();
      final license = _MockLicense();
      when(
        () => license.validateDestinationCapabilities(any()),
      ).thenAnswer((_) async => const rd.Success(rd.unit));
      when(
        () => local.cleanOldBackups(config: any(named: 'config')),
      ).thenAnswer((_) async => const rd.Success(1));

      final service = BackupCleanupServiceImpl(
        localDestinationService: local,
        ftpDestinationService: _MockFtp(),
        googleDriveDestinationService: _MockDrive(),
        dropboxDestinationService: _MockDropbox(),
        nextcloudDestinationService: _MockNextcloud(),
        licensePolicyService: license,
        notificationService: _MockNotifications(),
        backupLogRepository: _MockLogs(),
        backupHistoryRepository: _MockHistory(),
      );

      final destination = BackupDestination(
        name: 'Local',
        type: DestinationType.local,
        config: '{"path":"D:/backups","retentionDays":5}',
      );

      await service.cleanOldBackups(
        destinations: [destination],
        backupHistoryId: 'history-1',
      );

      final config =
          verify(
                () =>
                    local.cleanOldBackups(config: captureAny(named: 'config')),
              ).captured.single
              as LocalDestinationConfig;
      expect(config.retentionDays, 5);
    },
  );

  test('local cleanup failures are logged and notified', () async {
    final local = _MockLocal();
    final license = _MockLicense();
    final logs = _MockLogs();
    final notifications = _MockNotifications();
    when(
      () => license.validateDestinationCapabilities(any()),
    ).thenAnswer((_) async => const rd.Success(rd.unit));
    when(
      () => local.cleanOldBackups(config: any(named: 'config')),
    ).thenAnswer(
      (_) async => const rd.Failure(
        FileSystemFailure(message: 'pasta bloqueada'),
      ),
    );
    when(
      () => logs.createIdempotent(
        backupHistoryId: any(named: 'backupHistoryId'),
        step: any(named: 'step'),
        level: any(named: 'level'),
        category: any(named: 'category'),
        message: any(named: 'message'),
      ),
    ).thenAnswer(
      (_) async => rd.Success(
        BackupLog(
          level: LogLevel.error,
          category: LogCategory.execution,
          message: 'logged',
        ),
      ),
    );
    when(
      () => notifications.sendWarning(
        databaseName: any(named: 'databaseName'),
        message: any(named: 'message'),
      ),
    ).thenAnswer((_) async => const rd.Success(true));

    final service = BackupCleanupServiceImpl(
      localDestinationService: local,
      ftpDestinationService: _MockFtp(),
      googleDriveDestinationService: _MockDrive(),
      dropboxDestinationService: _MockDropbox(),
      nextcloudDestinationService: _MockNextcloud(),
      licensePolicyService: license,
      notificationService: notifications,
      backupLogRepository: logs,
      backupHistoryRepository: _MockHistory(),
    );

    await service.cleanOldBackups(
      destinations: [
        BackupDestination(
          name: 'Local',
          type: DestinationType.local,
          config: '{"path":"D:/backups","retentionDays":5}',
        ),
      ],
      backupHistoryId: 'history-1',
    );

    verify(
      () => notifications.sendWarning(
        databaseName: 'Local',
        message: any(named: 'message', that: contains('pasta bloqueada')),
      ),
    ).called(1);
  });

  test(
    'Sybase protection uses destination retentionDays, not a 30-day floor',
    () async {
      final drive = _MockDrive();
      final license = _MockLicense();
      final history = _MockHistory();
      when(
        () => license.validateDestinationCapabilities(any()),
      ).thenAnswer((_) async => const rd.Success(rd.unit));
      when(
        () => drive.cleanOldBackups(config: any(named: 'config')),
      ).thenAnswer((_) async => const rd.Success(1));
      final now = DateTime.now();
      when(() => history.getBySchedule(any())).thenAnswer(
        (_) async => rd.Success([
          BackupHistory(
            id: 'aaaaaaaa-1111-1111-1111-111111111111',
            databaseName: 'db',
            databaseType: 'sybase',
            backupPath: '/old.db',
            fileSize: 1,
            status: BackupStatus.success,
            startedAt: now.subtract(const Duration(days: 10)),
            finishedAt: now.subtract(const Duration(days: 10)),
          ),
          BackupHistory(
            id: 'bbbbbbbb-2222-2222-2222-222222222222',
            databaseName: 'db',
            databaseType: 'sybase',
            backupPath: '/new.db',
            fileSize: 1,
            status: BackupStatus.success,
            startedAt: now.subtract(const Duration(days: 1)),
            finishedAt: now.subtract(const Duration(days: 1)),
          ),
        ]),
      );

      final service = BackupCleanupServiceImpl(
        localDestinationService: _MockLocal(),
        ftpDestinationService: _MockFtp(),
        googleDriveDestinationService: drive,
        dropboxDestinationService: _MockDropbox(),
        nextcloudDestinationService: _MockNextcloud(),
        licensePolicyService: license,
        notificationService: _MockNotifications(),
        backupLogRepository: _MockLogs(),
        backupHistoryRepository: history,
      );

      await service.cleanOldBackups(
        destinations: [
          BackupDestination(
            name: 'Google Drive',
            type: DestinationType.googleDrive,
            config:
                '{"folderId":"root","folderName":"Backups","retentionDays":5}',
          ),
        ],
        backupHistoryId: 'history-1',
        schedule: Schedule(
          id: 'sched-1',
          name: 'sybase',
          databaseConfigId: 'cfg',
          databaseType: DatabaseType.sybase,
          scheduleType: 'daily',
          scheduleConfig: '{}',
          destinationIds: const ['d1'],
          backupFolder: 'C:/tmp',
        ),
      );

      final config =
          verify(
                () =>
                    drive.cleanOldBackups(config: captureAny(named: 'config')),
              ).captured.single
              as GoogleDriveDestinationConfig;
      expect(config.protectedBackupIdShortPrefixes, contains('bbbbbbbb'));
      expect(
        config.protectedBackupIdShortPrefixes,
        isNot(contains('aaaaaaaa')),
      );
    },
  );

  test('skips deletion when Sybase history lookup fails', () async {
    final drive = _MockDrive();
    final history = _MockHistory();
    when(() => history.getBySchedule(any())).thenAnswer(
      (_) async => const rd.Failure(DatabaseFailure(message: 'db down')),
    );

    final service = BackupCleanupServiceImpl(
      localDestinationService: _MockLocal(),
      ftpDestinationService: _MockFtp(),
      googleDriveDestinationService: drive,
      dropboxDestinationService: _MockDropbox(),
      nextcloudDestinationService: _MockNextcloud(),
      licensePolicyService: _MockLicense(),
      notificationService: _MockNotifications(),
      backupLogRepository: _MockLogs(),
      backupHistoryRepository: history,
    );

    final result = await service.cleanOldBackups(
      destinations: [
        BackupDestination(
          name: 'Google Drive',
          type: DestinationType.googleDrive,
          config:
              '{"folderId":"root","folderName":"Backups","retentionDays":5}',
        ),
      ],
      backupHistoryId: 'history-1',
      schedule: Schedule(
        id: 'sched-1',
        name: 'sybase',
        databaseConfigId: 'cfg',
        databaseType: DatabaseType.sybase,
        scheduleType: 'daily',
        scheduleConfig: '{}',
        destinationIds: const ['d1'],
        backupFolder: 'C:/tmp',
      ),
    );

    expect(result.isError(), isTrue);
    verifyNever(() => drive.cleanOldBackups(config: any(named: 'config')));
  });

  test('skips disabled destinations during cleanup', () async {
    final local = _MockLocal();
    final license = _MockLicense();
    when(
      () => license.validateDestinationCapabilities(any()),
    ).thenAnswer((_) async => const rd.Success(rd.unit));
    when(
      () => local.cleanOldBackups(config: any(named: 'config')),
    ).thenAnswer((_) async => const rd.Success(1));

    final service = BackupCleanupServiceImpl(
      localDestinationService: local,
      ftpDestinationService: _MockFtp(),
      googleDriveDestinationService: _MockDrive(),
      dropboxDestinationService: _MockDropbox(),
      nextcloudDestinationService: _MockNextcloud(),
      licensePolicyService: license,
      notificationService: _MockNotifications(),
      backupLogRepository: _MockLogs(),
      backupHistoryRepository: _MockHistory(),
    );

    await service.cleanOldBackups(
      destinations: [
        BackupDestination(
          name: 'Local off',
          type: DestinationType.local,
          enabled: false,
          config: '{"path":"D:/off","retentionDays":5}',
        ),
        BackupDestination(
          name: 'Local on',
          type: DestinationType.local,
          config: '{"path":"D:/on","retentionDays":5}',
        ),
      ],
      backupHistoryId: 'history-1',
    );

    final config =
        verify(
              () => local.cleanOldBackups(config: captureAny(named: 'config')),
            ).captured.single
            as LocalDestinationConfig;
    expect(config.path, 'D:/on');
  });
}

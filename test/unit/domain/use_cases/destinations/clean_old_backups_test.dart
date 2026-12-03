import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/services/i_dropbox_destination_service.dart';
import 'package:backup_database/domain/services/i_ftp_service.dart';
import 'package:backup_database/domain/services/i_google_drive_destination_service.dart';
import 'package:backup_database/domain/services/i_local_destination_service.dart';
import 'package:backup_database/domain/services/i_nextcloud_destination_service.dart';
import 'package:backup_database/domain/use_cases/destinations/clean_old_backups.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart' as rd;

class _MockLocal extends Mock implements ILocalDestinationService {}

class _MockFtp extends Mock implements IFtpService {}

class _MockDrive extends Mock implements IGoogleDriveDestinationService {}

class _MockDropbox extends Mock implements IDropboxDestinationService {}

class _MockNextcloud extends Mock implements INextcloudDestinationService {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const GoogleDriveDestinationConfig(
        folderId: 'root',
        folderName: 'Backups',
        accessToken: '',
        refreshToken: '',
      ),
    );
  });

  test(
    'passes destination retentionDays to Google Drive cleanup',
    () async {
      final drive = _MockDrive();
      when(
        () => drive.cleanOldBackups(config: any(named: 'config')),
      ).thenAnswer((_) async => const rd.Success(2));

      final useCase = CleanOldBackups(
        localService: _MockLocal(),
        ftpService: _MockFtp(),
        googleDriveService: drive,
        dropboxService: _MockDropbox(),
        nextcloudService: _MockNextcloud(),
      );

      final result = await useCase([
        BackupDestination(
          name: 'Drive',
          type: DestinationType.googleDrive,
          config:
              '{"folderId":"root","folderName":"Backups","retentionDays":5}',
        ),
      ]);

      expect(result.getOrThrow().googleDriveDeleted, 2);
      final config =
          verify(
                () =>
                    drive.cleanOldBackups(config: captureAny(named: 'config')),
              ).captured.single
              as GoogleDriveDestinationConfig;
      expect(config.retentionDays, 5);
    },
  );
}

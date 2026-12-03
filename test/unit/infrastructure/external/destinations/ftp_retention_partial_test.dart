// Mocktail records invocations through closures.
// ignore_for_file: unnecessary_lambdas
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/destinations/ftp/ftp_retention.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ftpconnect/ftpconnect.dart';
import 'package:mocktail/mocktail.dart';

class _Client extends Mock implements FTPConnect {}

class _Entry extends Mock implements FTPEntry {}

void main() {
  for (final mode in [
    'fresh',
    'old',
    'unknown',
    'invalid-date',
    'directory-failed',
    'list-failed',
    'delete-failed',
  ]) {
    test(
      'should preserve partials and close retention session: $mode',
      () async {
        final ftp = _Client();
        final item = _Entry();
        final name = mode == 'invalid-date'
            ? 'backup_2025-02-31.run.part'
            : 'backup_2025-01-01.run.part';
        when(() => item.name).thenReturn(name);
        when(() => item.type).thenReturn(FTPEntryType.file);
        when(() => item.modifyTime).thenReturn(
          mode == 'unknown'
              ? null
              : mode == 'fresh'
              ? DateTime(2026, 11, 20)
              : DateTime(2025),
        );
        when(() => ftp.connect()).thenAnswer((_) async => true);
        when(() => ftp.changeDirectory('/backups'))
            .thenAnswer((_) async => mode != 'directory-failed');
        when(() => ftp.listDirectoryContent()).thenAnswer((_) async => [item]);
        if (mode == 'list-failed') {
          when(() => ftp.listDirectoryContent())
              .thenThrow(Exception('connection lost'));
        }
        when(() => ftp.deleteFile(name))
            .thenAnswer((_) async => mode != 'delete-failed');
        final result =
            await FtpRetention(
              clientFactory: (_) => ftp,
              clock: () => DateTime(2026, 11, 20),
            ).cleanOldBackups(
              config: const FtpDestinationConfig(
                host: 'test',
                username: 'u',
                password: 'p',
                remotePath: '/backups',
              ),
            );
        verify(() => ftp.abort()).called(1);
        if (mode == 'directory-failed' ||
            mode == 'list-failed' ||
            mode == 'delete-failed') {
          expect(result.isError(), isTrue);
          if (mode != 'delete-failed') {
            verifyNever(() => ftp.deleteFile(any()));
          }
        } else {
          expect(result.getOrNull(), mode == 'old' ? 1 : 0);
          if (mode != 'old') {
            verifyNever(() => ftp.deleteFile(any()));
          }
        }
        if (mode == 'directory-failed') {
          verifyNever(() => ftp.listDirectoryContent());
        }
      },
    );
  }

  test('should keep the cutoff calendar day in the afternoon', () async {
    final ftp = _Client();
    final keep = _Entry();
    final expired = _Entry();
    when(() => keep.name).thenReturn('db_full_2026-11-28T09-00-00.bak');
    when(() => keep.type).thenReturn(FTPEntryType.file);
    when(() => keep.modifyTime).thenReturn(DateTime(2026, 11, 28, 9));
    when(() => expired.name).thenReturn('db_full_2026-11-27T09-00-00.bak');
    when(() => expired.type).thenReturn(FTPEntryType.file);
    when(() => expired.modifyTime).thenReturn(DateTime(2026, 11, 27, 9));
    when(() => ftp.connect()).thenAnswer((_) async => true);
    when(() => ftp.changeDirectory('/backups')).thenAnswer((_) async => true);
    when(() => ftp.listDirectoryContent())
        .thenAnswer((_) async => [keep, expired]);
    when(() => ftp.deleteFile(any())).thenAnswer((_) async => true);

    final result =
        await FtpRetention(
          clientFactory: (_) => ftp,
          clock: () => DateTime(2026, 12, 3, 11, 15),
        ).cleanOldBackups(
          config: const FtpDestinationConfig(
            host: 'test',
            username: 'u',
            password: 'p',
            remotePath: '/backups',
            retentionDays: 5,
          ),
        );

    expect(result.getOrNull(), 1);
    verify(() => ftp.deleteFile('db_full_2026-11-27T09-00-00.bak')).called(1);
    verifyNever(() => ftp.deleteFile('db_full_2026-11-28T09-00-00.bak'));
    verify(() => ftp.abort()).called(1);
  });

  test('should delete files without a date in the name using mtime', () async {
    final ftp = _Client();
    final item = _Entry();
    when(() => item.name).thenReturn('legacy.bak');
    when(() => item.type).thenReturn(FTPEntryType.file);
    when(() => item.modifyTime).thenReturn(DateTime(2026, 11, 20));
    when(() => ftp.connect()).thenAnswer((_) async => true);
    when(() => ftp.changeDirectory('/backups')).thenAnswer((_) async => true);
    when(() => ftp.listDirectoryContent()).thenAnswer((_) async => [item]);
    when(() => ftp.deleteFile(any())).thenAnswer((_) async => true);

    final result =
        await FtpRetention(
          clientFactory: (_) => ftp,
          clock: () => DateTime(2026, 12, 3, 11, 15),
        ).cleanOldBackups(
          config: const FtpDestinationConfig(
            host: 'test',
            username: 'u',
            password: 'p',
            remotePath: '/backups',
            retentionDays: 5,
          ),
        );

    expect(result.getOrNull(), 1);
    verify(() => ftp.deleteFile('legacy.bak')).called(1);
    verify(() => ftp.abort()).called(1);
  });

  test(
    'should keep a backup whose database name contains an older ISO date',
    () async {
      final ftp = _Client();
      final item = _Entry();
      when(
        () => item.name,
      ).thenReturn('client-2020-01-15_full_2026-12-03T09-00-00.bak');
      when(() => item.type).thenReturn(FTPEntryType.file);
      when(() => item.modifyTime).thenReturn(DateTime(2026, 12, 3, 9));
      when(() => ftp.connect()).thenAnswer((_) async => true);
      when(() => ftp.changeDirectory('/backups')).thenAnswer((_) async => true);
      when(() => ftp.listDirectoryContent()).thenAnswer((_) async => [item]);
      when(() => ftp.deleteFile(any())).thenAnswer((_) async => true);

      final result =
          await FtpRetention(
            clientFactory: (_) => ftp,
            clock: () => DateTime(2026, 12, 3, 11, 15),
          ).cleanOldBackups(
            config: const FtpDestinationConfig(
              host: 'test',
              username: 'u',
              password: 'p',
              remotePath: '/backups',
              retentionDays: 5,
            ),
          );

      expect(result.getOrNull(), 0);
      verifyNever(() => ftp.deleteFile(any()));
      verify(() => ftp.abort()).called(1);
    },
  );

  test(
    'should delete expired files listed as unknown type (MLSD without type)',
    () async {
      final ftp = _Client();
      final item = _Entry();
      when(() => item.name).thenReturn('db_full_2026-11-27T09-00-00.bak');
      when(() => item.type).thenReturn(FTPEntryType.unknown);
      when(() => item.modifyTime).thenReturn(DateTime(2026, 11, 27, 9));
      when(() => ftp.connect()).thenAnswer((_) async => true);
      when(() => ftp.changeDirectory('/backups')).thenAnswer((_) async => true);
      when(() => ftp.listDirectoryContent()).thenAnswer((_) async => [item]);
      when(() => ftp.deleteFile(any())).thenAnswer((_) async => true);

      final result =
          await FtpRetention(
            clientFactory: (_) => ftp,
            clock: () => DateTime(2026, 12, 3, 11, 15),
          ).cleanOldBackups(
            config: const FtpDestinationConfig(
              host: 'test',
              username: 'u',
              password: 'p',
              remotePath: '/backups',
              retentionDays: 5,
            ),
          );

      expect(result.getOrNull(), 1);
      verify(
        () => ftp.deleteFile('db_full_2026-11-27T09-00-00.bak'),
      ).called(1);
      verify(() => ftp.abort()).called(1);
    },
  );

  test('should delete expired date folders on FTP', () async {
    final ftp = _Client();
    final folder = _Entry();
    final keepFolder = _Entry();
    final inner = _Entry();
    when(() => folder.name).thenReturn('2026-11-27');
    when(() => folder.type).thenReturn(FTPEntryType.dir);
    when(() => keepFolder.name).thenReturn('2026-11-28');
    when(() => keepFolder.type).thenReturn(FTPEntryType.dir);
    when(() => inner.name).thenReturn('db_full_2026-11-27T09-00-00.bak');
    when(() => inner.type).thenReturn(FTPEntryType.file);
    when(() => ftp.connect()).thenAnswer((_) async => true);
    when(() => ftp.changeDirectory(any())).thenAnswer((invocation) async {
      final dir = invocation.positionalArguments.first as String;
      return dir == '/backups' || dir == '2026-11-27' || dir == '..';
    });
    var listCalls = 0;
    when(() => ftp.listDirectoryContent()).thenAnswer((_) async {
      listCalls++;
      if (listCalls == 1) return [folder, keepFolder];
      return [inner];
    });
    when(() => ftp.deleteFile(any())).thenAnswer((_) async => true);
    when(() => ftp.deleteEmptyDirectory('2026-11-27'))
        .thenAnswer((_) async => true);

    final result =
        await FtpRetention(
          clientFactory: (_) => ftp,
          clock: () => DateTime(2026, 12, 3, 11, 15),
        ).cleanOldBackups(
          config: const FtpDestinationConfig(
            host: 'test',
            username: 'u',
            password: 'p',
            remotePath: '/backups',
            retentionDays: 5,
          ),
        );

    expect(result.getOrNull(), 2);
    verify(() => ftp.deleteFile('db_full_2026-11-27T09-00-00.bak')).called(1);
    verify(() => ftp.deleteEmptyDirectory('2026-11-27')).called(1);
    verifyNever(() => ftp.changeDirectory('2026-11-28'));
    verify(() => ftp.abort()).called(1);
  });

  test('should skip cleanup when retentionDays is unlimited', () async {
    final ftp = _Client();
    final result =
        await FtpRetention(
          clientFactory: (_) => ftp,
        ).cleanOldBackups(
          config: const FtpDestinationConfig(
            host: 'test',
            username: 'u',
            password: 'p',
            remotePath: '/backups',
            retentionDays: 0,
          ),
        );

    expect(result.getOrNull(), 0);
    verifyNever(() => ftp.connect());
  });
}

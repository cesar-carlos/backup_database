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
      final newer = _Entry();
      when(() => newer.name).thenReturn('db_full_2026-12-01T09-00-00.bak');
      when(() => newer.type).thenReturn(FTPEntryType.unknown);
      when(() => newer.modifyTime).thenReturn(DateTime(2026, 12, 1, 9));
      when(() => ftp.connect()).thenAnswer((_) async => true);
      when(() => ftp.changeDirectory('/backups')).thenAnswer((_) async => true);
      when(() => ftp.listDirectoryContent())
          .thenAnswer((_) async => [item, newer]);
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

  for (final mode in ['expired', 'personal', 'partial']) {
    test('FTP retention in expired folders: $mode', () async {
      final ftp = _Client();
      final folder = _Entry();
      final keepFolder = _Entry();
      final innerExpired = _Entry();
      final innerKeep = _Entry();
      when(() => folder.name).thenReturn('2026-11-27');
      when(() => folder.type).thenReturn(FTPEntryType.dir);
      when(() => keepFolder.name).thenReturn('2026-11-28');
      when(() => keepFolder.type).thenReturn(FTPEntryType.dir);
      when(() => innerExpired.name).thenReturn(
        mode == 'personal' ? 'notes.txt' : 'db_full_2026-11-27T09-00-00.bak',
      );
      when(() => innerExpired.type).thenReturn(FTPEntryType.file);
      when(() => innerKeep.name).thenReturn(
        mode == 'partial'
            ? 'db_full_2026-11-28T09-00-00.bak.id.part'
            : 'db_full_2026-11-28T09-00-00.bak',
      );
      when(() => innerKeep.type).thenReturn(FTPEntryType.file);
      when(() => ftp.connect()).thenAnswer((_) async => true);
      var cwd = '';
      when(() => ftp.changeDirectory(any())).thenAnswer((invocation) async {
        final dir = invocation.positionalArguments.first as String;
        if (dir == '..') {
          cwd = '/backups';
          return true;
        }
        cwd = dir;
        return dir == '/backups' || dir == '2026-11-27' || dir == '2026-11-28';
      });
      when(() => ftp.listDirectoryContent()).thenAnswer((_) async {
        if (cwd == '2026-11-27') return [innerExpired];
        if (cwd == '2026-11-28') return [innerKeep];
        return [folder, keepFolder];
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

      if (mode != 'expired') {
        expect(result.getOrThrow(), 0);
        verifyNever(() => ftp.deleteFile(any()));
        verifyNever(() => ftp.deleteEmptyDirectory(any()));
        return;
      }
      expect(result.getOrNull(), 2);
      verify(() => ftp.deleteFile('db_full_2026-11-27T09-00-00.bak')).called(1);
      verify(() => ftp.deleteEmptyDirectory('2026-11-27')).called(1);
      verify(() => ftp.changeDirectory('2026-11-28')).called(1);
      verify(() => ftp.abort()).called(1);
    });
  }

  for (final checksumFirst in [false, true]) {
    test(
      'deletes each expired FTP file only once, checksum first=$checksumFirst',
      () async {
        final ftp = _Client();
        final backup = _Entry();
        final sidecar = _Entry();
        final newer = _Entry();
        when(() => backup.name).thenReturn('db_full_2026-11-27T09-00-00.bak');
        when(() => backup.type).thenReturn(FTPEntryType.file);
        when(() => backup.modifyTime).thenReturn(DateTime(2026, 11, 27, 9));
        when(
          () => sidecar.name,
        ).thenReturn('db_full_2026-11-27T09-00-00.bak.sha256');
        when(() => sidecar.type).thenReturn(FTPEntryType.file);
        when(() => sidecar.modifyTime).thenReturn(DateTime(2026, 11, 27, 9));
        when(() => newer.name).thenReturn('db_full_2026-12-01T09-00-00.bak');
        when(() => newer.type).thenReturn(FTPEntryType.file);
        when(() => newer.modifyTime).thenReturn(DateTime(2026, 12, 1, 9));
        when(() => ftp.connect()).thenAnswer((_) async => true);
        when(() => ftp.changeDirectory('/backups'))
            .thenAnswer((_) async => true);
        when(
          () => ftp.listDirectoryContent(),
        ).thenAnswer(
          (_) async => checksumFirst
              ? [sidecar, backup, newer]
              : [backup, sidecar, newer],
        );
        final remaining = {backup.name, sidecar.name, newer.name};
        final deletes = <String>[];
        when(() => ftp.deleteFile(any())).thenAnswer((i) async {
          final name = i.positionalArguments.first as String;
          deletes.add(name);
          return remaining.remove(name);
        });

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

        expect(deletes, unorderedEquals([backup.name, sidecar.name]));
        expect(remaining, {newer.name});
        expect(result.getOrNull(), 2);
        verify(
          () => ftp.deleteFile('db_full_2026-11-27T09-00-00.bak'),
        ).called(1);
        verify(
          () => ftp.deleteFile('db_full_2026-11-27T09-00-00.bak.sha256'),
        ).called(1);
        verify(() => ftp.abort()).called(1);
      },
    );
  }
  test('FTP stops deleting after losing the working directory', () async {
    final ftp = _Client();
    final folder = _Entry();
    final other = _Entry();
    when(() => folder.name).thenReturn('2026-11-01');
    when(() => folder.type).thenReturn(FTPEntryType.dir);
    when(() => other.name).thenReturn('old_2026-11-01.bak');
    when(() => other.type).thenReturn(FTPEntryType.file);
    when(() => other.modifyTime).thenReturn(DateTime(2026, 11));
    var cwd = '';
    var backs = 0;
    final deletes = <String>[];
    when(() => ftp.connect()).thenAnswer((_) async => true);
    when(() => ftp.changeDirectory(any())).thenAnswer((i) async {
      final dir = i.positionalArguments.first as String;
      if (dir == '..' && ++backs == 2) return false;
      cwd = dir == '..' ? '/backups' : dir;
      return true;
    });
    when(() => ftp.listDirectoryContent()).thenAnswer(
      (_) async => cwd == '/backups' ? [folder, other] : <FTPEntry>[],
    );
    when(() => ftp.deleteFile(any())).thenAnswer((i) async {
      deletes.add('$cwd/${i.positionalArguments.first}');
      return false;
    });
    final result =
        await FtpRetention(
          clientFactory: (_) => ftp,
          clock: () => DateTime(2026, 12, 3),
        ).cleanOldBackups(
          config: const FtpDestinationConfig(
            host: 'test',
            username: 'u',
            password: 'p',
            remotePath: '/backups',
            retentionDays: 5,
          ),
        );
    expect(result.isError(), isTrue);
    expect(deletes, isEmpty);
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

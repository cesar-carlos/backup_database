import 'dart:io';

import 'package:backup_database/core/utils/firebird_nbackup_output_chain_check.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_backup_retention.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;

  setUp(() {
    root = Directory.systemTemp.createTempSync('local-retention-');
  });

  tearDown(() {
    if (root.existsSync()) root.deleteSync(recursive: true);
  });

  test('should keep cutoff-day backups and delete older artifacts', () async {
    final unrelated = Directory(p.join(root.path, '2026-11-20'))..createSync();
    final keepFolder = Directory(p.join(root.path, '2026-11-28'))..createSync();
    final expiredFolder = Directory(p.join(root.path, '2026-11-27'))
      ..createSync();
    File(p.join(keepFolder.path, 'db_full_2026-11-28T09-00-00.bak'))
        .writeAsStringSync('keep');
    File(p.join(expiredFolder.path, 'db_full_2026-11-27T09-00-00.bak'))
        .writeAsStringSync('expired');
    Directory(p.join(expiredFolder.path, 'nested-empty')).createSync();
    File(p.join(root.path, 'notes.txt')).writeAsStringSync('user file');

    final result =
        await LocalBackupRetention(
          clock: () => DateTime(2026, 12, 3, 11, 15),
        ).cleanOldBackups(
          config: LocalDestinationConfig(path: root.path, retentionDays: 5),
        );

    expect(result.getOrNull(), 1);
    expect(
      File(p.join(keepFolder.path, 'db_full_2026-11-28T09-00-00.bak'))
          .existsSync(),
      isTrue,
    );
    expect(
      File(
        p.join(expiredFolder.path, 'db_full_2026-11-27T09-00-00.bak'),
      ).existsSync(),
      isFalse,
    );
    expect(File(p.join(root.path, 'notes.txt')).existsSync(), isTrue);
    expect(expiredFolder.existsSync(), isFalse);
    expect(keepFolder.existsSync(), isTrue);
    expect(unrelated.existsSync(), isTrue);
  });

  test('should delete expired Firebird .fbk and .nbk artifacts', () async {
    File(p.join(root.path, 'db_full_2026-11-27T09-00-00.fbk'))
        .writeAsStringSync('fbk');
    File(p.join(root.path, 'db_full_2026-11-27T09-00-00.nbk'))
        .writeAsStringSync('nbk');
    File(p.join(root.path, 'db_full_2026-11-28T09-00-00.fbk'))
        .writeAsStringSync('keep');
    File(p.join(root.path, 'db_full_2026-11-28T09-00-00.nbk'))
        .writeAsStringSync('keep-nbk');

    final result =
        await LocalBackupRetention(
          clock: () => DateTime(2026, 12, 3, 11, 15),
        ).cleanOldBackups(
          config: LocalDestinationConfig(path: root.path, retentionDays: 5),
        );

    expect(result.getOrNull(), 2);
    expect(
      File(p.join(root.path, 'db_full_2026-11-28T09-00-00.fbk')).existsSync(),
      isTrue,
    );
    expect(
      File(p.join(root.path, 'db_full_2026-11-27T09-00-00.fbk')).existsSync(),
      isFalse,
    );
    expect(
      File(p.join(root.path, 'db_full_2026-11-27T09-00-00.nbk')).existsSync(),
      isFalse,
    );
  });

  test(
    'should date artifacts by the upload folder, not a date in the db name',
    () async {
      final keepFolder = Directory(p.join(root.path, '2026-11-28'))
        ..createSync();
      final expiredFolder = Directory(p.join(root.path, '2026-11-27'))
        ..createSync();
      File(
        p.join(
          keepFolder.path,
          'client-2020-01-15_full_2026-11-28T09-00-00.bak',
        ),
      ).writeAsStringSync('keep');
      File(
        p.join(
          expiredFolder.path,
          'client-2020-01-15_full_2026-11-27T09-00-00.bak',
        ),
      ).writeAsStringSync('expired');

      final result =
          await LocalBackupRetention(
            clock: () => DateTime(2026, 12, 3, 11, 15),
          ).cleanOldBackups(
            config: LocalDestinationConfig(path: root.path, retentionDays: 5),
          );

      expect(result.getOrNull(), 1);
      expect(
        File(
          p.join(
            keepFolder.path,
            'client-2020-01-15_full_2026-11-28T09-00-00.bak',
          ),
        ).existsSync(),
        isTrue,
      );
      expect(expiredFolder.existsSync(), isFalse);
    },
  );

  test('should delete expired leftover atomic-copy .tmp files', () async {
    File(p.join(root.path, 'db_full_2026-11-27T09-00-00.bak.tmp'))
        .writeAsStringSync('partial');
    File(p.join(root.path, 'notes.txt.tmp')).writeAsStringSync('user');

    final result =
        await LocalBackupRetention(
          clock: () => DateTime(2026, 12, 3, 11, 15),
        ).cleanOldBackups(
          config: LocalDestinationConfig(path: root.path, retentionDays: 5),
        );

    expect(result.getOrNull(), 1);
    expect(
      File(p.join(root.path, 'db_full_2026-11-27T09-00-00.bak.tmp'))
          .existsSync(),
      isFalse,
    );
    expect(File(p.join(root.path, 'notes.txt.tmp')).existsSync(), isTrue);
  });

  test(
    'should keep user sql/log/zip files without a backup timestamp',
    () async {
      File(p.join(root.path, 'schema.sql')).writeAsStringSync('ddl');
      File(p.join(root.path, 'error.log')).writeAsStringSync('log');
      File(p.join(root.path, 'notes.zip')).writeAsStringSync('zip');
      File(p.join(root.path, 'db_full_2026-11-27T09-00-00.log'))
          .writeAsStringSync('sybase-log');
      File(p.join(root.path, 'db_full_2026-11-27T09-00-00.zip'))
          .writeAsStringSync('compressed');
      File(p.join(root.path, 'db_full_2026-12-01T09-00-00.bak'))
          .writeAsStringSync('current');

      final result =
          await LocalBackupRetention(
            clock: () => DateTime(2026, 12, 3, 11, 15),
          ).cleanOldBackups(
            config: LocalDestinationConfig(path: root.path, retentionDays: 5),
          );

      expect(result.getOrNull(), 2);
      expect(File(p.join(root.path, 'schema.sql')).existsSync(), isTrue);
      expect(File(p.join(root.path, 'error.log')).existsSync(), isTrue);
      expect(File(p.join(root.path, 'notes.zip')).existsSync(), isTrue);
      expect(
        File(p.join(root.path, 'db_full_2026-11-27T09-00-00.log')).existsSync(),
        isFalse,
      );
      expect(
        File(p.join(root.path, 'db_full_2026-11-27T09-00-00.zip')).existsSync(),
        isFalse,
      );
    },
  );

  test(
    'should keep expired Firebird full when incrementals still depend on it',
    () async {
      File(p.join(root.path, 'db_full_2026-11-01T09-00-00.nbk'))
          .writeAsStringSync('old-full');
      File(p.join(root.path, 'db_full_2026-11-20T09-00-00.nbk'))
          .writeAsStringSync('full');
      File(p.join(root.path, 'db_nbackup_B1_2026-12-01T09-00-00.nbk'))
          .writeAsStringSync('inc');

      final result =
          await LocalBackupRetention(
            clock: () => DateTime(2026, 12, 3, 11, 15),
          ).cleanOldBackups(
            config: LocalDestinationConfig(path: root.path, retentionDays: 5),
          );

      expect(result.getOrNull(), 1);
      expect(
        File(p.join(root.path, 'db_full_2026-11-01T09-00-00.nbk')).existsSync(),
        isFalse,
      );
      expect(
        File(p.join(root.path, 'db_full_2026-11-20T09-00-00.nbk')).existsSync(),
        isTrue,
      );
      expect(
        File(
          p.join(root.path, 'db_nbackup_B1_2026-12-01T09-00-00.nbk'),
        ).existsSync(),
        isTrue,
      );
    },
  );

  test(
    'preserves unrelated folders and removes expired UUID temporary copies',
    () async {
      for (final name in [
        'app_log_2026-11-20T09-00-00',
        'app_full_2026-11-20T09-00-00',
      ]) {
        final dir = await Directory(p.join(root.path, name)).create();
        await File(p.join(dir.path, 'notes.txt')).writeAsString('test');
      }
      final tmp = await File(
        p.join(
          root.path,
          'sample.bak.77250b1f-b0af-48c1-8a66-21a394184190.tmp',
        ),
      ).writeAsString('old');
      await tmp.setLastModified(DateTime(2026, 10, 31));
      final result =
          await LocalBackupRetention(
            clock: () => DateTime(2026, 12, 3),
          ).cleanOldBackups(
            config: LocalDestinationConfig(path: root.path, retentionDays: 5),
          );
      expect(result.getOrThrow(), 1);
      expect(tmp.existsSync(), isFalse);
      expect(root.listSync(recursive: true).whereType<File>(), hasLength(2));
    },
  );

  test('keeps last expired PostgreSQL full with fractional seconds', () async {
    final timestamp = DateTime(
      2026,
      10,
      1,
      9,
      15,
      30,
      123,
      455,
    ).toIso8601String().replaceAll(':', '-');
    final pg = await Directory(p.join(root.path, 'shop.v2_full_$timestamp'))
        .create();
    final manifest = await File(p.join(pg.path, 'backup_manifest'))
        .writeAsString('keep');
    final result =
        await LocalBackupRetention(clock: () => DateTime(2026, 12, 3))
            .cleanOldBackups(
              config: LocalDestinationConfig(path: root.path, retentionDays: 5),
            );
    expect(result.getOrThrow(), 0);
    expect(await manifest.exists(), isTrue);
  });

  test('should delete expired PostgreSQL backup directories', () async {
    final expired = Directory(
      p.join(root.path, 'shop_full_2026-11-20T09-00-00'),
    )..createSync();
    File(p.join(expired.path, 'backup_manifest')).writeAsStringSync('old');
    final keep = Directory(p.join(root.path, 'shop_full_2026-12-01T09-00-00'))
      ..createSync();
    File(p.join(keep.path, 'backup_manifest')).writeAsStringSync('keep');

    final result =
        await LocalBackupRetention(
          clock: () => DateTime(2026, 12, 3, 11, 15),
        ).cleanOldBackups(
          config: LocalDestinationConfig(path: root.path, retentionDays: 5),
        );

    expect(result.getOrNull(), 1);
    expect(expired.existsSync(), isFalse);
    expect(keep.existsSync(), isTrue);
  });

  test('should skip cleanup when retentionDays is unlimited', () async {
    File(p.join(root.path, 'db_full_2020-01-01T09-00-00.bak'))
        .writeAsStringSync('old');

    final result =
        await LocalBackupRetention(
          clock: () => DateTime(2026, 12, 3),
        ).cleanOldBackups(
          config: LocalDestinationConfig(path: root.path, retentionDays: 0),
        );

    expect(result.getOrNull(), 0);
    expect(
      File(p.join(root.path, 'db_full_2020-01-01T09-00-00.bak')).existsSync(),
      isTrue,
    );
  });

  for (final scenario in [
    'firebird',
    'postgres',
    'token',
    'cutoff',
    'emptyFolder',
  ]) {
    test('retention keeps the recoverable set for $scenario', () async {
      Future<File> file(String name) =>
          File(p.join(root.path, name)).writeAsString('x');
      Future<Directory> pg(String name) async {
        final folder = await Directory(p.join(root.path, name)).create();
        await File(p.join(folder.path, 'backup_manifest')).writeAsString('x');
        return folder;
      }

      Future<String?> check() => missingFirebirdNbackupChainPattern(
        outputDirectory: root.path,
        databaseStem: 'db',
        nbackupLevel: 1,
      );
      late FileSystemEntity base;
      switch (scenario) {
        case 'firebird':
          base = await file('db_full_2026-11-01T09-00-00.nbk');
          await file('db_nbackup_B1_2026-11-30T09-00-00.nbk');
          await file('db_fullSingle_2026-12-01T09-00-00.fbk');
          expect(await check(), isNull);
        case 'postgres':
          base = await pg('shop_full_2026-11-01T09-00-00');
          await pg('shop_incremental_2026-11-30T09-00-00');
          await file('shop_fullSingle_2026-12-01T09-00-00.backup');
        case 'token':
          base = await file('cliente_log_matriz_full_2026-11-01T09-00-00.bak');
        case 'cutoff':
          base = await file('db_full_2026-11-27T09-00-00.bak');
          await file('db_differential_2026-11-30T09-00-00.bak');
          await file('db_full_2026-12-01T09-00-00.bak');
        case 'emptyFolder':
          base = await Directory(p.join(root.path, 'pastas-do-usuario'))
              .create();
      }
      final result =
          await LocalBackupRetention(
            clock: () => DateTime(2026, 12, 3),
          ).cleanOldBackups(
            config: LocalDestinationConfig(path: root.path, retentionDays: 5),
          );
      expect(result.getOrThrow(), 0);
      if (scenario == 'firebird') expect(await check(), isNull);
      expect(base.existsSync(), isTrue);
    });
  }

  test(
    'retention preserves empty directories of a PostgreSQL backup',
    () async {
      final folder = await Directory(
        p.join(root.path, 'db_full_2026-11-01T09-00-00'),
      ).create();
      final empty = await Directory(p.join(folder.path, 'pg_twophase'))
          .create();
      final manifest = await File(p.join(folder.path, 'backup_manifest'))
          .writeAsString('keep');
      final result =
          await LocalBackupRetention(
            clock: () => DateTime(2026, 12, 3),
          ).cleanOldBackups(
            config: LocalDestinationConfig(path: root.path, retentionDays: 5),
          );
      expect(result.getOrThrow(), 0);
      expect(manifest.existsSync(), isTrue);
      expect(empty.existsSync(), isTrue);
    },
  );
}

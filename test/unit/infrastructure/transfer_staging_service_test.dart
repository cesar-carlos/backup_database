import 'dart:io';

import 'package:backup_database/infrastructure/transfer_staging_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory tempRoot;
  late Directory transferBase;
  late TransferStagingService service;

  setUp(() {
    tempRoot = Directory.systemTemp.createTempSync('transfer_staging_test_');
    transferBase = Directory(p.join(tempRoot.path, 'transfer'))..createSync();
    service = TransferStagingService(transferBasePath: transferBase.path);
  });

  tearDown(() {
    if (tempRoot.existsSync()) {
      tempRoot.deleteSync(recursive: true);
    }
  });

  test('copyToStaging copies file and returns posix relative path', () async {
    final sourceFile = File(p.join(tempRoot.path, 'backup.bak'))
      ..writeAsStringSync('data');

    final relative = await service.copyToStaging(sourceFile.path, 'sched-a');

    expect(relative, isNotNull);
    expect(relative, 'remote/sched-a/backup.bak');
    final staged = File(
      p.join(transferBase.path, 'remote', 'sched-a', 'backup.bak'),
    );
    expect(await staged.exists(), isTrue);
    expect(await staged.readAsString(), 'data');
  });

  test('copyToStaging copies directory tree recursively', () async {
    final sourceDir = Directory(p.join(tempRoot.path, 'my_backup'))
      ..createSync();
    File(p.join(sourceDir.path, 'a.txt')).writeAsStringSync('a');
    final sub = Directory(p.join(sourceDir.path, 'sub'))..createSync();
    File(p.join(sub.path, 'b.txt')).writeAsStringSync('b');

    final relative = await service.copyToStaging(sourceDir.path, 'sched-b');

    expect(relative, isNotNull);
    expect(relative, 'remote/sched-b/my_backup');
    final root = Directory(
      p.join(transferBase.path, 'remote', 'sched-b', 'my_backup'),
    );
    expect(await root.exists(), isTrue);
    expect(
      await File(p.join(root.path, 'a.txt')).readAsString(),
      'a',
    );
    expect(
      await File(p.join(root.path, 'sub', 'b.txt')).readAsString(),
      'b',
    );
  });

  test('should preserve source when the staging tree overlaps it', () async {
    final folder = Directory(p.join(transferBase.path, 'remote', 'run', 'db'))
      ..createSync(recursive: true);
    final file = File(p.join(folder.path, 'db.bak'))..writeAsStringSync('keep');
    expect(await service.copyToStaging(folder.path, 'run'), isNull);
    expect(await service.copyToStaging(tempRoot.path, 'run'), isNull);
    expect(await file.readAsString(), 'keep');
  });

  test(
    'should reject invalid folder keys without touching other backups',
    () async {
      final file = File(p.join(tempRoot.path, 'db.bak'))
        ..writeAsStringSync('keep');
      await service.copyToStaging(file.path, 'valid');
      for (final key in ['', '.', '..', 'a/b', r'a\b', 'ends.']) {
        expect(await service.copyToStaging(file.path, key), isNull);
        await service.cleanupStaging(key);
      }
      expect(
        await File(p.join(transferBase.path, 'remote', 'valid', 'db.bak'))
            .readAsString(),
        'keep',
      );
    },
  );

  test(
    'should count retention from publication and replace a previous file',
    () async {
      final now = DateTime.utc(2026, 6, 15, 12);
      final svc = TransferStagingService(
        transferBasePath: transferBase.path,
        clock: () => now,
      );
      final file = File(p.join(tempRoot.path, 'db.bak'));
      for (final data in ['first', 'second']) {
        await file.writeAsString(data);
        await file.setLastModified(now.subtract(const Duration(days: 5)));
        expect(await svc.copyToStaging(file.path, 'run'), 'remote/run/db.bak');
      }
      await svc.cleanupOldBackups();
      final staged = File(p.join(transferBase.path, 'remote', 'run', 'db.bak'));
      expect(await staged.readAsString(), 'second');
      expect((await staged.lastModified()).toUtc(), now);
      expect(await transferBase.list().length, 1);
    },
  );

  test(
    'should replace a complete directory and keep the source intact',
    () async {
      final source = Directory(p.join(tempRoot.path, 'data'))..createSync();
      final first = File(p.join(source.path, 'first'))
        ..writeAsStringSync('original');
      expect(
        await service.copyToStaging(source.path, 'run'),
        'remote/run/data',
      );
      final second = await first.rename(p.join(source.path, 'second'));
      expect(
        await service.copyToStaging(source.path, 'run'),
        'remote/run/data',
      );
      final folder = Directory(
        p.join(transferBase.path, 'remote', 'run', 'data'),
      );
      expect(p.basename((await folder.list().single).path), 'second');
      expect(await second.readAsString(), 'original');
      expect(await transferBase.list().length, 1);
    },
  );

  test(
    'copyToStaging uses remoteFolderKey when set (staging por runId)',
    () async {
      final sourceFile = File(p.join(tempRoot.path, 'x.bak'))
        ..writeAsStringSync('z');
      const runKey = 'sched-1_aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee';

      final relative = await service.copyToStaging(
        sourceFile.path,
        'sched-1',
        remoteFolderKey: runKey,
      );

      expect(relative, 'remote/$runKey/x.bak');
      final staged = File(p.join(transferBase.path, 'remote', runKey, 'x.bak'));
      expect(await staged.exists(), isTrue);
      expect(await staged.readAsString(), 'z');
    },
  );

  test('cleanupStaging removes remoteFolderKey directory when set', () async {
    final f = File(p.join(transferBase.path, 'remote', 'k99', 'f.txt'));
    f.createSync(recursive: true);
    f.writeAsStringSync('x');

    await service.cleanupStaging('ignored', remoteFolderKey: 'k99');

    expect(
      Directory(p.join(transferBase.path, 'remote', 'k99')).existsSync(),
      isFalse,
    );
  });

  for (final directory in [false, true]) {
    test(
      'should keep prior publication after a failed copy, directory=$directory',
      () async {
        final root = Directory(p.join(tempRoot.path, 'backup'))..createSync();
        final file = File(p.join(root.path, 'data.bak'))
          ..writeAsStringSync('original');
        final source = directory ? root.path : file.path;
        final relative = await service.copyToStaging(source, 'run');
        expect(relative, isNotNull);
        final staged = File(
          p.join(transferBase.path, relative, directory ? 'data.bak' : null),
        );
        await file.writeAsString('replacement');
        final failing = TransferStagingService(
          transferBasePath: transferBase.path,
          clock: () => throw const FileSystemException('timestamp failed'),
        );
        expect(await failing.copyToStaging(source, 'run'), isNull);
        expect(await staged.readAsString(), 'original');
        expect(await file.readAsString(), 'replacement');
        expect(await transferBase.list().length, 1);
      },
    );
  }

  test('cleanupOldBackups remove pasta remota expirada (inteira)', () async {
    final now = DateTime.utc(2026, 6, 15, 12);
    final svc = TransferStagingService(
      transferBasePath: transferBase.path,
      clock: () => now,
    );
    final oldFile = File(p.join(transferBase.path, 'remote', 'run-a', 'x.bak'));
    oldFile.createSync(recursive: true);
    oldFile.writeAsStringSync('x');
    oldFile.setLastModifiedSync(now.subtract(const Duration(hours: 25)));

    await svc.cleanupOldBackups();

    expect(
      Directory(p.join(transferBase.path, 'remote', 'run-a')).existsSync(),
      isFalse,
    );
  });

  test('cleanupOldBackups mantem pasta dentro do TTL', () async {
    final now = DateTime.utc(2026, 6, 15, 12);
    final svc = TransferStagingService(
      transferBasePath: transferBase.path,
      clock: () => now,
    );
    final f = File(p.join(transferBase.path, 'remote', 'run-b', 'x.bak'));
    f.createSync(recursive: true);
    f.writeAsStringSync('x');
    f.setLastModifiedSync(now.subtract(const Duration(hours: 1)));

    await svc.cleanupOldBackups();

    expect(f.existsSync(), isTrue);
  });
}

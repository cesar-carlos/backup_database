import 'dart:io';

import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/core/utils/upload_cancellation.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_copy_integrity.dart';
import 'package:backup_database/infrastructure/external/destinations/local_destination_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;

  test('rejects a destination alias to the temporary directory', () async {
    final dir = await Directory(p.join(root.path, 'source')).create();
    final alias = await Link(p.join(root.path, 'alias')).create(dir.path);
    try {
      final file = await File(p.join(dir.path, 'sample.bak'))
          .writeAsString('original');
      final result = await LocalDestinationService().upload(
        sourceFilePath: file.path,
        config: LocalDestinationConfig(
          path: alias.path,
          createSubfoldersByDate: false,
        ),
      );
      expect(result.isError(), isTrue);
      expect(await file.readAsString(), 'original');
    } finally {
      await alias.delete();
    }
  });

  for (final mode in ['cancel', 'changed', 'success']) {
    test('publish after verification only, $mode', () async {
      final source = await File(p.join(root.path, 'sample.bak'))
          .writeAsString('new');
      final dir = await Directory(p.join(root.path, 'output')).create();
      final previous = await File(p.join(dir.path, 'sample.bak'))
          .writeAsString('old');
      var triggered = false;
      final result = await LocalDestinationService().upload(
        sourceFilePath: source.path,
        config: LocalDestinationConfig(
          path: dir.path,
          createSubfoldersByDate: false,
        ),
        isCancelled: () => triggered && mode == 'cancel',
        onProgress: (progress, [step]) {
          if (progress > 0 && !triggered) {
            triggered = true;
            if (mode == 'changed') source.writeAsStringSync('mod');
          }
        },
      );
      expect(triggered, isTrue);
      if (mode == 'cancel') {
        expect(result.exceptionOrNull(), UploadCancellation.cancelledFailure);
      }
      expect(result.isSuccess(), mode == 'success');
      expect(await previous.readAsString(), mode == 'success' ? 'new' : 'old');
      expect(await dir.list().toList(), hasLength(1));
    });
  }

  setUp(() {
    root = Directory.systemTemp.createTempSync('local-copy-integrity-');
  });

  tearDown(() {
    if (root.existsSync()) root.deleteSync(recursive: true);
  });

  test('should delete destination when copied size diverges', () async {
    final source = File(p.join(root.path, 'source.bak'))
      ..writeAsStringSync('abc');
    final destination = File(p.join(root.path, 'dest.bak'))
      ..writeAsStringSync('ab');

    final failure = await const LocalCopyIntegrity().rejectCorruptCopy(
      sourceFile: source,
      destinationFile: destination,
      enableHashValidation: false,
    );

    expect(failure, isNotNull);
    expect(failure!.code, FailureCodes.integrityValidationFailed);
    expect(destination.existsSync(), isFalse);
    expect(source.existsSync(), isTrue);
  });

  test('should delete destination when SHA-256 diverges', () async {
    final source = File(p.join(root.path, 'source.bak'))
      ..writeAsStringSync('abc');
    final destination = File(p.join(root.path, 'dest.bak'))
      ..writeAsStringSync('abd');

    final failure = await const LocalCopyIntegrity().rejectCorruptCopy(
      sourceFile: source,
      destinationFile: destination,
      enableHashValidation: true,
    );

    expect(failure, isNotNull);
    expect(failure!.code, FailureCodes.integrityValidationFailed);
    expect(destination.existsSync(), isFalse);
    expect(source.existsSync(), isTrue);
  });

  test('should keep destination when size and hash match', () async {
    final source = File(p.join(root.path, 'source.bak'))
      ..writeAsStringSync('abc');
    final destination = File(p.join(root.path, 'dest.bak'))
      ..writeAsStringSync('abc');

    final failure = await const LocalCopyIntegrity().rejectCorruptCopy(
      sourceFile: source,
      destinationFile: destination,
      enableHashValidation: true,
    );

    expect(failure, isNull);
    expect(destination.existsSync(), isTrue);
  });
}

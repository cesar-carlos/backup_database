import 'dart:io';

import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_copy_integrity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;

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

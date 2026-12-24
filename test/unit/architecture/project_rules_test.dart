import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../../tools/check_project_rules.dart' as rules;

void main() {
  test(
    'resolves relative, conditional and package directives, ignoring comments',
    () {
      const path = 'lib/application/providers/test.dart';
      const code = '''
// import 'fake.dart';
import '../service.dart'
    if (dart.library.io) '../../infrastructure/dao.dart';
export 'package:backup_database/presentation/example.dart' show Example;
''';
      final targets = rules.dependencies(path, code);
      expect(targets, [
        'lib/application/service.dart',
        'lib/infrastructure/dao.dart',
        'lib/presentation/example.dart',
      ]);
      expect(targets.where((t) => rules.violatesLayer(path, t)), hasLength(2));
    },
  );

  test('keeps composition outside domain and application', () {
    for (final layer in ['domain', 'application']) {
      final path = 'lib/$layer/example.dart';
      expect(
        rules.violatesLayer(path, 'lib/core/di/service_locator.dart'),
        isTrue,
      );
      expect(
        rules.violatesLayer(path, 'lib/domain/entities/schedule.dart'),
        isFalse,
      );
    }
    expect(
      rules.violatesLayer('lib/domain/a.dart', 'package:flutter/widgets.dart'),
      isTrue,
    );
    expect(
      rules.violatesLayer(
        'lib/infrastructure/a.dart',
        'lib/application/b.dart',
      ),
      isTrue,
    );
    expect(
      rules.violatesLayer(
        'lib/presentation/a.dart',
        'lib/infrastructure/b.dart',
      ),
      isTrue,
    );
    expect(
      rules.violatesLayer('lib/core/di/a.dart', 'lib/infrastructure/b.dart'),
      isFalse,
    );
  });

  test('only the index may apply globally and scoped globs must be relative', () {
    const text =
        '---\ndescription: Test\nalwaysApply: false\nglobs: "lib/**/*.dart"\n---\nBody';
    final globs = rules.parseRule('testing.mdc', text.replaceAll('\n', '\r\n'));
    expect(globs.single.matches('lib/application/service.dart'), isTrue);
    for (final invalid in [
      text.replaceFirst('false', 'true'),
      text.replaceFirst('lib/', '../'),
      text.replaceFirst('description:', 'other:'),
      text.replaceFirst('Body', ''),
    ]) {
      expect(
        () => rules.parseRule('testing.mdc', invalid),
        throwsFormatException,
      );
    }
    expect(
      () => rules.parseRule('rules_index.mdc', text),
      throwsFormatException,
    );
  });

  test(
    'checks local file links without treating examples or URLs as files',
    () {
      expect(
        rules.localLinks('''
[local](guide.md#section) [web](https://example.com)
`[example](fake.md)`
```dart
[example](fake2.md)
```
'''),
        ['guide.md'],
      );
    },
  );

  group('implementation index', () {
    late Directory directory;

    void write(String name, String text) {
      File(p.join(directory.path, name)).writeAsStringSync(text);
    }

    setUp(() {
      directory = Directory.systemTemp.createTempSync('implementation-index-');
      addTearDown(() => directory.deleteSync(recursive: true));
    });

    test('accepts a listed topic pointing at an existing file', () {
      write('README.md', '[Backup](backup.md)');
      write('backup.md', '[Source](source.dart)');
      write('source.dart', 'void main() {}');

      expect(rules.checkImplementationIndex(directory), isEmpty);
    });

    test(
      'reports missing index, duplicate entries, orphans and stale links',
      () {
        expect(
          rules.checkImplementationIndex(directory).single,
          contains('Índice ausente'),
        );
        write('README.md', '[A](a.md) [Again](a.md) [Missing](b.md)');
        write('a.md', '[Test](old_test.dart)');
        write('orphan.md', '# Unlisted');

        expect(
          rules.checkImplementationIndex(directory),
          unorderedEquals([
            contains('ficha duplicada a.md'),
            contains('link quebrado para b.md'),
            contains('link quebrado para old_test.dart'),
            contains('orphan.md: ficha ausente'),
          ]),
        );
      },
    );
  });
}

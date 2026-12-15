import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:glob/glob.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

const _rules = '.cursor/rules';
const _layers = {
  'domain': {'domain', 'core', 'shared'},
  'application': {'application', 'domain', 'core', 'shared'},
  'infrastructure': {'infrastructure', 'domain', 'core', 'shared'},
  'presentation': {'presentation', 'application', 'domain', 'core', 'shared'},
};

/// Resolve relative and package URIs, including all conditional branches.
Iterable<String> dependencies(String path, String code) sync* {
  final unit = parseString(
    content: code,
    path: path,
    throwIfDiagnostics: false,
  ).unit;
  for (final directive in unit.directives.whereType<UriBasedDirective>()) {
    final strings = [
      directive.uri,
      if (directive is NamespaceDirective)
        for (final config in directive.configurations) config.uri,
    ];
    for (final literal in strings) {
      final value = literal.stringValue;
      if (value == null) continue;
      final uri = Uri.parse(value);
      if (uri.scheme == 'package' && uri.path.startsWith('backup_database/')) {
        yield p.posix.join('lib', uri.pathSegments.skip(1).join('/'));
      } else if (!uri.hasScheme) {
        yield p.posix.normalize(p.posix.join(p.posix.dirname(path), uri.path));
      } else {
        yield value;
      }
    }
  }
}

bool violatesLayer(String source, String target) {
  final layer = source.split('/')[1];
  final allowed = _layers[layer];
  if (allowed == null) return false;
  if (layer == 'domain' || layer == 'application') {
    if (target == 'lib/core/core.dart' ||
        target.startsWith('lib/core/di/') ||
        target.startsWith('package:get_it/')) {
      return true;
    }
  }
  if (layer == 'domain' &&
      RegExp(r'^(dart:ui$|package:(flutter|drift|dio|http|win32)/)')
          .hasMatch(target)) {
    return true;
  }
  return target.startsWith('lib/') && !allowed.contains(target.split('/')[1]);
}

List<Glob> parseRule(String name, String text) {
  final header = RegExp(r'^---\r?\n([\s\S]*?)\r?\n---\r?\n').firstMatch(text);
  if (header == null || text.substring(header.end).trim().isEmpty) {
    throw const FormatException('Cabeçalho ou corpo ausente');
  }
  final yaml = loadYaml(header[1]!);
  if (yaml is! YamlMap ||
      yaml['description'] is! String ||
      (yaml['description'] as String).trim().isEmpty ||
      yaml['alwaysApply'] != (name == 'rules_index.mdc')) {
    throw const FormatException('Confira description e alwaysApply');
  }
  if (!yaml.containsKey('globs')) return [];
  final value = yaml['globs'];
  if (value is! String || name == 'rules_index.mdc') {
    throw const FormatException('globs inválido');
  }
  final patterns = value.split(',').map((g) => g.trim()).toList();
  if (patterns.toSet().length != patterns.length ||
      patterns.any(
        (g) =>
            g.isEmpty ||
            g.contains(r'\') ||
            p.windows.isAbsolute(g) ||
            g.split('/').contains('..'),
      )) {
    throw const FormatException('Use padrões relativos e únicos com /');
  }
  return [for (final g in patterns) Glob(g, context: p.posix)];
}

Iterable<String> localLinks(String text) sync* {
  final prose = text.replaceAll(RegExp(r'```[\s\S]*?```|`[^`\n]+`'), '');
  for (final match in RegExp(r'\[[^\]\n]*\]\(([^)\s]+)\)').allMatches(prose)) {
    final uri = Uri.parse(match[1]!);
    if (!uri.hasScheme && uri.path.isNotEmpty) {
      yield Uri.decodeComponent(uri.path);
    }
  }
}

Iterable<String> checkRules() sync* {
  final index = File('$_rules/README.md').readAsStringSync();
  final listed = localLinks(index).toSet();
  final scopes = <String, List<Glob>>{};
  final files = [
    File('AGENTS.md'),
    ...Directory(_rules).listSync().whereType<File>().where(
      (f) => f.path.endsWith('.mdc') || f.path.endsWith('.md'),
    ),
  ];
  for (final file in files) {
    final name = p.basename(file.path);
    final text = file.readAsStringSync();
    if (name.endsWith('.mdc')) {
      try {
        scopes[name] = parseRule(name, text);
      } on FormatException catch (e) {
        yield '$name: $e';
      }
      if (!listed.contains(name)) yield '$name ausente no README das regras';
    }
    for (final link in localLinks(text)) {
      final target = p.normalize(p.join(file.parent.path, link));
      if (FileSystemEntity.typeSync(target) == FileSystemEntityType.notFound) {
        yield '${file.path}: link quebrado para $link';
      }
    }
  }
  if (!scopes.containsKey('rules_index.mdc')) yield 'Índice global ausente';
  const app = {
    'coding_style',
    'general_rules',
    'null_safety',
    'clean_architecture',
    'project_specifics',
    'security',
    'performance',
  };
  const samples = {
    'lib/presentation/widgets/example.dart': {
      'flutter_widgets',
      'ui_ux_design',
      ...app,
    },
    'lib/infrastructure/repositories/example.dart': {
      ...app,
    },
    'test/unit/example_test.dart': {
      'testing',
      'security',
      'coding_style',
      'general_rules',
      'null_safety',
    },
    'docs/README.md': <String>{},
  };
  for (final MapEntry(key: path, value: required) in samples.entries) {
    final matches = {
      for (final e in scopes.entries)
        if (e.value.any((g) => g.matches(path)))
          p.basenameWithoutExtension(e.key),
    };
    final missing = required.difference(matches);
    if (missing.isNotEmpty) yield '$path: regras ausentes $missing';
    final unexpected = matches.difference(required);
    if (unexpected.isNotEmpty) {
      yield '$path: regras inesperadas $unexpected';
    }
  }
}

void main() {
  final errors = checkRules().toList();
  var count = 0;
  for (final file in Directory(
    'lib',
  ).listSync(recursive: true, followLinks: false).whereType<File>()) {
    final path = p.split(file.path).join('/');
    if (!path.endsWith('.dart') || !_layers.containsKey(path.split('/')[1])) {
      continue;
    }
    count++;
    for (final target in dependencies(path, file.readAsStringSync())) {
      if (violatesLayer(path, target)) errors.add('$path -> $target');
    }
  }
  if (errors.isNotEmpty) {
    stderr.writeln((errors..sort()).join('\n'));
    exitCode = 1;
    return;
  }
  stdout.writeln(
    'Regras e $count arquivos Dart das quatro camadas verificados.',
  );
}

import 'dart:io';

import 'package:path/path.dart' as p;

/// Politica de retencao por `lastModified` para artefatos em `remote/...`
/// (PR-4). Reutilizada em diagnostico e transferencia para a mesma
/// semantica de expiracao.
class RemoteStagingArtifactTtl {
  RemoteStagingArtifactTtl({
    this.retention = const Duration(hours: 24),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  /// Padrao do plano: 24 h apos o mtime do arquivo de referencia.
  final Duration retention;
  final DateTime Function() _clock;

  /// `true` quando [mtime] + [retention] ja passou em relacao ao instante
  /// retornado por `_clock`.
  bool isMtimeExpired(DateTime mtime) {
    return _clock().isAfter(mtime.add(retention));
  }

  Future<bool> isFileExpiredByRetention(File file) async {
    return isMtimeExpired(await file.lastModified());
  }

  /// Para pastas (ex.: zip de `remote/<runId>/`), usa o arquivo mais recente.
  Future<bool> isDirectoryExpiredByNewestFile(Directory dir) async {
    final newest = await newestFileInTree(dir);
    if (newest == null) {
      return false;
    }
    return isFileExpiredByRetention(newest);
  }

  DateTime expiresAtForMtime(DateTime mtime) => mtime.add(retention);

  /// `expiresAt` do artefato mais recente em `remote/<runId>/` ou, em
  /// layout legado, `remote/<scheduleId>/` derivado do [runId].
  Future<DateTime?> expiresAtForRunInStaging(
    String stagingBase,
    String runId,
  ) async {
    final perRunDir = await stagingDirectory(stagingBase, runId);
    if (perRunDir == null) return null;
    if (await perRunDir.exists()) {
      final newest = await newestFileInTree(perRunDir);
      if (newest != null) {
        return expiresAtForMtime(await newest.lastModified());
      }
    }
    final scheduleId = scheduleIdFromRunId(runId);
    if (scheduleId == null) {
      return null;
    }
    final scheduleDir = await stagingDirectory(stagingBase, scheduleId);
    if (scheduleDir == null || !await scheduleDir.exists()) {
      return null;
    }
    final newest = await newestFileInTree(scheduleDir);
    if (newest == null) {
      return null;
    }
    return expiresAtForMtime(await newest.lastModified());
  }

  /// Extrai `scheduleId` de `runId` no formato `<scheduleId>_<uuid>`.
  static String? scheduleIdFromRunId(String runId) {
    if (runId.isEmpty) {
      return null;
    }
    final lastUnderscore = runId.lastIndexOf('_');
    if (lastUnderscore < 1) {
      return null;
    }
    final suffix = runId.substring(lastUnderscore + 1);
    if (suffix.length < 32) {
      return null;
    }
    return runId.substring(0, lastUnderscore);
  }

  /// Arquivo mais recente por `lastModified` (desempate por path).
  static Future<File?> newestFileInTree(Directory root) async {
    File? newest;
    DateTime? newestM;
    await for (final entity in root.list(
      recursive: true,
      followLinks: false,
    )) {
      if (entity is File) {
        final m = await entity.lastModified();
        if (newestM == null || m.isAfter(newestM)) {
          newest = entity;
          newestM = m;
        }
      }
    }
    return newest;
  }
}

/// Aceita apenas uma pasta diretamente sob remote, sem links ou junções.
Future<Directory?> stagingDirectory(String base, String key) async {
  if (key.trim().isEmpty ||
      key != key.trim() ||
      key.endsWith('.') ||
      RegExp(r'[\\/:\x00-\x1F]').hasMatch(key)) {
    return null;
  }
  final remote = Directory(p.join(base, 'remote'));
  final folder = Directory(p.join(remote.path, key));
  for (final dir in [remote, folder]) {
    final type = await FileSystemEntity.type(dir.path, followLinks: false);
    if (type == FileSystemEntityType.notFound) continue;
    if (type != FileSystemEntityType.directory) return null;
    final resolved = await dir.resolveSymbolicLinks();
    final parent = await dir.parent.resolveSymbolicLinks();
    if (!p.equals(resolved, p.join(parent, p.basename(dir.path)))) return null;
  }
  return folder;
}

bool isPathUnderRemoteStaging(String allowedBase, String absoluteResolved) {
  final base = p.normalize(p.absolute(allowedBase));
  final resolved = p.normalize(p.absolute(absoluteResolved));
  if (!p.isWithin(base, resolved)) {
    return false;
  }
  final rel = p.normalize(p.relative(resolved, from: base));
  final parts = p.split(rel).where((s) => s.isNotEmpty).toList();
  return parts.isNotEmpty && parts.first == 'remote';
}

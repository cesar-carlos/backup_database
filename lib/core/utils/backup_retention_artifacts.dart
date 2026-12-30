import 'package:backup_database/core/utils/remote_upload_staging.dart';
import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:path/path.dart' as p;

class BackupRetentionArtifact {
  const BackupRetentionArtifact({
    required this.name,
    required this.date,
  });

  final String name;
  final DateTime date;
}

/// Classifies backup filenames for retention: user-file protection and
/// restorable-chain protection (Firebird nbackup, SQL Server full/diff/log,
/// PostgreSQL incremental).
///
/// Sybase still uses `_b{shortId}` via destination
/// `protectedBackupIdShortPrefixes`.
/// This helper covers SGBDs whose chain is encoded in the filename
/// (`_full_`, `_nbackup_B1_`, `_differential_`, `_incremental_`, `_log_`)
/// even when those files were uploaded without a backup-id suffix.
class BackupRetentionArtifacts {
  BackupRetentionArtifacts._();

  static const Set<String> backupFileExtensions = {
    '.bak',
    '.trn',
    '.dump',
    '.backup',
    '.tar',
    '.db',
    '.log',
    '.sql',
    '.fbk',
    '.nbk',
    '.gbk',
    '.zip',
    '.7z',
    '.gz',
    '.rar',
    '.bz2',
    '.xz',
    '.zst',
  };

  static const Set<String> strongBackupExtensions = {
    '.bak',
    '.trn',
    '.dump',
    '.backup',
    '.fbk',
    '.nbk',
    '.gbk',
  };

  static final RegExp _chainTokenPattern = RegExp(
    r'_(nbackup_B\d+|incremental|differential|log|fullSingle|full)_(?=\d{4}-\d{2}-\d{2})',
    caseSensitive: false,
  );

  static final _temporarySuffix = RegExp(
    r'(?:\.[a-f0-9]{8}-(?:[a-f0-9]{4}-){3}[a-f0-9]{12})?\.(?:tmp|uploading)$',
  );

  static bool isTemporary(String name) {
    final lower = name.toLowerCase();
    return lower.endsWith('.part') ||
        lower.endsWith('.tmp') ||
        RemoteUploadStaging.isStagingName(lower);
  }

  static String _normalizedName(String name) {
    return name.toLowerCase().replaceFirst(_temporarySuffix, '');
  }

  /// Whether [filePath] looks like a backup dump (or compressed dump)
  /// rather than a user file sharing the destination folder.
  static bool looksLikeBackupArtifact(
    String filePath, {
    String? parentName,
  }) {
    final fileName = p.basename(filePath);
    final lower = _normalizedName(fileName);
    if (lower.isEmpty) return false;
    if (!backupFileExtensions.any(lower.endsWith)) return false;

    final parentIsDateFolder = RetentionCutoff.isDateFolderName(
      parentName ?? p.basename(p.dirname(filePath)),
    );
    if (parentIsDateFolder) return true;
    if (strongBackupExtensions.any(lower.endsWith)) return true;
    if (parseChainName(fileName) != null) return true;
    return RetentionCutoff.dateFromFileName(fileName) != null;
  }

  // pg_basebackup uses ISO timestamps with ':' replaced by '-'. The
  // optional decimal portion belongs to the time, not a file extension.
  static final _postgresDirectory = RegExp(
    r'_(?:full|incremental|differential)_\d{4}-\d{2}-\d{2}T\d{2}-\d{2}-\d{2}(?:\.\d{3,6})?Z?$',
    caseSensitive: false,
  );

  static bool looksLikeBackupDirectory(String dirName) =>
      _postgresDirectory.hasMatch(dirName) &&
      RetentionCutoff.dateFromFileName(dirName) != null;

  static ({String stem, bool isFull})? parseChainName(String name) {
    final normalized = _normalizedName(name);
    final match = _chainTokenPattern.allMatches(normalized).lastOrNull;
    if (match == null) return null;
    final token = match.group(1)!.toLowerCase();
    return (
      stem: normalized.substring(0, match.start),
      isFull: token == 'full' || token == 'fullsingle',
    );
  }

  static final _stripe = RegExp(
    r'\.part\d+of\d+(?:_b[a-f0-9]{8})?(?:\.bak(?:[._]|$)|$)',
    caseSensitive: false,
  );
  static bool isLooseStripe(String name) => _stripe.hasMatch(p.basename(name));

  static final _typeHint = RegExp(
    r'_(?:nbackup_b\d+|incremental|differential|log|fullsingle|full)_',
  );

  static final _shortId = RegExp(r'_b[a-f0-9]{8}(?=\.)');
  static final _archive = RegExp(r'\.(zip|rar|7z|gz|bz2|xz|zst)$');
  static final _physicalIncremental = RegExp(r'_incremental_\d{4}-\d{2}-\d{2}');

  static String _family(String name, bool physicalPostgres) {
    final lower = name.toLowerCase();
    final tag = _chainTokenPattern.allMatches(lower).last;
    final token = tag[1]!;
    final tail = lower
        .substring(tag.end)
        .replaceFirst(_shortId, '')
        .replaceFirst(_archive, '');
    // SQL Server produces a physical .bak for both full variants. A
    // Firebird gbak or PostgreSQL pg_dump cannot base a physical chain.
    if (token == 'fullsingle' &&
        !tail.endsWith('.bak') &&
        !tail.contains('.bak.stripes-')) {
      return 'single:${p.extension(tail)}';
    }
    if (token.startsWith('nbackup') || tail.endsWith('.nbk')) return 'nbackup';
    if (tail.endsWith('.fbk') || tail.endsWith('.gbk')) return 'gbak';
    if (token == 'incremental' ||
        looksLikeBackupDirectory(lower) ||
        (physicalPostgres && looksLikeBackupDirectory('_${token}_$tail'))) {
      return 'postgres';
    }
    return 'standard';
  }

  /// Preserve each recoverable point in the window, including its older
  /// dependencies. A partial upload or loose stripe cannot prove a new base.
  static Set<String> protectedNames({
    required Iterable<BackupRetentionArtifact> artifacts,
    required DateTime cutoff,
  }) {
    final protected = <String>{};
    final groups = <(String, String), List<_ChainMember>>{};
    // A bare .zip can be an older single-file backup or a pg_basebackup
    // directory. Use physical backup names in this inventory to disambiguate.
    final postgresStems = <String>{};
    for (final artifact in artifacts) {
      final name = artifact.name.toLowerCase();
      if (isTemporary(name) || name.endsWith('.sha256')) continue;
      if (looksLikeBackupDirectory(name) ||
          _physicalIncremental.hasMatch(name)) {
        final chain = parseChainName(name);
        if (chain != null) postgresStems.add(chain.stem);
      }
    }
    for (final artifact in artifacts) {
      final name = artifact.name;
      if (isTemporary(name) ||
          name.toLowerCase().endsWith('.sha256') ||
          (!looksLikeBackupArtifact(name) && !looksLikeBackupDirectory(name))) {
        continue;
      }
      final chain = parseChainName(name);
      if (chain == null) {
        if (_typeHint.hasMatch(name.toLowerCase()) || _stripe.hasMatch(name)) {
          protected.add(name);
        }
        continue;
      }
      final key = (
        chain.stem,
        _family(name, postgresStems.contains(chain.stem)),
      );
      groups
          .putIfAbsent(key, () => [])
          .add(
            _ChainMember(
              name: name,
              date: RetentionCutoff.startOfLocalDay(artifact.date),
              // A loose device can expire after a complete replacement,
              // but can never supersede the last complete set.
              isFull: chain.isFull && !_stripe.hasMatch(name),
            ),
          );
    }
    for (final members in groups.values) {
      if (!members.any((m) => m.isFull || isLooseStripe(m.name))) continue;
      // Work backwards in calendar days. An incremental on a full's day
      // may precede that full, so retain the previous base in that case.
      members.sort((a, b) => b.date.compareTo(a.date));
      var needBase = true;
      var index = 0;
      while (index < members.length) {
        final day = members[index].date;
        final start = index;
        var hasFull = false;
        var hasDependent = false;
        while (index < members.length && members[index].date == day) {
          if (members[index++].isFull) {
            hasFull = true;
          } else {
            hasDependent = true;
          }
        }
        final inWindow = !day.isBefore(cutoff);
        if (!needBase && !inWindow) break;
        for (var i = start; i < index; i++) {
          protected.add(members[i].name);
        }
        if (hasFull) needBase = false;
        if (hasDependent) needBase = true;
      }
    }
    return protected;
  }

  static bool isProtectedName(String? name, Set<String> protectedNames) {
    if (name == null || name.isEmpty || protectedNames.isEmpty) {
      return false;
    }
    return protectedNames.contains(name);
  }
}

class _ChainMember {
  const _ChainMember({
    required this.name,
    required this.date,
    required this.isFull,
  });

  final String name;
  final DateTime date;
  final bool isFull;
}

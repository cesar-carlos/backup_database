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
    r'_((?:nbackup_B\d+)|incremental|differential|log|fullSingle|full)_',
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
    final match = _chainTokenPattern.firstMatch(_normalizedName(name));
    if (match == null) return null;
    final token = match.group(1)!.toLowerCase();
    return (
      stem: _normalizedName(name).substring(0, match.start),
      isFull: token == 'full' || token == 'fullsingle',
    );
  }

  /// Names that must not be deleted: last restorable chain, plus any
  /// chain whose full is still inside [cutoff].
  static Set<String> protectedNames({
    required Iterable<BackupRetentionArtifact> artifacts,
    required DateTime cutoff,
  }) {
    final parsed = <_ChainMember>[];
    for (final artifact in artifacts) {
      // An incomplete upload or checksum cannot supersede a restorable full.
      if (isTemporary(artifact.name) ||
          artifact.name.toLowerCase().endsWith('.sha256') ||
          (!looksLikeBackupArtifact(artifact.name) &&
              !looksLikeBackupDirectory(artifact.name))) {
        continue;
      }
      final chain = parseChainName(artifact.name);
      if (chain == null) continue;
      parsed.add(
        _ChainMember(
          name: artifact.name,
          date: RetentionCutoff.startOfLocalDay(artifact.date),
          stem: chain.stem,
          isFull: chain.isFull,
        ),
      );
    }
    if (parsed.isEmpty) return const {};

    final byStem = <String, List<_ChainMember>>{};
    for (final member in parsed) {
      byStem.putIfAbsent(member.stem, () => []).add(member);
    }

    final protected = <String>{};
    for (final members in byStem.values) {
      final fulls = members.where((m) => m.isFull).toList()
        ..sort((a, b) => a.date.compareTo(b.date));
      if (fulls.isEmpty) continue;

      final lastFullDate = fulls.last.date;
      final dependents = members.where((m) => !m.isFull).toList();
      for (var i = 0; i < fulls.length; i++) {
        final full = fulls[i];
        DateTime? nextFullDate;
        for (var j = i + 1; j < fulls.length; j++) {
          if (fulls[j].date.isAfter(full.date)) {
            nextFullDate = fulls[j].date;
            break;
          }
        }
        final isLastFull = !full.date.isBefore(lastFullDate);
        final isWithinRetention = !full.date.isBefore(cutoff);
        if (!isWithinRetention && !isLastFull) continue;

        protected.add(full.name);
        for (final dependent in dependents) {
          if (dependent.date.isBefore(full.date)) continue;
          if (nextFullDate != null && !dependent.date.isBefore(nextFullDate)) {
            continue;
          }
          protected.add(dependent.name);
        }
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
    required this.stem,
    required this.isFull,
  });

  final String name;
  final DateTime date;
  final String stem;
  final bool isFull;
}

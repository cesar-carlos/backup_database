/// Calendar-day cutoff used by destination retention.
///
/// The destination dialog tells the user that backups **before** a calendar
/// date will be deleted (e.g. "anteriores a 28/11/2026"). A rolling
/// `DateTime.now().subtract(Duration(days: N))` includes the current time
/// of day, so a date folder named `yyyy-MM-dd` (midnight) on the cutoff
/// day is treated as expired in the afternoon even though the UI says
/// that day is still retained.
class RetentionCutoff {
  RetentionCutoff._();

  static final RegExp dateFolderPattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');
  static final RegExp dateInNamePattern = RegExp(r'(\d{4}-\d{2}-\d{2})');

  static DateTime calendarDay(
    int retentionDays, {
    DateTime? now,
  }) {
    final current = now ?? DateTime.now();
    return DateTime(current.year, current.month, current.day).subtract(
      Duration(days: retentionDays),
    );
  }

  /// `0` (and negatives) mean keep forever — same contract as
  /// `RetentionDays.isUnlimited`. The destination dialog does not allow `0`.
  static bool isUnlimited(int retentionDays) => retentionDays <= 0;

  static String formatIsoDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  static String dateFolderName({DateTime? now}) =>
      formatIsoDate(now ?? DateTime.now());

  static DateTime startOfLocalDay(DateTime stamp) {
    final local = stamp.toLocal();
    return DateTime(local.year, local.month, local.day);
  }

  static DateTime? calendarDayFrom(DateTime? stamp) {
    if (stamp == null) return null;
    return startOfLocalDay(stamp);
  }

  static bool isDateFolderName(String name) => dateFolderPattern.hasMatch(name);

  static DateTime? parseIsoDate(String value) {
    if (!dateFolderPattern.hasMatch(value)) return null;
    final year = int.parse(value.substring(0, 4));
    final month = int.parse(value.substring(5, 7));
    final day = int.parse(value.substring(8, 10));
    final parsed = DateTime(year, month, day);
    if (parsed.year != year || parsed.month != month || parsed.day != day) {
      return null;
    }
    return parsed;
  }

  /// Backup artifacts are named `{database}_{type}_{isoTimestamp}.{ext}`.
  /// A database like `client-2020-01-15` therefore contains an older ISO
  /// date **before** the real backup timestamp. Prefer a date followed by
  /// `T` (ISO timestamp); otherwise use the last valid calendar date so
  /// the trailing backup date wins over a date embedded in the db name.
  static DateTime? dateFromFileName(String? name) {
    if (name == null || name.isEmpty) return null;
    DateTime? timestampDate;
    DateTime? lastValidDate;
    for (final match in dateInNamePattern.allMatches(name)) {
      final parsed = parseIsoDate(match.group(1)!);
      if (parsed == null) continue;
      lastValidDate = parsed;
      if (match.end < name.length && name[match.end] == 'T') {
        timestampDate = parsed;
      }
    }
    return timestampDate ?? lastValidDate;
  }

  /// Filename date wins; if the name has no ISO date token, fall back to
  /// [modified]. A malformed date token (`2025-02-31`) does **not** fall
  /// back — that would delete files the name-based parser intentionally
  /// skipped.
  static DateTime? resolveArtifactDate({
    required String? name,
    DateTime? modified,
  }) {
    final fromName = dateFromFileName(name);
    if (fromName != null) return fromName;
    if (name != null && dateInNamePattern.hasMatch(name)) return null;
    return calendarDayFrom(modified);
  }
}

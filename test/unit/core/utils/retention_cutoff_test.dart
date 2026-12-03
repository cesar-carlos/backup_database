import 'package:backup_database/core/utils/retention_cutoff.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RetentionCutoff.calendarDay', () {
    test('uses midnight so afternoon does not expire the cutoff date', () {
      final now = DateTime(2026, 12, 3, 11, 15);
      final cutoff = RetentionCutoff.calendarDay(5, now: now);

      expect(cutoff, DateTime(2026, 11, 28));
      expect(DateTime(2026, 11, 28).isBefore(cutoff), isFalse);
      expect(DateTime(2026, 11, 27).isBefore(cutoff), isTrue);
    });

    test('rolling subtract would expire the cutoff date folder', () {
      final now = DateTime(2026, 12, 3, 11, 15);
      final rolling = now.subtract(const Duration(days: 5));
      expect(DateTime(2026, 11, 28).isBefore(rolling), isTrue);
    });
  });

  group('RetentionCutoff.parseIsoDate', () {
    test('parses valid calendar dates', () {
      expect(
        RetentionCutoff.parseIsoDate('2026-11-28'),
        DateTime(2026, 11, 28),
      );
    });

    test('rejects overflow and non-folder names', () {
      expect(RetentionCutoff.parseIsoDate('2025-02-31'), isNull);
      expect(RetentionCutoff.parseIsoDate('2026-13-01'), isNull);
      expect(RetentionCutoff.parseIsoDate('README'), isNull);
      expect(RetentionCutoff.parseIsoDate('2026-11-28-extra'), isNull);
    });
  });

  group('RetentionCutoff.dateFromFileName', () {
    test('reads ISO date from backup filenames', () {
      expect(
        RetentionCutoff.dateFromFileName(
          'db_full_2026-11-27T11-15-00.123.bak',
        ),
        DateTime(2026, 11, 27),
      );
    });

    test('rejects invalid captured dates', () {
      expect(
        RetentionCutoff.dateFromFileName('backup_2025-02-31.run.part'),
        isNull,
      );
    });

    test('prefers the ISO timestamp over a date in the database name', () {
      expect(
        RetentionCutoff.dateFromFileName(
          'client-2020-01-15_full_2026-12-03T09-00-00.123.bak',
        ),
        DateTime(2026, 12, 3),
      );
    });

    test('uses the last calendar date when there is no timestamp T', () {
      expect(
        RetentionCutoff.dateFromFileName(
          'client-2020-01-15_full_2026-12-03.bak',
        ),
        DateTime(2026, 12, 3),
      );
    });
  });

  test('formatIsoDate pads month and day', () {
    expect(RetentionCutoff.formatIsoDate(DateTime(2026, 1, 5)), '2026-01-05');
  });

  test('isUnlimited treats 0 and negatives as keep-forever', () {
    expect(RetentionCutoff.isUnlimited(0), isTrue);
    expect(RetentionCutoff.isUnlimited(-1), isTrue);
    expect(RetentionCutoff.isUnlimited(1), isFalse);
  });

  test('dateFolderName uses the local calendar day', () {
    expect(
      RetentionCutoff.dateFolderName(now: DateTime(2026, 12, 3, 23, 59)),
      '2026-12-03',
    );
  });

  test('calendarDayFrom normalizes timestamps to local midnight', () {
    expect(
      RetentionCutoff.calendarDayFrom(DateTime(2026, 11, 27, 18, 40)),
      DateTime(2026, 11, 27),
    );
    expect(RetentionCutoff.calendarDayFrom(null), isNull);
  });

  test(
    'resolveArtifactDate does not fall back after a malformed date token',
    () {
      expect(
        RetentionCutoff.resolveArtifactDate(
          name: 'backup_2025-02-31.run.part',
          modified: DateTime(2025),
        ),
        isNull,
      );
      expect(
        RetentionCutoff.resolveArtifactDate(
          name: 'legacy.bak',
          modified: DateTime(2026, 11, 20, 9),
        ),
        DateTime(2026, 11, 20),
      );
    },
  );
}

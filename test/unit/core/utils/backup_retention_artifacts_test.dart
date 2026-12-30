import 'package:backup_database/core/utils/backup_retention_artifacts.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const uuid = '77250b1f-b0af-48c1-8a66-21a394184190';
  for (final suffix in [
    '.run.part',
    '.sha256',
    '.$uuid.tmp',
    '.$uuid.uploading',
    '.$uuid.uploading.previous',
  ]) {
    test('incomplete file $suffix never supersedes a full backup', () {
      const old = 'db_full_2026-10-01T09-00-00.bak';
      final recent = 'db_full_2026-11-01T09-00-00.bak$suffix';
      final protected = BackupRetentionArtifacts.protectedNames(
        artifacts: [
          BackupRetentionArtifact(name: old, date: DateTime(2026, 10)),
          BackupRetentionArtifact(name: recent, date: DateTime(2026, 11)),
        ],
        cutoff: DateTime(2026, 11),
      );
      expect(protected, {old});
      expect(
        BackupRetentionArtifacts.looksLikeBackupArtifact(recent),
        suffix.endsWith('.tmp') || suffix.endsWith('.uploading'),
      );
    });
  }

  group('BackupRetentionArtifacts.looksLikeBackupArtifact', () {
    test('keeps user sql/log/zip without a backup timestamp', () {
      expect(
        BackupRetentionArtifacts.looksLikeBackupArtifact(r'D:\b\schema.sql'),
        isFalse,
      );
      expect(
        BackupRetentionArtifacts.looksLikeBackupArtifact(r'D:\b\error.log'),
        isFalse,
      );
      expect(
        BackupRetentionArtifacts.looksLikeBackupArtifact(r'D:\b\notes.zip'),
        isFalse,
      );
    });

    test('accepts strong SGBD extensions even without a timestamp', () {
      expect(
        BackupRetentionArtifacts.looksLikeBackupArtifact(r'D:\b\legacy.bak'),
        isTrue,
      );
      expect(
        BackupRetentionArtifacts.looksLikeBackupArtifact(r'D:\b\old.nbk'),
        isTrue,
      );
      expect(
        BackupRetentionArtifacts.looksLikeBackupArtifact(
          r'D:\b\legacy.bak.uploading',
        ),
        isTrue,
      );
    });

    test('accepts ambiguous archives when the name has a backup date', () {
      expect(
        BackupRetentionArtifacts.looksLikeBackupArtifact(
          r'D:\b\db_full_2026-11-27T09-00-00.zip',
        ),
        isTrue,
      );
    });

    test('accepts ambiguous files inside a date folder', () {
      expect(
        BackupRetentionArtifacts.looksLikeBackupArtifact(
          r'D:\b\2026-11-27\notes.zip',
          parentName: '2026-11-27',
        ),
        isTrue,
      );
    });
  });

  test('keeps the full and intervening logs across compression changes', () {
    const prior = 'db_full_2026-11-20T09-00-00.bak.zip';
    const early = 'db_log_2026-11-22T09-00-00.trn';
    const recent = 'db_log_2026-11-30T09-00-00.trn.zip';
    const next = 'db_full_2026-12-01T09-00-00.bak';
    final protected = BackupRetentionArtifacts.protectedNames(
      cutoff: DateTime(2026, 11, 28),
      artifacts: [
        BackupRetentionArtifact(name: prior, date: DateTime(2026, 11, 20)),
        BackupRetentionArtifact(name: early, date: DateTime(2026, 11, 22)),
        BackupRetentionArtifact(name: recent, date: DateTime(2026, 11, 30)),
        BackupRetentionArtifact(name: next, date: DateTime(2026, 12)),
      ],
    );
    expect(protected, containsAll([prior, early, recent, next]));
  });

  test('SQL fullSingle backs a differential until its retention expires', () {
    const full = 'sales_fullSingle_2026-11-01T01-00-00.bak.zip';
    const differential = 'sales_differential_2026-11-30T09-00-00.bak';
    const newer = 'sales_fullSingle_2026-12-01T09-00-00.bak';
    final artifacts = [
      BackupRetentionArtifact(name: full, date: DateTime(2026, 11)),
      BackupRetentionArtifact(name: differential, date: DateTime(2026, 11, 30)),
      BackupRetentionArtifact(name: newer, date: DateTime(2026, 12)),
    ];
    expect(
      BackupRetentionArtifacts.protectedNames(
        artifacts: artifacts,
        cutoff: DateTime(2026, 11, 28),
      ),
      containsAll([full, differential, newer]),
    );
    expect(
      BackupRetentionArtifacts.protectedNames(
        artifacts: artifacts,
        cutoff: DateTime(2026, 12),
      ),
      {newer},
    );
  });

  test('legacy SQL parts can expire only after a complete replacement', () {
    const part = 'db_full_2026-11-02T01-00-00.part1of2.bak';
    const complete = 'db_full_2026-12-01T01-00-00.bak.stripes-2-key.zip';
    final artifacts = [
      BackupRetentionArtifact(name: part, date: DateTime(2026, 11, 2)),
    ];
    final cutoff = DateTime(2026, 11, 28);
    expect(
      BackupRetentionArtifacts.protectedNames(
        artifacts: artifacts,
        cutoff: cutoff,
      ),
      {part},
    );
    artifacts.add(
      BackupRetentionArtifact(name: complete, date: DateTime(2026, 12)),
    );
    expect(
      BackupRetentionArtifacts.protectedNames(
        artifacts: artifacts,
        cutoff: cutoff,
      ),
      {complete},
    );
  });

  group('BackupRetentionArtifacts.protectedNames', () {
    final cutoff = DateTime(2026, 11, 28);

    test(
      'protects expired Firebird full when incrementals still depend on it',
      () {
        final protected = BackupRetentionArtifacts.protectedNames(
          cutoff: cutoff,
          artifacts: [
            BackupRetentionArtifact(
              name: 'db_full_2026-11-20T09-00-00.nbk',
              date: DateTime(2026, 11, 20),
            ),
            BackupRetentionArtifact(
              name: 'db_nbackup_B1_2026-12-01T09-00-00.nbk',
              date: DateTime(2026, 12),
            ),
          ],
        );

        expect(
          protected,
          containsAll([
            'db_full_2026-11-20T09-00-00.nbk',
            'db_nbackup_B1_2026-12-01T09-00-00.nbk',
          ]),
        );
      },
    );

    test('deletes superseded Firebird chain after a newer full', () {
      final protected = BackupRetentionArtifacts.protectedNames(
        cutoff: cutoff,
        artifacts: [
          BackupRetentionArtifact(
            name: 'db_full_2026-11-01T09-00-00.nbk',
            date: DateTime(2026, 11),
          ),
          BackupRetentionArtifact(
            name: 'db_nbackup_B1_2026-11-02T09-00-00.nbk',
            date: DateTime(2026, 11, 2),
          ),
          BackupRetentionArtifact(
            name: 'db_full_2026-12-01T09-00-00.nbk',
            date: DateTime(2026, 12),
          ),
        ],
      );

      expect(protected, {'db_full_2026-12-01T09-00-00.nbk'});
    });

    test('protects SQL Server full needed by later logs', () {
      final protected = BackupRetentionArtifacts.protectedNames(
        cutoff: cutoff,
        artifacts: [
          BackupRetentionArtifact(
            name: 'erp_full_2026-11-20T09-00-00.bak',
            date: DateTime(2026, 11, 20),
          ),
          BackupRetentionArtifact(
            name: 'erp_log_2026-12-01T09-00-00.trn',
            date: DateTime(2026, 12),
          ),
        ],
      );

      expect(
        protected,
        containsAll([
          'erp_full_2026-11-20T09-00-00.bak',
          'erp_log_2026-12-01T09-00-00.trn',
        ]),
      );
    });

    test('protects PostgreSQL full directory needed by incrementals', () {
      final protected = BackupRetentionArtifacts.protectedNames(
        cutoff: cutoff,
        artifacts: [
          BackupRetentionArtifact(
            name: 'shop_full_2026-11-20T09-00-00',
            date: DateTime(2026, 11, 20),
          ),
          BackupRetentionArtifact(
            name: 'shop_incremental_2026-12-01T09-00-00',
            date: DateTime(2026, 12),
          ),
        ],
      );

      expect(
        protected,
        containsAll([
          'shop_full_2026-11-20T09-00-00',
          'shop_incremental_2026-12-01T09-00-00',
        ]),
      );
    });

    test('does not mix chains from different database stems', () {
      final protected = BackupRetentionArtifacts.protectedNames(
        cutoff: cutoff,
        artifacts: [
          BackupRetentionArtifact(
            name: 'db_a_full_2026-11-20T09-00-00.bak',
            date: DateTime(2026, 11, 20),
          ),
          BackupRetentionArtifact(
            name: 'db_b_full_2026-12-01T09-00-00.bak',
            date: DateTime(2026, 12),
          ),
        ],
      );

      expect(
        protected,
        containsAll([
          'db_a_full_2026-11-20T09-00-00.bak',
          'db_b_full_2026-12-01T09-00-00.bak',
        ]),
      );
    });
  });
}

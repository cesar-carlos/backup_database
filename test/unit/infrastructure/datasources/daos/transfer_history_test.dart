import 'package:backup_database/domain/repositories/i_file_transfer_history.dart';
import 'package:backup_database/infrastructure/datasources/local/database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'history limits rows, orders ties and preserves execution details',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final IFileTransferHistory history = db.fileTransferDao;
      final started = DateTime(2026, 1, 2, 12);
      for (var i = 0; i < 52; i++) {
        await history.record(
          FileTransferHistoryEntry(
            id: '$i',
            fileName: 'file-$i',
            fileSize: 2048,
            status: i == 51 ? 'failed' : 'completed',
            sourcePath: 'source/$i',
            destinationPath: 'dest/$i',
            completedAt: started.add(Duration(minutes: i ~/ 2)),
            errorMessage: i == 51 ? 'timeout' : null,
          ),
          startedAt: started,
          totalChunks: 2,
          runId: 'run-$i',
        );
      }
      final rows = await history.recent(limit: 50);
      expect(
        rows.map((r) => r.id),
        List.generate(50, (i) => (51 - i).toString()),
      );
      expect(rows.first.errorMessage, 'timeout');
      expect(rows.first.sourcePath, 'source/51');
      expect(rows.last.errorMessage, isNull);
      final persisted = await db.fileTransferDao.getById('51');
      expect(persisted?.runId, 'run-51');
      expect(persisted?.currentChunk, 2);
      expect(persisted?.startedAt, started);
    },
  );
}

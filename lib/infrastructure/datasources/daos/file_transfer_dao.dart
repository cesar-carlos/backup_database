import 'dart:convert';

import 'package:backup_database/domain/entities/destination_delivery.dart';
import 'package:backup_database/domain/repositories/i_file_transfer_history.dart';
import 'package:backup_database/infrastructure/datasources/local/database.dart';
import 'package:backup_database/infrastructure/datasources/local/tables/file_transfers_table.dart';
import 'package:drift/drift.dart';

part 'file_transfer_dao.g.dart';

@DriftAccessor(tables: [FileTransfersTable])
class FileTransferDao extends DatabaseAccessor<AppDatabase>
    with _$FileTransferDaoMixin
    implements IFileTransferHistory {
  FileTransferDao(super.db);

  Future<List<FileTransfersTableData>> getAll() =>
      select(fileTransfersTable).get();

  Future<FileTransfersTableData?> getById(String id) => (select(
    fileTransfersTable,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insertTransfer(FileTransfersTableCompanion transfer) =>
      into(fileTransfersTable).insert(transfer);

  Future<bool> updateTransfer(FileTransfersTableCompanion transfer) =>
      update(fileTransfersTable).replace(transfer);

  Future<int> deleteTransfer(String id) =>
      (delete(fileTransfersTable)..where((t) => t.id.equals(id))).go();

  Future<List<FileTransfersTableData>> getBySchedule(String scheduleId) =>
      (select(
        fileTransfersTable,
      )..where((t) => t.scheduleId.equals(scheduleId))).get();

  Future<List<FileTransfersTableData>> getCompletedTransfers() => (select(
    fileTransfersTable,
  )..where((t) => t.status.equals('completed'))).get();

  Future<List<FileTransfersTableData>> getFailedTransfers() => (select(
    fileTransfersTable,
  )..where((t) => t.status.equals('failed'))).get();

  Future<int> updateProgress(String id, int currentChunk) {
    return (update(fileTransfersTable)..where((t) => t.id.equals(id))).write(
      FileTransfersTableCompanion(
        currentChunk: Value(currentChunk),
      ),
    );
  }

  Future<int> updateStatus(
    String id,
    String status, {
    String? errorMessage,
  }) {
    return (update(fileTransfersTable)..where((t) => t.id.equals(id))).write(
      FileTransfersTableCompanion(
        status: Value(status),
        errorMessage: Value(errorMessage),
        completedAt: status == 'completed' || status == 'failed'
            ? Value(DateTime.now())
            : const Value.absent(),
      ),
    );
  }

  Stream<List<FileTransfersTableData>> watchAll() =>
      select(fileTransfersTable).watch();

  DestinationDelivery? _delivery(String? json) {
    if (json == null) return null;
    try {
      return DestinationDelivery.parseList([jsonDecode(json)]).firstOrNull;
    } on FormatException {
      return null;
    }
  }

  static const _pendingStatus = 'awaiting_delivery';

  @override
  Future<void> savePending(PendingDelivery item) async {
    await into(fileTransfersTable).insertOnConflictUpdate(
      FileTransfersTableCompanion.insert(
        id: 'pending:${item.runId}',
        scheduleId: item.scheduleId,
        fileName: item.relativePath.split('/').last,
        fileSize: 0,
        currentChunk: 0,
        totalChunks: 0,
        status: _pendingStatus,
        startedAt: Value(DateTime.now()),
        sourcePath: item.relativePath,
        destinationPath: item.path,
        checksum: item.checksum,
        runId: Value(item.runId),
        deliveryJson: Value(
          jsonEncode({
            'serverKey': item.serverKey,
            'stagingKey': item.stagingKey,
          }),
        ),
      ),
    );
  }

  @override
  Future<void> removePending(PendingDelivery item) async {
    await (delete(fileTransfersTable)..where(
          (t) =>
              t.status.equals(_pendingStatus) &
              t.id.equals('pending:${item.runId}') &
              t.destinationPath.equals(item.path) &
              t.checksum.equals(item.checksum),
        ))
        .go();
  }

  @override
  Future<List<PendingDelivery>> pendingDeliveries() async {
    final rows = await (select(
      fileTransfersTable,
    )..where((t) => t.status.equals(_pendingStatus))).get();
    final items = <PendingDelivery>[];
    for (final row in rows) {
      final runId = row.runId;
      if (runId == null || runId.isEmpty || row.id != 'pending:$runId') {
        continue;
      }
      try {
        final data = jsonDecode(row.deliveryJson ?? '');
        if (data case {
          'serverKey': final String? serverKey,
          'stagingKey': final String? stagingKey,
        }) {
          items.add((
            scheduleId: row.scheduleId,
            relativePath: row.sourcePath,
            path: row.destinationPath,
            runId: runId,
            checksum: row.checksum,
            serverKey: serverKey,
            stagingKey: stagingKey,
          ));
        }
      } on FormatException {
        // One broken queue entry must not hide other recoverable deliveries.
        continue;
      }
    }
    return items;
  }

  @override
  Future<List<DestinationDelivery>> confirmedDeliveries({
    required String runId,
    required String checksum,
  }) async {
    if (runId.isEmpty || checksum.isEmpty) return const [];
    final query = selectOnly(fileTransfersTable)
      ..addColumns([fileTransfersTable.deliveryJson])
      ..where(
        fileTransfersTable.runId.equals(runId) &
            fileTransfersTable.checksum.equals(checksum) &
            fileTransfersTable.status.equals('completed') &
            fileTransfersTable.deliveryJson.isNotNull(),
      );
    final rows = await query.get();
    return [
      for (final row in rows)
        if (_delivery(row.read(fileTransfersTable.deliveryJson))
            case final delivery? when delivery.confirmed)
          delivery,
    ];
  }

  @override
  Future<List<FileTransferHistoryEntry>> recent({required int limit}) async {
    final query = select(fileTransfersTable)
      ..where((t) => t.status.equals(_pendingStatus).not())
      ..orderBy([
        (t) => OrderingTerm.desc(t.completedAt),
        (t) => OrderingTerm.desc(t.rowId),
      ])
      ..limit(limit);
    return query
        .map(
          (row) => FileTransferHistoryEntry(
            id: row.id,
            delivery: _delivery(row.deliveryJson),
            checksum: row.checksum,
            fileName: row.fileName,
            fileSize: row.fileSize,
            status: row.status,
            completedAt: row.completedAt,
            sourcePath: row.sourcePath,
            destinationPath: row.destinationPath,
            errorMessage: row.errorMessage,
          ),
        )
        .get();
  }

  @override
  Future<void> record(
    FileTransferHistoryEntry entry, {
    required DateTime startedAt,
    required int totalChunks,
    required String? runId,
  }) async {
    await insertTransfer(
      FileTransfersTableCompanion.insert(
        id: entry.id,
        scheduleId: '',
        fileName: entry.fileName,
        fileSize: entry.fileSize,
        currentChunk: totalChunks,
        totalChunks: totalChunks,
        status: entry.status,
        errorMessage: Value(entry.errorMessage),
        startedAt: Value(startedAt),
        completedAt: Value(entry.completedAt),
        sourcePath: entry.sourcePath,
        destinationPath: entry.destinationPath,
        checksum: entry.checksum,
        deliveryJson: Value(
          entry.delivery == null ? null : jsonEncode(entry.delivery!.toJson()),
        ),
        runId: Value(runId),
      ),
    );
  }
}

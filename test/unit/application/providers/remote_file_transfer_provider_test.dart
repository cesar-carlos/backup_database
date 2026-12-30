import 'dart:convert';
import 'dart:io';

import 'package:backup_database/application/providers/remote_file_transfer_provider.dart';
import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/repositories/i_backup_destination_repository.dart';
import 'package:backup_database/domain/repositories/i_machine_settings_repository.dart';
import 'package:backup_database/domain/services/i_send_file_to_destination_service.dart';
import 'package:backup_database/infrastructure/datasources/local/database.dart';
import 'package:backup_database/infrastructure/protocol/diagnostics_messages.dart';
import 'package:backup_database/infrastructure/socket/client/connection_manager.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart' as rd;

import '../../../helpers/stub_temp_directory_service.dart';

class MockConnectionManager extends Mock implements ConnectionManager {}

class MockBackupDestinationRepository extends Mock
    implements IBackupDestinationRepository {}

class MockSendFileToDestinationService extends Mock
    implements ISendFileToDestinationService {}

class MockMachineSettingsRepository extends Mock
    implements IMachineSettingsRepository {}

class _DeliveryTemp extends StubTempDirectoryService {
  _DeliveryTemp(this.directory);
  final Directory directory;
  @override
  Future<Directory> getDownloadsDirectory() async => directory;
}

void main() {
  late MockConnectionManager connectionManager;
  late MockBackupDestinationRepository destinationRepository;
  late MockSendFileToDestinationService sendFileService;
  late MockMachineSettingsRepository machineSettings;
  late StubTempDirectoryService tempDirectory;
  late RemoteFileTransferProvider provider;

  const scheduleId = 'sch-transfer-1';
  const destId = 'dest-local-1';

  setUpAll(() {
    registerFallbackValue(
      BackupDestination(
        name: 'Local',
        type: DestinationType.local,
        config: '{}',
        id: destId,
      ),
    );
  });

  setUp(() {
    connectionManager = MockConnectionManager();
    destinationRepository = MockBackupDestinationRepository();
    sendFileService = MockSendFileToDestinationService();
    machineSettings = MockMachineSettingsRepository();
    tempDirectory = StubTempDirectoryService(
      machineSettings: machineSettings,
    );

    when(() => connectionManager.isConnected).thenReturn(true);
    when(
      () => connectionManager.cleanupRemoteStaging(
        runId: any(named: 'runId'),
      ),
    ).thenAnswer(
      (_) async => rd.Success(
        CleanupStagingResult(
          runId: 'run-1',
          cleaned: true,
          serverTimeUtc: DateTime.utc(2026, 5),
        ),
      ),
    );

    provider = RemoteFileTransferProvider(
      connectionManager,
      destinationRepository,
      sendFileService,
      tempDirectory,
      machineSettings,
    );
  });

  test('recovers only matching content from the original server and can discard the pending entry', () async {
    final root = await Directory.systemTemp.createTemp('pending-recovery-');
    addTearDown(() => root.delete(recursive: true));
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    when(() => connectionManager.activeHost).thenReturn('origin.example.test');
    when(machineSettings.getScheduleTransferDestinationsJson)
        .thenAnswer((_) async => '{}');
    provider = RemoteFileTransferProvider(
      connectionManager,
      destinationRepository,
      sendFileService,
      _DeliveryTemp(root),
      machineSettings,
      history: db.fileTransferDao,
    );
    addTearDown(provider.dispose);
    var calls = 0;
    when(
      () => connectionManager.requestFile(
        filePath: 'remote/run/file.bak',
        outputPath: any(named: 'outputPath'),
        scheduleId: scheduleId,
        runId: 'run',
        onProgress: any(named: 'onProgress'),
      ),
    ).thenAnswer((invocation) async {
      calls++;
      await File(invocation.namedArguments[#outputPath] as String)
          .writeAsString(calls == 2 ? 'altered' : 'original');
      return const rd.Success(());
    });
    Future<bool> request() => provider.transferCompletedBackupToClient(
      scheduleId,
      'remote/run/file.bak',
      runId: 'run',
    );
    expect(await request(), isFalse);
    final pending = provider.pendingDeliveries.single;
    final file = File(pending.path);
    await file.delete();
    when(() => connectionManager.activeHost).thenReturn('other.example.test');
    expect(await provider.retryDelivery(pending), isFalse);
    expect(calls, 1);
    when(() => connectionManager.activeHost).thenReturn('origin.example.test');
    expect(await request(), isFalse);
    expect(calls, 2);
    expect(file.existsSync(), isFalse);
    expect(await request(), isFalse); // The destination list is still empty.
    expect(calls, 3);
    expect(await file.readAsString(), 'original');
    expect(await provider.discardDelivery(pending), isTrue);
    expect(provider.pendingDeliveries, isEmpty);
    expect(await db.fileTransferDao.pendingDeliveries(), isEmpty);
    expect(file.existsSync(), isTrue);
    verifyNever(() => connectionManager.cleanupRemoteStaging(runId: 'run'));
  });

  group('RemoteFileTransferProvider.transferCompletedBackupToClient', () {
    test(
      'should upload downloaded file to linked local destinations',
      () async {
        const serverRelativePath =
            'remote/sch-transfer-1_run-uuid-000000000000000000000001/backup.bak';

        when(
          () => machineSettings.getScheduleTransferDestinationsJson(),
        ).thenAnswer(
          (_) async => jsonEncode(<String, dynamic>{
            scheduleId: <String>[destId],
          }),
        );

        final destination = BackupDestination(
          id: destId,
          name: 'Pasta local',
          type: DestinationType.local,
          config: r'{"path":"C:\\backups"}',
        );
        when(() => destinationRepository.getById(destId)).thenAnswer(
          (_) async => rd.Success(destination),
        );

        when(
          () => sendFileService.sendFile(
            runId: any(named: 'runId'),
            onAttempt: any(named: 'onAttempt'),
            localFilePath: any(named: 'localFilePath'),
            destination: any(named: 'destination'),
            onProgress: any(named: 'onProgress'),
          ),
        ).thenAnswer((_) async => const rd.Success(()));

        when(
          () => connectionManager.requestFile(
            filePath: any(named: 'filePath'),
            outputPath: any(named: 'outputPath'),
            scheduleId: any(named: 'scheduleId'),
            runId: any(named: 'runId'),
            onProgress: any(named: 'onProgress'),
          ),
        ).thenAnswer((invocation) async {
          final outputPath = invocation.namedArguments[#outputPath] as String;
          await File(outputPath).writeAsString('backup-bytes');
          return const rd.Success(());
        });

        final ok = await provider.transferCompletedBackupToClient(
          scheduleId,
          serverRelativePath,
          runId: 'sch-transfer-1_run-uuid-000000000000000000000001',
        );

        expect(ok, isTrue);
        verify(
          () => sendFileService.sendFile(
            runId: any(named: 'runId'),
            onAttempt: any(named: 'onAttempt'),
            localFilePath: any(named: 'localFilePath'),
            destination: destination,
            onProgress: any(named: 'onProgress'),
          ),
        ).called(1);
        verify(
          () => connectionManager.cleanupRemoteStaging(
            runId: 'sch-transfer-1_run-uuid-000000000000000000000001',
          ),
        ).called(1);
      },
    );

    test(
      'should cleanup staging using path key when runId differs from folder',
      () async {
        const serverRelativePath =
            'remote/sch-transfer-1_folder-uuid-111111111111111111111111111111/backup.bak';
        const wrongRunId = 'sch-transfer-1_run-uuid-000000000000000000000001';

        when(machineSettings.getScheduleTransferDestinationsJson).thenAnswer(
          (_) async => jsonEncode({
            scheduleId: [destId],
          }),
        );
        when(() => destinationRepository.getById(destId)).thenAnswer(
          (_) async => rd.Success(
            BackupDestination(
              id: destId,
              name: 'Active',
              type: DestinationType.local,
              config: '{}',
            ),
          ),
        );
        when(
          () => sendFileService.sendFile(
            runId: any(named: 'runId'),
            onAttempt: any(named: 'onAttempt'),
            localFilePath: any(named: 'localFilePath'),
            destination: any(named: 'destination'),
            onProgress: any(named: 'onProgress'),
          ),
        ).thenAnswer((_) async => const rd.Success(()));

        when(
          () => connectionManager.requestFile(
            filePath: any(named: 'filePath'),
            outputPath: any(named: 'outputPath'),
            scheduleId: any(named: 'scheduleId'),
            runId: any(named: 'runId'),
            onProgress: any(named: 'onProgress'),
          ),
        ).thenAnswer((invocation) async {
          final outputPath = invocation.namedArguments[#outputPath] as String;
          await File(outputPath).writeAsString('x');
          return const rd.Success(());
        });

        final ok = await provider.transferCompletedBackupToClient(
          scheduleId,
          serverRelativePath,
          runId: wrongRunId,
        );

        expect(ok, isTrue);
        verify(
          () => connectionManager.cleanupRemoteStaging(
            runId: 'sch-transfer-1_folder-uuid-111111111111111111111111111111',
          ),
        ).called(1);
        verifyNever(
          () => connectionManager.cleanupRemoteStaging(runId: wrongRunId),
        );
      },
    );

    for (final changed in [false, true]) {
      test(
        'retry after restart only skips the same destination configuration, changed=$changed',
        () async {
          final root = await Directory.systemTemp.createTemp('pending-retry-');
          addTearDown(() => root.delete(recursive: true));
          tempDirectory = _DeliveryTemp(root);
          final dbFile = File('${root.path}/queue.sqlite');
          var db = AppDatabase.forTesting(NativeDatabase(dbFile));
          addTearDown(() => db.close());
          provider = RemoteFileTransferProvider(
            connectionManager,
            destinationRepository,
            sendFileService,
            tempDirectory,
            machineSettings,
            history: db.fileTransferDao,
          );
          const run = 'run-example';
          var first = BackupDestination(
            id: 'first',
            name: 'First',
            type: DestinationType.local,
            config: '{}',
          );
          var second = BackupDestination(
            id: 'second',
            name: 'Second',
            type: DestinationType.local,
            config: '{}',
            enabled: false,
          );
          when(machineSettings.getScheduleTransferDestinationsJson).thenAnswer(
            (_) async => jsonEncode({
              scheduleId: ['first', 'second', 'first'],
            }),
          );
          when(() => destinationRepository.getById('first'))
              .thenAnswer((_) async => rd.Success(first));
          when(() => destinationRepository.getById('second'))
              .thenAnswer((_) async => rd.Success(second));
          late File local;
          when(
            () => connectionManager.requestFile(
              filePath: any(named: 'filePath'),
              outputPath: any(named: 'outputPath'),
              scheduleId: any(named: 'scheduleId'),
              runId: any(named: 'runId'),
              onProgress: any(named: 'onProgress'),
            ),
          ).thenAnswer((invocation) async {
            local = await File(invocation.namedArguments[#outputPath] as String)
                .writeAsString('sample');
            return const rd.Success(());
          });
          final sent = <String>[];
          when(
            () => sendFileService.sendFile(
              runId: any(named: 'runId'),
              localFilePath: any(named: 'localFilePath'),
              destination: any(named: 'destination'),
              onAttempt: any(named: 'onAttempt'),
              onProgress: any(named: 'onProgress'),
            ),
          ).thenAnswer((invocation) async {
            expect(invocation.namedArguments[#runId], run);
            (invocation.namedArguments[#onAttempt] as void Function())();
            sent.add(
              (invocation.namedArguments[#destination] as BackupDestination).id,
            );
            if (sent.length == 2) {
              return const rd.Failure(BackupFailure(message: 'failed'));
            }
            return const rd.Success(());
          });
          expect(
            await provider.transferCompletedBackupToClient(
              scheduleId,
              'remote/$run/file.bak',
              runId: run,
            ),
            isFalse,
          );
          expect(provider.uploadError, contains('desabilitado'));
          expect(sent, ['first']);
          expect(await local.exists(), isTrue);
          final pending = provider.pendingDeliveries.single;
          expect(provider.transferHistory, hasLength(2));
          expect(await db.fileTransferDao.pendingDeliveries(), [pending]);
          provider.dispose();
          await db.close();
          db = AppDatabase.forTesting(NativeDatabase(dbFile));
          provider = RemoteFileTransferProvider(
            connectionManager,
            destinationRepository,
            sendFileService,
            tempDirectory,
            machineSettings,
            history: db.fileTransferDao,
          );
          await provider.pendingReady;
          expect(provider.pendingDeliveries, [pending]);
          when(() => connectionManager.activeHost)
              .thenReturn('outro.example.test');
          expect(await provider.retryDelivery(pending), isFalse);
          expect(provider.error, contains('servidor de origem'));
          when(() => connectionManager.activeHost).thenReturn(null);
          await local.writeAsString('alterado');
          expect(await provider.retryDelivery(pending), isFalse);
          expect(provider.error, contains('mudou'));
          expect(sent, ['first']);
          await local.writeAsString('sample');
          if (changed) {
            first = first.copyWith(
              config: '{"path":"new"}',
              updatedAt: first.updatedAt,
            );
          }
          second = second.copyWith(enabled: true);
          expect(await provider.retryDelivery(pending), isFalse);
          expect(sent, ['first', if (changed) 'first', 'second']);
          verifyNever(() => connectionManager.cleanupRemoteStaging(runId: run));
          expect(await provider.retryDelivery(pending), isTrue);
          expect(sent, [
            'first',
            if (changed) 'first',
            'second',
            if (changed) 'first' else 'second',
          ]);
          expect(await db.fileTransferDao.pendingDeliveries(), isEmpty);
          expect(provider.pendingDeliveries, isEmpty);
          expect(await local.exists(), isFalse);
          verify(() => connectionManager.cleanupRemoteStaging(runId: run))
              .called(1);
          final rows = await db.fileTransferDao.recent(limit: 10);
          expect(rows.map((r) => r.delivery!.confirmed), [
            true,
            if (changed) true,
            false,
            false,
            true,
          ]);
          expect(rows.first.delivery!.attempts, 1);
          expect(
            await db.fileTransferDao.confirmedDeliveries(
              runId: run,
              checksum: 'another',
            ),
            isEmpty,
          );
          expect(
            await db.fileTransferDao.confirmedDeliveries(
              runId: 'other',
              checksum: pending.checksum,
            ),
            isEmpty,
          );
        },
      );
    }
    for (final raw in [null, '{', '{"sch-transfer-1":[5]}']) {
      test(
        'missing or invalid destinations preserve both copies ($raw)',
        () async {
          late File received;
          when(
            () => machineSettings.getScheduleTransferDestinationsJson(),
          ).thenAnswer((_) async => raw);

          when(
            () => connectionManager.requestFile(
              filePath: any(named: 'filePath'),
              outputPath: any(named: 'outputPath'),
              scheduleId: any(named: 'scheduleId'),
              runId: any(named: 'runId'),
              onProgress: any(named: 'onProgress'),
            ),
          ).thenAnswer((invocation) async {
            final outputPath = invocation.namedArguments[#outputPath] as String;
            received = await File(outputPath).writeAsString('x');
            addTearDown(() => received.parent.delete(recursive: true));
            return const rd.Success(());
          });

          final ok = await provider.transferCompletedBackupToClient(
            scheduleId,
            'remote/run-test/backup.bak',
          );

          expect(ok, isFalse);
          expect(provider.error, contains('Nenhum destino'));
          expect(await received.readAsString(), 'x');
          verifyNever(
            () => connectionManager.cleanupRemoteStaging(
              runId: any(named: 'runId'),
            ),
          );
          verifyNever(
            () => sendFileService.sendFile(
              runId: any(named: 'runId'),
              onAttempt: any(named: 'onAttempt'),
              localFilePath: any(named: 'localFilePath'),
              destination: any(named: 'destination'),
              onProgress: any(named: 'onProgress'),
            ),
          );
        },
      );
    }
  });
}

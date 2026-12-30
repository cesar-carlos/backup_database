import 'dart:io';

import 'package:archive/archive.dart';
import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/entities/backup_type.dart';
import 'package:backup_database/domain/entities/compression_format.dart';
import 'package:backup_database/domain/entities/schedule.dart';
import 'package:backup_database/domain/entities/sql_server_backup_options.dart';
import 'package:backup_database/domain/entities/sql_server_config.dart';
import 'package:backup_database/domain/entities/verify_policy.dart';
import 'package:backup_database/domain/services/backup_execution_context.dart';
import 'package:backup_database/domain/services/compression_result.dart';
import 'package:backup_database/domain/services/i_compression_service.dart';
import 'package:backup_database/domain/value_objects/database_name.dart';
import 'package:backup_database/domain/value_objects/port_number.dart';
import 'package:backup_database/infrastructure/compression/backup_compression_orchestrator_impl.dart';
import 'package:backup_database/infrastructure/external/compression/directory_zip_compressor.dart';
import 'package:backup_database/infrastructure/external/destinations/local/local_backup_retention.dart';
import 'package:backup_database/infrastructure/external/destinations/local_destination_service.dart';
import 'package:backup_database/infrastructure/external/process/process_service.dart';
import 'package:backup_database/infrastructure/external/process/sql_server_backup_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path/path.dart' as p;
import 'package:result_dart/result_dart.dart' as rd;

class _MockProcessService extends Mock implements ProcessService {}

class _MockCompression extends Mock implements ICompressionService {}

class _ZipService implements ICompressionService {
  @override
  Future<rd.Result<CompressionResult>> compress({
    required String path,
    String? outputPath,
    bool deleteOriginal = false,
    CompressionFormat? format,
  }) => DirectoryZipCompressor().compress(
    directoryPath: path,
    outputFilePath: outputPath ?? '$path.zip',
    stopwatch: Stopwatch()..start(),
    deleteOriginal: deleteOriginal,
  );
}

void main() {
  late _MockProcessService processService;
  late SqlServerBackupService service;
  late SqlServerConfig sqlAuthConfig;
  late SqlServerConfig windowsAuthConfig;
  late Directory tempDir;

  setUpAll(() {
    registerFallbackValue(<String>[]);
    registerFallbackValue(<String, String>{});
    registerFallbackValue(const Duration(seconds: 1));
  });

  setUp(() async {
    processService = _MockProcessService();
    service = SqlServerBackupService(processService);
    tempDir = await Directory.systemTemp.createTemp(
      'sql_server_backup_service_',
    );

    sqlAuthConfig = SqlServerConfig(
      id: 'cfg-1',
      name: 'SQL Auth',
      server: 'localhost',
      database: DatabaseName('appdb'),
      username: 'sa',
      password: 'secret',
      port: PortNumber(1433),
    );

    windowsAuthConfig = SqlServerConfig(
      id: 'cfg-2',
      name: 'Windows Auth',
      server: 'localhost',
      database: DatabaseName('appdb'),
      username: 'ignored',
      password: 'ignored',
      port: PortNumber(1433),
      useWindowsAuth: true,
    );
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'SQL partial full should not supersede a complete backup',
    () async {
      final old = await File(
        p.join(tempDir.path, 'db_full_2026-11-01T09-00-00.bak'),
      ).writeAsString('prior');
      await File(
        p.join(tempDir.path, 'db_full_2026-12-01T09-00-00.part1of2.bak'),
      ).writeAsString('partial');
      final r = await LocalBackupRetention(clock: () => DateTime(2026, 12, 3))
          .cleanOldBackups(
            config: LocalDestinationConfig(
              path: tempDir.path,
              retentionDays: 5,
            ),
          );
      expect(r.getOrThrow(), 0);
      expect(old.existsSync(), isTrue);
    },
  );
  for (final (mode, count) in [
    ('syntax', 2),
    ('verify', 3),
    ('delivery', 2),
    ('delivery', 4),
  ]) {
    test('SQL stripes $mode with $count parts', () async {
      var statement = '';
      var verification = '';
      final generated = <File>[];
      when(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: any(named: 'arguments'),
          environment: any(named: 'environment'),
          timeout: any(named: 'timeout'),
          tag: any(named: 'tag'),
        ),
      ).thenAnswer((invocation) async {
        final args = invocation.namedArguments[#arguments]! as List<String>;
        final query = _argumentValue(args, '-Q') ?? '';
        if (query.startsWith('RESTORE VERIFYONLY')) verification = query;
        if (query.startsWith('BACKUP ')) {
          statement = query;
          final paths = RegExp("DISK = N'([^']+)'").allMatches(query);
          for (final m in paths) {
            final path = p.normalize(m[1]!);
            expect(p.isWithin(tempDir.path, path), isTrue);
            generated.add(
              await File(path).writeAsString('stripe-${generated.length + 1}'),
            );
          }
        }
        return const rd.Success(
          ProcessResult(
            exitCode: 0,
            stdout: 'ok',
            stderr: '',
            duration: Duration(milliseconds: 10),
          ),
        );
      });
      final result = await service.executeBackup(
        config: windowsAuthConfig,
        context: BackupExecutionContext(
          outputDirectory: tempDir.path,
          customFileName: 'db_full_2026-12-01T09-00-00.bak',
          scheduleId: 'test',
          verifyAfterBackup: mode == 'verify',
          verifyPolicy: VerifyPolicy.strict,
          sqlServerBackupOptions: SqlServerBackupOptions(
            stripingCount: count,
          ),
        ),
      );
      final toCount = RegExp(r'\bTO DISK\b').allMatches(statement).length;
      final disks = RegExp(r'\bDISK\s*=').allMatches(statement).length;
      expect(result.isSuccess(), isTrue);
      expect(disks, count);
      if (mode == 'verify') {
        final fromCount = RegExp(r'\bFROM DISK\b')
            .allMatches(verification)
            .length;
        final devices = RegExp(r'\bDISK\s*=').allMatches(verification).length;
        expect(devices, count);
        expect(fromCount, 1);
        return;
      }
      if (mode == 'syntax') {
        expect(toCount, 1);
        return;
      }
      final execution = result.getOrThrow();
      expect(execution.fileSize, 8 * count);
      final compression = BackupCompressionOrchestratorImpl(
        compressionService: _ZipService(),
      );
      final compressed = await compression.compressBackup(
        backupPath: execution.backupPath,
        format: CompressionFormat.zip,
        databaseType: DatabaseType.sqlServer,
        backupType: BackupType.full,
      );
      final artifact = compressed.getOrThrow();
      expect(artifact.originalSize, 8 * count);
      final dest = await Directory(p.join(tempDir.path, 'output')).create();
      final uploaded = await LocalDestinationService().upload(
        sourceFilePath: artifact.compressedPath,
        config: LocalDestinationConfig(
          path: dest.path,
          createSubfoldersByDate: false,
        ),
      );
      final sent = dest.listSync().whereType<File>().toList();
      expect(uploaded.isSuccess(), isTrue);
      final archive = ZipDecoder().decodeBytes(
        await sent.single.readAsBytes(),
        verify: true,
      );
      expect(
        archive.files.map((file) => String.fromCharCodes(file.content)),
        unorderedEquals([for (var i = 1; i <= count; i++) 'stripe-$i']),
      );
      expect(
        archive.files.map((f) => f.name),
        unorderedEquals(generated.map((f) => p.basename(f.path))),
      );
    });
  }
  test(
    'compression refuses missing SQL parts and preserves the original',
    () async {
      final group = await tempDir.createTemp('sales.bak.stripes-2-');
      final first = await File(p.join(group.path, 'sales.part1of2.bak'))
          .writeAsString('first');
      final result =
          await BackupCompressionOrchestratorImpl(
            compressionService: _ZipService(),
          ).compressBackup(
            backupPath: group.path,
            format: CompressionFormat.zip,
            databaseType: DatabaseType.sqlServer,
            backupType: BackupType.full,
          );
      expect(result.isError(), isTrue);
      expect(await first.readAsString(), 'first');
    },
  );
  test('a valid ZIP missing a stripe cannot replace the raw files', () async {
    final group = await tempDir.createTemp('sales.bak.stripes-2-');
    for (final part in [1, 2]) {
      await File(p.join(group.path, 'sales.part${part}of2.bak'))
          .writeAsBytes([part]);
    }
    final zipFile = File('${group.path}.zip');
    final incomplete = Archive()
      ..addFile(ArchiveFile('sales.part1of2.bak', 1, [1]));
    await zipFile.writeAsBytes(ZipEncoder().encode(incomplete));
    final mock = _MockCompression();
    when(
      () => mock.compress(
        path: group.path,
        format: CompressionFormat.zip,
        deleteOriginal: false,
      ),
    ).thenAnswer(
      (_) async => rd.Success(
        CompressionResult(
          compressedPath: zipFile.path,
          compressedSize: await zipFile.length(),
          originalSize: 2,
          duration: Duration.zero,
          compressionRatio: 0,
        ),
      ),
    );
    final result =
        await BackupCompressionOrchestratorImpl(compressionService: mock)
            .compressBackup(
              backupPath: group.path,
              format: CompressionFormat.zip,
              databaseType: DatabaseType.sqlServer,
              backupType: BackupType.full,
            );
    expect(result.isError(), isTrue);
    expect(zipFile.existsSync(), isFalse);
    expect(group.listSync(), hasLength(2));
  });

  group('SqlServerBackupService', () {
    test('SQL Auth usa SQLCMDPASSWORD e nao envia -P nos argumentos', () async {
      when(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: any(named: 'arguments'),
          environment: any(named: 'environment'),
          timeout: any(named: 'timeout'),
        ),
      ).thenAnswer(
        (_) async => const rd.Success(
          ProcessResult(
            exitCode: 0,
            stdout: 'ok',
            stderr: '',
            duration: Duration(milliseconds: 10),
          ),
        ),
      );

      final result = await service.testConnection(sqlAuthConfig);
      expect(result.isSuccess(), isTrue);

      final captured = verify(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: captureAny(named: 'arguments'),
          environment: captureAny(named: 'environment'),
          timeout: any(named: 'timeout'),
        ),
      ).captured;

      final args = captured[0] as List<String>;
      final env = captured[1] as Map<String, String>?;

      expect(args.contains('-U'), isTrue);
      expect(args.contains('-P'), isFalse);
      expect(env?['SQLCMDPASSWORD'], 'secret');
    });

    test('Windows Auth força -E e nao envia SQLCMDPASSWORD', () async {
      when(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: any(named: 'arguments'),
          environment: any(named: 'environment'),
          timeout: any(named: 'timeout'),
        ),
      ).thenAnswer(
        (_) async => const rd.Success(
          ProcessResult(
            exitCode: 0,
            stdout: 'ok',
            stderr: '',
            duration: Duration(milliseconds: 10),
          ),
        ),
      );

      final result = await service.testConnection(windowsAuthConfig);
      expect(result.isSuccess(), isTrue);

      final captured = verify(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: captureAny(named: 'arguments'),
          environment: captureAny(named: 'environment'),
          timeout: any(named: 'timeout'),
        ),
      ).captured;

      final args = captured[0] as List<String>;
      final env = captured[1] as Map<String, String>?;

      expect(args.contains('-E'), isTrue);
      expect(args.contains('-U'), isFalse);
      expect(env, anyOf(isNull, isEmpty));
    });

    test('verifyPolicy strict falha quando VERIFYONLY retorna erro', () async {
      when(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: any(named: 'arguments'),
          environment: any(named: 'environment'),
          timeout: any(named: 'timeout'),
          tag: any(named: 'tag'),
        ),
      ).thenAnswer((invocation) async {
        final args = invocation.namedArguments[#arguments]! as List<String>;
        final query = _argumentValue(args, '-Q') ?? '';

        if (query.startsWith('BACKUP ')) {
          final backupPath = _extractFirstDiskPath(query)!;
          await File(backupPath).create(recursive: true);
          await File(backupPath).writeAsString('backup-bytes');

          return const rd.Success(
            ProcessResult(
              exitCode: 0,
              stdout: 'BACKUP DATABASE successfully processed',
              stderr: '',
              duration: Duration(milliseconds: 20),
            ),
          );
        }

        if (query.startsWith('RESTORE VERIFYONLY')) {
          return const rd.Success(
            ProcessResult(
              exitCode: 1,
              stdout: '',
              stderr: 'VERIFY failed',
              duration: Duration(milliseconds: 10),
            ),
          );
        }

        return const rd.Success(
          ProcessResult(
            exitCode: 0,
            stdout: 'ok',
            stderr: '',
            duration: Duration(milliseconds: 10),
          ),
        );
      });

      final result = await service.executeBackup(
        config: sqlAuthConfig,
        context: BackupExecutionContext(
          outputDirectory: tempDir.path,
          scheduleId: 's-1',
          verifyAfterBackup: true,
          verifyPolicy: VerifyPolicy.strict,
          backupTimeout: const Duration(minutes: 7),
          verifyTimeout: const Duration(minutes: 3),
        ),
      );

      expect(result.isError(), isTrue);
      expect(result.exceptionOrNull(), isA<BackupFailure>());

      verify(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: any(named: 'arguments'),
          environment: any(named: 'environment'),
          timeout: const Duration(minutes: 7),
          tag: any(named: 'tag'),
        ),
      ).called(1);

      verify(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: any(named: 'arguments'),
          environment: any(named: 'environment'),
          timeout: const Duration(minutes: 3),
          tag: any(named: 'tag'),
        ),
      ).called(1);
    });

    test(
      'backup log falha no pre-check quando recovery model nao permite',
      () async {
        when(
          () => processService.run(
            executable: 'sqlcmd',
            arguments: any(named: 'arguments'),
            environment: any(named: 'environment'),
            timeout: any(named: 'timeout'),
            tag: any(named: 'tag'),
          ),
        ).thenAnswer((invocation) async {
          final args = invocation.namedArguments[#arguments]! as List<String>;
          final query = _argumentValue(args, '-Q') ?? '';

          if (query.contains('recovery_model_desc')) {
            return const rd.Success(
              ProcessResult(
                exitCode: 0,
                stdout: 'SIMPLE\n',
                stderr: '',
                duration: Duration(milliseconds: 10),
              ),
            );
          }

          return const rd.Success(
            ProcessResult(
              exitCode: 0,
              stdout: 'ok',
              stderr: '',
              duration: Duration(milliseconds: 10),
            ),
          );
        });

        final result = await service.executeBackup(
          config: sqlAuthConfig,
          context: BackupExecutionContext(
            outputDirectory: tempDir.path,
            scheduleId: 's-1',
            backupType: BackupType.log,
          ),
        );

        expect(result.isError(), isTrue);
        expect(result.exceptionOrNull(), isA<ValidationFailure>());

        final backupCalls = verify(
          () => processService.run(
            executable: 'sqlcmd',
            arguments: captureAny(named: 'arguments'),
            environment: any(named: 'environment'),
            timeout: any(named: 'timeout'),
            tag: any(named: 'tag'),
          ),
        ).captured;

        final queries = backupCalls
            .whereType<List<String>>()
            .map((args) => _argumentValue(args, '-Q') ?? '')
            .toList();

        expect(queries.any((q) => q.startsWith('BACKUP LOG')), isFalse);
      },
    );

    test(
      'recusa opcoes SQL Server invalidas antes de chamar sqlcmd',
      () async {
        final result = await service.executeBackup(
          config: sqlAuthConfig,
          context: BackupExecutionContext(
            outputDirectory: tempDir.path,
            scheduleId: 's-1',
            sqlServerBackupOptions: const SqlServerBackupOptions(
              maxTransferSize: 12345,
            ),
          ),
        );

        expect(result.isError(), isTrue);
        expect(result.exceptionOrNull(), isA<ValidationFailure>());
        verifyNever(
          () => processService.run(
            executable: any(named: 'executable'),
            arguments: any(named: 'arguments'),
            environment: any(named: 'environment'),
            timeout: any(named: 'timeout'),
            tag: any(named: 'tag'),
          ),
        );
      },
    );

    test('gera SQL com tuning e escape de identificador', () async {
      final cfg = sqlAuthConfig.copyWith(
        database: DatabaseName('db]name'),
      );

      when(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: any(named: 'arguments'),
          environment: any(named: 'environment'),
          timeout: any(named: 'timeout'),
          tag: any(named: 'tag'),
        ),
      ).thenAnswer((invocation) async {
        final args = invocation.namedArguments[#arguments]! as List<String>;
        final query = _argumentValue(args, '-Q') ?? '';

        if (query.startsWith('BACKUP ')) {
          final backupPath = _extractFirstDiskPath(query)!;
          await File(backupPath).create(recursive: true);
          await File(backupPath).writeAsString('backup-bytes');
        }

        return const rd.Success(
          ProcessResult(
            exitCode: 0,
            stdout: 'ok',
            stderr: '',
            duration: Duration(milliseconds: 10),
          ),
        );
      });

      final result = await service.executeBackup(
        config: cfg,
        context: BackupExecutionContext(
          outputDirectory: tempDir.path,
          scheduleId: 's-1',
          enableChecksum: true,
          sqlServerBackupOptions: const SqlServerBackupOptions(
            compression: true,
            maxTransferSize: 4194304,
            bufferCount: 50,
            blockSize: 65536,
            statsPercent: 5,
          ),
        ),
      );

      expect(result.isSuccess(), isTrue);

      final captured = verify(
        () => processService.run(
          executable: 'sqlcmd',
          arguments: captureAny(named: 'arguments'),
          environment: any(named: 'environment'),
          timeout: any(named: 'timeout'),
          tag: any(named: 'tag'),
        ),
      ).captured;

      final backupArgs = captured.whereType<List<String>>().firstWhere((args) {
        final query = _argumentValue(args, '-Q') ?? '';
        return query.startsWith('BACKUP ');
      });

      final query = _argumentValue(backupArgs, '-Q') ?? '';
      expect(query.contains('[db]]name]'), isTrue);
      expect(query.contains('CHECKSUM'), isTrue);
      expect(query.contains('STOP_ON_ERROR'), isTrue);
      expect(query.contains('COMPRESSION'), isTrue);
      expect(query.contains('MAXTRANSFERSIZE = 4194304'), isTrue);
      expect(query.contains('BUFFERCOUNT = 50'), isTrue);
      expect(query.contains('BLOCKSIZE = 65536'), isTrue);
      expect(query.contains('STATS = 5'), isTrue);
    });
  });
}

String? _argumentValue(List<String> args, String key) {
  final index = args.indexOf(key);
  if (index < 0 || index + 1 >= args.length) {
    return null;
  }
  return args[index + 1];
}

String? _extractFirstDiskPath(String query) {
  final match = RegExp("TO DISK = N'([^']+)'").firstMatch(query);
  return match?.group(1);
}

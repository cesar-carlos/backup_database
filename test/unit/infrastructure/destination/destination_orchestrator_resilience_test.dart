import 'dart:async';

import 'package:backup_database/core/errors/failure.dart';
import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/core/utils/circuit_breaker.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/domain/services/i_dropbox_destination_service.dart';
import 'package:backup_database/domain/services/i_ftp_service.dart';
import 'package:backup_database/domain/services/i_google_drive_destination_service.dart';
import 'package:backup_database/domain/services/i_license_policy_service.dart';
import 'package:backup_database/domain/services/i_local_destination_service.dart';
import 'package:backup_database/domain/services/i_nextcloud_destination_service.dart';
import 'package:backup_database/domain/use_cases/destinations/send_to_dropbox.dart';
import 'package:backup_database/domain/use_cases/destinations/send_to_ftp.dart';
import 'package:backup_database/domain/use_cases/destinations/send_to_google_drive.dart';
import 'package:backup_database/domain/use_cases/destinations/send_to_nextcloud.dart';
import 'package:backup_database/infrastructure/destination/destination_orchestrator_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart' as rd;

class _MockLocalDestinationService extends Mock
    implements ILocalDestinationService {}

class _MockFtpService extends Mock implements IFtpService {}

class _MockGoogleDriveDestinationService extends Mock
    implements IGoogleDriveDestinationService {}

class _MockDropboxDestinationService extends Mock
    implements IDropboxDestinationService {}

class _MockNextcloudDestinationService extends Mock
    implements INextcloudDestinationService {}

class _MockLicensePolicyService extends Mock implements ILicensePolicyService {}

void main() {
  late _MockLocalDestinationService localDestinationService;
  late _MockFtpService ftpService;
  late _MockGoogleDriveDestinationService googleDriveDestinationService;
  late _MockDropboxDestinationService dropboxDestinationService;
  late _MockNextcloudDestinationService nextcloudDestinationService;
  late _MockLicensePolicyService licensePolicyService;
  late CircuitBreakerRegistry circuitBreakerRegistry;
  late DestinationOrchestratorImpl orchestrator;

  final ftpDestination = BackupDestination(
    id: 'dest-ftp-1',
    name: 'FTP Test',
    type: DestinationType.ftp,
    config:
        '{"host":"ftp.example.com","port":21,"username":"u","password":"p",'
        '"remotePath":"/backups"}',
  );

  final ftpDestinationSingleAttempt = BackupDestination(
    id: 'dest-ftp-1',
    name: 'FTP Test',
    type: DestinationType.ftp,
    config:
        '{"host":"ftp.example.com","port":21,"username":"u","password":"p",'
        '"remotePath":"/backups","maxAttempts":1}',
  );

  setUpAll(() {
    registerFallbackValue(
      const FtpDestinationConfig(
        host: 'ftp.example.com',
        username: 'u',
        password: 'p',
        remotePath: '/',
      ),
    );
    registerFallbackValue(ftpDestination);
    registerFallbackValue(const LocalDestinationConfig(path: 'C:/test'));
  });

  setUp(() {
    localDestinationService = _MockLocalDestinationService();
    ftpService = _MockFtpService();
    googleDriveDestinationService = _MockGoogleDriveDestinationService();
    dropboxDestinationService = _MockDropboxDestinationService();
    nextcloudDestinationService = _MockNextcloudDestinationService();
    licensePolicyService = _MockLicensePolicyService();
    circuitBreakerRegistry = CircuitBreakerRegistry(
      openDuration: const Duration(hours: 1),
    );

    when(
      () => licensePolicyService.validateDestinationCapabilities(any()),
    ).thenAnswer((_) async => const rd.Success(rd.unit));

    orchestrator = DestinationOrchestratorImpl(
      localDestinationService: localDestinationService,
      sendToFtp: SendToFtp(ftpService),
      sendToGoogleDrive: SendToGoogleDrive(googleDriveDestinationService),
      sendToDropbox: SendToDropbox(dropboxDestinationService),
      sendToNextcloud: SendToNextcloud(nextcloudDestinationService),
      licensePolicyService: licensePolicyService,
      circuitBreakerRegistry: circuitBreakerRegistry,
    );
  });

  test('manual retries pass the same run identity to FTP', () async {
    final runs = <String?>[];
    when(
      () => ftpService.upload(
        sourceFilePath: any(named: 'sourceFilePath'),
        config: any(named: 'config'),
        customFileName: any(named: 'customFileName'),
        maxRetries: any(named: 'maxRetries'),
        onProgress: any(named: 'onProgress'),
        isCancelled: any(named: 'isCancelled'),
        runId: any(named: 'runId'),
        destinationId: any(named: 'destinationId'),
      ),
    ).thenAnswer((invocation) async {
      runs.add(invocation.namedArguments[#runId] as String?);
      return const rd.Failure(BackupFailure(message: 'interrupted'));
    });
    for (var n = 0; n < 2; n++) {
      await orchestrator.uploadToDestination(
        sourceFilePath: '/tmp/test.bak',
        destination: ftpDestinationSingleAttempt,
        runId: 'original-run',
      );
    }
    expect(runs, ['original-run', 'original-run']);
  });

  test('never confirms a loose SQL stripe as an entire delivery', () async {
    for (final type in DestinationType.values) {
      final result = await orchestrator.uploadToDestination(
        sourceFilePath: 'sales_full_2026-11-30T08-00-00.part1of2.bak',
        destination: ftpDestination.copyWith(type: type),
      );
      expect(result.exceptionOrNull(), isA<ValidationFailure>());
    }
  });

  group('DestinationOrchestrator resilience - cancellation', () {
    test(
      'returns uploadCancelled when isCancelled returns true immediately',
      () async {
        final result = await orchestrator.uploadToDestination(
          sourceFilePath: '/tmp/backup.bak',
          destination: ftpDestination,
          isCancelled: () => true,
        );

        expect(result.isError(), isTrue);
        final failure = result.exceptionOrNull()! as BackupFailure;
        expect(failure.code, FailureCodes.uploadCancelled);
        verifyNever(
          () => ftpService.upload(
            sourceFilePath: any(named: 'sourceFilePath'),
            config: any(named: 'config'),
            customFileName: any(named: 'customFileName'),
            maxRetries: any(named: 'maxRetries'),
            onProgress: any(named: 'onProgress'),
            isCancelled: any(named: 'isCancelled'),
            runId: any(named: 'runId'),
            destinationId: any(named: 'destinationId'),
          ),
        );
      },
    );

    test('proceeds with upload when isCancelled is null', () async {
      when(
        () => ftpService.upload(
          sourceFilePath: any(named: 'sourceFilePath'),
          config: any(named: 'config'),
          customFileName: any(named: 'customFileName'),
          maxRetries: any(named: 'maxRetries'),
          onProgress: any(named: 'onProgress'),
          isCancelled: any(named: 'isCancelled'),
          runId: any(named: 'runId'),
          destinationId: any(named: 'destinationId'),
        ),
      ).thenAnswer(
        (_) async => const rd.Success(
          FtpUploadResult(
            remotePath: '/backups/file.bak',
            fileSize: 1024,
            duration: Duration(seconds: 1),
          ),
        ),
      );

      final result = await orchestrator.uploadToDestination(
        sourceFilePath: '/tmp/backup.bak',
        destination: ftpDestination,
      );

      expect(result.isSuccess(), isTrue);
      verify(
        () => ftpService.upload(
          sourceFilePath: any(named: 'sourceFilePath'),
          config: any(named: 'config'),
          customFileName: any(named: 'customFileName'),
          maxRetries: any(named: 'maxRetries'),
          onProgress: any(named: 'onProgress'),
          isCancelled: any(named: 'isCancelled'),
          runId: any(named: 'runId'),
          destinationId: any(named: 'destinationId'),
        ),
      ).called(1);
    });
  });

  group('DestinationOrchestrator resilience - circuit breaker', () {
    for (final type in DestinationType.values.where(
      (type) => type != DestinationType.local,
    )) {
      test('invalid $type configuration releases recovery probe', () async {
        final registry = CircuitBreakerRegistry(
          failureThreshold: 1,
          openDuration: Duration.zero,
        );
        final subject = DestinationOrchestratorImpl(
          localDestinationService: localDestinationService,
          sendToFtp: SendToFtp(ftpService),
          sendToGoogleDrive: SendToGoogleDrive(googleDriveDestinationService),
          sendToDropbox: SendToDropbox(dropboxDestinationService),
          sendToNextcloud: SendToNextcloud(nextcloudDestinationService),
          licensePolicyService: licensePolicyService,
          circuitBreakerRegistry: registry,
        );
        final destination = BackupDestination(
          id: 'invalid-config',
          name: 'Invalid',
          type: type,
          config: '{"folderPath":123}',
        );
        final breaker = registry.getBreaker(destination.id)
          ..recordFailure(TimeoutException('offline'));

        for (var attempt = 0; attempt < 2; attempt++) {
          final result = await subject.uploadToDestination(
            sourceFilePath: '/tmp/backup.bak',
            destination: destination,
          );
          expect(result.isError(), isTrue);
          expect(
            (result.exceptionOrNull()! as BackupFailure).code,
            isNot(FailureCodes.circuitBreakerOpen),
          );
          expect(breaker.allowsRequest, isTrue);
        }
      });
    }

    test('unexpected FTP exception releases recovery probe', () async {
      final registry = CircuitBreakerRegistry(
        failureThreshold: 1,
        openDuration: Duration.zero,
      );
      final subject = DestinationOrchestratorImpl(
        localDestinationService: localDestinationService,
        sendToFtp: SendToFtp(ftpService),
        sendToGoogleDrive: SendToGoogleDrive(googleDriveDestinationService),
        sendToDropbox: SendToDropbox(dropboxDestinationService),
        sendToNextcloud: SendToNextcloud(nextcloudDestinationService),
        licensePolicyService: licensePolicyService,
        circuitBreakerRegistry: registry,
      );
      when(
        () => ftpService.upload(
          sourceFilePath: any(named: 'sourceFilePath'),
          config: any(named: 'config'),
          customFileName: any(named: 'customFileName'),
          onProgress: any(named: 'onProgress'),
          isCancelled: any(named: 'isCancelled'),
          runId: any(named: 'runId'),
          destinationId: any(named: 'destinationId'),
        ),
      ).thenThrow(StateError('unexpected upload error'));
      final breaker = registry.getBreaker(ftpDestination.id)
        ..recordFailure(TimeoutException('offline'));
      final result = await subject.uploadToDestination(
        sourceFilePath: '/tmp/backup.bak',
        destination: ftpDestinationSingleAttempt,
      );
      expect(result.isError(), isTrue);
      expect(breaker.allowsRequest, isTrue);
    });

    test(
      'returns circuitBreakerOpen when circuit is open after failures',
      () async {
        when(
          () => ftpService.upload(
            sourceFilePath: any(named: 'sourceFilePath'),
            config: any(named: 'config'),
            customFileName: any(named: 'customFileName'),
            maxRetries: any(named: 'maxRetries'),
            onProgress: any(named: 'onProgress'),
            isCancelled: any(named: 'isCancelled'),
            runId: any(named: 'runId'),
            destinationId: any(named: 'destinationId'),
          ),
        ).thenAnswer(
          (_) async => rd.Failure(
            BackupFailure(
              message: 'timeout',
              originalError: TimeoutException('connection'),
            ),
          ),
        );

        for (var i = 0; i < 3; i++) {
          await orchestrator.uploadToDestination(
            sourceFilePath: '/tmp/backup.bak',
            destination: ftpDestinationSingleAttempt,
          );
        }

        final result = await orchestrator.uploadToDestination(
          sourceFilePath: '/tmp/backup.bak',
          destination: ftpDestinationSingleAttempt,
        );

        expect(result.isError(), isTrue);
        final failure = result.exceptionOrNull()! as BackupFailure;
        expect(failure.code, FailureCodes.circuitBreakerOpen);
      },
    );
  });

  group('DestinationOrchestrator resilience - transient failure retry', () {
    test('retries on transient failure and succeeds', () async {
      var attempts = 0;
      when(
        () => ftpService.upload(
          sourceFilePath: any(named: 'sourceFilePath'),
          config: any(named: 'config'),
          customFileName: any(named: 'customFileName'),
          maxRetries: any(named: 'maxRetries'),
          onProgress: any(named: 'onProgress'),
          isCancelled: any(named: 'isCancelled'),
          runId: any(named: 'runId'),
          destinationId: any(named: 'destinationId'),
        ),
      ).thenAnswer((_) async {
        attempts++;
        if (attempts < 2) {
          return rd.Failure(
            BackupFailure(
              message: 'timeout',
              originalError: TimeoutException('connection'),
            ),
          );
        }
        return const rd.Success(
          FtpUploadResult(
            remotePath: '/backups/file.bak',
            fileSize: 1024,
            duration: Duration(seconds: 1),
          ),
        );
      });

      final result = await orchestrator.uploadToDestination(
        sourceFilePath: '/tmp/backup.bak',
        destination: ftpDestination,
      );

      expect(result.isSuccess(), isTrue);
      expect(attempts, 2);
    });
  });

  group('DestinationOrchestrator uploadToAllDestinations - parallelism', () {
    test('returns results in order for multiple destinations', () async {
      final localDest = BackupDestination(
        id: 'dest-local-1',
        name: 'Local',
        type: DestinationType.local,
        config: '{"path":"C:/backups"}',
      );
      final localDest2 = BackupDestination(
        id: 'dest-local-2',
        name: 'Local 2',
        type: DestinationType.local,
        config: '{"path":"D:/backups"}',
      );

      when(
        () => localDestinationService.upload(
          onAttempt: any(named: 'onAttempt'),
          isCancelled: any(named: 'isCancelled'),
          sourceFilePath: any(named: 'sourceFilePath'),
          config: any(named: 'config'),
          customFileName: any(named: 'customFileName'),
          onProgress: any(named: 'onProgress'),
        ),
      ).thenAnswer(
        (invocation) async {
          final config =
              invocation.namedArguments[const Symbol('config')]
                  as LocalDestinationConfig;
          (invocation.namedArguments[#onAttempt] as void Function())();
          final progress =
              invocation.namedArguments[#onProgress]
                  as void Function(double, [String?]);
          progress(1);
          progress(0.2);
          return rd.Success(
            LocalUploadResult(
              destinationPath: config.path,
              fileSize: 1024,
              duration: const Duration(seconds: 1),
            ),
          );
        },
      );

      final fractions = <double>[];
      final deliveries = <String, int>{};
      final results = await orchestrator.uploadToAllDestinations(
        sourceFilePath: '/tmp/backup.bak',
        destinations: [localDest, localDest2],
        onProgress: (value, [step]) => fractions.add(value),
        onDelivery: (id, attempts, elapsed, confirmed) {
          if (confirmed) deliveries[id] = attempts;
        },
      );
      expect(fractions, orderedEquals(fractions.toList()..sort()));
      expect(fractions.last, closeTo(1, 0.00001));
      expect(deliveries, {localDest.id: 1, localDest2.id: 1});

      expect(results.length, 2);
      expect(results[0].isSuccess(), isTrue);
      expect(results[1].isSuccess(), isTrue);
      verify(
        () => localDestinationService.upload(
          onAttempt: any(named: 'onAttempt'),
          isCancelled: any(named: 'isCancelled'),
          sourceFilePath: any(named: 'sourceFilePath'),
          config: any(named: 'config'),
          customFileName: any(named: 'customFileName'),
          onProgress: any(named: 'onProgress'),
        ),
      ).called(2);
    });

    test(
      'returns uploadCancelled for remaining when isCancelled before batch',
      () async {
        when(
          () => localDestinationService.upload(
            onAttempt: any(named: 'onAttempt'),
            isCancelled: any(named: 'isCancelled'),
            sourceFilePath: any(named: 'sourceFilePath'),
            config: any(named: 'config'),
            customFileName: any(named: 'customFileName'),
            onProgress: any(named: 'onProgress'),
          ),
        ).thenAnswer(
          (_) async => const rd.Success(
            LocalUploadResult(
              destinationPath: 'C:/backups',
              fileSize: 1024,
              duration: Duration(seconds: 1),
            ),
          ),
        );

        final destinations = List.generate(
          4,
          (i) => BackupDestination(
            id: 'dest-local-$i',
            name: 'Local $i',
            type: DestinationType.local,
            config: '{"path":"C:/backups/$i"}',
          ),
        );

        var batchCount = 0;
        final results = await orchestrator.uploadToAllDestinations(
          sourceFilePath: '/tmp/backup.bak',
          destinations: destinations,
          isCancelled: () {
            batchCount++;
            return batchCount > 4;
          },
        );

        expect(results.length, 4);
        expect(results[0].isSuccess(), isTrue);
        expect(results[1].isSuccess(), isTrue);
        expect(results[2].isSuccess(), isTrue);
        expect(results[3].isError(), isTrue);
        expect(
          results[3].exceptionOrNull(),
          isA<BackupFailure>().having(
            (f) => f.code,
            'code',
            FailureCodes.uploadCancelled,
          ),
        );
      },
    );
  });
}

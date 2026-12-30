import 'dart:io';

import 'package:backup_database/core/encryption/encryption_service.dart';
import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/core/errors/nextcloud_failure.dart';
import 'package:backup_database/core/utils/remote_upload_staging.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_folder_ops.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_http_client.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_integrity_verifier.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_retention.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_uploader.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class _Http extends Mock implements NextcloudHttpClient {}

class _Folders extends Mock implements NextcloudFolderOps {}

class _Integrity extends Mock implements NextcloudIntegrityVerifier {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => registerFallbackValue(Uri.parse('https://example.test/file')));
  test(
    'expired last full survives a newer incomplete Nextcloud upload',
    () async {
      EncryptionService.initializeWithDeviceKey('test-nextcloud');
      addTearDown(EncryptionService.resetToLegacy);
      final config = NextcloudDestinationConfig(
        serverUrl: 'https://example.test',
        username: 'user',
        appPassword: EncryptionService.encrypt('password'),
        retentionDays: 5,
      );
      final removed = <String>[];
      final dio = Dio();
      addTearDown(() => dio.close(force: true));
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            if (options.method == 'DELETE') removed.add(options.uri.path);
            handler.resolve(Response(requestOptions: options, statusCode: 204));
          },
        ),
      );
      final http = _Http();
      when(() => http.create(config: config, password: 'password'))
          .thenReturn(dio);
      final folders = _Folders();
      when(
        () => folders.listCollections(
          dio: dio,
          config: config,
          path: any(named: 'path'),
        ),
      ).thenAnswer((_) async => ['2026-11-27', '2026-12-01']);
      when(
        () => folders.listFiles(
          dio: dio,
          config: config,
          path: any(named: 'path'),
        ),
      ).thenAnswer((_) async => <String>[]);
      final stale = RemoteUploadStaging.nameFor(
        'db_full_2026-11-27T02-00-00.bak',
      );
      when(
        () => folders.listDirectChildNames(
          dio: dio,
          config: config,
          folderPath: any(named: 'folderPath'),
        ),
      ).thenAnswer(
        (i) async => (i.namedArguments[#folderPath] as String).endsWith('12-01')
            ? [RemoteUploadStaging.nameFor('db_full_2026-12-01T01-00-00.bak')]
            : ['db_full_2026-11-27T01-00-00.bak', stale],
      );
      final result = await NextcloudRetention(
        http,
        folders,
        clock: () => DateTime(2026, 12, 3),
      ).cleanOldBackups(config: config);
      expect(result.getOrThrow(), 1);
      expect(removed.single, endsWith(stale));
    },
  );

  for (final code in [
    FailureCodes.integrityValidationFailed,
    FailureCodes.integrityValidationInconclusive,
  ]) {
    test('should delete only proven corruption, validation=$code', () async {
      final dir = await Directory.systemTemp.createTemp('nextcloud-integrity-');
      addTearDown(() => dir.delete(recursive: true));
      final file = await File('${dir.path}/backup').writeAsBytes([1, 2, 3]);
      EncryptionService.initializeWithDeviceKey('test-nextcloud');
      addTearDown(EncryptionService.resetToLegacy);
      final config = NextcloudDestinationConfig(
        serverUrl: 'https://example.test',
        username: 'user',
        appPassword: EncryptionService.encrypt('password'),
      );
      final dio = Dio();
      var deletes = 0;
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            if (options.method == 'DELETE') deletes++;
            handler.resolve(Response(requestOptions: options, statusCode: 201));
          },
        ),
      );
      final http = _Http();
      when(() => http.create(config: config, password: 'password'))
          .thenReturn(dio);
      final folders = _Folders();
      when(
        () => folders.ensureFolderExists(
          dio: dio,
          config: config,
          path: any(named: 'path'),
        ),
      ).thenAnswer((_) async {});
      final integrity = _Integrity();
      when(
        () => integrity.validateUploadedFile(
          dio: dio,
          uploadUrl: any(named: 'uploadUrl'),
          fileSize: 3,
          localSha256: any(named: 'localSha256'),
          enableStrongIntegrityValidation: false,
          enableReadBackValidation: false,
        ),
      ).thenAnswer(
        (_) async =>
            Failure(NextcloudFailure(message: 'validation failed', code: code)),
      );
      final result = await NextcloudUploader(
        http,
        folders,
        integrity,
      ).upload(sourceFilePath: file.path, config: config, maxRetries: 1);
      expect(result.isError(), isTrue);
      expect(deletes, code == FailureCodes.integrityValidationFailed ? 1 : 0);
      await expectLater(
        dio.get('https://example.test'),
        throwsA(isA<DioException>()),
      );
    });
  }

  test(
    'should delete incomplete remote file when upload is cancelled',
    () async {
      final dir = await Directory.systemTemp.createTemp('nextcloud-cancel-');
      addTearDown(() => dir.delete(recursive: true));
      final file = await File('${dir.path}/backup').writeAsBytes([1, 2, 3]);
      EncryptionService.initializeWithDeviceKey('test-nextcloud-cancel');
      addTearDown(EncryptionService.resetToLegacy);
      final config = NextcloudDestinationConfig(
        serverUrl: 'https://example.test',
        username: 'user',
        appPassword: EncryptionService.encrypt('password'),
      );
      final dio = Dio();
      var deletes = 0;
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            if (options.method == 'DELETE') deletes++;
            handler.resolve(Response(requestOptions: options, statusCode: 201));
          },
        ),
      );
      final http = _Http();
      when(() => http.create(config: config, password: 'password'))
          .thenReturn(dio);
      final folders = _Folders();
      when(
        () => folders.ensureFolderExists(
          dio: dio,
          config: config,
          path: any(named: 'path'),
        ),
      ).thenAnswer((_) async {});
      var cancelChecks = 0;
      final result =
          await NextcloudUploader(
            http,
            folders,
            _Integrity(),
          ).upload(
            sourceFilePath: file.path,
            config: config,
            maxRetries: 1,
            isCancelled: () => ++cancelChecks >= 3,
          );
      expect(result.isError(), isTrue);
      expect(deletes, 1);
      await expectLater(
        dio.get('https://example.test'),
        throwsA(isA<DioException>()),
      );
    },
  );

  test(
    'rejects incompatible integrity settings before starting an upload',
    () async {
      final http = _Http();
      final result = await NextcloudUploader(http, _Folders(), _Integrity())
          .upload(
            sourceFilePath: 'unavailable.bak',
            config: const NextcloudDestinationConfig(
              serverUrl: 'https://example.test',
              username: 'user',
              appPassword: 'test',
              enableStrongIntegrityValidation: true,
            ),
            onAttempt: () => fail('must not send'),
          );
      expect(
        (result.exceptionOrNull()! as NextcloudFailure).code,
        FailureCodes.validationFailed,
      );
      verifyZeroInteractions(http);
    },
  );

  for (final (cancel, status) in [
    (true, 201),
    (false, 201),
    (false, 204),
    (false, 207),
    (false, 202),
  ]) {
    test(
      'publish staging only after confirmation, cancelled=$cancel status=$status',
      () async {
        final dir = await Directory.systemTemp.createTemp('nextcloud-atomic-');
        addTearDown(() => dir.delete(recursive: true));
        final file = await File('${dir.path}/backup.bak')
            .writeAsBytes([1, 2, 3]);
        EncryptionService.initializeWithDeviceKey('test-nextcloud-atomic');
        addTearDown(EncryptionService.resetToLegacy);
        final config = NextcloudDestinationConfig(
          serverUrl: 'https://example.test',
          username: 'user',
          appPassword: EncryptionService.encrypt('password'),
        );
        final dio = Dio();
        var stopped = false;
        final methods = <String>[];
        final paths = <String>[];
        String? destination;
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              methods.add(options.method);
              paths.add(options.uri.path);
              destination =
                  options.headers['Destination'] as String? ??
                  options.headers['destination'] as String?;
              handler.resolve(
                Response(
                  requestOptions: options,
                  statusCode: options.method == 'MOVE' ? status : 201,
                  data: status == 207
                      ? '<multistatus xmlns="DAV:"><response><status>HTTP/1.1 423 Locked</status></response></multistatus>'
                      : null,
                ),
              );
            },
          ),
        );
        final http = _Http();
        when(() => http.create(config: config, password: 'password'))
            .thenReturn(dio);
        final folders = _Folders();
        when(
          () => folders.ensureFolderExists(
            dio: dio,
            config: config,
            path: any(named: 'path'),
          ),
        ).thenAnswer((_) async {});
        final integrity = _Integrity();
        when(
          () => integrity.validateUploadedFile(
            dio: dio,
            uploadUrl: any(named: 'uploadUrl'),
            fileSize: 3,
            localSha256: any(named: 'localSha256'),
            enableStrongIntegrityValidation: false,
            enableReadBackValidation: false,
          ),
        ).thenAnswer((invocation) async {
          expect(invocation.namedArguments[#localSha256], isEmpty);
          stopped = cancel;
          return const Success(unit);
        });
        final result =
            await NextcloudUploader(
              http,
              folders,
              integrity,
            ).upload(
              sourceFilePath: file.path,
              config: config,
              maxRetries: 1,
              isCancelled: () => stopped,
            );
        if (cancel) {
          expect(result.isError(), isTrue);
          expect(methods, ['PUT', 'DELETE']);
          return;
        }
        if (status == 207 || status == 202) {
          expect(result.isError(), isTrue);
          expect(methods, ['PUT', 'MOVE']);
          return;
        }
        expect(result.isSuccess(), isTrue);
        expect(methods, containsAll(['PUT', 'MOVE']));
        expect(
          paths.where((path) => path.endsWith(RemoteUploadStaging.suffix)),
          isNotEmpty,
        );
        expect(destination, isNotNull);
        expect(destination, isNot(contains(RemoteUploadStaging.suffix)));
        expect(destination, contains('backup.bak'));
        expect(result.getOrNull()!.remotePath, isNot(contains('.uploading')));
        await expectLater(
          dio.get('https://example.test'),
          throwsA(isA<DioException>()),
        );
      },
    );
  }
}

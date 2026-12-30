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
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_webdav_utils.dart';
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
      NextcloudPropfindChild entry(String name, {bool folder = false}) =>
          NextcloudPropfindChild(name: name, isCollection: folder);
      final stale = RemoteUploadStaging.nameFor(
        'db_full_2026-11-27T02-00-00.bak',
      );
      when(
        () => folders.listChildren(
          dio: dio,
          config: config,
          path: any(named: 'path'),
        ),
      ).thenAnswer((i) async {
        final path = i.namedArguments[#path] as String;
        if (path.endsWith('12-01')) {
          return [
            entry(
              RemoteUploadStaging.nameFor('db_full_2026-12-01T01-00-00.bak'),
            ),
          ];
        }
        if (path.endsWith('11-27')) {
          return [entry('db_full_2026-11-27T01-00-00.bak'), entry(stale)];
        }
        return [
          entry('2026-11-27', folder: true),
          entry('2026-12-01', folder: true),
        ];
      });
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
          cancelToken: any(named: 'cancelToken'),
          dio: dio,
          config: config,
          path: any(named: 'path'),
        ),
      ).thenAnswer((_) async {});
      final integrity = _Integrity();
      when(
        () => integrity.validateUploadedFile(
          cancelToken: any(named: 'cancelToken'),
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
          cancelToken: any(named: 'cancelToken'),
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
            cancelToken: any(named: 'cancelToken'),
            dio: dio,
            config: config,
            path: any(named: 'path'),
          ),
        ).thenAnswer((_) async {});
        final integrity = _Integrity();
        when(
          () => integrity.validateUploadedFile(
            cancelToken: any(named: 'cancelToken'),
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

  for (final scenario in [
    'sameName',
    'zipFolder',
    'emptyResponse',
    'multiStatus',
    'lateArrival',
    'lockedListing',
  ]) {
    test('Nextcloud retention protects files on $scenario', () async {
      EncryptionService.initializeWithDeviceKey('test-nextcloud');
      addTearDown(EncryptionService.resetToLegacy);
      final config = NextcloudDestinationConfig(
        serverUrl: 'https://example.test',
        username: 'user',
        appPassword: EncryptionService.encrypt('password'),
        retentionDays: 5,
      );
      final removed = <String>[];
      var listings = 0;
      final dio = Dio();
      addTearDown(() => dio.close(force: true));
      String folder(String path) =>
          '<d:response><d:href>$path/</d:href><d:propstat><d:prop><d:resourcetype><d:collection/></d:resourcetype></d:prop><d:status>HTTP/1.1 200 OK</d:status></d:propstat></d:response>';
      String wrap(String inner) =>
          '<d:multistatus xmlns:d="DAV:">$inner</d:multistatus>';
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            final path = options.uri.path;
            if (options.method == 'DELETE') {
              removed.add(path);
              final failed = scenario == 'multiStatus';
              handler.resolve(
                Response<dynamic>(
                  requestOptions: options,
                  statusCode: failed ? 207 : 204,
                  data: failed
                      ? wrap(
                          '<d:response><d:href>$path/private.txt</d:href><d:status>HTTP/1.1 423 Locked</d:status></d:response>',
                        )
                      : null,
                ),
              );
              return;
            }
            final inner = path.endsWith('/2026-11-01');
            var listing = folder(path);
            if (inner) {
              listings++;
              if (scenario == 'lateArrival' && listings > 1) {
                listing += folder('$path/keep');
              }
              if (scenario == 'lockedListing') {
                listing += folder('$path/private')
                    .replaceFirst('200 OK', '423 Locked');
              }
            }
            if (!inner || scenario == 'sameName') {
              listing += folder('$path/2026-11-01');
            }
            if (inner && scenario == 'zipFolder') {
              listing += folder('$path/docs.zip');
            }
            handler.resolve(
              Response<dynamic>(
                requestOptions: options,
                statusCode: 207,
                data: inner && scenario == 'emptyResponse' ? '' : wrap(listing),
              ),
            );
          },
        ),
      );
      final http = _Http();
      when(() => http.create(config: config, password: 'password'))
          .thenReturn(dio);
      final result = await NextcloudRetention(
        http,
        const NextcloudFolderOps(),
        clock: () => DateTime(2026, 12, 3),
      ).cleanOldBackups(config: config);
      expect(
        result.isError(),
        ['multiStatus', 'emptyResponse', 'lockedListing'].contains(scenario),
      );
      if (scenario == 'multiStatus') {
        expect(removed.single, endsWith('/2026-11-01'));
      } else {
        expect(removed, isEmpty);
      }
    });
  }

  for (final scenario in ['conflict', 'cancelGET']) {
    test('Nextcloud stops a pending upload on $scenario', () async {
      EncryptionService.initializeWithDeviceKey('test-nextcloud');
      addTearDown(EncryptionService.resetToLegacy);
      final config = NextcloudDestinationConfig(
        serverUrl: 'https://example.test',
        username: 'user',
        appPassword: EncryptionService.encrypt('password'),
        remotePath: '/parent/folder',
        enableStrongIntegrityValidation: true,
        enableReadBackValidation: true,
      );
      final temp = await Directory.systemTemp.createTemp('dav-');
      addTearDown(() => temp.delete(recursive: true));
      final source = await File('${temp.path}/file.bak')
          .writeAsBytes([1, 2, 3]);
      final dio = Dio();
      addTearDown(() => dio.close(force: true));
      final methods = <String>[];
      var cancelled = false;
      CancelToken? readToken;
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (opt, handler) async {
            methods.add(opt.method);
            if (scenario == 'conflict') {
              handler.reject(
                DioException(
                  requestOptions: opt,
                  type: DioExceptionType.badResponse,
                  response: Response<dynamic>(
                    requestOptions: opt,
                    statusCode: 409,
                  ),
                ),
              );
              return;
            }
            if (opt.method == 'GET') {
              readToken = opt.cancelToken;
              cancelled = true;
              await Future<void>.delayed(const Duration(milliseconds: 350));

              handler.resolve(
                Response<dynamic>(
                  requestOptions: opt,
                  statusCode: 200,
                  data: ResponseBody.fromBytes([1, 2, 3], 200),
                ),
              );
              return;
            }
            handler.resolve(
              Response<dynamic>(
                requestOptions: opt,
                statusCode: opt.method == 'HEAD' ? 200 : 201,
                headers: Headers.fromMap({
                  'content-length': ['3'],
                }),
              ),
            );
          },
        ),
      );
      final http = _Http();
      when(() => http.create(config: config, password: 'password'))
          .thenReturn(dio);
      final result =
          await NextcloudUploader(
            http,
            const NextcloudFolderOps(),
            const NextcloudIntegrityVerifier(),
          ).upload(
            sourceFilePath: source.path,
            config: config,
            maxRetries: 1,
            isCancelled: () => cancelled,
          );
      expect(result.isError(), isTrue);
      if (scenario == 'conflict') {
        expect(methods, isNot(contains('PUT')));
      } else {
        expect(readToken?.isCancelled, isTrue);
        expect(methods, isNot(contains('MOVE')));
      }
    });
  }
}

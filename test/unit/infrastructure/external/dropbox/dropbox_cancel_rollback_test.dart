import 'dart:convert';
import 'dart:io';

import 'package:backup_database/core/utils/file_hash_utils.dart';
import 'package:backup_database/core/utils/upload_cancellation.dart';
import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_auth_client.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_auth_service.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_destination_service.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_folder_ops.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_resumable_uploader.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_retention.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_simple_uploader.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart' as rd;

class _Auth extends Mock implements DropboxAuthService {}

class _Folders extends Mock implements DropboxFolderOps {}

class _Retention extends Mock implements DropboxRetention {}

class _Client extends DropboxAuthClient {
  _Client(this.dio) : super(_Auth());
  final Dio dio;
  @override
  Future<rd.Result<Dio>> getAuthenticatedDio() async => rd.Success(dio);
  @override
  Future<T> executeWithTokenRefresh<T>(Future<T> Function() operation) =>
      operation();
}

void main() {
  test(
    'Dropbox retries transient folder lookup errors within the upload budget',
    () async {
      final temp = await Directory.systemTemp.createTemp('box503-');
      addTearDown(() => temp.delete(recursive: true));
      final source = await File('${temp.path}/file.bak')
          .writeAsBytes([1, 2, 3]);
      var gets = 0;
      var attempts = 0;
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (request, handler) {
              gets++;
              handler.reject(
                DioException(
                  requestOptions: request,
                  type: DioExceptionType.badResponse,
                  response: Response<dynamic>(
                    requestOptions: request,
                    statusCode: 503,
                  ),
                ),
              );
            },
          ),
        );
      addTearDown(() => dio.close(force: true));
      final client = _Client(dio);
      final result =
          await DropboxDestinationService.withDependencies(
            client,
            DropboxFolderOps(client),
            const DropboxSimpleUploader(),
            const DropboxResumableUploader(),
            _Retention(),
          ).upload(
            sourceFilePath: source.path,
            onAttempt: () => attempts++,
            config: const DropboxDestinationConfig(folderPath: ''),
          );
      expect(result.isError(), isTrue);
      expect(attempts, 3);
      expect(gets, 3);
    },
  );

  test(
    'should delete committed Dropbox file when upload is cancelled',
    () async {
      final temp = await Directory.systemTemp.createTemp('dropbox_cancel_');
      addTearDown(() => temp.delete(recursive: true));
      final source = await File(
        '${temp.path}/backup.bak',
      ).writeAsBytes([1, 2, 3, 4]);
      final hash = await FileHashUtils.computeDropboxContentHash(source);
      final dio = Dio();
      addTearDown(() => dio.close(force: true));
      var deletes = 0;
      final deletedPaths = <String>[];
      var cancelled = false;
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) {
            if (request.path.endsWith('/delete_v2')) {
              deletes++;
              final data = request.data;
              if (data is Map && data['path'] is String) {
                deletedPaths.add(data['path'] as String);
              }
              handler.resolve(
                Response<dynamic>(
                  requestOptions: request,
                  data: <String, Object>{},
                ),
              );
              return;
            }
            handler.reject(
              DioException(
                requestOptions: request,
                response: Response<dynamic>(
                  requestOptions: request,
                  statusCode: 409,
                  data: {
                    'error': {
                      '.tag': 'path',
                      'path': {'.tag': 'not_found'},
                    },
                  },
                ),
              ),
            );
          },
        ),
      );
      final folders = _Folders();
      when(
        () => folders.getOrCreateFolder(any()),
      ).thenAnswer((_) async => const rd.Success(()));
      final result =
          await DropboxDestinationService.withDependencies(
            _Client(dio),
            folders,
            DropboxSimpleUploader(
              contentClientFactory: (options) {
                final content = Dio(options);
                content.interceptors.add(
                  InterceptorsWrapper(
                    onRequest: (request, handler) {
                      cancelled = true;
                      handler.resolve(
                        Response<dynamic>(
                          requestOptions: request,
                          data: {
                            'id': 'id:committed',
                            'size': 4,
                            'content_hash': hash,
                          },
                        ),
                      );
                    },
                  ),
                );
                return content;
              },
            ),
            const DropboxResumableUploader(),
            _Retention(),
          ).upload(
            sourceFilePath: source.path,
            config: const DropboxDestinationConfig(folderPath: '/backups'),
            maxRetries: 1,
            isCancelled: () => cancelled,
          );
      expect(result.exceptionOrNull(), UploadCancellation.cancelledFailure);
      expect(deletes, 1);
      expect(deletedPaths, hasLength(1));
      expect(deletedPaths.single, endsWith('.uploading'));
      expect(deletedPaths.single, isNot(endsWith('backup.bak')));
    },
  );

  test(
    'should not delete a recovered Dropbox file when lookup is cancelled',
    () async {
      final temp = await Directory.systemTemp.createTemp(
        'dropbox_cancel_recover_',
      );
      addTearDown(() => temp.delete(recursive: true));
      final source = await File(
        '${temp.path}/backup.bak',
      ).writeAsBytes([1, 2, 3, 4]);
      final hash = await FileHashUtils.computeDropboxContentHash(source);
      final dio = Dio();
      addTearDown(() => dio.close(force: true));
      var deletes = 0;
      var cancelled = false;
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) {
            if (request.path.endsWith('/delete_v2')) {
              deletes++;
              handler.resolve(
                Response<dynamic>(
                  requestOptions: request,
                  data: <String, Object>{},
                ),
              );
              return;
            }
            cancelled = true;
            handler.resolve(
              Response<dynamic>(
                requestOptions: request,
                data: {
                  '.tag': 'file',
                  'id': 'id:existing',
                  'size': 4,
                  'content_hash': hash,
                },
              ),
            );
          },
        ),
      );
      final folders = _Folders();
      when(
        () => folders.getOrCreateFolder(any()),
      ).thenAnswer((_) async => const rd.Success(()));
      final result =
          await DropboxDestinationService.withDependencies(
            _Client(dio),
            folders,
            const DropboxSimpleUploader(),
            const DropboxResumableUploader(),
            _Retention(),
          ).upload(
            sourceFilePath: source.path,
            config: const DropboxDestinationConfig(folderPath: '/backups'),
            maxRetries: 1,
            isCancelled: () => cancelled,
          );
      expect(result.exceptionOrNull(), UploadCancellation.cancelledFailure);
      expect(deletes, 0);
    },
  );

  for (final mode in ['new', 'restart', 'replace', 'failed', 'ambiguous']) {
    final conflict = mode != 'new' && mode != 'restart';
    test(
      'publishes staging or rolls back failed replacement, mode=$mode',
      () async {
        final temp = await Directory.systemTemp.createTemp('dropbox_atomic_');
        addTearDown(() => temp.delete(recursive: true));
        final source = await File(
          '${temp.path}/backup.bak',
        ).writeAsBytes([1, 2, 3, 4]);
        final hash = await FileHashUtils.computeDropboxContentHash(source);
        final dio = Dio();
        addTearDown(() => dio.close(force: true));
        final moves = <Map<String, dynamic>>[];
        final deletes = <String>[];
        final commitPaths = <String>[];
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (request, handler) {
              if (request.path.endsWith('/delete_v2')) {
                deletes.add((request.data as Map)['path'] as String);
              }
              if (mode == 'restart' &&
                  request.path.endsWith('/get_metadata') &&
                  ((request.data as Map)['path'] as String).endsWith(
                    '.uploading',
                  )) {
                handler.resolve(
                  Response<dynamic>(
                    requestOptions: request,
                    data: {
                      '.tag': 'file',
                      'id': 'staged',
                      'size': 4,
                      'content_hash': hash,
                    },
                  ),
                );
                return;
              }
              if (request.path.endsWith('/move_v2')) {
                final data = Map<String, dynamic>.from(request.data as Map);
                moves.add(data);
                if (conflict &&
                    (moves.length == 1 ||
                        (mode == 'failed' && moves.length == 3))) {
                  handler.reject(
                    DioException(
                      requestOptions: request,
                      response: Response<dynamic>(
                        requestOptions: request,
                        statusCode: moves.length == 1 ? 409 : 503,
                        data: {
                          'error': {
                            '.tag': 'to',
                            'to': {
                              '.tag': 'conflict',
                              'conflict': {'.tag': 'file'},
                            },
                          },
                        },
                      ),
                    ),
                  );
                  return;
                }
                handler.resolve(
                  Response<dynamic>(
                    requestOptions: request,
                    data: {
                      'metadata': {
                        'id': 'id:published',
                        'size': 4,
                        if (mode != 'ambiguous') 'content_hash': hash,
                      },
                    },
                  ),
                );
                return;
              }
              handler.reject(
                DioException(
                  requestOptions: request,
                  response: Response<dynamic>(
                    requestOptions: request,
                    statusCode: 409,
                    data: {
                      'error': {
                        '.tag': 'path',
                        'path': {'.tag': 'not_found'},
                      },
                    },
                  ),
                ),
              );
            },
          ),
        );
        final folders = _Folders();
        when(
          () => folders.getOrCreateFolder(any()),
        ).thenAnswer((_) async => const rd.Success(()));
        final result =
            await DropboxDestinationService.withDependencies(
              _Client(dio),
              folders,
              DropboxSimpleUploader(
                contentClientFactory: (options) {
                  final content = Dio(options);
                  content.interceptors.add(
                    InterceptorsWrapper(
                      onRequest: (request, handler) {
                        final header =
                            request.headers['Dropbox-API-Arg'] as String;
                        final args = jsonDecode(header) as Map<String, dynamic>;
                        commitPaths.add(args['path'] as String);
                        handler.resolve(
                          Response<dynamic>(
                            requestOptions: request,
                            data: {
                              'id': 'id:staged',
                              'size': 4,
                              'content_hash': hash,
                            },
                          ),
                        );
                      },
                    ),
                  );
                  return content;
                },
              ),
              const DropboxResumableUploader(),
              _Retention(),
            ).upload(
              sourceFilePath: source.path,
              config: const DropboxDestinationConfig(folderPath: '/backups'),
              maxRetries: 1,
            );
        if (mode == 'replace') {
          expect(result.isSuccess(), isTrue);
          expect(moves, hasLength(3));
          expect(deletes, [moves[1]['to_path']]);
          expect(deletes.single, isNot(moves.first['to_path']));
          return;
        }
        if (conflict) {
          expect(result.isError(), isTrue);
          expect(deletes, isEmpty);
          expect(moves, hasLength(4));
          expect(moves[1]['from_path'], moves.first['to_path']);
          expect(moves[1]['to_path'], isNot(moves.first['from_path']));
          expect(moves[2], moves.first);
          expect(moves.last['from_path'], moves[1]['to_path']);
          expect(moves.last['to_path'], moves.first['to_path']);
          return;
        }
        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull()!.fileId, 'id:published');
        if (mode == 'restart') {
          expect(commitPaths, isEmpty);
          expect(moves.single['from_path'], endsWith('.uploading'));
          expect(moves.single['to_path'], endsWith('backup.bak'));
          return;
        }
        expect(commitPaths, hasLength(1));
        expect(commitPaths.single, endsWith('.uploading'));
        expect(moves, hasLength(1));
        expect(moves.single['from_path'], commitPaths.single);
        expect(moves.single['to_path'], isNot(endsWith('.uploading')));
        expect(moves.single['to_path'], endsWith('backup.bak'));
        expect(moves.single['autorename'], isFalse);
      },
    );
  }
}

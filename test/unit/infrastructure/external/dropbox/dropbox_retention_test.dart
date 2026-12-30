import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_auth_client.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_auth_service.dart';
import 'package:backup_database/infrastructure/external/dropbox/dropbox_retention.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart' as rd;

class _Auth extends Mock implements DropboxAuthService {}

class _Client extends DropboxAuthClient {
  _Client(this.dio) : super(_Auth());
  final Dio dio;
  @override
  Future<rd.Result<Dio>> getAuthenticatedDio() async => rd.Success(dio);
  @override
  Future<T> executeWithTokenRefresh<T>(Future<T> Function() action) => action();
}

Map<String, dynamic> _folder(String name) => {
  '.tag': 'folder',
  'name': name,
  'path_display': '/Backups/$name',
};

Map<String, dynamic> _file(
  String name, {
  String? clientModified,
  String? folder,
}) => {
  '.tag': 'file',
  'name': name,
  'path_display': folder == null ? '/Backups/$name' : '/Backups/$folder/$name',
  'client_modified': ?clientModified,
};

void main() {
  late List<String> deleted;
  late List<String> listPaths;
  late int listCalls;
  late Dio dio;

  setUp(() {
    deleted = <String>[];
    listPaths = <String>[];
    listCalls = 0;
    dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          if (request.path.endsWith('/delete_v2')) {
            final path = (request.data as Map)['path'] as String;
            deleted.add(path);
            handler.resolve(
              Response<dynamic>(
                requestOptions: request,
                data: const <String, dynamic>{},
              ),
            );
            return;
          }
          if (request.path.endsWith('/list_folder/continue')) {
            listCalls++;
            handler.resolve(
              Response<dynamic>(
                requestOptions: request,
                data: {
                  'entries': [_folder('2026-11-27')],
                  'has_more': false,
                  'cursor': 'cursor-2',
                },
              ),
            );
            return;
          }
          if (request.path.endsWith('/list_folder')) {
            listCalls++;
            final path = (request.data as Map)['path'] as String;
            listPaths.add(path);
            if (path != '/Backups') {
              handler.resolve(
                Response<dynamic>(
                  requestOptions: request,
                  data: {
                    'entries': <Object>[],
                    'has_more': false,
                  },
                ),
              );
              return;
            }
            handler.resolve(
              Response<dynamic>(
                requestOptions: request,
                data: {
                  'entries': [
                    _folder('2026-11-28'),
                    _file('db_full_2026-11-27T01-00-00.bak'),
                    _file('db_full_2026-12-01T01-00-00.bak'),
                    _folder('README'),
                  ],
                  'has_more': true,
                  'cursor': 'cursor-1',
                },
              ),
            );
            return;
          }
          handler.reject(
            DioException(
              requestOptions: request,
              error: 'unexpected ${request.path}',
            ),
          );
        },
      ),
    );
  });

  tearDown(() => dio.close(force: true));

  test(
    'should paginate, keep cutoff day, and delete loose expired files',
    () async {
      final result =
          await DropboxRetention(
            _Client(dio),
            clock: () => DateTime(2026, 12, 3, 11, 15),
          ).cleanOldBackups(
            config: const DropboxDestinationConfig(
              folderPath: '',
              retentionDays: 5,
            ),
          );

      expect(result.getOrNull(), 2);
      expect(deleted, [
        '/Backups/db_full_2026-11-27T01-00-00.bak',
        '/Backups/2026-11-27',
      ]);
      expect(listCalls, 5);
      expect(listPaths, [
        '/Backups',
        '/Backups/2026-11-28',
        '/Backups/2026-11-27',
        '/Backups/2026-11-27', // Confirm that it is still empty.
      ]);
    },
  );

  for (final partial in [false, true]) {
    test(
      'keeps personal files and ignores incomplete backups, partial=$partial',
      () async {
        dio.interceptors.clear();
        final removed = <String>[];
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (request, handler) {
              if (request.path.endsWith('/delete_v2')) {
                removed.add((request.data as Map)['path'] as String);
                handler.resolve(
                  Response<dynamic>(
                    requestOptions: request,
                    data: const <String, dynamic>{},
                  ),
                );
                return;
              }
              final path = (request.data as Map)['path'] as String;
              handler.resolve(
                Response<dynamic>(
                  requestOptions: request,
                  data: {
                    'entries': path == '/Backups'
                        ? [
                            _folder('2026-11-27'),
                            _file(
                              partial
                                  ? 'db_full_2026-12-01T01-00-00.bak.77250b1f-b0af-48c1-8a66-21a394184190.uploading'
                                  : 'db_full_2026-12-01T01-00-00.bak',
                            ),
                          ]
                        : [
                            _file(
                              'readme.txt',
                              folder: '2026-11-27',
                            ),
                            _file(
                              'db_full_2026-11-27T01-00-00.bak',
                              folder: '2026-11-27',
                            ),
                          ],
                    'has_more': false,
                  },
                ),
              );
            },
          ),
        );

        final result =
            await DropboxRetention(
              _Client(dio),
              clock: () => DateTime(2026, 12, 3, 11, 15),
            ).cleanOldBackups(
              config: const DropboxDestinationConfig(
                folderPath: '',
                retentionDays: 5,
              ),
            );

        if (partial) {
          expect(result.getOrThrow(), 0);
          expect(removed, isEmpty);
          return;
        }
        expect(result.getOrNull(), 1);
        expect(removed, [
          '/Backups/2026-11-27/db_full_2026-11-27T01-00-00.bak',
        ]);
      },
    );
  }
  test('should keep expired folder when Sybase listing fails', () async {
    final failedDio = Dio();
    addTearDown(() => failedDio.close(force: true));
    final deletedPaths = <String>[];
    failedDio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          if (request.path.endsWith('/delete_v2')) {
            deletedPaths.add((request.data as Map)['path'] as String);
            handler.resolve(
              Response<dynamic>(
                requestOptions: request,
                data: const <String, dynamic>{},
              ),
            );
            return;
          }
          final path = (request.data as Map)['path'] as String;
          if (path == '/Backups') {
            handler.resolve(
              Response<dynamic>(
                requestOptions: request,
                data: {
                  'entries': [_folder('2026-11-27')],
                  'has_more': false,
                },
              ),
            );
            return;
          }
          handler.reject(
            DioException(
              requestOptions: request,
              error: 'list failed',
            ),
          );
        },
      ),
    );

    final result =
        await DropboxRetention(
          _Client(failedDio),
          clock: () => DateTime(2026, 12, 3, 11, 15),
        ).cleanOldBackups(
          config: const DropboxDestinationConfig(
            folderPath: '',
            retentionDays: 5,
            protectedBackupIdShortPrefixes: {'12345678'},
          ),
        );

    expect(result.isError(), isTrue);
    expect(deletedPaths, isEmpty);
  });

  test('should delete nameless-date files using client_modified', () async {
    dio.interceptors.clear();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          if (request.path.endsWith('/delete_v2')) {
            deleted.add((request.data as Map)['path'] as String);
            handler.resolve(
              Response<dynamic>(
                requestOptions: request,
                data: const <String, dynamic>{},
              ),
            );
            return;
          }
          handler.resolve(
            Response<dynamic>(
              requestOptions: request,
              data: {
                'entries': [
                  _file(
                    'legacy.bak',
                    clientModified: '2026-11-20T10:00:00Z',
                  ),
                ],
                'has_more': false,
              },
            ),
          );
        },
      ),
    );

    final result =
        await DropboxRetention(
          _Client(dio),
          clock: () => DateTime(2026, 12, 3, 11, 15),
        ).cleanOldBackups(
          config: const DropboxDestinationConfig(
            folderPath: '',
            retentionDays: 5,
          ),
        );

    expect(result.getOrNull(), 1);
    expect(deleted, ['/Backups/legacy.bak']);
  });

  test('Dropbox keeps ancestors of a partially cleaned folder', () async {
    final removed = <String>[];
    const nested = '2026-11-01/2026-11-02';
    final nestedDio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) {
            final path = (request.data as Map)['path'] as String;
            if (request.path.endsWith('/delete_v2')) {
              removed.add(path);
              handler.resolve(
                Response<dynamic>(
                  requestOptions: request,
                  data: <String, dynamic>{},
                ),
              );
              return;
            }
            final entries = path == '/Backups'
                ? [_folder('2026-11-01')]
                : path == '/Backups/2026-11-01'
                ? [
                    {
                      ..._folder('2026-11-02'),
                      'path_display': '/Backups/$nested',
                    },
                  ]
                : [
                    _file('notes.txt', folder: nested),
                    _file('sample_2026-11-02.bak', folder: nested),
                  ];
            handler.resolve(
              Response<dynamic>(
                requestOptions: request,
                data: {'entries': entries, 'has_more': false},
              ),
            );
          },
        ),
      );
    addTearDown(() => nestedDio.close(force: true));
    final result =
        await DropboxRetention(
          _Client(nestedDio),
          clock: () => DateTime(2026, 12, 3),
        ).cleanOldBackups(
          config: const DropboxDestinationConfig(
            folderPath: '',
            retentionDays: 5,
          ),
        );
    expect(result.getOrThrow(), 1);
    expect(removed, ['/Backups/$nested/sample_2026-11-02.bak']);
  });
}

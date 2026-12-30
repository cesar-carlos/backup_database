import 'dart:convert';

import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/destinations/google_drive/google_drive_auth_client.dart';
import 'package:backup_database/infrastructure/external/destinations/google_drive/google_drive_folder_ops.dart';
import 'package:backup_database/infrastructure/external/destinations/google_drive/google_drive_retention.dart';
import 'package:backup_database/infrastructure/external/google/google_auth_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart' as rd;

class _AuthService extends Mock implements GoogleAuthService {}

class _Client extends AuthenticatedHttpClient {
  _Client(this.inner) : super('test');
  final http.Client inner;
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      inner.send(request);
  @override
  void close() {
    inner.close();
    super.close();
  }
}

class _Auth extends GoogleDriveAuthClient {
  _Auth(this.client) : super(_AuthService());
  final _Client client;
  @override
  Future<rd.Result<GoogleDriveClientSession>> getAuthenticatedClient() async =>
      rd.Success(GoogleDriveClientSession(client: client, accessToken: 'test'));
  @override
  Future<T> executeWithTokenRefresh<T>(Future<T> Function() operation) =>
      operation();
}

http.Response _json(Object value, [int status = 200]) => http.Response(
  jsonEncode(value),
  status,
  headers: {'content-type': 'application/json'},
);

const _folderMime = 'application/vnd.google-apps.folder';

GoogleDriveRetention _retentionOf(
  _Client client, {
  DateTime Function()? clock,
}) {
  final auth = _Auth(client);
  return GoogleDriveRetention(
    auth,
    GoogleDriveFolderOps(auth),
    clock: clock,
  );
}

const _config = GoogleDriveDestinationConfig(
  folderId: 'root',
  folderName: 'Backups',
  accessToken: '',
  refreshToken: '',
  protectedBackupIdShortPrefixes: {'12345678'},
);

void main() {
  test('Drive keeps ancestors of a partially cleaned folder', () async {
    final deleted = <String>[];
    final client = _Client(
      MockClient((request) async {
        if (request.method == 'DELETE') {
          deleted.add(request.url.pathSegments.last);
          return http.Response('', 204);
        }
        final q = request.url.queryParameters['q']!;
        if (q.contains('name =')) {
          return _json({
            'files': [
              {'id': 'main'},
            ],
          });
        }
        if (q.contains("'main' in parents")) {
          return _json({
            'files': [
              {'id': 'old', 'name': '2026-11-01', 'mimeType': _folderMime},
            ],
          });
        }
        if (q.contains("'old' in parents")) {
          return _json({
            'files': [
              {'id': 'sub', 'name': 'docs', 'mimeType': _folderMime},
            ],
          });
        }
        return _json({
          'files': [
            {'id': 'doc', 'name': 'notes.txt', 'mimeType': 'text/plain'},
            {
              'id': 'bak',
              'name': 'sample_2026-11-01.bak',
              'mimeType': 'application/octet-stream',
              'modifiedTime': '2026-11-01T00:00:00Z',
            },
          ],
        });
      }),
    );
    addTearDown(client.close);
    final result = await _retentionOf(
      client,
      clock: () => DateTime(2026, 12, 3),
    ).cleanOldBackups(config: _config.copyWith(retentionDays: 5));
    expect(result.getOrThrow(), 1);
    expect(deleted, ['bak']);
  });

  for (final scenario in [
    'protected',
    'later-folder',
    'invalid-date',
    'incomplete',
    'page-error',
    'delete-error',
    'repeated-token',
  ]) {
    test('should preserve retention safety when $scenario', () async {
      final deleted = <String>[];
      final client = _Client(
        MockClient((request) async {
          if (request.method == 'DELETE') {
            deleted.add(request.url.pathSegments.last);
            return scenario == 'delete-error'
                ? _json({
                    'error': {'code': 403, 'message': 'denied'},
                  }, 403)
                : http.Response('', 204);
          }
          if (request.method == 'PATCH') {
            return scenario == 'delete-error'
                ? _json({
                    'error': {'code': 403, 'message': 'denied'},
                  }, 403)
                : _json({'id': request.url.pathSegments.last, 'trashed': true});
          }
          final query = request.url.queryParameters['q']!;
          final token = request.url.queryParameters['pageToken'];
          expect(
            request.url.queryParameters['fields'],
            contains('nextPageToken'),
          );
          expect(request.url.queryParameters['supportsAllDrives'], 'true');
          if (query.contains('name =')) {
            return _json({
              'files': [
                {'id': 'main'},
              ],
            });
          }
          if (query.contains("'main' in parents")) {
            if (scenario == 'later-folder' && token == null) {
              return _json({'files': <Object>[], 'nextPageToken': 'folders-2'});
            }
            return _json({
              'files': [
                {
                  'id': 'old',
                  'name': scenario == 'invalid-date'
                      ? '2000-01-01-copy'
                      : '2000-01-01',
                  'mimeType': _folderMime,
                },
                if (scenario == 'invalid-date')
                  {
                    'id': 'invalid',
                    'name': '2000-02-31',
                    'mimeType': _folderMime,
                  },
              ],
            });
          }
          if (scenario == 'incomplete') {
            return _json({'files': <Object>[], 'incompleteSearch': true});
          }
          if (scenario == 'repeated-token') {
            return _json({'files': <Object>[], 'nextPageToken': 'same'});
          }
          if ((scenario == 'protected' || scenario == 'page-error') &&
              token == null) {
            return _json({'files': <Object>[], 'nextPageToken': 'children-2'});
          }
          if (scenario == 'page-error') {
            return _json({
              'error': {'code': 503, 'message': 'unavailable'},
            }, 503);
          }
          return _json({
            'files': [
              if (scenario == 'protected') {'name': 'backup_b12345678.bak'},
            ],
          });
        }),
      );
      addTearDown(client.close);
      final result = await _retentionOf(client)
          .cleanOldBackups(config: _config);
      final fails = [
        'incomplete',
        'page-error',
        'delete-error',
        'repeated-token',
      ].contains(scenario);
      expect(result.isError(), fails);
      expect(
        deleted,
        ['later-folder', 'delete-error'].contains(scenario) ? ['old'] : isEmpty,
      );
      if (!fails) {
        expect(result.getOrNull(), scenario == 'later-folder' ? 1 : 0);
      }
    });
  }

  test('should list backups across an empty intermediate page', () async {
    final client = _Client(
      MockClient((request) async {
        return _json(
          request.url.queryParameters['pageToken'] == null
              ? {'files': <Object>[], 'nextPageToken': 'next'}
              : {
                  'files': [
                    {'id': 'backup', 'name': 'backup.bak'},
                  ],
                },
        );
      }),
    );
    addTearDown(client.close);
    final result = await GoogleDriveFolderOps(_Auth(client))
        .listBackups(folderId: 'main');
    expect(result.getOrThrow().single.id, 'backup');
  });

  test(
    'should delete files inside an expired folder before the folder',
    () async {
      final deleted = <String>[];
      final client = _Client(
        MockClient((request) async {
          if (request.method == 'DELETE') {
            deleted.add(request.url.pathSegments.last);
            if (request.url.pathSegments.last == 'old') {
              return _json({
                'error': {'code': 403, 'message': 'folder not empty'},
              }, 403);
            }
            return http.Response('', 204);
          }
          if (request.method == 'PATCH') {
            return _json({
              'id': request.url.pathSegments.last,
              'trashed': true,
            });
          }
          final query = request.url.queryParameters['q']!;
          if (query.contains('name =')) {
            return _json({
              'files': [
                {'id': 'main'},
              ],
            });
          }
          if (query.contains("'main' in parents")) {
            return _json({
              'files': [
                {
                  'id': 'old',
                  'name': '2000-01-01',
                  'mimeType': _folderMime,
                },
              ],
            });
          }
          return _json({
            'files': [
              if (!deleted.contains('file-old'))
                {'id': 'file-old', 'name': 'db_2000-01-01.bak'},
            ],
          });
        }),
      );
      addTearDown(client.close);
      final result = await _retentionOf(client).cleanOldBackups(
        config: _config.copyWith(protectedBackupIdShortPrefixes: const {}),
      );
      expect(result.isSuccess(), isTrue);
      expect(deleted, ['file-old', 'old']);
      expect(result.getOrNull(), 2);
    },
  );

  test('should delete loose files in the backup folder by name date', () async {
    final deleted = <String>[];
    final client = _Client(
      MockClient((request) async {
        if (request.method == 'DELETE') {
          deleted.add(request.url.pathSegments.last);
          return http.Response('', 204);
        }
        final query = request.url.queryParameters['q']!;
        if (query.contains('name =')) {
          return _json({
            'files': [
              {'id': 'main'},
            ],
          });
        }
        return _json({
          'files': [
            {'id': 'loose', 'name': 'Data7_full_2020-01-15.rar'},
            {'id': 'recent', 'name': 'Data7_full_2099-01-15.rar'},
          ],
        });
      }),
    );
    addTearDown(client.close);
    final result = await _retentionOf(client).cleanOldBackups(
      config: _config.copyWith(protectedBackupIdShortPrefixes: const {}),
    );
    expect(result.getOrNull(), 1);
    expect(deleted, ['loose']);
  });

  test(
    'should delete loose files by createdTime when name has no date',
    () async {
      final deleted = <String>[];
      final client = _Client(
        MockClient((request) async {
          if (request.method == 'DELETE') {
            deleted.add(request.url.pathSegments.last);
            return http.Response('', 204);
          }
          final query = request.url.queryParameters['q']!;
          if (query.contains('name =')) {
            return _json({
              'files': [
                {'id': 'main'},
              ],
            });
          }
          return _json({
            'files': [
              {
                'id': 'aged',
                'name': 'legacy.bak',
                'createdTime': '2020-01-01T00:00:00.000Z',
              },
              {
                'id': 'fresh',
                'name': 'notes.zip',
                'createdTime': '2020-01-01T00:00:00.000Z',
              },
            ],
          });
        }),
      );
      addTearDown(client.close);
      final result = await _retentionOf(client).cleanOldBackups(
        config: _config.copyWith(protectedBackupIdShortPrefixes: const {}),
      );
      expect(result.getOrNull(), 1);
      expect(deleted, ['aged']);
    },
  );

  test('should keep folders still inside the retention window', () async {
    final deleted = <String>[];
    final client = _Client(
      MockClient((request) async {
        if (request.method == 'DELETE') {
          deleted.add(request.url.pathSegments.last);
          return http.Response('', 204);
        }
        final query = request.url.queryParameters['q']!;
        if (query.contains('name =')) {
          return _json({
            'files': [
              {'id': 'main'},
            ],
          });
        }
        if (query.contains("'main' in parents")) {
          return _json({
            'files': [
              {
                'id': 'keep-recent',
                'name': '2026-12-01',
                'mimeType': _folderMime,
              },
              {
                'id': 'keep-cutoff',
                'name': '2026-11-30',
                'mimeType': _folderMime,
              },
              {
                'id': 'expired',
                'name': '2026-11-29',
                'mimeType': _folderMime,
              },
            ],
          });
        }
        return _json({'files': <Object>[]});
      }),
    );
    addTearDown(client.close);
    final result =
        await _retentionOf(
          client,
          clock: () => DateTime(2026, 12, 3, 11, 2),
        ).cleanOldBackups(
          config: _config.copyWith(
            retentionDays: 3,
            protectedBackupIdShortPrefixes: const {},
          ),
        );
    expect(result.getOrNull(), 1);
    expect(deleted, ['expired']);
  });

  test(
    'should apply the destination retentionDays, not a hardcoded window',
    () async {
      final deleted = <String>[];
      final client = _Client(
        MockClient((request) async {
          if (request.method == 'DELETE') {
            deleted.add(request.url.pathSegments.last);
            return http.Response('', 204);
          }
          final query = request.url.queryParameters['q']!;
          if (query.contains('name =')) {
            return _json({
              'files': [
                {'id': 'main'},
              ],
            });
          }
          if (query.contains("'main' in parents")) {
            return _json({
              'files': [
                {
                  'id': 'keep-5-days',
                  'name': '2026-11-28',
                  'mimeType': _folderMime,
                },
                {
                  'id': 'expired-5-days',
                  'name': '2026-11-27',
                  'mimeType': _folderMime,
                },
              ],
            });
          }
          return _json({'files': <Object>[]});
        }),
      );
      addTearDown(client.close);
      final result =
          await _retentionOf(
            client,
            clock: () => DateTime(2026, 12, 3, 11, 13),
          ).cleanOldBackups(
            config: _config.copyWith(
              retentionDays: 5,
              protectedBackupIdShortPrefixes: const {},
            ),
          );
      expect(result.getOrNull(), 1);
      expect(deleted, ['expired-5-days']);
    },
  );
}

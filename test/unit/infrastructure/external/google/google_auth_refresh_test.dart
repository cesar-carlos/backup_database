import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:backup_database/core/errors/failure_codes.dart';
import 'package:backup_database/core/errors/failure_diagnostics.dart';
import 'package:backup_database/core/errors/google_drive_failure.dart';
import 'package:backup_database/core/utils/logger_service.dart';
import 'package:backup_database/core/utils/retry_utils.dart';
import 'package:backup_database/core/utils/unit.dart';
import 'package:backup_database/domain/services/i_secure_credential_service.dart';
import 'package:backup_database/infrastructure/external/destinations/google_drive/google_drive_auth_client.dart';
import 'package:backup_database/infrastructure/external/google/google_auth_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mocktail/mocktail.dart';
import 'package:oauth2_client/access_token_response.dart';
import 'package:result_dart/result_dart.dart' hide unit;

class _Store extends Mock implements ISecureCredentialService {}

void main() {
  late _Store store;
  late Map<String, dynamic> saved;
  late int requests;
  late int status;
  late MockClient client;

  setUp(() {
    store = _Store();
    saved = {
      'accessToken': 'old',
      'refreshToken': 'refresh',
      'email': 'user@example.com',
      'expirationDate': DateTime.now()
          .subtract(const Duration(minutes: 1))
          .toIso8601String(),
    };
    requests = 0;
    when(() => store.deleteToken(key: any(named: 'key'))).thenAnswer((_) async {
      saved = {};
      return const Success(unit);
    });
    status = 200;
    when(() => store.getToken(key: any(named: 'key')))
        .thenAnswer((_) async => Success(Map<String, dynamic>.of(saved)));
    when(
      () => store.storeToken(
        key: any(named: 'key'),
        tokenData: any(named: 'tokenData'),
      ),
    ).thenAnswer((call) async {
      saved = call.namedArguments[#tokenData] as Map<String, dynamic>;
      return const Success(unit);
    });
    client = MockClient((request) async {
      requests++;
      expect(request.url.toString(), 'https://oauth2.googleapis.com/token');
      expect(request.bodyFields['grant_type'], 'refresh_token');
      expect(request.bodyFields['refresh_token'], 'refresh');
      expect(request.bodyFields['client_id'], 'client');
      return http.Response(
        jsonEncode(
          status == 200
              ? {
                  'access_token': 'new',
                  'expires_in': 3600,
                  'token_type': 'Bearer',
                }
              : {'error': status == 400 ? 'invalid_grant' : 'server_error'},
        ),
        status,
      );
    });
    addTearDown(client.close);
  });

  Future<GoogleAuthService> create() async {
    final service = GoogleAuthService(store, httpClient: client);
    await service.initialize(clientId: 'client');
    return service;
  }

  test(
    'expired token renews silently and survives application restart',
    () async {
      final result = await (await create()).signInSilently();
      expect(result.getOrThrow().accessToken, 'new');
      expect(saved['refreshToken'], 'refresh');
      expect(
        DateTime.parse(saved['expirationDate'] as String)
            .difference(DateTime.now())
            .inMinutes,
        inInclusiveRange(59, 60),
      );
      expect((await (await create()).signInSilently()).isSuccess(), isTrue);
      expect(requests, 1);
    },
  );

  test('legacy token without expiration is renewed', () async {
    saved.remove('expirationDate');
    expect((await (await create()).signInSilently()).isSuccess(), isTrue);
    expect(requests, 1);
  });

  test('login blocks renewal and cannot complete after logout', () async {
    final authorization = Completer<AccessTokenResponse?>();
    var userInfoRequests = 0;
    final transport = MockClient(
      (_) async {
        userInfoRequests++;
        return http.Response('{"email":"new@example.com"}', 200);
      },
    );
    addTearDown(transport.close);
    final service = GoogleAuthService(
      store,
      httpClient: transport,
      authorize: () => authorization.future,
    );
    await service.initialize(clientId: 'client');
    final login = service.signIn();
    expect((await service.signInSilently()).isError(), isTrue);
    expect((await service.signIn()).isError(), isTrue);
    await service.signOut();
    authorization.complete(
      AccessTokenResponse.fromHttpResponse(
        http.Response(
          '{"access_token":"late","refresh_token":"late-refresh","expires_in":3600}',
          200,
        ),
      ),
    );
    expect((await login).isError(), isTrue);
    expect(service.isSignedIn, isFalse);
    expect(saved, isEmpty);
    expect(userInfoRequests, 0);
  });

  test('rotated refresh token is persisted for restart', () async {
    final transport = MockClient(
      (_) async => http.Response(
        '{"access_token":"rotated","refresh_token":"rotated-refresh","expires_in":3600}',
        200,
      ),
    );
    addTearDown(transport.close);
    final service = GoogleAuthService(store, httpClient: transport);
    await service.initialize(clientId: 'client');
    expect((await service.signInSilently()).isSuccess(), isTrue);
    expect(saved['refreshToken'], 'rotated-refresh');
    expect(
      (await (await create()).signInSilently()).getOrThrow().refreshToken,
      'rotated-refresh',
    );
  });

  for (final scenario in [
    'email-failure',
    'storage-failure',
    'missing-refresh',
    'success',
  ]) {
    test(
      'interactive login commits credentials atomically: $scenario',
      () async {
        final transport = MockClient(
          (_) async => http.Response(
            scenario == 'email-failure'
                ? 'unavailable'
                : '{"email":"new@example.com"}',
            scenario == 'email-failure' ? 503 : 200,
          ),
        );
        addTearDown(transport.close);
        if (scenario == 'storage-failure') {
          when(
            () => store.storeToken(
              key: any(named: 'key'),
              tokenData: any(named: 'tokenData'),
            ),
          ).thenAnswer((_) async => Failure(Exception('disk unavailable')));
        }
        final service = GoogleAuthService(
          store,
          httpClient: transport,
          authorize: () async => AccessTokenResponse.fromHttpResponse(
            http.Response(
              jsonEncode({
                'access_token': 'new-login',
                'expires_in': 3600,
                if (scenario != 'missing-refresh')
                  'refresh_token': 'new-refresh',
              }),
              200,
            ),
          ),
        );
        await service.initialize(clientId: 'client');
        final result = await service.signIn();
        expect(result.isSuccess(), scenario == 'success');
        expect(
          service.accessToken,
          scenario == 'success' ? 'new-login' : 'old',
        );
        expect(
          service.currentUserEmail,
          scenario == 'success' ? 'new@example.com' : 'user@example.com',
        );
        expect(
          saved['refreshToken'],
          scenario == 'success' ? 'new-refresh' : 'refresh',
        );
        expect((await create()).currentUserEmail, service.currentUserEmail);
      },
    );
  }

  test(
    'invalid legacy expiration renews without erasing refresh token',
    () async {
      saved['expirationDate'] = 'invalid';
      expect((await (await create()).signInSilently()).isSuccess(), isTrue);
      expect(saved['refreshToken'], 'refresh');
    },
  );

  test('credentials bound to another client are not used', () async {
    saved['clientId'] = 'another-client';
    expect((await (await create()).signInSilently()).isError(), isTrue);
    expect(requests, 0);
    expect(saved['refreshToken'], 'refresh');
  });

  for (final body in [
    '<html>Proxy error</html>',
    '{"access_token":"", "expires_in":3600}',
    '{"access_token":"new"}',
    '{"access_token":"new", "expires_in":0}',
  ]) {
    test('malformed response preserves credentials: $body', () async {
      final transport = MockClient((_) async => http.Response(body, 200));
      addTearDown(transport.close);
      final service = GoogleAuthService(store, httpClient: transport);
      await service.initialize(clientId: 'client');
      expect((await service.signInSilently()).isError(), isTrue);
      expect(saved['accessToken'], 'old');
      expect(saved['refreshToken'], 'refresh');
    });
  }

  test('late network response cannot restore signed-out session', () async {
    final response = Completer<http.Response>();
    final started = Completer<void>();
    final transport = MockClient((_) {
      started.complete();
      return response.future;
    });
    addTearDown(transport.close);
    final service = GoogleAuthService(store, httpClient: transport);
    await service.initialize(clientId: 'client');
    final refresh = service.signInSilently();
    await started.future;
    await service.signOut();
    response.complete(
      http.Response('{"access_token":"late","expires_in":3600}', 200),
    );
    expect((await refresh).isError(), isTrue);
    expect(service.isSignedIn, isFalse);
    expect(saved, isEmpty);
  });

  test('logout waits for in-flight persistence then removes it', () async {
    final writing = Completer<void>();
    final release = Completer<void>();
    when(
      () => store.storeToken(
        key: any(named: 'key'),
        tokenData: any(named: 'tokenData'),
      ),
    ).thenAnswer((call) async {
      writing.complete();
      await release.future;
      saved = call.namedArguments[#tokenData] as Map<String, dynamic>;
      return const Success(unit);
    });
    final service = await create();
    final refresh = service.signInSilently();
    await writing.future;
    final logout = service.signOut();
    release.complete();
    await logout;
    expect((await refresh).isError(), isTrue);
    expect(saved, isEmpty);
    expect((await create()).isSignedIn, isFalse);
  });

  test(
    'delete failure is reported instead of claiming durable logout',
    () async {
      when(() => store.deleteToken(key: any(named: 'key')))
          .thenAnswer((_) async => Failure(Exception('disk unavailable')));
      final service = await create();
      await expectLater(service.signOut(), throwsStateError);
      expect(service.isSignedIn, isFalse);
    },
  );

  test('timeout and late response preserve stored credentials', () async {
    final response = Completer<http.Response>();
    final transport = MockClient((_) => response.future);
    addTearDown(transport.close);
    final service = GoogleAuthService(
      store,
      httpClient: transport,
      requestTimeout: const Duration(milliseconds: 10),
    );
    await service.initialize(clientId: 'client');
    expect((await service.signInSilently()).isError(), isTrue);
    response.complete(
      http.Response('{"access_token":"late","expires_in":3600}', 200),
    );
    await Future<void>.delayed(Duration.zero);
    expect(saved['accessToken'], 'old');
    expect((await (await create()).signInSilently()).isSuccess(), isTrue);
  });

  test(
    'storage failure does not publish an unpersisted renewed token',
    () async {
      when(
        () => store.storeToken(
          key: any(named: 'key'),
          tokenData: any(named: 'tokenData'),
        ),
      ).thenAnswer((_) async => Failure(Exception('disk unavailable')));
      final service = await create();
      expect((await service.signInSilently()).isError(), isTrue);
      expect(service.accessToken, 'old');
      expect(saved['refreshToken'], 'refresh');
    },
  );

  test('concurrent renewal uses one refresh request', () async {
    final service = await create();
    final results = await Future.wait(
      List.generate(5, (_) => service.signInSilently()),
    );
    expect(results.every((result) => result.isSuccess()), isTrue);
    expect(requests, 1);
  });

  test(
    'committed credential survives reported write failure and restart',
    () async {
      when(
        () => store.storeToken(
          key: any(named: 'key'),
          tokenData: any(named: 'tokenData'),
        ),
      ).thenAnswer((call) async {
        saved = Map<String, dynamic>.of(
          call.namedArguments[#tokenData] as Map<String, dynamic>,
        );
        return Failure(Exception('legacy cleanup failed after commit'));
      });
      final service = await create();
      expect((await service.signInSilently()).getOrThrow().accessToken, 'new');
      expect(
        (await (await create()).signInSilently()).getOrThrow().accessToken,
        'new',
      );
      expect(requests, 1);
      expect(saved['refreshToken'], 'refresh');
    },
  );

  test(
    'unconfirmed write failure does not publish credentials or delete them',
    () async {
      final service = await create();
      when(
        () => store.storeToken(
          key: any(named: 'key'),
          tokenData: any(named: 'tokenData'),
        ),
      ).thenAnswer((_) async => Failure(Exception('write failed')));
      when(() => store.getToken(key: any(named: 'key')))
          .thenAnswer((_) async => Failure(Exception('read failed')));
      expect((await service.signInSilently()).isError(), isTrue);
      expect(service.accessToken, 'old');
      expect(saved['refreshToken'], 'refresh');
      verifyNever(() => store.deleteToken(key: any(named: 'key')));
    },
  );

  for (final statusCode in [408, 429, 503, 403]) {
    test(
      'should classify OAuth HTTP $statusCode for automatic retry',
      () async {
        final service = await create();
        status = statusCode;
        final result = await executeResultWithRetry<GoogleAuthResult>(
          maxAttempts: 2,
          initialDelay: const Duration(milliseconds: 100),
          jitterFactor: 0,
          operation: () async {
            final response = await service.signInSilently();
            status = 200;
            return response;
          },
        );
        final retry = statusCode != 403;
        expect(requests, retry ? 2 : 1);
        expect(result.isSuccess(), retry);
        expect(saved['refreshToken'], 'refresh');
      },
    );
  }

  for (final scenario in ['malformed', 'transport', 'login']) {
    test(
      'should exclude raw $scenario errors from Google logs and history',
      () async {
        const privateValue = 'private-test-value-X72';
        final transport = MockClient((_) async {
          if (scenario == 'transport') throw http.ClientException(privateValue);
          return http.Response('invalid $privateValue', 200);
        });
        addTearDown(transport.close);
        final service = GoogleAuthService(
          store,
          httpClient: transport,
          authorize: () async => throw StateError(privateValue),
        );
        await service.initialize(clientId: 'client');
        final lines = <String>[];
        final result = await runZoned(
          () =>
              scenario == 'login' ? service.signIn() : service.signInSilently(),
          zoneSpecification: ZoneSpecification(
            print: (_, _, _, line) => lines.add(line),
          ),
        );
        final failure = result.exceptionOrNull()! as GoogleDriveFailure;
        expect(failure.originalError, isNull);
        expect(failureDiagnostics(failure), isNot(contains(privateValue)));
        expect(lines.join('\n'), isNot(contains(privateValue)));
        expect(isRetryableFailure(failure), scenario == 'transport');
        expect(saved['refreshToken'], 'refresh');
      },
    );
  }

  test('temporary failure preserves credentials and allows retry', () async {
    final service = await create();
    status = 503;
    expect((await service.signInSilently()).isError(), isTrue);
    expect(saved['refreshToken'], 'refresh');
    verifyNever(() => store.deleteToken(key: any(named: 'key')));
    status = 200;
    expect((await service.signInSilently()).isSuccess(), isTrue);
  });

  test('revoked grant explains when a new login is required', () async {
    status = 400;
    final lines = <String>[];
    final result = await runZoned(
      () async => (await create()).signInSilently(),
      zoneSpecification: ZoneSpecification(
        print: (_, _, _, line) => lines.add(line),
      ),
    );
    expect(lines.join('\n'), contains('"http_status":400'));
    expect(lines.join('\n'), contains('"error":"invalid_grant"'));
    final rejection = result.exceptionOrNull()! as GoogleDriveFailure;
    expect(rejection.code, FailureCodes.googleReauthorizationRequired);
    expect(isRetryableFailure(rejection), isFalse);
    expect(result.exceptionOrNull().toString(), contains('invalid_grant'));
    expect(result.exceptionOrNull().toString(), contains('modo de teste'));
    expect(
      result.exceptionOrNull().toString(),
      contains('Faça login novamente'),
    );
  });

  test(
    'refresh failure hides echoed credentials in console and file',
    () async {
      LoggerService.resetForTesting();
      final directory = await Directory.systemTemp.createTemp(
        'google-oauth-log-',
      );
      addTearDown(() async {
        LoggerService.resetForTesting();
        // Queued log writes can still hold a Windows file handle after the
        // record becomes readable. Retry only that transient sharing violation.
        for (var attempt = 0; ; attempt++) {
          try {
            await directory.delete(recursive: true);
            break;
          } on FileSystemException catch (error) {
            if (error.osError?.errorCode != 32 || attempt == 49) rethrow;
            await Future<void>.delayed(const Duration(milliseconds: 20));
          }
        }
      });
      const access = 'access-private-123';
      const refresh = 'refresh-private-456';
      const secret = 'secret+private-789';
      saved['accessToken'] = access;
      saved['refreshToken'] = refresh;
      final transport = MockClient(
        (_) async => http.Response(
          jsonEncode({
            'error': 'invalid_grant',
            'error_description':
                'Token has been expired or revoked. '
                '$access $refresh $secret ${Uri.encodeComponent(secret)} '
                'Bearer other-private-token',
            'error_subtype': 'invalid_rapt',
            'unexpected': 'private-response-body',
          }),
          400,
        ),
      );
      addTearDown(transport.close);
      final service = GoogleAuthService(store, httpClient: transport);
      await service.initialize(clientId: 'client', clientSecret: secret);
      await LoggerService.init(logsDirectory: directory.path);
      final lines = <String>[];
      final result = await runZoned(
        service.signInSilently,
        zoneSpecification: ZoneSpecification(
          print: (_, _, _, line) => lines.add(line),
        ),
      );
      expect(result.isError(), isTrue);
      // LoggerService queues file writes; wait for this specific record.
      var fileOutput = '';
      for (var attempt = 0; attempt < 100; attempt++) {
        final files = await directory
            .list()
            .where((f) => f.path.endsWith('.log'))
            .toList();
        fileOutput = (await Future.wait(
          files.map((f) => File(f.path).readAsString()),
        )).join('\n');
        if (fileOutput.contains('invalid_rapt')) break;
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      for (final output in [lines.join('\n'), fileOutput]) {
        expect(output, contains('"http_status":400'));
        expect(output, contains('invalid_grant'));
        expect(output, contains('invalid_rapt'));
        expect(output, contains('Token has been expired or revoked.'));
        for (final value in [
          access,
          refresh,
          secret,
          Uri.encodeComponent(secret),
          'other-private-token',
          'private-response-body',
        ]) {
          expect(output.contains(value), isFalse);
        }
      }
    },
  );

  test('401 forces renewal even before recorded expiration', () async {
    saved['expirationDate'] = DateTime.now()
        .add(const Duration(hours: 1))
        .toIso8601String();
    final auth = GoogleDriveAuthClient(await create());
    var attempts = 0;
    final token = await auth.executeWithTokenRefresh(() async {
      if (attempts++ == 0) {
        throw drive.DetailedApiRequestError(401, 'Unauthorized');
      }
      final session = (await auth.getAuthenticatedClient()).getOrThrow();
      addTearDown(session.client.close);
      return session.accessToken;
    });
    expect(token, 'new');
    expect(requests, 1);
  });
}

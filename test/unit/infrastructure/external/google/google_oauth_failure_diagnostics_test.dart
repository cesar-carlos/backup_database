import 'dart:convert';

import 'package:backup_database/infrastructure/external/google/google_oauth_failure_diagnostics.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('preserves OAuth details but excludes credentials and other fields', () {
    final result = GoogleOAuthFailureDiagnostics(
      statusCode: 400,
      body: jsonEncode({
        'error': 'invalid_grant',
        'error_description':
            'Token has been expired or revoked. '
            'known-refresh secret%2Bvalue response-token '
            'Bearer unknown-bearer client_secret=unknown-secret',
        'error_subtype': 'invalid_rapt',
        'access_token': 'response-token',
        'extra': 'private-extra',
      }),
      sensitiveValues: ['known-refresh', 'secret+value', null, ''],
    );
    expect(result.isInvalidGrant, isTrue);
    expect(result.message, contains('"http_status":400'));
    expect(result.message, contains('Token has been expired or revoked.'));
    expect(result.message, contains('invalid_rapt'));
    for (final secret in [
      'known-refresh',
      'secret%2Bvalue',
      'response-token',
      'unknown-bearer',
      'unknown-secret',
      'private-extra',
    ]) {
      expect(result.message.contains(secret), isFalse);
    }
  });

  for (final body in [
    '<html>private-body</html>',
    '["private-body"]',
    'null',
  ]) {
    test('malformed or non-object responses never expose body: $body', () {
      final result = GoogleOAuthFailureDiagnostics(
        statusCode: 502,
        body: body,
        sensitiveValues: [],
      );
      expect(result.isInvalidGrant, isFalse);
      expect(result.message, contains('"http_status":502'));
      expect(result.message, contains('invalid_json_object'));
      expect(result.message, isNot(contains('private-body')));
    });
  }

  test('ignores nested fields and bounds untrusted strings to one line', () {
    final result = GoogleOAuthFailureDiagnostics(
      statusCode: 400,
      body: jsonEncode({
        'error': {'private': 'nested-secret'},
        'error_subtype': ['nested-secret'],
        'error_description': 'failure\n\r\u001b${'x' * 2000}',
      }),
      sensitiveValues: [],
    );
    expect(result.message, isNot(contains('nested-secret')));
    expect(result.message, isNot(contains(r'\n')));
    expect(result.message.length, lessThan(750));
    expect(result.isInvalidGrant, isFalse);
  });
}

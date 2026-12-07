import 'dart:convert';

import 'package:backup_database/core/errors/failure_diagnostics.dart';

/// Only selected OAuth error fields may reach logs, never the raw response.
class GoogleOAuthFailureDiagnostics {
  GoogleOAuthFailureDiagnostics({
    required int statusCode,
    required String body,
    required Iterable<String?> sensitiveValues,
  }) {
    Map<String, dynamic>? data;
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) data = decoded;
    } on FormatException {
      // Do not log the exception: it can contain the response body.
    }
    isInvalidGrant = data?['error'] == 'invalid_grant';
    final secrets =
        <String>{
            for (final value in sensitiveValues)
              if (value != null && value.isNotEmpty) value,
            for (final key in const [
              'access_token',
              'refresh_token',
              'id_token',
              'client_secret',
              'code',
            ])
              if (data?[key] is String && (data![key] as String).isNotEmpty)
                data[key] as String,
          }.expand((value) => [value, Uri.encodeComponent(value)]).toList()
          ..sort((a, b) => b.length.compareTo(a.length));

    String sanitize(String value) {
      var sanitized = value;
      for (final secret in secrets) {
        sanitized = sanitized.replaceAll(secret, '[oculto]');
      }
      sanitized = redactFailureDetails(sanitized)
          .replaceAll(RegExp(r'[\x00-\x1f\x7f-\x9f]'), ' ');
      return sanitized.length > 512
          ? '${sanitized.substring(0, 512)}…'
          : sanitized;
    }

    message =
        'Google OAuth: falha na renovação de acesso '
        '${jsonEncode({
          'http_status': statusCode,
          'response_format': data == null ? 'invalid_json_object' : 'json',
          for (final key in const ['error', 'error_description', 'error_subtype'])
            if (data?[key] is String) key: sanitize(data![key] as String),
        })}';
  }

  late final bool isInvalidGrant;
  late final String message;
}

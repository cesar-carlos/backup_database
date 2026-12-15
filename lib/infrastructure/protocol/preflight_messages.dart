import 'dart:convert';

import 'package:backup_database/domain/entities/remote/preflight.dart';
import 'package:backup_database/infrastructure/protocol/message.dart';
import 'package:backup_database/infrastructure/protocol/message_types.dart';
import 'package:backup_database/infrastructure/protocol/response_envelope.dart';

export 'package:backup_database/domain/entities/remote/preflight.dart';

/// Constroi um `preflightRequest` (cliente -> servidor) sem payload.
///
/// O servidor executa todos os checks registrados (ferramenta de
/// compactacao, pasta temp gravavel, espaco em disco, etc.) e responde
/// com status agregado + lista de checks. Implementa F1.8 do plano.
Message createPreflightRequestMessage({int requestId = 0}) {
  const payload = <String, dynamic>{};
  final payloadJson = jsonEncode(payload);
  final length = utf8.encode(payloadJson).length;
  return Message(
    header: MessageHeader(
      type: MessageType.preflightRequest,
      length: length,
      requestId: requestId,
    ),
    payload: payload,
    checksum: 0,
  );
}

/// Constroi um `preflightResponse` (servidor -> cliente).
Message createPreflightResponseMessage({
  required int requestId,
  required PreflightStatus status,
  required List<PreflightCheckResult> checks,
  required DateTime serverTimeUtc,
  String? message,
}) {
  final payload = wrapSuccessResponse(<String, dynamic>{
    'status': status.name,
    'checks': checks.map((c) => c.toMap()).toList(),
    'serverTimeUtc': serverTimeUtc.toUtc().toIso8601String(),
    ...?(message != null ? {'message': message} : null),
  });
  final payloadJson = jsonEncode(payload);
  final length = utf8.encode(payloadJson).length;
  return Message(
    header: MessageHeader(
      type: MessageType.preflightResponse,
      length: length,
      requestId: requestId,
    ),
    payload: payload,
    checksum: 0,
  );
}

bool isPreflightRequestMessage(Message message) =>
    message.header.type == MessageType.preflightRequest;

bool isPreflightResponseMessage(Message message) =>
    message.header.type == MessageType.preflightResponse;

/// Le o payload de `preflightResponse` em snapshot tipado.
///
/// Defensivo: status invalido vira `blocked` (fail-closed), checks
/// ausentes viram lista vazia, timestamps invalidos viram `now()`.
PreflightResult readPreflightFromResponse(Message message) {
  final payload = message.payload;
  return PreflightResult(
    status: PreflightStatus.fromString(
      payload['status'] as String? ?? 'blocked',
    ),
    checks: _parseChecks(payload['checks']),
    serverTimeUtc: _parseDate(payload['serverTimeUtc']),
    message: payload['message'] as String?,
  );
}

List<PreflightCheckResult> _parseChecks(Object? raw) {
  if (raw is! List) return const <PreflightCheckResult>[];
  return raw
      .whereType<Map<String, dynamic>>()
      .map(PreflightCheckResult.fromMap)
      .toList();
}

DateTime _parseDate(Object? raw) {
  if (raw is String && raw.isNotEmpty) {
    final parsed = DateTime.tryParse(raw);
    if (parsed != null) return parsed.toUtc();
  }
  return DateTime.now().toUtc();
}

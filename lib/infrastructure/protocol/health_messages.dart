import 'dart:convert';

import 'package:backup_database/domain/entities/remote/health.dart';
import 'package:backup_database/infrastructure/protocol/message.dart';
import 'package:backup_database/infrastructure/protocol/message_types.dart';
import 'package:backup_database/infrastructure/protocol/response_envelope.dart';

export 'package:backup_database/domain/entities/remote/health.dart';

/// Constroi um `healthRequest` (cliente -> servidor) sem payload.
///
/// O servidor responde com `healthResponse` informando status agregado
/// e checks individuais. Implementa M1.10 do plano (API de saude
/// minima do servidor) + parte de PR-1.
Message createHealthRequestMessage({int requestId = 0}) {
  const payload = <String, dynamic>{};
  final payloadJson = jsonEncode(payload);
  final length = utf8.encode(payloadJson).length;
  return Message(
    header: MessageHeader(
      type: MessageType.healthRequest,
      length: length,
      requestId: requestId,
    ),
    payload: payload,
    checksum: 0,
  );
}

/// Constroi um `healthResponse` (servidor -> cliente).
///
/// Campos minimos:
/// - [status]: status agregado.
/// - [checks]: mapa `nome -> bool` de checks individuais (ex.:
///   `{'socket': true, 'database': true, 'staging': false}`).
/// - [serverTimeUtc]: util para detectar drift de relogio.
/// - [uptimeSeconds]: tempo desde o start do servidor (debug/troubleshooting).
///
/// Mensagem auxiliar opcional [message] descreve o motivo de
/// `degraded`/`unhealthy` quando aplicavel.
/// Campos de staging (PR-4) espelham `metricsResponse` quando informados.
Message createHealthResponseMessage({
  required int requestId,
  required ServerHealthStatus status,
  required Map<String, bool> checks,
  required DateTime serverTimeUtc,
  required int uptimeSeconds,
  String? message,
  int? stagingUsageBytes,
  int? stagingUsageWarnThresholdBytes,
  int? stagingUsageBlockThresholdBytes,
  String? stagingUsageLevel,
}) {
  final payload = wrapSuccessResponse(<String, dynamic>{
    'status': status.name,
    'checks': checks,
    'serverTimeUtc': serverTimeUtc.toUtc().toIso8601String(),
    'uptimeSeconds': uptimeSeconds,
    ...?(message != null ? {'message': message} : null),
    ...?(stagingUsageBytes != null
        ? {'stagingUsageBytes': stagingUsageBytes}
        : null),
    ...?(stagingUsageWarnThresholdBytes != null
        ? {'stagingUsageWarnThresholdBytes': stagingUsageWarnThresholdBytes}
        : null),
    ...?(stagingUsageBlockThresholdBytes != null
        ? {'stagingUsageBlockThresholdBytes': stagingUsageBlockThresholdBytes}
        : null),
    ...?(stagingUsageLevel != null
        ? {'stagingUsageLevel': stagingUsageLevel}
        : null),
  });
  final payloadJson = jsonEncode(payload);
  final length = utf8.encode(payloadJson).length;
  return Message(
    header: MessageHeader(
      type: MessageType.healthResponse,
      length: length,
      requestId: requestId,
    ),
    payload: payload,
    checksum: 0,
  );
}

bool isHealthRequestMessage(Message message) =>
    message.header.type == MessageType.healthRequest;

bool isHealthResponseMessage(Message message) =>
    message.header.type == MessageType.healthResponse;

/// Le o payload de `healthResponse` em snapshot tipado.
///
/// Tolera campos ausentes/invalidos: `status` desconhecido vira
/// `unhealthy` (fail-closed), `checks` ausente vira mapa vazio,
/// timestamps invalidos viram `DateTime.now().toUtc()`. Defesa
/// preventiva contra servidor com bug — cliente continua usavel.
ServerHealth readHealthFromResponse(Message message) {
  final payload = message.payload;
  return ServerHealth(
    status: ServerHealthStatus.fromString(
      payload['status'] as String? ?? 'unhealthy',
    ),
    checks: _parseChecks(payload['checks']),
    serverTimeUtc: _parseServerTime(payload['serverTimeUtc']),
    uptimeSeconds: (payload['uptimeSeconds'] as num?)?.toInt() ?? 0,
    message: payload['message'] as String?,
    stagingUsageBytes: (payload['stagingUsageBytes'] as num?)?.toInt(),
    stagingUsageWarnThresholdBytes:
        (payload['stagingUsageWarnThresholdBytes'] as num?)?.toInt(),
    stagingUsageBlockThresholdBytes:
        (payload['stagingUsageBlockThresholdBytes'] as num?)?.toInt(),
    stagingUsageLevel: payload['stagingUsageLevel'] as String?,
  );
}

Map<String, bool> _parseChecks(Object? raw) {
  if (raw is! Map) return const <String, bool>{};
  final result = <String, bool>{};
  raw.forEach((key, value) {
    if (key is String && value is bool) {
      result[key] = value;
    }
  });
  return result;
}

DateTime _parseServerTime(Object? raw) {
  if (raw is String && raw.isNotEmpty) {
    final parsed = DateTime.tryParse(raw);
    if (parsed != null) return parsed.toUtc();
  }
  return DateTime.now().toUtc();
}

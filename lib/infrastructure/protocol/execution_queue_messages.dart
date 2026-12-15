import 'dart:convert';

import 'package:backup_database/domain/entities/remote/execution_queue.dart';
import 'package:backup_database/infrastructure/protocol/message.dart';
import 'package:backup_database/infrastructure/protocol/message_types.dart';
import 'package:backup_database/infrastructure/protocol/response_envelope.dart';

export 'package:backup_database/domain/entities/remote/execution_queue.dart';

/// Constroi um `executionQueueRequest` (cliente -> servidor) sem payload.
Message createExecutionQueueRequestMessage({int requestId = 0}) {
  const payload = <String, dynamic>{};
  final payloadJson = jsonEncode(payload);
  final length = utf8.encode(payloadJson).length;
  return Message(
    header: MessageHeader(
      type: MessageType.executionQueueRequest,
      length: length,
      requestId: requestId,
    ),
    payload: payload,
    checksum: 0,
  );
}

/// Constroi um `executionQueueResponse` (servidor -> cliente).
///
/// [queue] lista ordenada por `queuedPosition` ascendente.
/// [maxQueueSize] limite operacional (default 50 conforme M8 do plano).
/// [serverTimeUtc] sempre presente para drift de relogio.
Message createExecutionQueueResponseMessage({
  required int requestId,
  required List<QueuedExecution> queue,
  required int maxQueueSize,
  required DateTime serverTimeUtc,
}) {
  final payload = wrapSuccessResponse(<String, dynamic>{
    'queue': queue.map((q) => q.toMap()).toList(),
    'totalQueued': queue.length,
    'maxQueueSize': maxQueueSize,
    'serverTimeUtc': serverTimeUtc.toUtc().toIso8601String(),
  });
  final payloadJson = jsonEncode(payload);
  final length = utf8.encode(payloadJson).length;
  return Message(
    header: MessageHeader(
      type: MessageType.executionQueueResponse,
      length: length,
      requestId: requestId,
    ),
    payload: payload,
    checksum: 0,
  );
}

bool isExecutionQueueRequestMessage(Message message) =>
    message.header.type == MessageType.executionQueueRequest;

bool isExecutionQueueResponseMessage(Message message) =>
    message.header.type == MessageType.executionQueueResponse;

/// Le o payload de `executionQueueResponse` em snapshot tipado.
///
/// Defensivo: `queue` ausente vira lista vazia, `maxQueueSize` ausente
/// usa default 50 do plano, timestamps invalidos viram `now()`.
ExecutionQueueResult readExecutionQueueFromResponse(Message message) {
  final payload = message.payload;
  final rawQueue = payload['queue'];
  final queue = rawQueue is List
      ? rawQueue
            .whereType<Map<String, dynamic>>()
            .map(QueuedExecution.fromMap)
            .toList()
      : <QueuedExecution>[];
  return ExecutionQueueResult(
    queue: queue,
    totalQueued: (payload['totalQueued'] as num?)?.toInt() ?? queue.length,
    maxQueueSize: (payload['maxQueueSize'] as num?)?.toInt() ?? 50,
    serverTimeUtc: parseQueueDate(payload['serverTimeUtc']),
  );
}

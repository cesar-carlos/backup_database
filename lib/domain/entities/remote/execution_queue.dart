/// Item enfileirado aguardando slot livre para execucao remota.
///
/// Emitido por `getExecutionQueue` quando ha execucao em curso e
/// novos disparos sao colocados em fila (PR-3b). Ate la, a fila
/// permanece sempre vazia (mutex global de 1 backup por servidor
/// rejeita o segundo disparo manual com erro; agendados nao acumulam
/// porque scheduler local so dispara apos o anterior terminar).
class QueuedExecution {
  const QueuedExecution({
    required this.runId,
    required this.scheduleId,
    required this.queuedAt,
    required this.queuedPosition,
    this.requestedBy,
  });

  final String runId;
  final String scheduleId;
  final DateTime queuedAt;

  /// Posicao 1-based na fila. `1` significa "proximo a ser executado".
  final int queuedPosition;

  /// `clientId` que originou o disparo enfileirado (quando conhecido).
  final String? requestedBy;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'runId': runId,
      'scheduleId': scheduleId,
      'queuedAt': queuedAt.toUtc().toIso8601String(),
      'queuedPosition': queuedPosition,
      ...?(requestedBy != null ? {'requestedBy': requestedBy} : null),
    };
  }

  factory QueuedExecution.fromMap(Map<String, dynamic> map) {
    return QueuedExecution(
      runId: (map['runId'] as String?) ?? '',
      scheduleId: (map['scheduleId'] as String?) ?? '',
      queuedAt: parseQueueDate(map['queuedAt']),
      queuedPosition: (map['queuedPosition'] as num?)?.toInt() ?? 0,
      requestedBy: map['requestedBy'] as String?,
    );
  }
}

/// Snapshot tipado da fila de execucoes (lado cliente).
class ExecutionQueueResult {
  const ExecutionQueueResult({
    required this.queue,
    required this.totalQueued,
    required this.maxQueueSize,
    required this.serverTimeUtc,
  });

  final List<QueuedExecution> queue;
  final int totalQueued;
  final int maxQueueSize;
  final DateTime serverTimeUtc;

  /// `true` quando nao ha itens enfileirados.
  bool get isEmpty => queue.isEmpty;

  /// `true` quando a fila atingiu o limite — proximos disparos serao
  /// rejeitados com `503 QUEUE_FULL` (decisao ratificada PR-6).
  bool get isFull => totalQueued >= maxQueueSize;

  /// Quantos slots ainda cabem antes de atingir o limite.
  int get availableSlots => (maxQueueSize - totalQueued).clamp(0, maxQueueSize);
}

DateTime parseQueueDate(Object? raw) {
  if (raw is String && raw.isNotEmpty) {
    final parsed = DateTime.tryParse(raw);
    if (parsed != null) return parsed.toUtc();
  }
  return DateTime.now().toUtc();
}

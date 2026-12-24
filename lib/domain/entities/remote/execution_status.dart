/// Estado de uma execucao remota consultada por `getExecutionStatus(runId)`.
///
/// Conjunto inicial reflete o que o `RemoteExecutionRegistry` (M2.1)
/// consegue observar hoje. Quando a fila persistida for adicionada
/// (PR-3b), valores como `queued`/`completed`/`failed`/`cancelled`
/// passarao a ser populados pelo servidor a partir de
/// `remote_executions` table; o cliente ja prepara o switch defensivo
/// para tratar todos os casos.
///
/// `running`: execucao em andamento, contexto ativo no registry.
/// `notFound`: `runId` desconhecido — ja terminou (e foi limpo) ou
///   nunca existiu. Cliente pode tentar baixar artefato (se aplicavel)
///   ou disparar nova execucao.
/// `queued`: aguardando slot livre na fila (PR-3b).
/// `completed`: execucao finalizou com sucesso (PR-3c).
/// `failed`: execucao falhou (PR-3c).
/// `cancelled`: execucao foi cancelada (PR-3c).
/// `unknown`: estado indeterminado — fail-closed para casos onde
///   payload e malformado ou servidor reporta valor desconhecido.
enum ExecutionState {
  running,
  notFound,
  queued,
  completed,
  failed,
  cancelled,
  unknown;

  static ExecutionState fromString(String value) {
    return values.firstWhere(
      (s) => s.name == value,
      orElse: () => ExecutionState.unknown,
    );
  }

  /// Cliente pode usar como sinal "tem algo acontecendo agora".
  bool get isActive =>
      this == ExecutionState.running || this == ExecutionState.queued;

  /// Cliente pode usar como sinal "execucao terminou (com sucesso ou nao)".
  bool get isTerminal =>
      this == ExecutionState.completed ||
      this == ExecutionState.failed ||
      this == ExecutionState.cancelled;
}

/// Snapshot tipado do status de uma execucao remota (lado cliente).
class ExecutionStatusResult {
  const ExecutionStatusResult({
    required this.runId,
    required this.state,
    required this.serverTimeUtc,
    this.scheduleId,
    this.clientId,
    this.startedAt,
    this.queuedPosition,
    this.message,
  });

  final String runId;
  final ExecutionState state;
  final DateTime serverTimeUtc;
  final String? scheduleId;
  final String? clientId;
  final DateTime? startedAt;
  final int? queuedPosition;
  final String? message;

  bool get isActive => state.isActive;
  bool get isTerminal => state.isTerminal;
  bool get isNotFound => state == ExecutionState.notFound;
}

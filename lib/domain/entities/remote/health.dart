/// Status agregado de saude reportado pelo servidor.
///
/// `ok`: todos os subsistemas operando normalmente.
/// `degraded`: servidor responde mas algum subsistema esta com problemas
///   (ex.: persistencia lenta, fila proxima do limite). Cliente deve
///   continuar operando, mas exibir alerta operacional.
/// `unhealthy`: subsistema critico fora do ar (ex.: banco inacessivel).
///   Cliente nao deve disparar novos backups remotos ate `ok`.
enum ServerHealthStatus {
  ok,
  degraded,
  unhealthy;

  static ServerHealthStatus fromString(String value) {
    return values.firstWhere(
      (s) => s.name == value,
      orElse: () => ServerHealthStatus.unhealthy,
    );
  }
}

/// Snapshot tipado da saude do servidor (lado cliente).
///
/// Cliente pode usar para:
/// - exibir indicador de status no dashboard;
/// - bloquear disparo de backup quando `unhealthy`;
/// - alertar operador quando `degraded`;
/// - calcular drift de relogio (`serverTimeUtc - clientTimeUtc`).
class ServerHealth {
  const ServerHealth({
    required this.status,
    required this.checks,
    required this.serverTimeUtc,
    required this.uptimeSeconds,
    this.message,
    this.stagingUsageBytes,
    this.stagingUsageWarnThresholdBytes,
    this.stagingUsageBlockThresholdBytes,
    this.stagingUsageLevel,
  });

  final ServerHealthStatus status;
  final Map<String, bool> checks;
  final DateTime serverTimeUtc;
  final int uptimeSeconds;
  final String? message;

  /// Uso de staging remoto (bytes), quando o servidor publica.
  final int? stagingUsageBytes;
  final int? stagingUsageWarnThresholdBytes;
  final int? stagingUsageBlockThresholdBytes;

  /// Nivel operacional: `ok` / `warn` / `block` (mesmo sentido de metricas).
  final String? stagingUsageLevel;

  bool get isOk => status == ServerHealthStatus.ok;
  bool get isDegraded => status == ServerHealthStatus.degraded;
  bool get isUnhealthy => status == ServerHealthStatus.unhealthy;
}

/// Snapshot tipado da sessao do cliente conforme o servidor.
///
/// Util para cliente exibir info de diagnostico, correlacionar com
/// logs de suporte e detectar mudanca de identidade apos reconexao.
class ServerSession {
  const ServerSession({
    required this.clientId,
    required this.isAuthenticated,
    required this.host,
    required this.port,
    required this.connectedAt,
    required this.serverTimeUtc,
    this.serverId,
  });

  final String clientId;
  final bool isAuthenticated;
  final String host;
  final int port;
  final DateTime connectedAt;
  final DateTime serverTimeUtc;
  final String? serverId;
}

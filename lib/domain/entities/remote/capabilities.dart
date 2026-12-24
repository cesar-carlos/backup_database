import 'package:backup_database/core/constants/protocol_versions.dart';

/// Snapshot tipado das capabilities anunciadas pelo servidor.
///
/// Cliente usa como **gate de feature** (M4.1): habilita code path novo
/// somente quando a flag correspondente e `true`. Quando o servidor for
/// `v1` (sem `getServerCapabilities` implementado), o cliente pode usar
/// [ServerCapabilities.legacyDefault] para assumir defaults
/// conservadores — nada de runId, sem fila, sem retencao, etc.
class ServerCapabilities {
  const ServerCapabilities({
    required this.protocolVersion,
    required this.wireVersion,
    required this.supportsRunId,
    required this.supportsResume,
    required this.supportsArtifactRetention,
    required this.supportsChunkAck,
    required this.supportsExecutionQueue,
    required this.supportsFirebird,
    required this.supportsAsyncStart,
    required this.chunkSize,
    required this.compression,
    required this.serverTimeUtc,
  });

  /// Defaults para servidor `v1` legado que nao implementa
  /// `getServerCapabilities`. Cliente deve usar este snapshot quando a
  /// chamada falhar com `error`/timeout. Reflete o estado real do
  /// codebase antes de ADR-003 + M2.3.
  static const ServerCapabilities legacyDefault = ServerCapabilities(
    protocolVersion: 1,
    wireVersion: kCurrentWireVersion,
    supportsRunId: false,
    supportsResume: true,
    supportsArtifactRetention: false,
    supportsChunkAck: false,
    supportsExecutionQueue: false,
    supportsFirebird: false,
    supportsAsyncStart: false,
    chunkSize: 65536,
    compression: 'gzip',
    serverTimeUtc: null,
  );

  final int protocolVersion;
  final int wireVersion;
  final bool supportsRunId;
  final bool supportsResume;
  final bool supportsArtifactRetention;
  final bool supportsChunkAck;
  final bool supportsExecutionQueue;
  final bool supportsFirebird;
  final bool supportsAsyncStart;
  final int chunkSize;
  final String compression;

  /// `null` quando o servidor nao reportou (ex.: legado). Quando
  /// presente, util para detectar drift de relogio cliente vs servidor.
  final DateTime? serverTimeUtc;
}

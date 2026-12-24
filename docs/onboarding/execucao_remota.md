# Execução remota entre cliente e servidor

Para localizar uma implementação, escolha [sessão e protocolo](../../.agents/protocolo.md),
[execução](../../.agents/remoto.md), [fila](../../.agents/fila.md),
[cadastros](../../.agents/cadastro-remoto.md) ou [download](../../.agents/download.md).
O IPC da [interface administrativa](../architecture/service-interface.md)
é um canal local separado do TCP remoto.

## Protocolo

| Contrato | Fonte e comportamento |
| --- | --- |
| Versões | [Constantes](../../lib/core/constants/protocol_versions.dart) com versão binária 1 e versão lógica 2. A versão lógica inclui Firebird. |
| Quadro binário | [BinaryProtocol](../../lib/infrastructure/protocol/binary_protocol.dart) usa cabeçalho de 16 bytes e CRC32. |
| Identificadores | Acrescente tipos ao fim de [MessageType](../../lib/domain/entities/remote/message_types.dart) para preservar os índices existentes. |
| Respostas | Em `lib/infrastructure/protocol/`, `response_envelope.dart` encapsula o sucesso de inspeções com `success` e `statusCode`. `status_codes.dart` associa [ErrorCode](../../lib/domain/entities/remote/error_codes.dart) ao status e à possibilidade de nova tentativa. |
| Formato | Confira os [goldens de mensagens](../../test/golden/protocol/README.md) ao alterar campos ou envelopes. |
| Persistência | [Drift](../../lib/infrastructure/datasources/local/database.dart) incorporou fila, watchdog e `runId` nas transferências na v34, auditoria na v35 e `not_before` de licenças na v36. |

O [servidor](../../lib/infrastructure/socket/server/capabilities_message_handler.dart)
anuncia `supportsRunId`, `supportsResume`, `supportsArtifactRetention` e
`supportsExecutionQueue`. O [construtor da resposta](../../lib/infrastructure/protocol/capabilities_messages.dart)
habilita `supportsAsyncStart` por padrão. `supportsFirebird` depende da configuração.
O servidor envia **`supportsChunkAck: false`**. A transferência segue o
[ADR-002](../adr/002-transferencia-v1-streaming-sem-fileack.md).

## Cliente

Os providers recebem interfaces de [operações remotas](../../lib/domain/services/remote_operations.dart).
A [composição](../../lib/core/di/presentation_module.dart) injeta
[ConnectionManager](../../lib/infrastructure/socket/client/connection_manager.dart).
Os tipos compartilhados ficam no [domínio](../../lib/domain/entities/remote/).
A infraestrutura codifica as mensagens e mantém o socket.

| Operação | Contrato | Implementação em `lib/infrastructure/socket/client/` |
| --- | --- | --- |
| Sessão e métricas | `IRemoteSession`, `IRemoteMetrics` | `remote_session_rpc.dart`, `remote_diagnostics_rpc.dart` |
| Bancos | `IRemoteDatabases` | `remote_database_config_rpc.dart` |
| Agendas, execução e diagnóstico | `IRemoteSchedules` | `remote_schedule_rpc.dart`, `remote_backup_stream_client.dart`, `remote_diagnostics_rpc.dart` |
| Download | `IRemoteFiles` | `remote_file_transfer_client.dart`, `file_transfer_resume_metadata_store.dart` |

O [coordenador](../../lib/application/providers/remote/remote_schedule_execution_coordinator.dart)
usa `startRemoteBackup` quando há suporte a `runId`. O caminho legado
`executeSchedule` continua disponível para pares sem esse recurso.
O [histórico de transferências](../../lib/domain/repositories/i_file_transfer_history.dart)
tem contrato próprio, implementado por `FileTransferDao`.

## Servidor

`TcpSocketServer` encaminha as mensagens após as verificações de
`ClientHandler`. Localize o trecho em [socket/server](../../lib/infrastructure/socket/server/).

| Área | Arquivos ou símbolos |
| --- | --- |
| Sessão | `server_authentication.dart`, `capabilities_message_handler.dart`, `session_message_handler.dart`, `health_message_handler.dart` |
| Pré-requisitos | `buildServerPreflightChecks` em `server_preflight_checks.dart` avalia compressão, escrita temporária, disco e log Sybase |
| Execução | `execution_message_handler.dart`, `execution_state_machine.dart`, `remote_execution_registry.dart`, `execution_event_sequencer.dart` |
| Fila | `execution_queue_service.dart`, `execution_queue_persistence.dart`, `execution_queue_housekeeping_scheduler.dart`, `queue_event_bus.dart` |
| Agendas | `schedule_crud_message_handler.dart` e `schedule_message_handler.dart` para o fluxo legado |
| Bancos | `database_config_message_handler.dart`, `real_database_config_store.dart`, `real_database_connection_prober.dart` |
| Arquivos | `file_transfer_message_handler.dart`, `remote_staging_artifact_ttl.dart` |
| Diagnóstico | `diagnostics_message_handler.dart`, `real_diagnostics_provider.dart`, `socket_server_telemetry.dart` |
| Auditoria | `audit_retention_scheduler.dart` aplica retenção de 30 dias aos comandos mutáveis |

## Invariantes

### Autorização e falhas

- O [ClientHandler](../../lib/infrastructure/socket/server/client_handler.dart)
  exige autenticação para operações. Antes dela, trata a negociação,
  `heartbeat`, `disconnect` e `error`. Comandos operacionais recebem
  `401 NOT_AUTHENTICATED`.
- Erros do protocolo incluem `errorCode` e `statusCode`. Versão binária
  desconhecida ou payload excessivo causam desconexão com
  `UNSUPPORTED_PROTOCOL_VERSION` ou `PAYLOAD_TOO_LARGE`.
- O limite por cliente retorna `429 RATE_LIMIT_EXCEEDED` com `retryAfterSeconds`.
  Firebird sem suporte retorna `400 UNSUPPORTED_DATABASE_TYPE`.
- Os oito tipos em [keyRequiredTypes](../../lib/infrastructure/protocol/idempotency_policy.dart)
  exigem `idempotencyKey`. A resposta persiste em Drift e pode ser reutilizada
  por uma hora, inclusive após reinício.

### Fila, progresso e cancelamento

- Há um executor. Se estiver ocupado, `queueIfBusy=false` devolve
  `409 BACKUP_ALREADY_RUNNING`. Com `true` a fila FIFO aceita o item ou
  devolve `503 QUEUE_FULL`. O limite padrão é 50, com deduplicação por
  `scheduleId`. Após 30 minutos na fila, o item expira com `410 QUEUED_TTL_EXPIRED`.
- `enforceTransition` protege início, cancelamento e retirada da fila.
  Uma transição inválida gera `409 INVALID_STATE_TRANSITION`.
- Eventos carregam `runId`, `eventId` e `sequence`. Ao reconectar,
  `attachRemoteBackupListener(runId: …, onProgress: …)` retoma a escuta. O cliente elimina
  duplicatas. O cancelamento manual publica `backupCancelled`.
- O [agendador](../../lib/application/services/scheduler_service.dart)
  distingue `local` e `remoteCommand`. A preferência `local_schedule_timer_enabled`
  controla o timer local. O [watchdog](../../lib/application/services/scheduler/scheduler_watchdog.dart)
  observa 10 minutos sem progresso (`RUN_WATCHDOG_TIMEOUT`) e duração de 6 horas
  (`RUN_HARD_TIMEOUT`). Na inicialização, o agendador reconcilia execuções
  abertas há mais de 24 horas. Veja os [limites](../../lib/core/constants/backup_constants.dart).

### Arquivos e retomada

- Pela [política de espaço](../../lib/infrastructure/utils/staging_usage_policy.dart),
  5 GiB de uso no staging degradam a saúde. A partir de 10 GiB, `startBackup`
  recebe `503 STAGING_FULL`.
- O artefato expira pelo horário de modificação, por padrão após 24 horas
  (`410 ARTIFACT_EXPIRED`). O cliente pede a limpeza ao servidor por
  `cleanupRemoteStaging`.
- Se o `runId` dos metadados diferir, descarte o download parcial.
  O [teste de resiliência](../../test/integration/pr6_resilience_test.dart)
  cobre esse caso, concorrência e reinício da fila.

## Fora do contrato atual

Alterar o executor único, introduzir confirmação por bloco ou janela
deslizante, limitar por endpoint ou migrar o transporte para WebSocket
exige um novo ADR. Preserve `executeSchedule` até uma remoção
dedicada. Códigos de planos antigos como `QUEUED_BACKUP_NOT_FOUND`,
`PRECONDITION_FAILED`, `FEATURE_NOT_AVAILABLE` e `DB_CONNECTION_TEST_FAILED`
não fazem parte do contrato atual.

Consulte as decisões de [agendamento](../adr/001-modelo-hibrido-scheduler.md),
[versionamento](../adr/003-versionamento-protocolo.md) e
[janela deslizante](../adr/017-defer-file-transfer-sliding-window.md)
ao rever uma dessas escolhas.

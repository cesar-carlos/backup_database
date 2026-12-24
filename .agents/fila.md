# Fila remota e idempotência

- Para ordem e duplicidade por `scheduleId`, veja [execution_queue_service](../lib/infrastructure/socket/server/execution_queue_service.dart). Para expiração e reinício, use [execution_queue_housekeeping_scheduler](../lib/infrastructure/socket/server/execution_queue_housekeeping_scheduler.dart) e [execution_queue_persistence](../lib/infrastructure/socket/server/execution_queue_persistence.dart).
- Para repetição de comandos, consulte `keyRequiredTypes` em [idempotency_policy](../lib/infrastructure/protocol/idempotency_policy.dart) e o resultado salvo por [idempotency_store](../lib/infrastructure/protocol/idempotency_store.dart). A chave do comando e a identidade da execução têm funções distintas.
- Preserve o executor único. Teste pedidos simultâneos, resposta perdida e reinício com banco temporário.

**Testes** · [execution_queue_service](../test/unit/infrastructure/socket/server/execution_queue_service_test.dart) · [execution_queue_persistence](../test/unit/infrastructure/socket/server/execution_queue_persistence_test.dart) · [idempotency_persistence](../test/unit/infrastructure/protocol/idempotency_persistence_test.dart)

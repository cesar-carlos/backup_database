# Execução remota e reconexão

- No cliente, comece em [remote_schedule_execution_coordinator](../lib/application/providers/remote/remote_schedule_execution_coordinator.dart). Para retomar, localize `tryResumeExecutionAfterReconnect` em [remote_run_resume_service](../lib/application/providers/remote/remote_run_resume_service.dart) e a persistência em [pending_remote_run_store](../lib/application/providers/remote/pending_remote_run_store.dart).
- No servidor, isole [execution_message_handler](../lib/infrastructure/socket/server/execution_message_handler.dart) e [execution_state_machine](../lib/infrastructure/socket/server/execution_state_machine.dart). Preserve `runId` por tentativa e deduplicação por evento. Cancelamento manual deve chegar como `backupCancelled`.
- Se o problema anteceder a execução, confira [fila](fila.md) ou [cadastro remoto](cadastro-remoto.md). Para o contrato, consulte [invariantes do protocolo](../docs/onboarding/execucao_remota.md#invariantes).

**Testes** · [remote_schedules_provider](../test/unit/application/providers/remote_schedules_provider_test.dart) · [execution_message_handler](../test/unit/infrastructure/socket/server/execution_message_handler_test.dart) · [backup_event_deduplicator](../test/unit/infrastructure/socket/client/backup_event_deduplicator_test.dart)

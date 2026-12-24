# Execução do backup

- Em [backup_orchestrator_service](../lib/application/services/backup_orchestrator_service.dart), localize `executeBackup`, a estratégia do banco e `_failRunningHistory`. Para scripts ou compressão, isole [backup_script_orchestrator_impl](../lib/infrastructure/scripts/backup_script_orchestrator_impl.dart) ou [backup_compression_orchestrator_impl](../lib/infrastructure/compression/backup_compression_orchestrator_impl.dart).
- Em [scheduler_service](../lib/application/services/scheduler_service.dart), `_executeScheduledBackup` coordena a tentativa. Confira `_uploadScheduledBackupDestinations` e `_finalizeScheduledBackup` se o problema ocorrer após a geração.
- Preserve a identidade do histórico e do cancelamento. Registre caminho e tamanho antes do envio. Mantenha `running` até o resultado das entregas. Confira a seção “Backups e destinos” de [operação](../.cursor/rules/project_specifics.mdc).

**Testes** · [scheduler_service](../test/unit/application/services/scheduler_service_test.dart) · [backup_history_state_machine](../test/unit/domain/value_objects/backup_history_state_machine_test.dart) · [backup_progress_provider](../test/unit/application/providers/backup_progress_provider_test.dart)

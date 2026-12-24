# Envio a destinos

- Para a entrega agendada, siga `_uploadScheduledBackupDestinations` em [scheduler_service](../lib/application/services/scheduler_service.dart) até `uploadToAllDestinations` em [destination_orchestrator_impl](../lib/infrastructure/destination/destination_orchestrator_impl.dart). Para envio avulso, comece por [send_file_to_destination_service](../lib/application/services/send_file_to_destination_service.dart).
- Preserve a associação de cada resultado com o destino. Teste sucesso parcial, cancelamento e timeout antes de mudar a [retenção](retencao.md).
- Para cópia em disco, localize [local_atomic_copier](../lib/infrastructure/external/destinations/local/local_atomic_copier.dart) e [local_copy_integrity](../lib/infrastructure/external/destinations/local/local_copy_integrity.dart). Evite que duas tentativas disputem o mesmo caminho. Para provedores externos, busque o nome no índice.

**Testes** · [destination_orchestrator_resilience](../test/unit/infrastructure/destination/destination_orchestrator_resilience_test.dart) · [send_file_to_destination_service](../test/unit/application/services/send_file_to_destination_service_test.dart) · [local_copy_integrity](../test/unit/infrastructure/external/destinations/local_copy_integrity_test.dart)

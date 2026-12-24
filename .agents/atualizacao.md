# Atualização automática

- Para versão elegível, isole [appcast_parser](../lib/application/services/auto_update/appcast_parser.dart) e [app_update_decision_engine](../lib/application/services/auto_update/app_update_decision_engine.dart). Para falhas de download, confira [app_update_artifact_store](../lib/application/services/auto_update/app_update_artifact_store.dart). Para bloqueio pela UI, veja [auto_update_provider](../lib/application/providers/auto_update_provider.dart).
- Em [auto_update_service](../lib/application/services/auto_update_service.dart), preserve a coordenação entre instâncias, a verificação do artefato e o estado de recuperação. Use artefatos locais de teste.
- Consulte os [cenários manuais](../docs/install/testing_auto_update.md) só para o caso afetado. O fluxo de [instalação](instalador.md) é separado.

**Testes** · [auto_update_service](../test/unit/application/services/auto_update_service_test.dart) · [auto_update_artifact_regression](../test/unit/application/services/auto_update_artifact_regression_test.dart) · [auto_update_provider_block_reason](../test/unit/application/providers/auto_update_provider_block_reason_test.dart)

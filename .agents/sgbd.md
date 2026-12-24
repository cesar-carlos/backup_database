# Novo SGBD ou configuração de banco

- Os quatro bancos usam [sgbd_registration](../lib/core/di/sgbd_registration.dart), em `registerBackupDatabaseDefaultSgbds`. Para adicionar um motor, siga [os passos por camada](../docs/onboarding/adicionar_sgbd.md) e a seção 9 de [padrões de SGBD](../.cursor/rules/patterns_sgbd.mdc).
- Para alterar só a edição da conexão, confira [database_config_provider_base](../lib/application/providers/database_config_provider_base.dart) e o provider do banco. Veja [base_database_config_repository](../lib/infrastructure/repositories/base_database_config_repository.dart) se mudar a persistência.
- A estratégia comum está em [generic_database_backup_strategy](../lib/application/services/strategies/generic_database_backup_strategy.dart). Para alterar uma ferramenta específica, procure o banco pelo nome no índice.

**Testes** · [sgbd_registration](../test/unit/core/di/sgbd_registration_test.dart) · [database_config_provider_base](../test/unit/application/providers/database_config_provider_base_test.dart) · [generic_database_backup_strategy](../test/unit/application/services/strategies/generic_database_backup_strategy_test.dart)

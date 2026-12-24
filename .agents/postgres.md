# PostgreSQL

- Em [postgres_backup_service](../lib/infrastructure/external/process/postgres_backup_service.dart), localize o tipo e a ferramenta usados. Confira [postgres_backup_cli_runner](../lib/infrastructure/external/process/postgres/postgres_backup_cli_runner.dart) para execução ou [postgres_backup_verifier](../lib/infrastructure/external/process/postgres/postgres_backup_verifier.dart) para integridade.
- Para regras de tipo, comece em [postgres_backup_strategy_factory](../lib/application/services/strategies/postgres_backup_strategy_factory.dart). Para diagnóstico de slot WAL, consulte [postgres_wal_slot_probe](../lib/application/services/health/postgres_wal_slot_probe.dart).
- Use a tabela de [ferramentas por fluxo](../docs/analise_implementacao_postgresql.md#ferramentas-necessarias-por-fluxo). Teste ferramenta ausente e falha de verificação separadamente.

**Testes** · [postgres_backup_service](../test/unit/infrastructure/external/process/postgres_backup_service_test.dart) · [tool_verification_service_postgres](../test/unit/infrastructure/external/process/tool_verification_service_postgres_test.dart) · [postgres_reject_converted_types_rule](../test/unit/application/services/strategies/rules/postgres_reject_converted_types_rule_test.dart)

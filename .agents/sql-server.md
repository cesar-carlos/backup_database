# SQL Server

- Em [sql_server_backup_service](../lib/infrastructure/external/process/sql_server_backup_service.dart), localize o ramo de `backupType` ou `verifyAfterBackup`. Argumentos e execução do processo ficam em [sql_server_cli_runner](../lib/infrastructure/external/process/sql_server/sql_server_cli_runner.dart).
- Para tipos convertidos, confira [sql_server_reject_converted_types_rule](../lib/application/services/strategies/rules/sql_server_reject_converted_types_rule.dart). Preserve a validação do tipo antes de executar o comando e evite registrar a linha de comando com credenciais.
- Consulte só a seção de [verificação de integridade](../docs/analise_implementacao_sql_server.md#verificacao-de-integridade) se a falha for na conferência.

**Testes** · [sql_server_backup_service](../test/unit/infrastructure/external/process/sql_server_backup_service_test.dart) · [sql_server_reject_converted_types_rule](../test/unit/application/services/strategies/rules/sql_server_reject_converted_types_rule_test.dart) · [sql_server_config_dialog](../test/unit/presentation/widgets/sql_server/sql_server_config_dialog_test.dart)

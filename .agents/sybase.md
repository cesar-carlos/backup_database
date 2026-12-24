# Sybase SQL Anywhere

- Para argumentos e geração, comece em [sybase_backup_executor](../lib/infrastructure/external/process/sybase/sybase_backup_executor.dart). Para verificação, isole [sybase_verification_runner](../lib/infrastructure/external/process/sybase/sybase_verification_runner.dart). Para conexão, consulte [sybase_backup_service](../lib/infrastructure/external/process/sybase_backup_service.dart).
- Antes de alterar o backup de log, confira [validate_sybase_log_backup_preflight](../lib/domain/use_cases/backup/validate_sybase_log_backup_preflight.dart) e [sybase_reject_truncate_in_replication_rule](../lib/application/services/strategies/rules/sybase_reject_truncate_in_replication_rule.dart). A limpeza deve preservar a cadeia recuperável.
- Veja [preflight e replicação](../docs/analise_implementacao_sybase.md#preflight-de-log-e-regras-de-replicacao) para as condições de operação.

**Testes** · [sybase_backup_service](../test/unit/infrastructure/external/process/sybase_backup_service_test.dart) · [validate_sybase_log_backup_preflight](../test/unit/domain/use_cases/backup/validate_sybase_log_backup_preflight_test.dart) · [compute_sybase_retention_protected_ids](../test/unit/domain/use_cases/backup/compute_sybase_retention_protected_ids_test.dart)

# Persistência e repositórios

- Tabelas em [local/tables](../lib/infrastructure/datasources/local/tables/). Para mudanças de esquema, confira `schemaVersion` e a migração em [database](../lib/infrastructure/datasources/local/database.dart). Teste dados antigos e banco novo em ambiente temporário.
- Para uma consulta, siga o repositório até o [DAO](../lib/infrastructure/datasources/daos/). Confira [repository_guard](../lib/infrastructure/repositories/repository_guard.dart) e a seção 1 de [repositórios](../.cursor/rules/patterns_state.mdc). Em histórico de backups, considere também a invalidação em [cached_backup_history_repository](../lib/infrastructure/repositories/cached_backup_history_repository.dart).
- Edite a fonte e regenere Drift conforme [estilo Dart](../.cursor/rules/coding_style.mdc). Para paginação, siga [desempenho](../.cursor/rules/performance.mdc).

**Testes** · [database_migration_v32](../test/unit/infrastructure/datasources/local/database_migration_v32_test.dart) · [repository_guard](../test/unit/infrastructure/repositories/repository_guard_test.dart) · [cached_backup_history_repository](../test/unit/infrastructure/repositories/cached_backup_history_repository_test.dart)

# Adicionar um SGBD

Para corrigir um banco existente, vá direto à ficha de [SQL Server](../../.agents/sql-server.md),
[Sybase](../../.agents/sybase.md), [PostgreSQL](../../.agents/postgres.md) ou
[Firebird](../../.agents/firebird.md). Para um banco novo, siga as etapas abaixo.
A decisão sobre os contratos genéricos está no [ADR-004](../adr/004-generic-hexagonal-ports-sgbds.md).

## Implementação por camada

1. **Domínio.** Modele a configuração com Freezed e `implements DatabaseConnectionConfig`.
   Crie contratos que implementem `IDatabaseConfigRepository<T>` e
   `IDatabaseBackupPort<T>`. Confira `DatabaseType` em [schedule](../../lib/domain/entities/schedule.dart)
   e os [metadados de exibição](../../lib/core/utils/database_type_metadata.dart).
2. **Infraestrutura.** Adicione tabela Drift, DAO e migração de esquema.
   Use `RepositoryGuard` e avalie `BaseDatabaseConfigRepository` conforme a
   [seção 9.1](../../.cursor/rules/patterns_sgbd.mdc). Implemente o serviço de backup
   e proteja credenciais na execução de processos.
3. **Aplicação.** Derive o provider de `DatabaseConfigProviderBase<T>`, que
   já inclui `AsyncStateMixin`. Monte a estratégia com validações antes do
   backup e enriquecimento do resultado quando necessário. Veja a
   [factory do Firebird](../../lib/application/services/strategies/firebird_backup_strategy_factory.dart).
4. **Injeção.** Registre o trio repositório, serviço e provider com
   `getIt.registerSgbd` em [registerBackupDatabaseDefaultSgbds](../../lib/core/di/sgbd_registration.dart).
   Confira a seleção da estratégia em [BackupOrchestratorService](../../lib/application/services/backup_orchestrator_service.dart).
5. **Interface.** Reutilize [AppDialogShell](../../lib/presentation/widgets/organisms/app_dialog_shell.dart)
   no cadastro. Confira seleção, tipos e campos do [agendamento](../../.agents/formulario-agenda.md).
   Se o novo banco for remoto, revise também [cadastros e mensagens](../../.agents/cadastro-remoto.md).

## Validação

- Cubra migração, leitura e gravação da configuração, falha da ferramenta,
  cancelamento, tamanhos e permissão de escrita. Reutilize `ByteFormat` e
  `DirectoryPermissionCheck`. Use arquivos e bancos temporários.
- Adicione o banco ao [teste de registros](../../test/unit/core/di/sgbd_registration_test.dart)
  e ao [teste das estratégias](../../test/unit/application/services/strategies/backup_strategy_factories_test.dart).
- Regenere Freezed e Drift. Confira as [camadas](../../.cursor/rules/clean_architecture.mdc)
  e execute a [validação local](development.md#validação-local).

# Cadastros remotos

- Para bancos, siga [remote_database_config_provider](../lib/application/providers/remote_database_config_provider.dart) → `IRemoteDatabases` em [remote_operations](../lib/domain/services/remote_operations.dart). Confira [remote_database_config_rpc](../lib/infrastructure/socket/client/remote_database_config_rpc.dart) no cliente e [database_config_message_handler](../lib/infrastructure/socket/server/database_config_message_handler.dart) no servidor.
- Para agendamentos, isole [remote_schedule_rpc](../lib/infrastructure/socket/client/remote_schedule_rpc.dart) ou [schedule_crud_message_handler](../lib/infrastructure/socket/server/schedule_crud_message_handler.dart). A execução tem [fluxo próprio](remoto.md).
- Preserve permissões, validação de campos e compatibilidade dos tipos de banco. Use apenas credenciais fictícias.

**Testes** · [remote_database_config_provider](../test/unit/application/providers/remote_database_config_provider_test.dart) · [database_config_crud_handler](../test/unit/infrastructure/socket/server/database_config_crud_handler_test.dart) · [schedule_crud_message_handler](../test/unit/infrastructure/socket/server/schedule_crud_message_handler_test.dart)

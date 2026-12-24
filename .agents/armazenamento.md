# Dados da máquina e configuração

- Para caminhos e separação por modo, siga [machine_storage_layout](../lib/core/utils/machine_storage_layout.dart) e [app_data_directory_resolver](../lib/core/utils/app_data_directory_resolver.dart). Para instalações anteriores, localize [machine_storage_migration](../lib/core/utils/machine_storage_migration.dart).
- Para carga de configurações, veja [environment_loader](../lib/core/config/environment_loader.dart). O arquivo empacotado é público. Preserve as configurações externas de cada modo sem imprimir valores.
- Teste migração e reinício em diretórios descartáveis. Para armazenamento de segredos, consulte [credenciais](seguranca.md).

**Testes** · [app_data_directory_resolver](../test/unit/core/utils/app_data_directory_resolver_test.dart) · [machine_storage_migration](../test/unit/core/utils/machine_storage_migration_test.dart) · [environment_loader](../test/unit/core/config/environment_loader_test.dart)

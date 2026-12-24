# Inicialização e modo de execução

- Em [app_bootstrap](../lib/presentation/boot/app_bootstrap.dart), localize `AppBootstrap.run` e `ExecutionOwnership`. Para argumentos e precedência do modo, veja [bootstrap_config](../lib/presentation/boot/bootstrap_config.dart) e [app_mode_policy](../lib/core/config/app_mode_policy.dart).
- A interface administrativa não assume agendamentos, fila, servidor TCP ou limpeza. Veja [execution_ownership](../lib/core/config/execution_ownership.dart) antes de alterar a decisão de inicialização.
- Para duas aberturas simultâneas, isole [single_instance_checker](../lib/presentation/boot/single_instance_checker.dart). Antes do GetIt ou no encerramento parcial, consulte [boot_runtime](../lib/core/di/boot_runtime.dart).
- Regra de [operação](../.cursor/rules/project_specifics.mdc), seção “Inicialização e serviço”.

**Testes** · [app_bootstrap](../test/unit/presentation/boot/app_bootstrap_test.dart) · [bootstrap_config_resolver](../test/unit/presentation/boot/bootstrap_config_resolver_test.dart) · [single_instance_checker](../test/unit/presentation/boot/single_instance_checker_test.dart)

# Camadas e injeção de dependências

- Veja a matriz de [dependências](../.cursor/rules/clean_architecture.mdc). Em [service_locator](../lib/core/di/service_locator.dart), compare `setupServiceLocator` e `setupServiceLocatorForServiceMode`. O serviço não inicializa os providers de tela.
- Declare contratos no domínio e injete implementações pelo construtor. Para localizar o registro exato, use `rg -n 'NomeDoTipo' lib/core/di`. Para o período anterior à DI, veja [boot_runtime](../lib/core/di/boot_runtime.dart).
- Para tipos gerados, edite a fonte e siga [geração](../.cursor/rules/coding_style.mdc). Verifique as fronteiras com `dart tools/check_project_rules.dart`.

**Testes** · [project_rules](../test/unit/architecture/project_rules_test.dart) · [notifications_layering](../test/unit/architecture/notifications_layering_test.dart) · [app_widget_server_providers](../test/unit/presentation/app_widget_server_providers_test.dart)

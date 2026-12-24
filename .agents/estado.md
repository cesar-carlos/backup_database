# Providers e estado assíncrono

- Para carregamento e falha simples, veja [async_state_mixin](../lib/application/providers/async_state_mixin.dart) e a seção 2 de [estado](../.cursor/rules/patterns_state.mdc). Para progresso e cancelamento, compare com [backup_progress_provider](../lib/application/providers/backup_progress_provider.dart) antes de modelar estados concorrentes.
- Isole respostas antigas e encerramento com [dispose_guard_mixin](../lib/application/providers/dispose_guard_mixin.dart) quando aplicável. Aguarde `fold` assíncrono. Preserve a distinção entre erro e lista vazia.
- Registre dependências em [presentation_module](../lib/core/di/presentation_module.dart). Em widgets, siga [ciclo de vida e seletores](../.cursor/rules/flutter_widgets.mdc).

**Testes** · [async_state_mixin](../test/unit/application/providers/async_state_mixin_test.dart) · [backup_progress_provider](../test/unit/application/providers/backup_progress_provider_test.dart) · [app_widget_server_providers](../test/unit/presentation/app_widget_server_providers_test.dart)

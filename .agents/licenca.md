# Licenciamento e avaliação

- Para uma funcionalidade bloqueada, comece por [license_policy_service](../lib/application/services/license_policy_service.dart). Para prazo de avaliação, isole [license_trial_policy](../lib/application/services/license_trial_policy.dart). Para a tela, veja [license_provider](../lib/application/providers/license_provider.dart).
- Para assinatura, consulte [license_decoder_factory](../lib/core/di/license_decoder_factory.dart). Para revogação, veja [revocation_check_helper](../lib/application/services/revocation_check_helper.dart) e [signed_revocation_list_service](../lib/infrastructure/license/signed_revocation_list_service.dart). Use somente chaves descartáveis em testes.
- Localize a subseção pertinente em [licenciamento](../.cursor/rules/patterns_licensing.mdc). Revogação em 10.3–10.4, senha administrativa em 10.5, cache por execução em 10.7 e rotação em 10.10.

**Testes** · [license_policy_service_memoization](../test/unit/application/services/license_policy_service_memoization_test.dart) · [license_trial_policy](../test/unit/application/services/license_trial_policy_test.dart) · [license_decoder_multi_key](../test/unit/application/services/license_decoder_multi_key_test.dart) · [signed_revocation_list_service](../test/unit/infrastructure/license/signed_revocation_list_service_test.dart)

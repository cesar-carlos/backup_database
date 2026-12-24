# Ambiente e validação

- Preparação em [SDK e dependências](../docs/onboarding/development.md#sdk-e-dependências). Para um ajuste localizado, execute `flutter test <arquivo>` a partir da raiz, seguindo [testes](../.cursor/rules/testing.mdc). Se precisar de uma skill, filtre a [lista](skills.md).
- Para mudanças transversais, consulte [validação local](../docs/onboarding/development.md#validação-local) e [CI](../.github/workflows/test.yml). Separe testes e build Windows. A raiz, o Widgetbook e o fork FTP têm resoluções próprias.
- Para integração, confira os [pré-requisitos](../test/scripts/README.md) do fluxo. Não use serviços ou bancos reais ao validar uma refatoração.

**Testes** · [project_rules](../test/unit/architecture/project_rules_test.dart)

# Componentes e tema

- Para um componente, procure primeiro em [widgets](../lib/presentation/widgets/). Exemplos em [app_button](../lib/presentation/widgets/atoms/app_button.dart) e [app_dialog_shell](../lib/presentation/widgets/organisms/app_dialog_shell.dart). Siga a seção 8 de [composição](../.cursor/rules/patterns_design.mdc) ao alterar componentes compartilhados.
- Para cor semântica, confira [app_semantic_colors](../lib/core/theme/extensions/app_semantic_colors.dart). Para medidas, edite a [fonte dos tokens](../design-tokens/README.md) e valide com `dart run tools/generate_tokens.dart --check`.
- Siga os testes de [interface](../.cursor/rules/ui_ux_design.mdc). Revise o [Widgetbook](../widgetbook/README.md) se a aparência compartilhada mudar.

**Testes** · [app_button](../test/widget/presentation/widgets/atoms/app_button_test.dart) · [app_dialog_shell](../test/widget/presentation/widgets/common/app_dialog_shell_test.dart) · [critical_keyboard_navigation](../test/widget/presentation/a11y/critical_keyboard_navigation_test.dart)

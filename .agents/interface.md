# Páginas e navegação

- Para navegação, veja [main_layout](../lib/presentation/pages/main_layout.dart) e [app_router](../lib/core/routes/app_router.dart). Para dados do painel, siga [dashboard_page](../lib/presentation/pages/dashboard_page.dart) → [dashboard_provider](../lib/application/providers/dashboard_provider.dart). Preserve as diferenças entre cliente e servidor.
- Para textos, use [app_locale_string](../lib/core/l10n/app_locale_string.dart) e o padrão da tela. A CI rejeita novos helpers locais `_t`.
- Siga [interface desktop](../.cursor/rules/ui_ux_design.mdc). Teste janela compacta (800 × 600), texto ampliado e teclado. Para reutilização visual, consulte [componentes](componentes.md).

**Testes** · [main_layout_compact_window](../test/widget/presentation/pages/main_layout_compact_window_test.dart) · [app_router_client_mode](../test/widget/core/routes/app_router_client_mode_test.dart) · [dashboard_page_client_health](../test/widget/presentation/pages/dashboard_page_client_health_test.dart)

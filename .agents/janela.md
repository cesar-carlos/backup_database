# Janela e bandeja do Windows

- Política de fechamento em [window_manager_service](../lib/presentation/managers/window_manager_service.dart). Restauração e disponibilidade da bandeja em [tray_manager_service](../lib/presentation/managers/tray_manager_service.dart). Para problemas nativos, isole [desktop_window_backend](../lib/presentation/managers/desktop_window_backend.dart) ou [desktop_tray_backend](../lib/presentation/managers/desktop_tray_backend.dart).
- Preserve um meio de reabrir a janela se a bandeja falhar. Para Mica, confira [windows_native_chrome_bootstrap](../lib/presentation/boot/windows_native_chrome_bootstrap.dart).
- Em sessão interativa, use o [teste nativo isolado](../docs/onboarding/development.md#janela-e-bandeja-nativas).

**Testes** · [window_close_policy](../test/unit/presentation/managers/window_close_policy_test.dart) · [tray_restore_regression](../test/unit/presentation/managers/tray_restore_regression_test.dart) · [windows_native_chrome_bootstrap](../test/unit/presentation/boot/windows_native_chrome_bootstrap_test.dart)

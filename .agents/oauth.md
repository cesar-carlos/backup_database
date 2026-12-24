# OAuth de destinos

- Na UI, localize o provider específico e a base [oauth_provider_base](../lib/application/providers/oauth_provider_base.dart). O retorno do navegador passa por [oauth_loopback_callback](../lib/infrastructure/external/oauth/oauth_loopback_callback.dart). Para fluxos concorrentes, confira [oauth_session_lock](../lib/infrastructure/external/oauth/oauth_session_lock.dart).
- Para renovação sem interface, isole [google_auth_service](../lib/infrastructure/external/google/google_auth_service.dart) ou [dropbox_auth_service](../lib/infrastructure/external/dropbox/dropbox_auth_service.dart). Use dados fictícios e confira [segurança](../.cursor/rules/security.mdc) antes de mudar armazenamento ou diagnóstico.
- Para SMTP, siga a ficha de [notificações](email.md).

**Testes** · [oauth_close_guard](../test/unit/application/providers/oauth_close_guard_test.dart) · [oauth_loopback_callback](../test/unit/infrastructure/external/oauth/oauth_loopback_callback_test.dart) · [oauth_session_lock_isolation](../test/unit/infrastructure/external/oauth/oauth_session_lock_isolation_test.dart)

# Credenciais e logs

- Para persistência, siga [i_secure_credential_service](../lib/domain/services/i_secure_credential_service.dart) e [machine_scope_secure_credential_service](../lib/infrastructure/security/machine_scope_secure_credential_service.dart). Para o uso em repositórios, confira [secure_credential_helper](../lib/infrastructure/repositories/secure_credential_helper.dart).
- Para vazamento em diagnóstico, identifique a origem da mensagem antes de verificar [logger_service](../lib/core/utils/logger_service.dart) ou [socket_logger_service](../lib/core/logging/socket_logger_service.dart). Aplique [segurança](../.cursor/rules/security.mdc) e preserve a separação dos modos.
- Use marcadores fictícios. Confirme que exceções, histórico, logs e arquivos empacotados não contêm os marcadores. Veja [regressões de segurança](../docs/security/logging-and-secrets.md#validacao).

**Testes** · [credential_redaction](../test/unit/core/logging/credential_redaction_test.dart) · [socket_logger_service_redact](../test/unit/core/logging/socket_logger_service_redact_test.dart) · [machine_credential_recovery](../test/unit/infrastructure/security/machine_credential_recovery_test.dart) · [bundled_env_secret_leak](../test/unit/core/config/bundled_env_secret_leak_test.dart)

# Conexão ao servidor

- Para a tela, veja [server_login_page](../lib/presentation/pages/server_login_page.dart). Para estados e mensagens, comece em [server_connection_provider](../lib/application/providers/server_connection_provider.dart). Para persistência, diferencie [server_connection_repository](../lib/infrastructure/repositories/server_connection_repository.dart) e [server_credential_repository](../lib/infrastructure/repositories/server_credential_repository.dart).
- Para erro no handshake, consulte [sessão TCP](protocolo.md). Ao tratar credenciais, preserve a [proteção dos registros](seguranca.md) e use dados fictícios.
- Teste falha de acesso, desconexão e recuperação sem incluir o segredo na mensagem apresentada.

**Testes** · [server_connection_provider_friendly_error](../test/unit/application/providers/server_connection_provider_friendly_error_test.dart) · [server_connection_provider](../test/unit/application/providers/server_connection_provider_test.dart) · [server_credential_repository](../test/unit/infrastructure/repositories/server_credential_repository_test.dart)

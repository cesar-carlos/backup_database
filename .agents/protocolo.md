# Protocolo TCP e sessão

- Transporte e autenticação em [client_handler](../lib/infrastructure/socket/server/client_handler.dart) e [server_authentication](../lib/infrastructure/socket/server/server_authentication.dart). Para a negociação, confira [capabilities_message_handler](../lib/infrastructure/socket/server/capabilities_message_handler.dart) e as constantes de [versões](../lib/core/constants/protocol_versions.dart). Distinga a versão binária da versão lógica.
- Preserve a ordem dos valores de [MessageType](../lib/domain/entities/remote/message_types.dart). Ao mudar mensagens, confira [payload_limits](../lib/infrastructure/protocol/payload_limits.dart) e os [goldens do protocolo](../test/golden/protocol/README.md). O servidor anuncia `supportsChunkAck: false`.
- A interface usa contratos de [remote_operations](../lib/domain/services/remote_operations.dart). A codificação fica na infraestrutura. Consulte [o mapa de mensagens](../docs/onboarding/execucao_remota.md#protocolo) se o formato mudar.

**Testes** · [binary_protocol](../test/unit/infrastructure/protocol/binary_protocol_test.dart) · [capabilities_message_handler](../test/unit/infrastructure/socket/server/capabilities_message_handler_test.dart) · [envelope_golden](../test/golden/protocol/envelope_golden_test.dart)

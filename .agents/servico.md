# Serviço Windows e IPC

- Registro e estado do serviço passam por [windows_service_presence_probe](../lib/infrastructure/external/system/windows_service/windows_service_presence_probe.dart) e [windows_service_service](../lib/infrastructure/external/system/windows_service_service.dart). O serviço registrado, mesmo parado, ou de estado incerto mantém a UI administrativa.
- Para execução manual, siga [service_scheduler_proxy](../lib/application/services/service_scheduler_proxy.dart) → [ipc_service](../lib/infrastructure/external/system/ipc_service.dart) e confira o [admin_scheduler_endpoint](../lib/infrastructure/external/system/ipc/admin_scheduler_endpoint.dart). Para rejeição do processo, isole [ipc_peer_guard](../lib/infrastructure/external/system/ipc/ipc_peer_guard.dart).
- Após timeout, consulte o histórico antes de repetir. Cancele pelo identificador da tentativa. Preserve a separação entre [interface e executor](../docs/architecture/service-interface.md).

**Testes** · [windows_service_presence_probe](../test/unit/infrastructure/external/system/windows_service_presence_probe_test.dart) · [service_scheduler_proxy](../test/unit/application/services/service_scheduler_proxy_test.dart) · [ipc_peer_guard](../test/unit/infrastructure/external/system/ipc_peer_guard_test.dart)

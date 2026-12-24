# Agendamento local

- Para a próxima ocorrência, consulte `ScheduleCalculator` em [cron_parser](../lib/infrastructure/external/scheduler/cron_parser.dart). Para o disparo, busque `_checkSchedules` e `_runScheduleWithLock` em [scheduler_service](../lib/application/services/scheduler_service.dart).
- Preserve a distinção entre timer local e comando remoto. Confira [scheduler_execution_lock](../lib/application/services/scheduler/scheduler_execution_lock.dart) e [scheduler_watchdog](../lib/application/services/scheduler/scheduler_watchdog.dart) somente se alterar concorrência, progresso ou timeout.
- Se a falha ocorrer só com o serviço instalado, verifique a delegação por [IPC](servico.md). Política de execução no [ADR-001](../docs/adr/001-modelo-hibrido-scheduler.md).

**Testes** · [schedule_calculator](../test/unit/infrastructure/external/scheduler/schedule_calculator_test.dart) · [scheduler_service_local_timer_policy](../test/unit/application/services/scheduler_service_local_timer_policy_test.dart) · [scheduler_service](../test/unit/application/services/scheduler_service_test.dart)

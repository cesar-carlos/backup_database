# Firebird

- Para tipos aceitos, veja [firebird_supported_backup_types_rule](../lib/application/services/strategies/rules/firebird_supported_backup_types_rule.dart). O nível físico passa pela [firebird_backup_strategy_factory](../lib/application/services/strategies/firebird_backup_strategy_factory.dart). A implementação registrada é [firebird_backup_service](../lib/infrastructure/external/process/firebird_backup_service.dart).
- Para falhas do executável ou da cadeia de níveis, isole [firebird_cli_runner](../lib/infrastructure/external/process/firebird/firebird_cli_runner.dart) ou [firebird_nbackup_output_chain_check](../lib/core/utils/firebird_nbackup_output_chain_check.dart). Verifique `supportsFirebird` ao mudar a exposição remota.
- Limites das ferramentas no [ADR-014](../docs/adr/014-firebird-cli-assumptions.md). Use processos simulados nos testes.

**Testes** · [firebird_backup_service](../test/unit/infrastructure/external/process/firebird_backup_service_test.dart) · [firebird_nbackup_output_chain_check](../test/unit/core/utils/firebird_nbackup_output_chain_check_test.dart) · [schedule_dialog_firebird](../test/unit/presentation/widgets/schedules/schedule_dialog_firebird_test.dart)

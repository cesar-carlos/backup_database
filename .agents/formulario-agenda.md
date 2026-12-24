# Formulário de agendamento

- Comece pela seção afetada de [schedule_dialog](../lib/presentation/widgets/schedules/schedule_dialog.dart). Para valores iniciais e edição, veja [schedule_dialog_draft](../lib/presentation/widgets/schedules/schedule_dialog/schedule_dialog_draft.dart). Para texto, vá direto a [schedule_dialog_labels](../lib/presentation/widgets/schedules/schedule_dialog/schedule_dialog_labels.dart).
- Tipos disponíveis por banco ficam em [schedule_dialog_backup_type_rules](../lib/presentation/widgets/schedules/schedule_dialog/schedule_dialog_backup_type_rules.dart). Preserve a seleção válida ao trocar a configuração. Verifique o resultado entregue ao [scheduler_provider](../lib/application/providers/scheduler_provider.dart) se mudar a gravação.
- Para uma alteração visual, siga [interface desktop](../.cursor/rules/ui_ux_design.mdc).

**Testes** · [schedule_dialog_draft](../test/unit/presentation/widgets/schedules/schedule_dialog_draft_test.dart) · [schedule_dialog_labels](../test/unit/presentation/widgets/schedules/schedule_dialog_labels_test.dart) · [schedule_dialog_backup_type_rules](../test/unit/presentation/widgets/schedules/schedule_dialog_backup_type_rules_test.dart)

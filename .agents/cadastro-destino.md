# Cadastro de destinos

- Para o formulário, localize a seção específica do provedor em [destination_dialog](../lib/presentation/widgets/destinations/destination_dialog.dart). Para abrir e salvar uma edição, veja [destination_dialog_draft](../lib/presentation/widgets/destinations/destination_dialog/destination_dialog_draft.dart). Para testar acesso, isole [destination_dialog_connection_testers](../lib/presentation/widgets/destinations/destination_dialog/destination_dialog_connection_testers.dart).
- Verifique o estado no [destination_provider](../lib/application/providers/destination_provider.dart) se o valor sumir após salvar. Separe erros de validação de falhas externas e preserve os campos na correção.
- Aplique [segurança](../.cursor/rules/security.mdc) ao tratar segredos. Para a etapa posterior de envio, consulte [entregas](entregas.md).

**Testes** · [destination_dialog_draft](../test/unit/presentation/widgets/destinations/destination_dialog_draft_test.dart) · [destination_dialog](../test/widget/presentation/widgets/destinations/destination_dialog_test.dart) · [destination_provider](../test/unit/application/providers/destination_provider_test.dart)

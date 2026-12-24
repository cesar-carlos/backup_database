# Dropbox

- Para arquivos pequenos, confira [dropbox_simple_uploader](../lib/infrastructure/external/dropbox/dropbox_simple_uploader.dart). Para envios em blocos, veja [dropbox_resumable_uploader](../lib/infrastructure/external/dropbox/dropbox_resumable_uploader.dart) e a sessão em [dropbox_persistent_upload](../lib/infrastructure/external/dropbox/dropbox_persistent_upload.dart).
- Após falha na finalização, confira [dropbox_upload_recovery](../lib/infrastructure/external/dropbox/dropbox_upload_recovery.dart) antes de reenviar. Separe recuperação de upload e exclusão por prazo em [dropbox_retention](../lib/infrastructure/external/dropbox/dropbox_retention.dart).
- Teste resposta perdida, cancelamento e recuperação após reinício com dados fictícios. Consulte [retomada de uploads](../docs/operations/server_and_transfers.md#dropbox-e-retomada-de-uploads).

**Testes** · [dropbox_finalization_recovery](../test/unit/infrastructure/external/dropbox/dropbox_finalization_recovery_test.dart) · [dropbox_cancel_rollback](../test/unit/infrastructure/external/dropbox/dropbox_cancel_rollback_test.dart) · [dropbox_retention](../test/unit/infrastructure/external/dropbox/dropbox_retention_test.dart)

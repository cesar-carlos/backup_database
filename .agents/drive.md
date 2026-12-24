# Google Drive

- Para envio, localize [google_drive_uploader](../lib/infrastructure/external/destinations/google_drive/google_drive_uploader.dart). Para sessão persistida ou resposta final perdida, consulte [google_drive_persistent_upload](../lib/infrastructure/external/destinations/google_drive/google_drive_persistent_upload.dart) e [google_drive_upload_recovery](../lib/infrastructure/external/destinations/google_drive/google_drive_upload_recovery.dart).
- Se a falha for na renovação, isole [google_auth_service](../lib/infrastructure/external/google/google_auth_service.dart). Para expiração de backups, altere apenas a política de [google_drive_retention](../lib/infrastructure/external/destinations/google_drive/google_drive_retention.dart) quando o problema for específico do Drive.
- Teste resposta ambígua sem duplicar o arquivo. Consulte [diagnóstico do Drive](../docs/operations/server_and_transfers.md#google-drive) para diferenciar falha de acesso e de envio.

**Testes** · [google_drive_upload_regression](../test/unit/infrastructure/external/destinations/google_drive_upload_regression_test.dart) · [google_drive_retention_regression](../test/unit/infrastructure/external/destinations/google_drive_retention_regression_test.dart) · [google_auth_refresh](../test/unit/infrastructure/external/google/google_auth_refresh_test.dart)

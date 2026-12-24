# Nextcloud e WebDAV

- Para resolução de caminho, consulte [nextcloud_webdav_utils](../lib/infrastructure/external/nextcloud/nextcloud_webdav_utils.dart). Para comunicação, comece em [nextcloud_http_client](../lib/infrastructure/external/nextcloud/nextcloud_http_client.dart). Para gravação e conferência, siga [nextcloud_uploader](../lib/infrastructure/external/nextcloud/nextcloud_uploader.dart) e [nextcloud_integrity_verifier](../lib/infrastructure/external/nextcloud/nextcloud_integrity_verifier.dart).
- Diferencie recurso inexistente, falha de permissão e erro de rede. Verifique a confirmação do upload antes de alterar [nextcloud_retention](../lib/infrastructure/external/nextcloud/nextcloud_retention.dart). Preserve a validação de certificados.

**Testes** · [nextcloud_webdav_utils](../test/unit/infrastructure/external/nextcloud/nextcloud_webdav_utils_test.dart) · [nextcloud_uploader_integrity](../test/unit/infrastructure/external/nextcloud/nextcloud_uploader_integrity_test.dart) · [nextcloud_error_message](../test/unit/infrastructure/external/nextcloud/nextcloud_error_message_test.dart)

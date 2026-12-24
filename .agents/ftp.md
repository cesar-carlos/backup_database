# FTP e FTPS

- Para a escolha entre retomar e reiniciar, veja [ftp_upload_offset_decision](../lib/infrastructure/external/destinations/ftp_upload_offset_decision.dart) e [ftp_uploader](../lib/infrastructure/external/destinations/ftp/ftp_uploader.dart). Para o resultado final, veja [ftp_integrity_verifier](../lib/infrastructure/external/destinations/ftp/ftp_integrity_verifier.dart). A limpeza de parciais fica em [ftp_retention](../lib/infrastructure/external/destinations/ftp/ftp_retention.dart).
- Preserve o fork em [packages/ftpconnect](../packages/ftpconnect/). Simule queda de conexão e confirme o conteúdo antes de considerar o envio concluído.
- A seção [FTP/FTPS](../docs/operations/server_and_transfers.md#ftpftps) descreve o comportamento operacional. Para a integração local, use o [ambiente de teste](../docs/onboarding/development.md#ftp-local).

**Testes** · [ftp_upload_offset_decision](../test/unit/infrastructure/external/destinations/ftp_upload_offset_decision_test.dart) · [ftp_resume_integrity](../test/unit/infrastructure/external/destinations/ftp_resume_integrity_test.dart) · [ftp_retention_partial](../test/unit/infrastructure/external/destinations/ftp_retention_partial_test.dart)

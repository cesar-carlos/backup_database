# Retenção e limpeza

- Em [scheduler_service](../lib/application/services/scheduler_service.dart), procure `_cleanOldBackupsForContext` e os pontos de chamada. Em [clean_old_backups](../lib/domain/use_cases/destinations/clean_old_backups.dart), confira o despacho por tipo. Para datas e grupos de arquivos, veja [retention_cutoff](../lib/core/utils/retention_cutoff.dart) e [backup_retention_artifacts](../lib/core/utils/backup_retention_artifacts.dart).
- Limpe apenas destinos confirmados. Adie a limpeza após cancelamento, timeout global ou contagem inconsistente. Preserve o original na execução local sem destinos quando `preserveOriginal` estiver ativo.
- Para arquivos temporários no início da execução, isole [temporary_backup_cleanup_service](../lib/infrastructure/cleanup/temporary_backup_cleanup_service.dart). Para a cadeia de logs Sybase, veja [compute_sybase_retention_protected_ids](../lib/domain/use_cases/backup/compute_sybase_retention_protected_ids.dart). Consulte [limpeza após o envio](../docs/operations/server_and_transfers.md#limpeza-após-o-envio).

**Testes** · [clean_old_backups](../test/unit/domain/use_cases/destinations/clean_old_backups_test.dart) · [retention_cutoff](../test/unit/core/utils/retention_cutoff_test.dart) · [temporary_backup_cleanup_service](../test/unit/infrastructure/cleanup/temporary_backup_cleanup_service_test.dart)

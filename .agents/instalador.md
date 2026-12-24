# Instalador e distribuição

- Configuração em [setup.iss](../installer/setup.iss) e montagem em [build_installer.py](../installer/build_installer.py). Para o serviço, confira [winsw_service.ps1](../installer/winsw_service.ps1). Para inicialização antiga, veja [migrate_startup_entries.ps1](../installer/migrate_startup_entries.ps1).
- Preserve dados, serviço do servidor e tarefa do cliente. Comece pelos testes de scripts com arquivos temporários. Não execute o instalador na máquina de desenvolvimento.
- Para preparação de versão, consulte [publicação e assinatura](../docs/install/release_guide.md) e [release_preflight.ps1](../scripts/release_preflight.ps1).

**Testes** · [setup_iss_parser](../test/unit/installer/setup_iss_parser_test.dart) · [winsw_migration](../test/unit/installer/winsw_migration_test.dart) · [update_installer_scripts](../test/unit/installer/update_installer_scripts_test.dart)

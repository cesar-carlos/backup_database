# Backup Database

[![codecov](https://codecov.io/gh/cesar-carlos/backup_database/graph/badge.svg)](https://codecov.io/gh/cesar-carlos/backup_database)

Aplicativo para Windows x64 que agenda backups de SQL Server, Sybase SQL Anywhere,
PostgreSQL e Firebird. Permite comprimir e verificar backups, definir retenção por
destino e receber notificações por e-mail.

[Baixar instalador](https://github.com/cesar-carlos/backup_database/releases) ·
[Guia de instalação](docs/install/installation_guide.md) ·
[Documentação completa](docs/README.md)

## Primeiro backup

1. Confira os [requisitos do Windows e do banco](docs/requirements.md).
   Instale as ferramentas do banco na máquina que executará os backups.
2. Escolha **Modo servidor** para executar backups nesta máquina ou
   **Modo cliente** para administrar um servidor já configurado.
3. No servidor, abra **Verificar Dependências** no menu Iniciar e confira o
   [PATH](docs/path_setup.md). Para PostgreSQL, valide também as ferramentas
   específicas do tipo de backup.
4. Cadastre e teste a conexão com o banco. Configure uma pasta local, FTP/FTPS,
   Google Drive, Dropbox ou Nextcloud/WebDAV como destino.
5. Em **Agendamentos**, associe o banco e os destinos, defina a recorrência e
   execute uma vez manualmente. Confira o histórico e o arquivo em cada destino.
6. Teste a restauração em um ambiente isolado antes de depender da rotina.

Se um destino falhar, confira quais cópias chegaram antes de repetir a execução.
O [guia de operação](docs/operations/server_and_transfers.md) explica como o
resultado de cada envio afeta a retenção e a limpeza dos temporários.

## Execução no Windows

Sem serviço instalado, a interface do servidor executa os agendamentos.
Para executar sem uma sessão aberta, selecione **Iniciar com o Windows** na
instalação do servidor ou use **Instalar como Serviço do Windows** depois.
Com o serviço registrado, a interface administra o executor mesmo quando ele
está parado. Consulte [interface e serviço](docs/architecture/service-interface.md).

| Tarefa | Onde consultar |
| --- | --- |
| Iniciar por linha de comando, localizar logs e conferir o serviço | [Instalação e diagnóstico](docs/install/installation_guide.md) |
| Configurar avisos | [E-mail via SMTP ou OAuth](docs/email/guia_funcionamento_notificacoes_email_smtp_oauth.md) |
| Atualizar uma instalação | [Atualização automática](docs/install/auto_update_setup.md) e [migração para WinSW](docs/install/winsw_migration.md) |

## Desenvolvimento

Para alterar um comportamento específico, procure o assunto no
[índice de implementações](.agents/README.md). Cada ficha indica onde começar,
o que preservar e quais testes exercitam o fluxo.

A CI usa Flutter 3.50.0 com Dart 3.14.0. Consulte o
[guia de desenvolvimento](docs/onboarding/development.md) para preparar o SDK,
o Visual Studio e o ambiente de testes. Na raiz do repositório, em PowerShell, execute

```powershell
flutter pub get
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test test/unit test/widget --reporter compact
```

Use `flutter run -d windows` em um ambiente de teste. A aplicação pode iniciar
agendamentos existentes. Execute testes e build do Windows em sequência no
mesmo checkout. Os [testes visuais do Widgetbook](widgetbook/README.md) são separados.

- [Arquitetura](docs/onboarding/architecture_overview.md) e [decisões técnicas](docs/adr/README.md)
- [Scripts e cobertura](scripts/README.md) e [testes de integração](test/scripts/README.md)
- [Gerar o instalador](installer/README.md) e [publicar uma versão](docs/install/release_guide.md)

## Suporte e licença

Ao [abrir uma issue](https://github.com/cesar-carlos/backup_database/issues),
informe versão, modo de execução, etapa e erro. Revise os
[cuidados com logs e credenciais](docs/security/logging-and-secrets.md)
antes de anexar arquivos. Não compartilhe senhas, tokens, chaves privadas ou o `.env`.

[Licença MIT](LICENSE)

# Implementações por tarefa

- Pelo assunto, use `rg -i 'termo' .agents/README.md` e escolha uma linha.
- Pelo arquivo, use `rg -l -F 'nome.dart' .agents/`. Se já souber a ficha,
  abra `.agents/<nome>.md` diretamente.
- Na ficha, localize o símbolo com `rg -n` e escolha o teste que cobre o ajuste.
  Acompanhe outras referências se a mudança atravessar um contrato ou se o
  teste apontar para outro fluxo.

## Execução no Windows

| Ajuste | Termos de busca |
| --- | --- |
| [Inicialização e modo de execução](inicio.md) | boot, server, client, instância única, mutex, argumentos |
| [Serviço Windows e IPC](servico.md) | WinSW, SCM, pipe, administrador, ServiceSchedulerProxy, UAC |
| [Agendamento local](agendamento.md) | scheduler, cron, timer, recorrência, watchdog, concorrência |
| [Formulário de agendamento](formulario-agenda.md) | ScheduleDialog, campos, rótulos, seleção de banco, tipo de backup |
| [Execução do backup](backup.md) | BackupOrchestratorService, histórico, progresso, compressão, cancelamento, scripts |
| [Retenção e limpeza](retencao.md) | retencao, expiração, temporários, preserveOriginal, CleanOldBackups |
| [Envio a destinos](entregas.md) | upload, DestinationOrchestrator, cópia local, envio parcial, reenvio |

## Bancos de dados

| Ajuste | Termos de busca |
| --- | --- |
| [Novo SGBD ou configuração de banco](sgbd.md) | DatabaseType, registro DI, estratégia, conexão, DatabaseConfigProviderBase |
| [SQL Server](sql-server.md) | sqlcmd, MSSQL, SQLServer, VERIFYONLY, backup de log |
| [Sybase SQL Anywhere](sybase.md) | dbbackup, dbvalid, replicação, truncamento, cadeia de logs |
| [PostgreSQL](postgres.md) | pg_dump, pg_basebackup, pg_verifybackup, WAL, slot |
| [Firebird](firebird.md) | gbak, nbackup, isql, nível físico, supportsFirebird |

## Destinos e autenticação

| Ajuste | Termos de busca |
| --- | --- |
| [FTP e FTPS](ftp.md) | ftpconnect, offset, FTP parcial, desconexão, retomada FTP |
| [Google Drive](drive.md) | GoogleDrive, upload retomável, renovação Google, retenção Drive |
| [Dropbox](dropbox.md) | chunks, content hash, rollback de upload, finalização Dropbox |
| [Nextcloud e WebDAV](nextcloud.md) | DAV, pasta remota, caminho codificado, integridade Nextcloud |
| [OAuth de destinos](oauth.md) | login no navegador, loopback, callback, sessão, token, headless |

## Cliente e servidor remoto

| Ajuste | Termos de busca |
| --- | --- |
| [Protocolo TCP e sessão](protocolo.md) | socket, handshake, autenticação, capabilities, wire, envelope, MessageType |
| [Execução remota e reconexão](remoto.md) | startBackup, runId, cancelar, RemoteSchedulesProvider, eventos, reconnect |
| [Fila remota e idempotência](fila.md) | queue, TTL, repetição de comando, idempotencyKey, deduplicação |
| [Cadastros remotos](cadastro-remoto.md) | CRUD, RemoteDatabaseConfigProvider, banco remoto, agenda remota, RPC |
| [Download e histórico de transferências](download.md) | staging, chunks, resume, FileTransferDao, RemoteFileTransferProvider, transferência remota |

## Interface e estado

| Ajuste | Termos de busca |
| --- | --- |
| [Páginas e navegação](interface.md) | UI, layout responsivo, dashboard, menu, rota, texto, idioma, l10n |
| [Componentes e tema](componentes.md) | widget, botão, diálogo, Fluent UI, acessibilidade, design system, tokens, Widgetbook, golden |
| [Janela e bandeja do Windows](janela.md) | tray, fechar, restaurar, minimizar, Mica, window_manager |
| [Providers e estado assíncrono](estado.md) | Provider, AsyncStateMixin, loading, dispose, notificação de estado, result_dart |
| [Cadastro de destinos](cadastro-destino.md) | DestinationDialog, pasta, campos de destino, teste de conexão |
| [Conexão ao servidor](conexao.md) | login remoto, ServerConnectionProvider, credencial do servidor, autenticação |

## Dados e integrações

| Ajuste | Termos de busca |
| --- | --- |
| [Persistência e repositórios](persistencia.md) | Drift, DAO, migração, schemaVersion, SQLite, cache, RepositoryGuard |
| [Dados da máquina e configuração](armazenamento.md) | MachineStorageLayout, ProgramData, AppData, ambiente, .env, perfil legado |
| [Credenciais e logs](seguranca.md) | segurança, segredo, senha, DPAPI, LoggerService, redação, diagnóstico |
| [Licenciamento e avaliação](licenca.md) | licença, trial, premium, CRL, revogação, Ed25519, chave, admin |
| [Notificações por e-mail](email.md) | SMTP, OAuth SMTP, email, destinatários, alerta, NotificationProvider |

## Manutenção do projeto

| Ajuste | Termos de busca |
| --- | --- |
| [Camadas e injeção de dependências](arquitetura.md) | arquitetura, DI, GetIt, contrato, service locator, imports, Freezed |
| [Atualização automática](atualizacao.md) | appcast, rollout, versão, auto update, download do instalador |
| [Instalador e distribuição](instalador.md) | Inno Setup, WinSW, setup.iss, release, assinatura, rollback, migração Windows |
| [Ambiente e validação](validacao.md) | SDK, Flutter, Dart, pub get, análise, testes, cobertura, build Windows, CI |
| [Documentação e regras](documentacao.md) | docs, Markdown, índice, contexto, AGENTS.md, rules, globs, Cursor |
| [Skills opcionais](skills.md) | Seleção de skill por tipo de tarefa |

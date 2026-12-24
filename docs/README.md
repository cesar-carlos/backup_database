# Documentação do Backup Database

Para instalar ou operar, escolha uma tarefa abaixo. Para **alterar código**,
use o [índice de implementações](../.agents/README.md) no repositório.
Uma busca como `rg -i 'nbackup' .agents/README.md` leva à ficha do Firebird.

## Instalar e operar

| Quero… | Consulte |
| --- | --- |
| Preparar o Windows e as ferramentas do banco | [Requisitos](requirements.md) · [Configurar o PATH](path_setup.md) |
| Escolher o modo, instalar e testar o primeiro backup | [Guia de instalação](install/installation_guide.md) |
| Executar sem sessão aberta ou administrar pelo Terminal Server | [Interface e serviço](architecture/service-interface.md) · [Migração para WinSW](install/winsw_migration.md) |
| Investigar falhas de envio, retenção e downloads | [Operação do servidor e transferências](operations/server_and_transfers.md) |
| Configurar notificações | [SMTP e OAuth](email/guia_funcionamento_notificacoes_email_smtp_oauth.md) |
| Atualizar o aplicativo | [Configuração](install/auto_update_setup.md) · [Testes de atualização](install/testing_auto_update.md) |
| Compartilhar um diagnóstico | [Logs e credenciais](security/logging-and-secrets.md) |
| Substituir uma chave de licenciamento exposta | [Rotação da chave](security/license-key-rotation.md) |

## Consultar detalhes por banco

Os [requisitos](requirements.md) indicam quais executáveis instalar.
Para investigar como o aplicativo gera e verifica os arquivos, consulte os guias por banco.

- [SQL Server](analise_implementacao_sql_server.md)
- [Sybase SQL Anywhere](analise_implementacao_sybase.md)
- [PostgreSQL](analise_implementacao_postgresql.md)
- Firebird — [limites das ferramentas](adr/014-firebird-cli-assumptions.md) e [teste operacional](notes/smoke_firebird_operacional.md)

## Desenvolver, testar e publicar

| Área | Referências |
| --- | --- |
| Ambiente local | [SDK, dependências, execução e validação](onboarding/development.md) |
| Organização do código | [Arquitetura](onboarding/architecture_overview.md) · [Decisões arquiteturais](adr/README.md) |
| Integrações | [Adicionar um SGBD](onboarding/adicionar_sgbd.md) · [Execução remota e protocolo](onboarding/execucao_remota.md) · [Licenciamento](onboarding/licenciamento.md) |
| Interface | [Design system](onboarding/design_system.md) · [Teste do Mica no Windows](notes/smoke_windows_mica_m14.md) |
| Distribuição | [Publicação e assinatura](install/release_guide.md) |

No repositório, consulte também os guias de [scripts](../scripts/README.md),
[testes de integração](../test/scripts/README.md), [Widgetbook](../widgetbook/README.md)
e [build do instalador](../installer/README.md). Essas pastas e `.agents/` ficam fora de
`docs/` e não acompanham a instalação do aplicativo.

## Histórico e manutenção

- [Notas de operação](notes/README.md) reúne os roteiros manuais. Os planos e
  auditorias datados estão no [arquivo histórico](notes/archive/README.md).
- O [guia de proteção do servidor FTP](ftp-server/ftp_servidor_hardening_guia_2026-03-01.md)
  registra o cenário de março de 2026. Para o comportamento atual do envio,
  consulte [transferências](operations/server_and_transfers.md).
- Preserve decisões aceitas e os caminhos antigos citados por elas. Registre
  mudanças de decisão em um novo [ADR](adr/README.md).

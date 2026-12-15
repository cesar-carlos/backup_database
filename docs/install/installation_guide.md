# Instalar e configurar o Backup Database no Windows

[Documentação](../README.md) · [Requisitos](../requirements.md) · [Configurar o PATH](../path_setup.md)

## 1. Escolher o modo de instalação

| Objetivo | Modo | Efeito de marcar **Iniciar com o Windows** em uma instalação nova |
| --- | --- | --- |
| Executar backups nesta máquina, com ou sem clientes remotos | **Modo servidor** | Registra o serviço `BackupDatabaseService` com WinSW. A conta padrão é `LocalSystem`. |
| Administrar um servidor já configurado | **Modo cliente** | Cria a tarefa `\BackupDatabase\MachineStartup` para abrir o cliente minimizado no logon. |

Para operar em uma única máquina, escolha **Modo servidor**. O serviço é opcional.
Sem ele, mantenha a aplicação em execução para que a interface processe os agendamentos.

## 2. Instalar

1. Confira os [requisitos](../requirements.md) e baixe
   `BackupDatabase-Setup-<versão>.exe` na [página de versões](https://github.com/cesar-carlos/backup_database/releases).
2. Execute o instalador como administrador. Escolha o modo e revise a pasta de
   instalação, os atalhos e a opção **Iniciar com o Windows**.
3. No servidor, avalie a opção de liberar a porta TCP **9527** para clientes
   remotos. Ela vem desmarcada. A comunicação local entre interface e serviço
   usa um canal nomeado do Windows e dispensa essa regra.
4. Conclua a instalação e abra o aplicativo pelo menu Iniciar no modo escolhido.

A regra opcional `Backup Database Remote Socket` vale para todos os perfis de
rede. Se o ambiente exigir restrições de origem ou perfil, mantenha a opção
desmarcada e use uma regra adequada à rede. Consulte o
[guia de execução remota](../onboarding/execucao_remota.md).

## 3. Validar o primeiro backup

No cliente, conecte-se ao servidor antes de administrar os backups.
Faça as verificações de ferramentas e permissões no servidor.

1. Abra **Verificar Dependências** no menu Iniciar. Confira também os
   [utilitários específicos da operação](../requirements.md).
2. Cadastre a conexão com o banco, teste e salve.
3. Configure um destino. Verifique se a conta que executará o backup consegue
   gravar nele, especialmente se for uma pasta de rede.
4. Em **Agendamentos**, selecione o banco, a conexão salva, o tipo de backup,
   a recorrência e os destinos.
5. Execute manualmente e confira o histórico e cada cópia entregue. Em caso
   de falha parcial, consulte as [regras de retenção](../operations/server_and_transfers.md).
6. Teste uma restauração em ambiente isolado. Depois, confira a primeira execução
   automática e, se configuradas, as [notificações por e-mail](../email/guia_funcionamento_notificacoes_email_smtp_oauth.md).

## 4. Conferir o serviço

Se escolheu **Iniciar com o Windows** no servidor, confira o estado antes de
tentar instalar o serviço novamente. No PowerShell, execute

```powershell
Get-Service -Name BackupDatabaseService
```

| Resultado | Próxima ação |
| --- | --- |
| `Running` | Confirme a execução no histórico e nos logs. |
| `Stopped` | Verifique os logs e inicie o serviço em **Serviços** do Windows. A interface administrativa não assume os agendamentos. |
| Serviço inexistente | Para executar sem sessão aberta, use **Instalar como Serviço do Windows** no menu Iniciar do servidor. |
| Acesso negado | Confira as permissões de consulta. Esse resultado não confirma a ausência do serviço. |

O instalador cria os atalhos de instalação e remoção do serviço apenas no
modo servidor. Para instalação manual, o script fica em
`tools\install_service.ps1` na pasta do aplicativo. Consulte
[interface e executor](../architecture/service-interface.md) para entender o
comportamento em sessões simultâneas ou quando o serviço não responde.

## Linha de comando

No PowerShell, entre na pasta de instalação. Escolha **um** dos comandos
conforme a tarefa. Ajuste o caminho se mudou a pasta no instalador.

```powershell
Set-Location 'C:\Program Files\Backup Database'
```

| Tarefa | Comando |
| --- | --- |
| Abrir o servidor | `.\backup_database.exe --mode=server` |
| Abrir o cliente | `.\backup_database.exe --mode=client` |
| Abrir minimizado | `.\backup_database.exe --minimized` |
| Solicitar um backup existente | `.\backup_database.exe --schedule-id=<UUID>` |

Substitua `<UUID>` pelo identificador do agendamento, sem os sinais de menor
e maior. Essa solicitação pode iniciar um backup real. Se a resposta demorar,
consulte o histórico antes de repetir o comando.

## Arquivos e diagnóstico

Os dados da máquina ficam em `%ProgramData%\BackupDatabase`, normalmente
`C:\ProgramData\BackupDatabase`. Os caminhos abaixo são relativos a essa pasta.

| Caminho | Conteúdo |
| --- | --- |
| `config\.env` | Configuração da máquina, com precedência sobre o arquivo empacotado |
| `data\backup_database.db` | Banco local da aplicação em modo servidor |
| `data\backup_database_client.db` | Banco local da aplicação em modo cliente |
| `logs\` | Registros de execução |
| `staging\backups\` | Cópias temporárias para transferência |
| `staging\updates\` | Arquivos de atualização |

- **Ferramenta ausente** — confira o [PATH do sistema](../path_setup.md) e a conta do executor.
- **Aplicativo não abre** — verifique o Visual C++ Redistributable, os logs e a
  existência de `backup_database.exe` na pasta escolhida.
- **Conexão ou upload bloqueado** — consulte o registro do antivírus ou firewall
  para identificar o processo, a origem e o destino antes de alterar regras.
- **Ícone antigo após atualizar** — feche o aplicativo antes de reinstalar.
  Se o ícone persistir, recrie o atalho pelo menu Iniciar ou execute `ie4uinit.exe -show`.

Revise os [cuidados com credenciais](../security/logging-and-secrets.md) antes
de compartilhar registros.

## Atualizar ou desinstalar

A [atualização automática](auto_update_setup.md) usa `AUTO_UPDATE_FEED_URL`.
No Windows Server 2012 e 2012 R2, atualize manualmente. Para atualização
silenciosa pelo serviço, confira o WinSW e os privilégios administrativos da
conta. Consulte a [migração de NSSM para WinSW](winsw_migration.md) e os
[testes de atualização](testing_auto_update.md).

O desinstalador remove o serviço, a tarefa de inicialização do cliente e a
regra de firewall criada pelo instalador. **A desinstalação silenciosa preserva
os dados da máquina, inclusive os logs.** Na desinstalação interativa, escolha
**Não** para manter a configuração para uma reinstalação. Escolher **Sim**
autoriza excluir toda a pasta `%ProgramData%\BackupDatabase`, incluindo bancos
locais, segredos, logs, configuração e arquivos temporários.

# Requisitos para executar o Backup Database

[Documentação](README.md) · [Instalação](install/installation_guide.md) · [Configurar o PATH](path_setup.md)

## Windows

- O instalador aceita Windows 8 ou Windows Server 2012 em diante, em x64.
  No Server 2012 e 2012 R2, use o instalador manual para atualizar.
  Consulte a [matriz de atualização](install/auto_update_setup.md).
- Use uma conta com privilégios de administrador para instalar, atualizar e
  alterar o PATH do sistema.
- O aplicativo requer o Visual C++ Redistributable 2015–2022 (x64).
  O instalador tenta instalá-lo se estiver ausente. O download pode exigir internet.

## Ferramentas do banco

Instale os utilitários na máquina que executa os backups. O instalador do
Backup Database não inclui os clientes dos bancos. Verifique as permissões
da conta que executa o aplicativo ou serviço e as credenciais usadas no banco.

| Banco e operação | Ferramentas no PATH |
| --- | --- |
| [SQL Server](analise_implementacao_sql_server.md) | `sqlcmd` |
| [Sybase SQL Anywhere](analise_implementacao_sybase.md) | `dbisql` e `dbbackup`. Para verificação, confira `dbvalid` e a alternativa `dbverify`. |
| PostgreSQL, conexão | `psql` |
| PostgreSQL, backup físico completo ou diferencial | `pg_basebackup` e, se habilitada a verificação, `pg_verifybackup` |
| PostgreSQL, backup de um banco (`fullSingle`) | `pg_dump` e, se habilitada a verificação, `pg_restore` |
| PostgreSQL, segmentos de log (WAL) | `pg_receivewal` |
| [Firebird](notes/smoke_firebird_operacional.md) | `gbak`, `nbackup`, `gstat` e `isql` |

No PostgreSQL, confira os [pré-requisitos de replicação, slots e manifestos](analise_implementacao_postgresql.md).
A verificação com `pg_restore -l` lê o catálogo do arquivo. Para validar a
recuperação dos dados, faça também uma restauração de teste.

No Firebird 2.5, 3.0 ou 4.0, confirme se os executáveis são compatíveis com
o servidor, especialmente em conexões remotas com WireCrypt.
Consulte os [limites das ferramentas Firebird](adr/014-firebird-cli-assumptions.md).

## Verificação no servidor

Abra **Verificar Dependências** no menu Iniciar ou execute no PowerShell
com o caminho padrão de instalação.

```powershell
powershell.exe -ExecutionPolicy Bypass -File "C:\Program Files\Backup Database\tools\check_dependencies.ps1"
```

O script procura ferramentas de vários bancos. Avalie os avisos conforme as
operações escolhidas. **O script não verifica `pg_dump`, `pg_restore` nem
`pg_receivewal`.** Para conferir esses executáveis, use

```powershell
Get-Command pg_dump.exe, pg_restore.exe, pg_receivewal.exe -All |
    Select-Object Name, Source
```

Se o comando não encontrar uma ferramenta necessária ou indicar outra versão,
[ajuste o PATH](path_setup.md). Depois, teste a conexão e execute um backup no
mesmo modo que será usado no agendamento.

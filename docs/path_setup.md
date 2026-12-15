# Configurar o PATH no Windows

[Documentação](README.md) · [Requisitos por banco](requirements.md) · [Instalação](install/installation_guide.md)

Quando o aplicativo não encontra uma ferramenta, confira o PATH da máquina
que executa o backup. Se o serviço estiver instalado, uma alteração apenas
no perfil do usuário pode não chegar à conta do serviço.

## 1. Localizar os executáveis

Consulte os [requisitos por operação](requirements.md) e procure o arquivo
`.exe` no Explorador. Copie o caminho da pasta que contém o arquivo.
Os exemplos abaixo variam conforme a versão e a instalação.

| Banco | Exemplo de pasta |
| --- | --- |
| SQL Server | `C:\Program Files\Microsoft SQL Server\Client SDK\ODBC\170\Tools\Binn` |
| Sybase SQL Anywhere | `C:\Program Files\SAP\SQL Anywhere 17\Bin64` |
| PostgreSQL | `C:\Program Files\PostgreSQL\16\bin` |
| Firebird | `C:\Program Files\Firebird\Firebird_4_0` ou `C:\Program Files\Firebird\Firebird_2_5\bin` |

## 2. Adicionar a pasta ao PATH do sistema

Escolha um dos métodos. Ambos exigem permissão de administrador.

**Pela interface do Windows**

1. Abra **Configurações avançadas do sistema**.
2. Na aba **Avançado**, abra **Variáveis de Ambiente**.
3. Em **Variáveis do sistema**, edite **Path**.
4. Adicione a pasta como uma nova entrada e preserve as existentes.
5. Confirme as alterações em todas as janelas.

**Pelo PowerShell**

Substitua o exemplo pelo caminho encontrado na primeira etapa. O comando
confere se a pasta existe e evita acrescentar a mesma entrada duas vezes.

```powershell
$pasta = 'C:\Program Files\PostgreSQL\16\bin'
if (-not (Test-Path -LiteralPath $pasta -PathType Container)) {
    throw "Pasta inexistente: $pasta"
}
$atual = [Environment]::GetEnvironmentVariable('Path', 'Machine')
if (($atual -split ';') -notcontains $pasta) {
    [Environment]::SetEnvironmentVariable('Path', "$atual;$pasta", 'Machine')
}
```

Evite reconstruir o PATH do sistema com `setx` a partir de `$env:Path`.
O ambiente do processo pode incluir entradas do usuário.

## 3. Confirmar qual versão será usada

Abra um novo PowerShell pelo menu Iniciar e substitua `pg_dump.exe` pela
ferramenta que deseja conferir.

```powershell
Get-Command pg_dump.exe -All | Select-Object Name, Source
pg_dump.exe --version
```

Se houver várias versões, confira qual aparece primeiro e ajuste a ordem
das pastas com cuidado. Outros programas podem depender da versão atual.

Reabra o aplicativo e repita **Verificar Dependências**. Se a execução for
por serviço, aguarde o término de backups ativos antes de reiniciá-lo.
Confirme nos logs se o executor passou a encontrar a ferramenta. Se apenas o
terminal funcionar, confira o PATH do sistema e as permissões da conta do serviço.

## Variáveis do aplicativo

O PATH serve para localizar executáveis. As opções de execução, como
`BACKUP_DATABASE_MAX_PARALLEL_UPLOADS`, são configuradas separadamente.
Consulte os parâmetros de [log do PostgreSQL](analise_implementacao_postgresql.md)
e de [atualização automática](install/auto_update_setup.md).

# Visao geral da arquitetura

O **backup_database** segue **Clean Architecture** com **DDD**, com
codigo organizado **por camada (layer-first)** — decisao **ADR-005**
(`docs/adr/005-layer-first-code-organization.md`).

## Fluxo de dependencias

Setas indicam **“depende de”** (codigo de cima usa abstracoes e tipos
das camadas abaixo).

```mermaid
flowchart TB
  subgraph presentation["presentation"]
    P["Pages, widgets, providers de UI"]
  end
  subgraph application["application"]
    A["Services de aplicacao, providers de orquestracao, DTOs"]
  end
  subgraph domain["domain"]
    D["Entidades, value objects, interfaces de repositorio/servico, use cases"]
  end
  subgraph infrastructure["infrastructure"]
    I["Implementacoes: Drift, socket, processos externos, HTTP"]
  end
  subgraph core["core / shared"]
    C["DI, tema, utils, constantes compartilhadas"]
  end
  presentation --> application
  presentation --> domain
  presentation --> C
  application --> domain
  application --> C
  infrastructure --> domain
  infrastructure --> C
  domain --> C
```

## Regras de import (resumo)

| De / Para | `domain` | `application` | `infrastructure` | `presentation` |
| --- | --- | --- | --- | --- |
| `domain` | sim | nao | nao | nao |
| `application` | sim | sim | nao | nao |
| `infrastructure` | sim | nao | sim | nao |
| `presentation` | sim | sim | nao | sim |

O [verificador](../../tools/check_project_rules.dart) aplica a matriz às
diretivas Dart das quatro camadas. Execute `dart tools/check_project_rules.dart`
na raiz. Veja as [regras de arquitetura](../../.cursor/rules/clean_architecture.mdc)
e de [operação](../../.cursor/rules/project_specifics.mdc).

Os providers recebem [contratos de operações remotas](../../lib/domain/services/remote_operations.dart).
Os tipos ficam em `lib/domain/entities/remote/` e a infraestrutura traduz as
mensagens do protocolo. O [BootRuntime](../../lib/core/di/boot_runtime.dart)
reúne as dependências concretas usadas antes do registro no GetIt ou ao
encerrar parcialmente o aplicativo.

## Onde aprofundar

| Topico | Documento |
| --- | --- |
| SDK, dependencias e validacao local | [development.md](development.md) |
| Separacao entre interface e servico Windows | [Interface e executor](../architecture/service-interface.md) |
| Evolucao de temas e plugins desktop no Flutter 3.50 | [ADR-018](../adr/018-flutter-350-desktop-and-goldens.md) |
| Ports genericos por SGBD | `docs/adr/004-generic-hexagonal-ports-sgbds.md` |
| Design system / tema | `docs/adr/009-design-system-themeextension-composition.md` |
| Helpers obrigatorios (repos, providers, bytes, …) | `.cursor/rules/architectural_patterns.mdc` |
| Novo motor de banco (passo a passo) | [adicionar_sgbd.md](adicionar_sgbd.md) |
| Widgets e tokens | [design_system.md](design_system.md) |
| Licenciamento (cadeia, env, revogação) | [licenciamento.md](licenciamento.md) |
| Execucao remota / protocolo socket | [execucao_remota.md](execucao_remota.md) |
| Indice de ADRs | [../adr/README.md](../adr/README.md) |

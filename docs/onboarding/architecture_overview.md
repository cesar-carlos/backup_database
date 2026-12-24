# Arquitetura do Backup Database

Para corrigir uma funcionalidade, procure o assunto no
[índice de implementações](../../.agents/README.md). Este guia descreve
as dependências comuns às funcionalidades.

## Fluxo de dependências

O projeto organiza o código por camada, conforme o
[ADR-005](../adr/005-layer-first-code-organization.md).
Cada seta indica uma dependência permitida. A composição em `core/di/`
instancia os tipos concretos e fica fora deste diagrama.

```mermaid
flowchart TB
  subgraph presentation["presentation"]
    P["Pages, widgets, providers de UI"]
  end
  subgraph application["application"]
    A["Serviços de aplicação, providers de orquestração, DTOs"]
  end
  subgraph domain["domain"]
    D["Entidades, value objects, contratos, casos de uso"]
  end
  subgraph infrastructure["infrastructure"]
    I["Implementações: Drift, socket, processos externos, HTTP"]
  end
  subgraph core["core / shared"]
    C["Tipos e utilitários compartilhados"]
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

## Onde conectar uma dependência

- Defina o contrato no domínio. A aplicação recebe apenas as operações que
  usa. A infraestrutura implementa contratos e traduz dados externos.
- Registre as implementações nos módulos de [DI](../../lib/core/di/).
  O [service locator](../../lib/core/di/service_locator.dart) tem sequências
  distintas para UI e serviço. Para inicialização anterior ao GetIt ou
  encerramento parcial, veja [BootRuntime](../../lib/core/di/boot_runtime.dart).
- Na [composição dos providers](../../lib/core/di/presentation_module.dart),
  `ConnectionManager` implementa os [contratos remotos](../../lib/domain/services/remote_operations.dart).
  Os tipos compartilhados ficam em [domain/entities/remote](../../lib/domain/entities/remote/).
  Mensagens, sockets e Drift ficam na infraestrutura.

A [matriz de imports](../../.cursor/rules/clean_architecture.mdc) é verificada
por `dart tools/check_project_rules.dart`. Confira também os testes de quem
implementa e de quem consome o contrato.

## Decisões por assunto

- [Interface administrativa e executor](../architecture/service-interface.md)
- [Contratos genéricos de SGBD](../adr/004-generic-hexagonal-ports-sgbds.md)
- [Entidades e DTOs com Freezed](../adr/006-freezed-for-entities-and-dtos.md)
- [Temas e testes visuais](../adr/018-flutter-350-desktop-and-goldens.md)
- [Índice de ADRs](../adr/README.md)

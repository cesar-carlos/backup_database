# Regras do Backup Database

Pesquise o assunto no [índice de implementações](../../.agents/README.md).
Use esta tabela para escolher uma regra quando a ficha não cobrir a dúvida.
Só o [índice global](rules_index.mdc) se aplica a todas as tarefas.

## Quando cada regra se aplica

| Regra | Escopo | Decisão principal |
| --- | --- | --- |
| [Índice global](rules_index.mdc) | Sempre | Escopo, credenciais e validação |
| [Git](git.mdc) | Antes de alterar Git ou PRs | Autorizações, revisão do diff e publicação |
| [Manutenção](general_rules.mdc) | Fontes e testes Dart do aplicativo, ferramentas e Widgetbook | Reuso, comentários e revisão |
| [Estilo](coding_style.mdc) | Dart e configuração de pacotes | Análise, formatação, geração e erros |
| [Null safety](null_safety.mdc) | Por assunto | Ausência, validação e conversões |
| [Camadas](clean_architecture.mdc) | `lib/` | Direção dos imports e injeção de dependências |
| [Operação](project_specifics.mdc) | Inicialização, execução, integrações, instalador e CI | Serviço, backup, retenção e dados |
| [Widgets](flutter_widgets.mdc) | Widgets, páginas, providers e Widgetbook | Estado, composição e ciclo de vida |
| [Interface](ui_ux_design.mdc) | Páginas, widgets, janela, tema, tokens e Widgetbook | Fluent UI, janelas e acessibilidade |
| [Testes](testing.mdc) | Testes, scripts de teste e workflow de validação | Isolamento, regressões e execução |
| [Padrões do projeto](architectural_patterns.mdc) | Por assunto | Helpers, revisão e contratos específicos |
| [SOLID](solid_principles.mdc) | Por assunto | Revisão de serviços, interfaces e responsabilidades |
| [Segurança](security.mdc) | Aplicativo, testes, scripts, instalador e CI | Credenciais, criptografia e registros |
| [Desempenho](performance.mdc) | Por assunto | Memória, concorrência, consultas e interface |

## Como consultar os padrões do projeto

Vá direto ao arquivo e à seção abaixo. O [índice numérico](architectural_patterns.mdc)
preserva as referências dos ADRs.

| Mudança | Seções |
| --- | --- |
| Repositório ou provider | [1 e 2](patterns_state.mdc) |
| Bytes, permissões, artefatos e cores | [3 a 3d](patterns_helpers.mdc) |
| Notificadores | [4](patterns_helpers.mdc) |
| Falhas recorrentes, nomes e revisão | [5 a 7](patterns_review.mdc) |
| Componente compartilhado, tokens e acessibilidade | [8](patterns_design.mdc), com checklist em 8.5 |
| SGBD, estratégia ou registro na DI | [9](patterns_sgbd.mdc) |
| Licenças, revogação, segredos e rotação de chaves | [10](patterns_licensing.mdc), com checklist em 10.11 |

## Manutenção das regras

- Use `alwaysApply: true` somente para o índice global. Nas regras por arquivo,
  use `alwaysApply: false` e `globs` relativos à raiz, separados por vírgula.
  Nas regras por assunto, descreva a tarefa em `description` e omita `globs`.
- Para testar o escopo, compare um widget, um repositório, um teste e um
  arquivo de documentação. Uma mudança só em Markdown dispensa as regras Dart.
- Confira os comandos em [test.yml](../../.github/workflows/test.yml) e as
  dependências no [pubspec](../../pubspec.yaml). Preserve nomes de arquivos
  e números de seção citados por código, testes, guias e ADRs.
- Mantenha cada orientação em uma regra principal. Ao aproveitar exemplos de
  skills externas, adapte-os à arquitetura, às bibliotecas e à versão do SDK
  adotadas aqui.

## Validação local

Execute `dart tools/check_project_rules.dart` na raiz para validar os
metadados, os links, os índices de regras e implementações, exemplos de
escopo e as dependências entre camadas. O workflow de testes executa a mesma
verificação. Para exercitar os casos de falha, use `flutter test test/unit/architecture`.
Consulte a lista de [skills opcionais](../../.agents/skills.md) conforme a tarefa.

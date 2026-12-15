# Regras do Backup Database

As regras acompanham a arquitetura e as ferramentas deste repositório.
Comece pelo [índice global](rules_index.mdc). Consulte o
[guia de desenvolvimento](../../docs/onboarding/development.md) para preparar
o ambiente e o [índice da documentação](../../docs/README.md) para operar o produto.

## Quando cada regra se aplica

| Regra | Escopo | Decisão principal |
| --- | --- | --- |
| [Índice global](rules_index.mdc) | Sempre | Escopo, credenciais, Git e publicação |
| [Manutenção](general_rules.mdc) | Fontes e testes Dart do aplicativo, ferramentas e Widgetbook | Reuso, comentários e revisão |
| [Estilo](coding_style.mdc) | Dart e configuração de pacotes | Análise, formatação, geração e erros |
| [Null safety](null_safety.mdc) | Dart | Ausência, validação e conversões |
| [Camadas](clean_architecture.mdc) | `lib/` | Direção dos imports e injeção de dependências |
| [Operação](project_specifics.mdc) | Aplicativo, instalador, runner, manifesto e workflows | Serviço, backup, retenção e dados |
| [Widgets](flutter_widgets.mdc) | Apresentação, providers da aplicação e Widgetbook | Estado, composição e ciclo de vida |
| [Interface](ui_ux_design.mdc) | Apresentação, tema, tokens e Widgetbook | Fluent UI, janelas e acessibilidade |
| [Testes](testing.mdc) | Testes, scripts de teste e workflow de validação | Isolamento, regressões e execução |
| [Padrões do projeto](architectural_patterns.mdc) | Por assunto | Helpers, revisão e contratos específicos |
| [SOLID](solid_principles.mdc) | Por assunto | Revisão de serviços, interfaces e responsabilidades |
| [Segurança](security.mdc) | Aplicativo, testes, scripts, instalador e CI | Credenciais, criptografia e registros |
| [Desempenho](performance.mdc) | Aplicativo Dart | Memória, concorrência, consultas e interface |

## Como consultar os padrões do projeto

Em [padrões arquiteturais](architectural_patterns.mdc), procure o número
da seção conforme a mudança.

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
metadados, os links, o índice, exemplos de escopo e as dependências entre
camadas. O workflow de testes executa a mesma verificação. Para exercitar
os casos de falha, use `flutter test test/unit/architecture`.
Consulte [AGENTS.md](../../AGENTS.md) para escolher skills conforme a tarefa.

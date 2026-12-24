# Design system

Para um ajuste pontual, consulte [componentes e testes](../../.agents/componentes.md)
ou [páginas e navegação](../../.agents/interface.md). Para criar um componente,
siga a [seção 8](../../.cursor/rules/patterns_design.mdc). A decisão de composição
está no [ADR-009](../adr/009-design-system-themeextension-composition.md).

## Temas na versao atual

Com Flutter 3.50 e Fluent UI 4.17, os tipos Material sao importados de
`package:material_ui/material_ui.dart`. Evite misturar esses tipos com os
de `package:flutter/material.dart`, inclusive em testes e localizacoes.

`context.colors` / `context.appSemanticColors` preserva a API dos componentes:
com um `FluentTheme`, escolhe a paleta light/dark pelo `brightness`; sem Fluent,
busca a `ThemeExtension<AppSemanticColors>` no tema Material. Nao registre
`extensions` em `FluentThemeData`, pois a API atual nao oferece esse campo.
O fallback sem extensao Material e a paleta light.

O [ADR-018](../adr/018-flutter-350-desktop-and-goldens.md) registra a evolucao
dos ADRs 009 e 011 sem alterar o historico dessas decisoes.

## Onde esta o codigo

| Area | Caminho |
| --- | --- |
| Tokens (spacing, radius, motion, breakpoints, …) | `lib/core/theme/tokens/` |
| Barrel dos tokens | `lib/core/theme/tokens/tokens.dart` |
| Export agregado do tema | `lib/core/theme/theme.dart` |
| Cores semanticas (tema) | `lib/core/theme/extensions/app_semantic_colors.dart` |
| Paleta de marca / identidade | `lib/core/theme/tokens/app_palette.dart` |
| Atomos de referencia | `lib/presentation/widgets/atoms/` (`AppCard`, `AppButton`, …) |
| Moléculas / organismos | `lib/presentation/widgets/molecules/`, `…/organisms/` |
| Barrel legado (reexport) | `lib/presentation/widgets/common/common.dart` |

## Catalogo de tokens (referencia)

Valores exatos estao no codigo-fonte; aqui a intencao de uso.

| Token | Papel |
| --- | --- |
| `AppSpacing` | Escala `xs`–`xxl`, `paddingXs`–`paddingLg`, `gapXs`–`gapLg` |
| `AppRadius` | Raios `sm`–`pill` e `BorderRadius` `circularSm` / `Md` / `Lg` |
| `AppElevation` | Profundidade numerica para sombras (ex. blur/offset) |
| `AppDuration` | `fast`, `normal`, `slow` para transicoes |
| `AppCurves` | Curvas padrao de animacao |
| `AppBreakpoints` | Larguras `compact` (900) / `medium` / `wide`; janela minima 800×600 |
| `AppDensity` | Enum com `spacingMultiplier` e `targetSize` por densidade (default compact) |
| `AppTargetSize` | `minimum` (24), `desktop`/`comfortable` (32), `spacious` (36) |
| `AppDialogConstraints` | `maxWidth`/`maxHeight` de dialogos limitados ao viewport |
| `AppZIndex` | Inteiros nomeados para empilhar overlays |

## Criar um widget novo

1. Importar `package:backup_database/core/theme/theme.dart` (ou
   `tokens/tokens.dart` + extension de semanticas, conforme a camada).
2. Substituir `SizedBox(height: 16)` por gaps/padding de `AppSpacing`;
   evitar `BorderRadius.circular(8)` solto — usar `AppRadius`.
3. Estado de UI (erro, sucesso): `context.colors.danger`,
   `context.colors.success`, etc.
4. Cor de marca ou cor fixa de identidade (tipo de banco): `AppPalette`.
5. Para janela estreita: `context.isCompactWindow` (e afins) em vez de
   `MediaQuery.sizeOf(context).width < 900` espalhado.
6. No primeiro doc-comment do widget publico em `widgets/atoms/`,
   `widgets/molecules/` ou `widgets/organisms/`, indicar nivel **Atom** /
   **Molecule** / **Organism** quando fizer sentido.

## CI guard (atoms / molecules / organisms)

```bash
dart run tools/design_system_guard.dart --fail-on-findings --enforce-target-size
```

## Slot pattern (exemplo mental)

Em vez de `bool comIcone`, `bool carregando` multiplicados:

- Parametros `Widget? leading`, `Widget? trailing`.
- Factories ou construtores nomeados para casos frequentes
  (`AppButton.icon`, `AppButton.loading`).

Ver implementacao em `app_button.dart`.

## Checklist de acessibilidade (novo componente)

- [ ] Alvo clicavel custom com area minima proxima de
      `AppTargetSize.desktop` (32) e nunca abaixo de
      `AppTargetSize.minimum` (24).
- [ ] Botao ou acao so-icone: `Semantics(label: …)` (ou controle Fluent
      equivalente).
- [ ] Texto de erro ou critico: cor semantica (`context.colors`) e
      contraste aceitavel em light e dark.
- [ ] Foco/teclado: fluxo desktop nao quebrado (tab order, ` autofocus`
      apenas quando fizer sentido).

## Testes

- Catalogo e goldens por use case: [Widgetbook](../../widgetbook/README.md).
  A captura atual usa light/comfortable; valide dark tambem nos testes de tema.
- Regressao visual: `test/golden/widgets/common/design_system_atoms_golden_test.dart`
  e imagens em `test/golden/widgets/common/goldens/`.
- Acessibilidade: `test/widget/presentation/widgets/common/design_system_accessibility_test.dart`
  (`ensureSemantics`, `meetsGuideline` para alvos e contraste).

# Backup Database

Leia as [regras globais](.cursor/rules/rules_index.mdc) antes de editar.
Use o [índice por tarefa](.cursor/rules/README.md) para selecionar as regras
específicas. Os caminhos dos `globs` são relativos à raiz do repositório.

## Antes de alterar código

- Confira `git status --short` e os testes do fluxo afetado. Preserve mudanças
  locais. Não crie commits ou publique alterações sem pedido explícito.
- Siga a [organização por camadas](.cursor/rules/clean_architecture.mdc).
  Verifique os contratos e os registros em `lib/core/di/`. Use Provider,
  GetIt, result_dart, Freezed e Drift conforme os exemplos do módulo.
- Para inicialização, serviço Windows, agendamento, retenção e transferências,
  consulte [operação](.cursor/rules/project_specifics.mdc). Preserve a identidade
  da execução e o executor único. Use arquivos temporários e bancos de teste.
- Aplique [segurança](.cursor/rules/security.mdc) ao tratar dados e
  [desempenho](.cursor/rules/performance.mdc) em fluxos de alto volume.
  Não execute o instalador ou backups reais para validar uma refatoração.

## Skills opcionais

Use apenas as skills disponíveis que correspondam à tarefa. Adapte os exemplos
às bibliotecas deste checkout e aos ADRs aceitos. Sem a skill, siga as regras
locais e o [guia de desenvolvimento](docs/onboarding/development.md).

| Tarefa | Skills |
| --- | --- |
| Fronteiras e injeção | `flutter-apply-architecture-best-practices` |
| Layout de desktop | `flutter-build-responsive-layout`, `flutter-fix-layout-issues` |
| Testes com flutter_test e mocktail | `dart-add-unit-test`, `flutter-add-widget-test`, `flutter-add-integration-test` |
| Cobertura e análise | `dart-collect-coverage`, `dart-run-static-analysis` |
| Falhas e dependências | `dart-fix-runtime-errors`, `dart-resolve-package-conflicts` |
| JSON, localização e rotas | `flutter-implement-json-serialization`, `flutter-setup-localization`, `flutter-setup-declarative-routing` |
| Documentação Dart solicitada | `dart-write-documentation`, `dart-use-doc-examples` |

## Validação

Execute na raiz depois de `flutter pub get`. Comece pelos testes afetados.
Para alterações transversais, rode em sequência.

```powershell
dart tools/check_project_rules.dart
dart format --output=none --set-exit-if-changed lib test tools
flutter analyze
flutter test test/unit test/widget --reporter compact
```

Para UI, Widgetbook, integração e Windows, siga os cenários específicos de
[testes](.cursor/rules/testing.mdc) e o [workflow](.github/workflows/test.yml).
Execute o build Windows separado dos testes no mesmo checkout. Relate falhas
e verificações pendentes.

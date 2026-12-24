# Ambiente de desenvolvimento e validação

Para um ajuste em um checkout pronto, procure o fluxo no
[índice de implementações](../../.agents/README.md). Para instalar o produto,
veja os [requisitos operacionais](../requirements.md).

## SDK e dependências

- A [CI](../../.github/workflows/test.yml) usa Flutter **3.50.0**.
  Confira os limites de Flutter e Dart no [pubspec](../../pubspec.yaml).
  Use o Dart fornecido pelo Flutter.
- Para compilar no Windows, instale o Visual Studio com ferramentas C++
  para desktop e o Windows SDK. As verificações usam Python 3 e PowerShell.
  A geração do instalador também exige Inno Setup.
- Versione os lockfiles da raiz, de `widgetbook/` e de `packages/ftpconnect/`.
  Preserve o fork local do FTP com suas correções de retomada, cancelamento
  e timeouts.

Na raiz do repositório, em PowerShell, prepare o checkout.

```powershell
flutter --version
flutter doctor -v
flutter pub get
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
dart run build_runner build --delete-conflicting-outputs
```

## Execução local

Execute `flutter run -d windows` apenas em ambiente de teste. O aplicativo
pode disparar agendamentos existentes. Para testar a janela e a bandeja,
use o [teste nativo isolado](#janela-e-bandeja-nativas).

Para alternar entre os modos em depuração, defina `DEBUG_APP_MODE=server`
ou `DEBUG_APP_MODE=client` no `.env` da raiz e reinicie a aplicação.
Os argumentos `--mode=server` e `--mode=client` têm precedência sobre essa
variável. Consulte o [guia de instalação](../install/installation_guide.md)
para localizar a configuração da máquina instalada.

## Compatibilidade dos pacotes

Antes de atualizar, execute `flutter pub outdated` na raiz e em `widgetbook/`.
Confira os lockfiles separadamente. A resolução atual tem estas restrições.

| Dependência | Versão resolvida | Motivo |
| --- | --- | --- |
| `desktop_webview_window` | 0.3.2 | `oauth2_client` 4.3.3, via `flutter_web_auth_2`, exige a linha 0.3.x |
| `coverage` | 1.15.1 | A linha 1.16 exige `cli_util` 0.6, incompatível com `flutter_launcher_icons` 0.14.4 |
| `build_runner` no Widgetbook | 2.16.1 | `widgetbook_generator` 3.24 limita `analyzer` a <14 e `build` a 4.x |

O gerador do Widgetbook pode avisar que seu analisador antecede a linguagem
Dart 3.14. Confira a geração no próprio pacote antes de mudar versões.
Para Material e Fluent UI, consulte [temas](design_system.md#temas-na-versao-atual).
Para Window Manager e Tray Manager, veja [janela e bandeja](../../.agents/janela.md).

## Validação local

| Alteração | Primeira verificação |
| --- | --- |
| Documentação | Confira referências, títulos e instruções do trecho alterado. Rode `python scripts/scan_encoding.py`. |
| Fichas, regras ou seus índices | `dart tools/check_project_rules.dart` após `flutter pub get`. Se mudar o verificador, inclua `dart analyze tools/check_project_rules.dart` e `flutter test test/unit/architecture`. |
| Código Dart | Comece por `flutter test <arquivo>`. Confira a formatação dos arquivos alterados e rode `flutter analyze`. |
| Interface | Use os testes de widget da ficha. Para componentes compartilhados, confira tokens, acessibilidade e [goldens do Widgetbook](../../widgetbook/README.md). |

Para alterações transversais, execute as verificações abaixo na raiz, em
sequência. Testes e build Windows compartilham o manifesto de assets nativos.

```powershell
dart tools/check_project_rules.dart
dart format --output=none --set-exit-if-changed lib test tools
flutter analyze
dart run tools/generate_tokens.dart --check
dart run tools/design_system_guard.dart --fail-on-findings --enforce-target-size
python scripts/scan_encoding.py
flutter test test/unit test/widget --reporter compact
flutter build windows --release
```

O verificador de [regras](../../.cursor/rules/README.md) usa os pacotes de
desenvolvimento da raiz. No Windows, se apenas o launcher do Python estiver
disponível, substitua `python` por `py -3`. Nos testes de bloqueio entre
processos, a seleção entre os dois é automática.

A CI exige análise sem erros, avisos ou diagnósticos informativos.
A análise da raiz exclui `tools/` e `packages/ftpconnect/`. Verifique diretamente
o arquivo ou pacote afetado nesses diretórios.

## FTP local

Para simular o envio sem credenciais externas, execute em uma sessão de teste.

```powershell
$env:RUN_FTP_INTEGRATION = '1'
$env:RUN_FTP_REAL_INTEGRATION = '0'
flutter test test/integration/ftp_integration_test.dart
Remove-Item Env:RUN_FTP_INTEGRATION, Env:RUN_FTP_REAL_INTEGRATION
```

Esse modo ignora os cenários externos. O script
`test/scripts/run_ftp_integration_tests.py` habilita a integração real quando
`FTP_IT_*` está completo no `.env`. Use o comando acima para isolar o teste local.

## Janela e bandeja nativas

Em uma sessão desktop interativa do Windows, execute a partir da raiz.

```powershell
flutter run -d windows -t tools/desktop_plugin_smoke.dart
```

O teste verifica abertura, minimização, restauração e recriação do ícone.
Ele deixa o banco do aplicativo e os agendamentos inativos. O resultado esperado
é `DESKTOP_SMOKE_OK`, seguido de encerramento automático.

## Preflight de release

Ao alterar logs, credenciais ou licenciamento, execute também as
[regressões de segurança](../security/logging-and-secrets.md#validacao).
Use chaves descartáveis em pastas temporárias.

`scripts/release_preflight.ps1` oferece `Quick`, `Full` e `Installer`.
O modo `Full` executa testes unitários e de widgets e analisa o Widgetbook.
Execute os goldens e o teste nativo separadamente quando houver alterações
visuais ou nos plugins desktop. Veja o [guia de release](../install/release_guide.md).

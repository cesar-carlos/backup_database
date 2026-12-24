# Backup Database · Flutter para Windows

Leia as [regras globais](.cursor/rules/rules_index.mdc) antes de editar.
Se já estiverem no contexto, siga direto para o ajuste.

1. Busque o termo mais específico no
   [índice de implementações](.agents/README.md), por exemplo
   `rg -i 'drive' .agents/README.md`. Se já sabe o arquivo, use
   `rg -l -F 'nome.dart' .agents/`. Abra só a ficha correspondente.
2. Localize o símbolo e o teste indicados. Leia só os trechos relevantes.
   Amplie para outro fluxo se o contrato, um efeito ou uma falha o exigir.
   Sem ficha, procure o símbolo em `lib/` e `test/`. Histórico e ADRs ficam sob demanda.
3. Em `lib/`, respeite as [camadas](.cursor/rules/clean_architecture.mdc).
   Ao mudar execução, preserve executor único e identidade da tentativa.
   Isole banco, arquivos e serviços. Não rode instalador ou backups reais para validar.
4. Rode primeiro `flutter test <arquivo>` quando aplicável. Para mudanças
   transversais, siga a [validação local](docs/onboarding/development.md#validação-local).
   Para Markdown, confira links e conteúdo. Para regras e fichas, rode
   `dart tools/check_project_rules.dart`.

Consulte [regras específicas](.cursor/rules/README.md) e [skills](.agents/skills.md)
apenas conforme a tarefa. Em guias longos, localize a seção com `rg -n '^##' <guia>`.

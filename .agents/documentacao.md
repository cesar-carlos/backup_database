# Documentação e regras

- Para documentação de uso, localize a linha em [docs](../docs/README.md). Para instruções de agentes, edite a [ficha](README.md) afetada. Preserve os ADRs aceitos e os endereços antigos.
- Para criar uma ficha, use um arquivo Markdown curto aqui e uma linha pesquisável no índice. Aponte para a fonte, o teste e a restrição do fluxo. Evite copiar guias, listar arquivos gerados ou registrar o histórico da tarefa.
- Para regras do Cursor, veja [manutenção](../.cursor/rules/README.md#manutenção-das-regras). O [verificador](../tools/check_project_rules.dart) confere índices, caminhos e escopos. Rode `dart tools/check_project_rules.dart` e `python scripts/scan_encoding.py`.

**Testes** · [project_rules](../test/unit/architecture/project_rules_test.dart)

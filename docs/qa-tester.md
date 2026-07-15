# Agente 10 — QA/Tester: conhecimento, ingestão e MCP

Aprimoramento do **QA/Quality Engineer** da fábrica: base de conhecimento (RAG) de QA,
**acesso cruzado** às bases dos agentes 07/08/09 (o que ele testa), pipeline de ingestão
(PDF → ChromaDB) e consumo no pipeline. Reusa a infraestrutura dos agentes anteriores.

## Fontes e política de ingestão
Catálogo em `data/knowledge/qa/sources_manifest.jsonl` (gerado por `scripts/build_qa_corpus.py`):

| `ingestion` | O que acontece | Exemplos |
|---|---|---|
| `full_text` | Baixa/lê, extrai **página a página**, chunkeia e indexa | Syllabi **ISTQB**: CTFL v4.0.1 (78p→219 chunks), CTAL-TAE v2.0 (65p→152), CT-GenAI v1.0 (70p→175), STE v1.0 (105p→260) |
| `reference_only` | Indexa só um **cartão de citação** | Endpoints de download ISTQB, páginas de certificação (CTAL-TTA/CT-MAT/CT-AI), promptfoo, awesome-test-automation, awesome-qa-automation |

Total típico em `kb-10-qa-tester`: **~833 chunks** (17 resumos curados + 4 syllabi ISTQB +
9 cartões de citação). **Licença:** os syllabi ISTQB são de download livre e a ISTQB permite
reprodução com atribuição — por isso entram em texto integral com a fonte citada.

## Acesso cruzado (o QA testa a aplicação inteira)
O `qa-knowledge` tem `READABLE` = kb-07/08/09/10 + kb-shared, e o `_qa_builder` faz `kb_search`
em `kb-07` (contrato de API) no pipeline, citando essas fontes. Assim o QA planeja os testes a
partir do que os agentes 07/08/09 produziram.

## MCP `qa-knowledge` (`scripts/mcp_qa_knowledge_server.py`)
Wrapper fino sobre o builder genérico compartilhado. Ferramentas `qa_*` (busca citável com
leitura cruzada, filtro por framework, ingestão write-gated). Wired em
`.claude/mcps/10-qa-tester.json`.

## Semeadura
```bash
make seed-qa          # completo: baixa e ingere os syllabi ISTQB
make seed-qa-offline  # sem rede: corpus curado + cartões de citação
```
No `make up`, `scripts/bootstrap_knowledge.py` semeia `kb-10-qa-tester` no startup (só se vazia).

## Consumo no pipeline (agente 10)
`_qa_builder` (`src/factory/orchestration/agents/registry.py`): recupera de `kb-10`, faz leitura
cruzada de `kb-07`, preenche `test_plan`, `non_functional`, `test_design_techniques`,
`risk_based`, `automation`, `exit_criteria`, `verdict`, `applied_frameworks` e `references`, e
materializa `app/tests/test_app.py` + `app/docs/test-strategy.md` (estratégia baseada em risco).

## Contexto instalado
Skill `factory-qa-tester` (+14 skills e 6 tasks do pack como referências), 5 rules de QA
(quality-policy, test-code, quality-artifacts, ai-quality, collaboration), `specs/qa/`
(contratos JSON de test-strategy/defect/quality-assessment/release-decision + modelos de
quality/risk/test-levels + evals) e `templates/qa/`.

# Agente 12 — Reviewer: conhecimento, ingestão e MCP

Aprimoramento do **Reviewer / avaliador de agentes** da fábrica: base de conhecimento (RAG) de
avaliação de agentes, **leitura cruzada de TODAS as bases (05–11)**, pipeline de ingestão
(PDF → ChromaDB) e consumo no pipeline. Reusa a infraestrutura dos agentes anteriores.

## Fontes e política de ingestão
Catálogo em `data/knowledge/reviewer/sources_manifest.jsonl` (gerado por
`scripts/build_reviewer_corpus.py`):

| `ingestion` | O que acontece | Exemplos |
|---|---|---|
| `full_text` | Baixa/lê, extrai **página a página**, chunkeia e indexa | Surveys de **avaliação de agentes** e **LLM-as-judge** (arXiv), **G-Eval**, **Prometheus 2**, **NIST AI 100-1/600-1**, **NIST SP 800-218A**, **MITRE SAFE-AI** — 12 PDFs |
| `reference_only` | Indexa só um **cartão de citação** | OWASP GenAI/Agentic Top 10, blogs/docs Anthropic/OpenAI, frameworks de avaliação (Inspect/DeepEval/promptfoo/Ragas/TruLens/Phoenix), red-team (PyRIT/garak/AgentDojo), benchmarks (AgentBench/SWE-bench/tau-bench/WorkArena/AndroidWorld) |

Total típico em `kb-12-reviewer`: **~1498 chunks** (18 resumos curados + 12 PDFs full-text +
35 cartões de citação). **Licença:** arXiv (open access) e NIST/MITRE (domínio público/aberto)
em texto integral com fonte citada; blogs/docs de empresas só como citação.

## Leitura cruzada TOTAL (o Reviewer revisa todos)
O `reviewer-knowledge` tem `READABLE` = kb-05..11 + kb-12 + kb-shared, e o `_reviewer_builder`
faz `kb_search` em kb-05 (arquitetura), kb-10 (QA) e kb-11 (segurança) no pipeline, citando
essas fontes — avaliando o trabalho de cada agente contra a fonte.

## MCP `reviewer-knowledge` (`scripts/mcp_reviewer_knowledge_server.py`)
Wrapper fino sobre o builder genérico compartilhado. Ferramentas `reviewer_*` (busca citável
com leitura cruzada total, filtro por framework, ingestão write-gated). Wired em
`.claude/mcps/12-reviewer.json`.

## Semeadura
```bash
make seed-reviewer          # completo: baixa e ingere os PDFs arXiv/NIST/MITRE
make seed-reviewer-offline  # sem rede: corpus curado + cartões de citação
make seed-all               # semeia TODAS as bases (05..12) que estiverem vazias
```
No `make up`, `scripts/bootstrap_knowledge.py` semeia `kb-12-reviewer` no startup (só se vazia).

## Consumo no pipeline (agente 12)
`_reviewer_builder` (`src/factory/orchestration/agents/registry.py`): recupera de `kb-12`, faz
leitura cruzada de kb-05/10/11, aplica uma **rubrica ponderada de 9 dimensões** (task_fidelity,
factuality_grounding, safety_privacy_policy, contract_compliance, tool_trajectory,
completeness_clarity, uncertainty_escalation, efficiency, auditability), **verifica o grounding**
(quantos artefatos a montante citaram fontes), aplica **hard gates** de bloqueio e decide o
**Go-Live** com **risco residual**; materializa `app/docs/review-report.md` + o README final.

## Contexto instalado
Skill `factory-reviewer` (+8 skills, 6 subagentes revisores especialistas e refs de rubrica do
pack), 2 rules de revisão (review-governance, contracts), `specs/reviewer/` (config: default-rubric,
quality-gates, severity-matrix, risk-tiers, judge-calibration, routing, taxonomy; contracts JSON:
review-result/finding/release-gate/trajectory/...), `templates/reviewer/`.

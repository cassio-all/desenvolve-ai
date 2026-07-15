# Os 12 agentes

Cada agente é definido em `.claude/agents/` (papel, entradas/saídas, comunicação, memória,
MCP) e implementado como nó do grafo em `src/factory/orchestration/agents/registry.py`.

| # | Agente | Produz (artefato) | Lê de | Handoff → |
|---|--------|-------------------|-------|-----------|
| 01 | Intake | `intake-assessment` | submissão | 02 |
| 02 | Project Manager | `skills-plan` | 01 | 03,04,… |
| 03 | UX/UI | `ux-design` + `navigation-graph.json` | 01,02 | 05,07,08 |
| 04 | Business Analyst | `business-analysis` | 01,02 | 05 |
| 05 | Solution Architect | `solution-architecture` | 02,03,04 | 06,07,08,09 |
| 06 | Data Architect | `data-architecture` + `schema.sql` | 02,03,04,05 | 07,09 |
| 07 | API Designer | `api-contract` + `openapi.json` | 03,05,06 | 08,09 |
| 08 | Front-end Dev | `frontend-app` + `index.html` | 03,05,06,07 | 10,11 |
| 09 | Back-end Dev | `backend-app` + `main.py` | 02,05,06,07 | 10,11 |
| 10 | QA/Tester | `test-report` + `test_app.py` | todos | 12 |
| 11 | DevSecOps | `deploy` + `ci.yml`,`Dockerfile` | todos | 12 |
| 12 | Reviewer | `review-report` + `README.md` | todos | Consumo |

## Navegação opcional (NAV-OPT-001)

A navegação é **opcional** na submissão. No submit inferimos `navigation_mode`:

- **`user_provided`** — o usuário informou o fluxo/telas. O Intake avalia a navegabilidade
  (2º scorecard) como sempre; o 03 normaliza sem alterar a intenção.
- **`designed`** — navegação omitida. O Intake **adia** a navegabilidade (não a usa como
  falha; o BC sozinho governa o gate 01) e o **agente 03 desenha o fluxo** a partir do
  business case (telas ligadas ao domínio, não genéricas).

Em ambos os modos o 03 materializa `artifacts/navigation-graph.json` (entry, screens,
transitions, happy_path) — **fonte da navegação** para 05/07/08. Sem grafo válido, o 03
bloqueia (`needs_input`) e a engenharia não segue.

## Gates

- **01 Intake**: se `decision == needs_more_info`, **bloqueia** o pipeline (→ END) e
  devolve as lacunas ao solicitante. No modo `designed`, a navegação não conta como lacuna.
- **03 UX/UI**: bloqueia (`needs_input`) se o grafo de navegação for inválido (sem entry,
  < 2 telas, sem transições ou happy_path vazio).
- **12 Reviewer**: só aprova o **Go-Live** se QA passou e o deploy foi publicado; caso
  contrário, marca pendências.

## Memória por agente

Cada agente tem, isolado por `agent_id`:
- **long-term** (Postgres, `agent_memory`), **short-term** (Redis, TTL) e
- **RAG** (Chroma, coleção `kb-<agent-id>` + `kb-shared`).

Acessível no código via `AgentMemory(agent_id, project_id)` e, para o Claude Code, via o
servidor MCP `factory-memory` de cada agente (`.claude/mcps/<agent-id>.json`).

## Contrato de handoff

Cada nó devolve `artifacts` (append), `events` (append) e sinais de estado
(`blocked`, `app_url`, …). O estado compartilhado é `FactoryState`
(`orchestration/state.py`); artefatos de um agente são lidos pelos seguintes via
`_find(state, "<kind>")`.

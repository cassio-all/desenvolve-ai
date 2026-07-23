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

### Dual-gate de fidelidade (Journey Fidelity — ADR-005)

Além do modo de navegação, o Intake aplica um **dual-gate** para não transformar um texto que
não é produto numa aplicação falsa:

1. **Natureza da demanda** (`intake/classifier.py`): classifica a submissão em
   `product_bc | academic_case | news_pr | ambiguous` e grava `artifacts/intake-classification.json`.
   - `academic_case` / `news_pr` → **`needs_more_info`** (não segue 02+): não é business case de produto.
   - `ambiguous` **e** BC abaixo do corte → `needs_more_info` com checklist (não reescrever como produto).
2. **Soft-gate de jornada** (modo `designed`): a jornada precisa ser **derivável** — persona/ator
   + ≥3 passos de fluxo, **ou** `navigation_spec` fornecida, **ou** entidades de domínio
   (`data_spec`) das quais o 03 desenha o fluxo. Sem nenhuma evidência → `needs_more_info` com
   lacuna acionável. Um BC forte com domínio declarado (NAV-OPT-001) continua passando.

`user_provided` continua avaliado como antes (2º scorecard). Contratos, schemas alvo e o mapa de
fases (0→7) estão em [`docs/adr/ADR-005-journey-fidelity-gates.md`](adr/ADR-005-journey-fidelity-gates.md)
(Status: Proposed; fases 2–7 em andamento).

## Gates

- **01 Intake**: se `decision == needs_more_info`, **bloqueia** o pipeline (→ END) e
  devolve as lacunas ao solicitante. Bloqueia por **natureza** (não-produto/ambíguo), por
  **jornada não derivável** (modo `designed`) ou por nota abaixo do corte. No modo `designed`,
  a navegação vazia não conta como lacuna — mas a ausência de qualquer evidência de jornada, sim.
- **03 UX/UI**: bloqueia (`needs_input`) se o grafo de navegação for inválido (sem entry,
  < 2 telas, sem transições ou happy_path vazio) **ou** se a jornada não passar os gates
  **G-UX 1..6** (personas, paths happy/alternate|exception/recovery, telas completas).
- **12 Reviewer**: só aprova o **Go-Live** se QA passou e o deploy foi publicado; caso
  contrário, marca pendências. Distingue entrega **estrutural** de entrega **fiel ao domínio**
  (ADR-005 C5) e expõe `delivery_state`:
  - `delivered_faithful` — estrutural **e** fiel (jornada/código realmente fiéis ao domínio);
  - `delivered_demo` — estrutural, porém **não-fiel** (scaffold offline determinístico); nunca
    anuncia "Go-Live aprovado" como sucesso de produto (badge âmbar no portal);
  - `failed` — gates estruturais reprovados.

  **Offline** (`FACTORY_OFFLINE=true`, sem provedor): FE/BE são scaffolds determinísticos →
  `non_faithful_demo` → `delivered_demo`. **Online** (estágio B agêntico do 03, Fase 6): a
  jornada é proposta pelo modelo e, se passar os mesmos gates determinísticos, habilita
  `delivered_faithful`. O `delivery_state` é estável na API (`GET /api/projects/{id}`).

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

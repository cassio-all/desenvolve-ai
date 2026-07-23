# ADR-005 — Journey Fidelity Gates: classificação de natureza, proveniência de entidades e gates de jornada

- **Status:** Accepted (Fases 0→7 concluídas — 2026-07-22)
- **Data:** 2026-07-22
- **Escopo:** Intake (`src/factory/intake/`), inferência de domínio (`src/factory/data/synthetic.py`),
  UX/jornada do agente 03 (`src/factory/orchestration/`), contrato de artefatos
  (`src/factory/contracts/artifacts.py`), Reviewer (agente 12) e badges de entrega do portal.
  **Não** cobre codegen agêntico completo de FE/BE (ver `docs/agentic-codegen-plan.md`).
- **Plano de execução:** journey fidelity — Fases 0→7 (uma PR/commit-set por fase). Ver
  [Mapa de fases](#mapa-de-fases--rastreabilidade).

## Contexto

Verificado no golden `data/projects/prj-0f0cbd5c1e` (BC = artigo de PR do CEIBS sobre o case
acadêmico "POOK Technology"): um **texto que não é business case de produto** atravessou o
Intake e a fábrica gerou uma aplicação genérica com telas **"Meus colaboradors"** /
**"Novo colaborador"** (ver `artifacts/03-ux-journey.json`). Três defeitos encadeados:

1. **Sem classificação de natureza.** O Intake pontua sinais de negócio por keyword, mas não
   distingue *product BC* de *artigo/PR/case acadêmico*. Um texto cheio de jargão de negócio
   ("value", "productivity", "strategy") pode passar o corte e virar produto falso.
2. **Contaminação do domínio pelo advisor.** `business_case_advisor._BC_SECTIONS` injeta termos
   como *"Em termos **financeiros**…"*; `synthetic.infer_entities` casa o hint léxico
   `financeiro` → promove `colaborador/solicitacao/aprovacao/anexo` **sem evidência** no BC
   original. Um único keyword promove entidade silenciosamente.
3. **Jornada sem fidelidade.** No modo `designed`, o 03 gera um CRUD fixo de 4 telas a partir
   das entidades (possivelmente contaminadas), sem personas, sem caminhos alternate/exception/
   recovery e sem rastreabilidade — e o Reviewer marca "Go-Live" como se fosse produto fiel.

Este ADR define os **contratos alvo** (schemas + gates) que fecham os três defeitos, de forma
determinística, offline-first e rastreável por testes golden.

## Decisão (resumo)

| # | Decisão | Onde | Fase |
|---|---------|------|------|
| D1 | **Classificador de natureza** no Intake: `product_bc \| academic_case \| news_pr \| ambiguous`. Não-produto → `needs_more_info` (não segue 02+). | `intake/classifier.py` | 1 |
| D2 | **Soft-gate de jornada** (modo `designed`): exigir ≥1 persona/ator/job **e** ≥3 passos de fluxo **ou** `navigation_spec` não vazio; senão `needs_input`. | `intake/evaluator.py`, registry `_intake_*` | 1 |
| D3 | **Advisor neutro**: templates sem gatilhos de domínio; em `academic_case/news_pr` não gerar "produto falso", só lacunas. | `intake/business_case_advisor.py` | 1–2 |
| D4 | **Proveniência de entidades**: candidatos `{name,confidence,source,evidence}`; promoção a canônica só com evidência; corpora `original` vs `adapted` separados (inferência ignora o adapted). | `data/synthetic.py` | 2 |
| D5 | **Gates G-UX 1..6** no 03 + schema de jornada completo (personas, paths tipados, traceability). | `orchestration/ux_journey.py`, registry, `contracts/artifacts.py` | 3 |
| D6 | **Estados de entrega honestos**: `delivered_faithful` vs `delivered_demo` (scaffold offline não-fiel); Reviewer separa `structural_ok` de `domain_faithful`. | registry (12), API, `frontend/app.js` | 4 |
| D7 | **Modo híbrido + confirmação humana**: `NAV_MODE_HYBRID`; origem por elemento; confiança baixa → `awaiting_decision` com payload de confirmação; evento `domain_confirmed_by_user`. | `models/schemas.py`, API, front | 5 |
| D8 | **Estágio B agêntico do 03 quando online**, validado pelos mesmos G-UX determinísticos (sem enfraquecer gates); fallback offline → `delivered_demo`. | `orchestration/ux_journey.py` | 6 |

## Contratos alvo (schemas canônicos)

### C1 — Classificador de submissão (D1, Fase 1)

`factory.intake.classifier.classify_submission(submission: dict) -> dict`:

```json
{
  "classification": "product_bc | academic_case | news_pr | ambiguous",
  "confidence": 0.0,
  "signals_found":   ["personas", "verbos_fluxo"],
  "signals_missing": ["aceite"]
}
```

- **Classes:** `product_bc` (segue o pipeline), `academic_case`, `news_pr` (→ `needs_more_info`),
  `ambiguous` (→ `needs_more_info` com checklist; **não** reescrever como produto).
- **Sinais canônicos** (nomes estáveis, usados em `signals_found/missing`):
  `personas` · `as_is` · `escopo` · `entregaveis_software` · `aceite` · `entidades` · `verbos_fluxo`.
- Um sinal nunca aparece em `found` e `missing` ao mesmo tempo. `confidence ∈ [0,1]`.
- Saída persistida em `artifacts/intake-classification.json`.

### C2 — Documento de jornada `03-ux-journey.json` (D5, Fase 3)

Superconjunto do schema atual (que só tinha `screens[]` + `user_flow[]`):

```json
{
  "personas": [
    {"id": "paciente", "name": "Paciente", "jobs": ["agendar consulta"], "provisional": false}
  ],
  "screens": [
    {"id": "agendar", "name": "Agendar consulta", "kind": "form", "route": "/agendar",
     "purpose": "Marcar uma consulta", "primary_actions": ["confirmar"],
     "error_states": ["horário indisponível"], "forms": [], "api_calls": [],
     "traceability": {"persona": "paciente", "entity": "agendamento", "evidence": "BC §Jornada"}}
  ],
  "paths": [
    {"type": "happy",     "persona": "paciente", "steps": ["login", "buscar", "agendar", "acompanhar"]},
    {"type": "alternate", "steps": ["buscar", "lista-espera"]},
    {"type": "exception", "steps": ["agendar", "convenio-recusado"]},
    {"type": "recovery",  "steps": ["confirmar", "reenviar-sms", "confirmar"]}
  ],
  "navigation_graph": {"entry": "login", "screens": ["..."], "transitions": [["...", "..."]],
                        "happy_path": ["login", "buscar", "agendar", "acompanhar"]}
}
```

- **Compatibilidade:** `screens[]` e `navigation_graph` permanecem para 05/07/08. `user_journey`
  continua exigido pelo contrato `ux-design`; `paths[]`/`personas[]` são a evolução tipada.

### C3 — Gates G-UX (D5, Fase 3)

`factory.orchestration.ux_journey.evaluate_ux_gates(journey) -> {"passed": bool, "gaps": [str], "gates": {id: bool}}`

| Gate | Regra (hard gate → `needs_input` com gap acionável) |
|------|------|
| **G-UX-1** | ≥1 persona (pode ser `provisional`). |
| **G-UX-2** | ≥1 happy path com ≥3 passos. |
| **G-UX-3** | ≥1 path `alternate` **ou** `exception` com transição distinta do happy. |
| **G-UX-4** | ≥1 path `recovery`. |
| **G-UX-5** | 0 telas órfãs; `entry` alcança todas as telas do MVP. |
| **G-UX-6** | cada tela do MVP tem `purpose` + `primary_actions` + `error_states`. |

Falha lista gaps explícitos (não apenas "grafo inválido").

### C4 — Proveniência de entidades (D4, Fase 2)

`factory.data.synthetic.infer_entities`:

- **Compatível:** `infer_entities(submission)` → `list[str]` (só canônicas).
- **Rico:** `infer_entities(submission, rich=True)` → `[{"name","confidence","source","evidence"}, ...]`,
  onde `source ∈ {data_spec, business_case_original, domain_hint, declared, user_confirmed}`.
- **Promoção a canônica** só com evidência: presente em `data_spec`, **ou** ≥N ocorrências no
  BC **original**, **ou** `user_confirmed`. Hint léxico isolado = candidato de baixa confiança,
  **nunca** promoção silenciosa.
- **Corpora separados:** a submissão carrega `business_case_original` vs `business_case_adapted`;
  a inferência de domínio usa o **original** e **ignora** o adapted. Se `business_case_original`
  é ausente, `business_case` é tratado como original (retrocompat).
- **Sem evidência** (sem `data_spec` e sem ocorrências no original) → **default seguro**
  (`usuario/item/transacao`) ou `needs_input` (preferir `needs_input` se o Intake já aprovou
  produto). Decisão registrada aqui e revista na Fase 2.

### C5 — Estados de entrega (D6, Fase 4)

`delivery_state ∈ { delivered_faithful, delivered_demo, needs_input, failed }`. Reviewer separa
`structural_ok` (scaffold sobe) de `domain_faithful` (jornada/entidades fiéis ao BC). Offline
não-fiel → `delivered_demo` (badge amarelo "Demo estrutural — jornada/código não-fiel"); nunca
`fidelidade_bc=true` nem "Go-Live aprovado" como sucesso de produto em demo.

### C6 — Modo de navegação híbrido (D7, Fase 5)

`NAV_MODE_HYBRID` em `models/schemas.py` (nav parcial = hybrid). Origem por elemento:
`user_provided | normalized | inferred | newly_designed`. Confiança < limiar → parada em
`awaiting_decision` com payload de confirmação; confirmação humana promove entidades/jornada a
canônicas e emite auditoria `domain_confirmed_by_user`.

## Alternativas

1. **Só endurecer o scorecard de BC (corte maior).** Rejeitada: jargão de PR ainda passa; não
   distingue natureza (produto × notícia × case) nem resolve a contaminação de entidades.
2. **Sempre exigir `navigation_spec` do usuário.** Rejeitada: quebra o modo `designed`
   (NAV-OPT-001), que é um recurso desejado; o problema não é falta de nav, é falta de evidência.
3. **LLM decide tudo (classificação + jornada) sem gate determinístico.** Rejeitada como base:
   não roda offline, não é reproduzível e enfraquece o gate. O agêntico entra como **estágio B
   opcional** (Fase 6) **atrás** dos mesmos G-UX determinísticos.
4. **Dual-gate determinístico + proveniência + G-UX + estados honestos (escolhida).** Offline-
   first, reproduzível, rastreável por golden, com human-in-the-loop para baixa confiança.

## Critérios

Rodar 100% offline; decisão reproduzível por golden fixtures; retrocompatibilidade com
05/07/08 (leem `screens`/`navigation_graph`); aderência às regras do repo
(`ai-ml-responsible-ai.md` — workflow determinístico quando o caminho é conhecido, HITL para
alto impacto; `data-governance-security.md` — proveniência/linhagem; `reviewer-review-
governance.md` — confiança ≤ cobertura de evidência).

## Consequências

- **Muda o comportamento do produto:** textos não-produto param no Intake com lacunas claras
  (antes viravam apps falsas). Aceito e desejado.
- **Novo artefato** `intake-classification.json` e evolução do `03-ux-journey.json` (aditiva).
- **Contrato `ux-design`** ganha exigências (personas/paths) na Fase 3 — runs legítimos que já
  entregam jornada continuam válidos; só acusa jornadas genuinamente genéricas.
- **Advisor** deixa de fabricar BC de produto para case/notícia — só aponta lacunas.

## Riscos e mitigação

- **Sobrecorreção da proveniência** (bloquear reembolso legítimo). Mitigação: quando o domínio
  está no BC **original**, as entidades continuam sendo inferidas — coberto por guard de
  não-regressão em `tests/test_entity_provenance.py`.
- **Falsos "ambiguous"** por BC curto porém válido. Mitigação: soft-gate devolve checklist
  acionável (`needs_input`), reversível pelo usuário; não bloqueia dura e definitivamente.
- **Classificador determinístico frágil a idioma/jargão.** Mitigação: sinais PT/EN, `confidence`
  explícita e, na Fase 6, estágio B agêntico atrás do mesmo gate.

## Mapa de fases → rastreabilidade

| Fase | Branch | Entrega principal | Testes golden |
|------|--------|-------------------|---------------|
| 0 | `feat/journey-fidelity-phase-0-fixtures` | fixtures + testes RED + este ADR (draft) | `test_intake_classifier`, `test_journey_fidelity`, `test_entity_provenance` (RED) |
| 1 | `feat/journey-fidelity-phase-1-intake` | C1 classificador + D2 soft-gate + D3 advisor | `test_intake_classifier` → verde; CEIBS → `needs_more_info` |
| 2 | `feat/journey-fidelity-phase-2-entities` | C4 proveniência + corpora separados | `test_entity_provenance` → verde |
| 3 | `feat/journey-fidelity-phase-3-ux-gates` | C2 schema + C3 G-UX | `test_journey_fidelity`, `test_uiux_gate` → verde |
| 4 | `feat/journey-fidelity-phase-4-delivery-states` | C5 estados de entrega + UI | testes de reviewer/labels |
| 5 | `feat/journey-fidelity-phase-5-hybrid-confirm` | C6 híbrido + confirmação | testes de API de confirmação |
| 6 | `feat/journey-fidelity-phase-6-agentic-ux` | D8 estágio B agêntico | mock do router; CI sem chave real |
| 7 | `feat/journey-fidelity-phase-7-docs` | docs + golden suite; este ADR → **Accepted** | suíte golden final verde |

### Rastreabilidade contrato ↔ teste (Fase 0)

| Contrato | Teste RED (Fase 0) | Vira verde na |
|----------|--------------------|---------------|
| C1 | `test_intake_classifier.py` (6 casos) | Fase 1 |
| C2 + C3 | `test_journey_fidelity.py` (composer/gates) | Fase 3 |
| C1 (gate) | `test_journey_fidelity.py::test_ceibs_article_does_not_become_a_product_journey` | Fase 1 |
| C4 | `test_entity_provenance.py` (rich/contaminação/corpora) | Fase 2 |

## Estado da execução (concluído)

Todas as fases foram implementadas e commitadas (uma PR/commit-set por fase):

- [x] **Fase 0** — fixtures golden + testes RED + este ADR (draft).
- [x] **Fase 1** — classificador de natureza + intake dual-gate + advisor (só lacunas p/ não-produto).
- [x] **Fase 2** — proveniência de entidades + corpora separados (fim da contaminação financeiro→reembolso).
- [x] **Fase 3** — `ux_journey` (candidates/composer/G-UX 1..6) + schema de jornada + contrato `ux-design`.
- [x] **Fase 4** — estados de entrega honestos (`delivered_faithful` × `delivered_demo`) + API + badges.
- [x] **Fase 5** — `NAV_MODE_HYBRID` + confirmação humana (`confirm-domain`, `domain_confirmed_by_user`).
- [x] **Fase 6** — estágio B agentic do 03 (online), validado pelos mesmos G-UX; fallback offline.
- [x] **Fase 7** — docs = comportamento real; suíte golden (`tests/test_golden_journey_fidelity.py`).

Suíte golden final: `tests/test_intake_classifier.py`, `test_intake_dual_gate.py`,
`test_journey_fidelity.py`, `test_entity_provenance.py`, `test_hybrid_confirm.py`,
`test_agentic_ux.py`, `test_golden_journey_fidelity.py`. Exemplos bons/ruins em
[`docs/examples/journey-fidelity-submissions.md`](../examples/journey-fidelity-submissions.md).

## Revisar em

Ao introduzir novos domínios de negócio que o classificador determinístico não cobre bem
(reavaliar sinais PT/EN e o estágio B agêntico como desempate), ou ao promover o `delivered_demo`
a `delivered_faithful` por padrão quando o codegen agêntico de FE/BE (fora de escopo aqui,
`docs/agentic-codegen-plan.md`) estiver fiel.

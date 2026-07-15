# Plano — Geração de aplicação por projeto (agentic codegen)

> Documento de trabalho da **FASE 0**. Fonte da verdade para as fases 1–7.
> Status: causa-raiz confirmada no código (citações abaixo). Sem código de produto alterado ainda.

## 1. Objetivo

Para **cada submissão**, a fábrica deve gerar um **produto distinto** — frontend próprio,
backend próprio (domínio), documentação específica e app funcional ponta-a-ponta — fiel ao
business case (BC) e ao `navigation_spec`. A UI/branding do portal da fábrica (`frontend/`)
**nunca** deve vazar para a app gerada.

## 2. Causa-raiz confirmada (com evidência)

O pipeline LangGraph **não usa o LLM para escrever a app**. Os `builder`s determinísticos
montam `files` e o modelo (router) só preenche `content["analysis"]`, que não toca o código.

| # | Sintoma | Arquivo:linha | Evidência |
|---|---------|---------------|-----------|
| A | LLM não escreve código | [`base.py:70-77`](../src/factory/orchestration/agents/base.py) | `prompt, content, files, summary = spec.builder(state)` e logo depois `content["analysis"] = route.text`. `files` (linhas 82-86) é gravado verbatim; a saída do modelo vai só para `content["analysis"]`. |
| B | Frontend é template único | [`registry.py:797-799`](../src/factory/orchestration/agents/registry.py) + `882-929` | `page = _PREMIUM_APP_TEMPLATE.format(...)`. Tema fixo dark, tabs genéricas, copy `"Tela conectada à API em <code>"` (l. 920/927). O JS só troca `innerHTML` de texto — **não** faz `fetch` real da API. |
| C | Backend é stub genérico | [`registry.py:935-1143`](../src/factory/orchestration/agents/registry.py) | `_render_backend_main`: FastAPI em memória; rotas de entidade a partir do seed; endpoints extras retornam `{"ok": True, "path": e, "hint": "seed em /v1/<entidade>s"}` (l. 1075-1080). Sem regras de negócio. |
| D | Entidades por keyword frágil | [`synthetic.py:62-81`](../src/factory/data/synthetic.py) | `infer_entities` casa `_DOMAIN_HINTS`; sem match → `_DEFAULT_ENTITIES` genérico. |
| E | UX = split de linhas | [`registry.py:271-291`](../src/factory/orchestration/agents/registry.py) | `_uiux_builder`: `user_journey` = linhas do `navigation_spec`; `interaction` sempre `"click/submit"`. Sem rotas, ações, forms, estados, api_calls. |
| F | BA hardcoded | [`registry.py:297-313`](../src/factory/orchestration/agents/registry.py) | `_ba_builder`: `jobs_to_be_done`, `pain_points`, `kpis` fixos, iguais em todo projeto. |
| G | QA auto-aprovado | [`registry.py:1241-1245`](../src/factory/orchestration/agents/registry.py) | `cases_passed = total`, `cases_failed = 0`, `verdict = "passed"` **hardcoded**; teste gerado só faz `status_code in (200,404)` (l. 1224); pytest **não é executado**. |
| H | Specs diluídas (TODO) | [`specs/generator.py:35-63`](../src/factory/specs/generator.py) | `{{placeholder}}` → valor ou `TODO`; a maioria dos campos é `_todo(...)` (l. 55-63, 97-109). |
| I | Docs = 23 seções template | [`docs/generator.py:26-56`](../src/factory/docs/generator.py) + `78-412` | Seções fixas; conteúdo derivado de artefatos genéricos + boilerplate (`"A app roda no venv da fábrica"`, `"seed sintético"`) → mesma cara em todo projeto. |
| J | Reviewer aprova sobre stub | [`registry.py:1492-1599`](../src/factory/orchestration/agents/registry.py) | Gate exige existência de arquivos e `qa.verdict == "passed"` (que é sempre passed) — não mede fidelidade ao BC. |

**Não é problema do ZIP:** [`source_zip.py:15`](../src/factory/packaging/source_zip.py) já limita a
`app` + `specs` e exclui `artifacts/`, `input/` e segredos. O problema é que `app/` é esqueleto genérico.

**Restrição de ambiente (decisiva):** em `FACTORY_OFFLINE=true`,
[`llm.py:154-167`](../src/factory/orchestration/llm.py) troca **todos** os provedores por
`OfflineProvider`, que devolve texto simulado `"[simulado:<modelo>] ..."`. Logo, **codegen real
por LLM exige `FACTORY_OFFLINE=false` + chave** (Anthropic/OpenAI/OSS). Isso obriga um caminho
honesto de fallback.

## 3. Estratégia (dois caminhos + flag)

Feature flag **`FACTORY_AGENTIC_CODE`** (default `true`).

| Modo | Condição | Comportamento | Marcação |
|------|----------|---------------|----------|
| **Agentic** | `FACTORY_AGENTIC_CODE=true` **e** `FACTORY_OFFLINE=false` **e** provedor disponível | O modelo **escreve os arquivos** (multi-file) a partir de submission + artefatos 03/04/06/07. `base.py` persiste a árvore gerada, valida entrypoints e só então grava o artefato. | `generation_mode="agentic"`, `faithful=true` |
| **Scaffold específico** | offline, sem chave, ou flag `false` | Builders determinísticos **derivados do BC real** (telas/entidades/copy/tema do `navigation_spec` + `business_case`) — distinto por projeto, mas **não** afirma fidelidade. | `demo_scaffold=true`, `non_faithful_demo=true`, **sem Go-Live "fiel"** |

Princípio: mesmo o scaffold determinístico passa a ser **derivado da submissão** (não o template
único). O que muda entre os modos é a fidelidade e o direito ao Go-Live.

## 4. Contrato de artefatos (obrigatório por projeto)

Sob `data/projects/<project_id>/`:

```
specs/
  business-case.md          # preenchido, sem TODO crítico
  navigation.md             # telas, rotas, ações, estados, erros
  domain-model.json         # entidades, campos, tipos, regras
  openapi.json              # contrato real (paths ⇄ telas)
  acceptance-criteria.md    # critérios testáveis ligados a BC + navegação
artifacts/
  03-ux-journey.json        # screens[] + user_flow[] (fonte da verdade do front)
  04-ba-rules.json          # jobs, pains, business_rules, kpis, actors
app/
  frontend/                 # app distinta (NUNCA o portal da fábrica)
  backend/                  # FastAPI do domínio (regras + seed do domínio)
  tests/                    # testes executáveis
  docs/                     # docs DO PRODUTO
```

### 4.1 Schema `artifacts/03-ux-journey.json`
```json
{
  "screens": [{
    "id": "kebab-id", "name": "Nome", "route": "/rota", "purpose": "…",
    "primary_actions": ["…"], "forms": [{"name":"…","fields":[{"name":"…","type":"text","required":true}]}],
    "api_calls": [{"operationId":"listX","method":"GET","path":"/v1/xs"}],
    "next_screens": ["outra-id"], "empty_state": "…", "error_states": ["…"]
  }],
  "user_flow": [{"happy_path": ["id1","id2"]}, {"alternates": [["id1","erro"]]}]
}
```
Regra: **cada tela** mapeia para **≥1 operação** do OpenAPI (exceto telas puramente estáticas).

### 4.2 Schema `artifacts/04-ba-rules.json`
```json
{
  "actors": ["…"], "jobs_to_be_done": ["Quando…, quero…, para…"],
  "pain_points": ["…"], "kpis": [{"name":"…","target":"…"}],
  "business_rules": [{"id":"BR-01","when":"…","then":"…","entity":"…","testable":true}]
}
```

### 4.3 Schema `specs/domain-model.json`
```json
{
  "entities": [{
    "name": "reembolso", "label": "Reembolso",
    "fields": [{"name":"valor","type":"decimal","required":true}],
    "rules": ["valor > 0"]
  }]
}
```

## 5. Hard gates (bloqueiam avanço)

| Gate | Onde | Regra |
|------|------|-------|
| G1 — specs completas | pós-02 (`generate_specs` + validação) | Campos obrigatórios ausentes ou `TODO` crítico em navegação/domínio/API → `status=needs_input`, pipeline **para** (agentes 08–12 não avançam). |
| G2 — journey ⇄ API | pós-07 | Toda tela não-estática mapeia ≥1 operação OpenAPI; senão bloqueia. |
| G3 — entrypoints + smoke | pós-08/09 | `app/frontend/index.html` e `app/backend/main.py` existem; smoke E2E (rotas 200, ops 2xx) passa; senão refaz/`failed`. |
| G4 — QA real | agente 10 | Veredito vem de **pytest executado**; falha real derruba o veredito (proíbe `cases_failed=0` fixo). |
| G5 — fidelidade | agente 12 | Obrigatórios: fidelidade BC, fidelidade navegação, front ≠ fábrica, backend implementa OpenAPI, docs específicas. Qualquer um falho → `go_live=false`. |
| G6 — offline honesto | agente 12 | `non_faithful_demo` **nunca** recebe Go-Live "fiel". |

## 6. Sequência de PRs (mapeada às fases)

1. **PR-1 (Fase 0)** — este documento + contrato. *(este)*
2. **PR-2 (Fase 1.1)** — `specs/generator.py`: derivar conteúdo do BC real; validação de campos obrigatórios; sinal `needs_input`. Testes.
3. **PR-3 (Fase 1.2/1.3)** — `03-ux-journey.json` estruturado (03) e `04-ba-rules.json` derivado (04). Testes de schema.
4. **PR-4 (Fase 1.4)** — `domain-model.json` + OpenAPI alinhado às telas (06/07); gate G2. Testes.
5. **PR-5 (Fase 2.1)** — `base.py`: caminho agentic (modelo escreve `files`), persiste árvore, valida entrypoints, flag + fallback honesto.
6. **PR-6 (Fase 2.2)** — frontend por projeto (sem CSS/branding do portal), telas do journey, `fetch` real. Verificador de dissimilaridade entre projetos.
7. **PR-7 (Fase 2.3)** — backend do domínio implementando o OpenAPI + regras BA + seed do domínio.
8. **PR-8 (Fase 3)** — servir app gerada + smoke E2E automático (G3).
9. **PR-9 (Fase 4)** — ZIP = app gerada + teste de empacotamento (strings do BC presentes, strings do portal ausentes).
10. **PR-10 (Fase 5)** — docs por projeto + teste de dissimilaridade + gate de N telas/N endpoints reais.
11. **PR-11 (Fase 6)** — QA executável (G4) + Reviewer de fidelidade (G5/G6).
12. **PR-12 (Fase 7)** — remover/isolar templates genéricos (`_PREMIUM_APP_TEMPLATE`, CI `echo`, QA auto-pass), flags offline honestas, README sem overclaim.

## 7. Riscos e decisões

- **R1 — offline sem chave não faz codegen real.** Mitigação: scaffold específico marcado `non_faithful_demo`, sem Go-Live fiel (G6). Decisão registrada na §3.
- **R2 — LLM pode gerar código inválido.** Mitigação: validação de entrypoints + smoke E2E (G3) + retry; se persistir, `failed`.
- **R3 — regressão nos testes atuais** (`test_generate_specs`, `test_pipeline`, `test_runtime`, `test_synthetic_data`). Mitigação: atualizar testes junto com cada PR, preservando contrato público das rotas.
- **R4 — vazamento visual do portal.** Mitigação: proibição de import/cópia de `frontend/`; verificador de dissimilaridade no CI (Fase 2.4).
- **Decisão (fonte única de prompts):** os builders passam a montar o contexto a partir dos artefatos 03/04/06/07 e das skills `.claude/skills/*`, que viram o prompt operacional do gerador — uma só fonte de verdade (Fase 7.4).

## 8. Checkpoints de validação

Após cada fase: `make test` (subset relevante) + rodar uma submissão offline e inspecionar
`data/projects/<id>/{specs,artifacts,app}`. DoD final: 2 BCs distintos (ex.: "Reembolso de
despesas" vs "Agendamento de clínicas") passando A–E da bateria de aceitação.

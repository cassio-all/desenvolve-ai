# SPEC — Navegação opcional na submissão + default pelo Claude Design

**Status:** pronta para implementação via Claude Code  
**ID:** `NAV-OPT-001`  
**Tipo:** produto + pipeline (portal, Intake, UX/UI, PM)  
**Prioridade:** alta  
**Não fazer nesta tarefa:** paralelismo/ondas assíncronas de agentes; reforma completa do router front↔API (Script 01); catálogo Consumo (Script 02).

---

## 1. Objetivo

Permitir que o usuário **omita** o fluxo de navegação na submissão. Quando omitido, o **agente 03 (UX/UI / Claude Design)** **deve** desenhar o melhor fluxo default a partir do business case, esboços e restrições.

Quando o usuário **enviar** navegação, ela é **canônica**: o Design **normaliza/estrutura**, sem substituir a intenção do usuário por outro fluxo.

Em ambos os casos, **antes da engenharia (07/08/09)** deve existir um artefato de navegação estruturado e congelável. Navegação opcional na UI **nunca** significa “pipeline sem navegação”.

---

## 2. Problema atual

| Situação | Comportamento hoje | Efeito |
|----------|-------------------|--------|
| Campo `navigation_spec` já é “opcional” no HTML | Intake ainda pontua **navigability** misturando BC + nav; ausência de nav derruba critérios (`tem_navegacao`, telas, jornada) | Casos com BC forte e nav vazia tendem a `needs_more_info` / nota baixa injusta |
| Agente 03 | Se nav vazia, inventa 3 steps genéricos (`Entrada`, `Ação principal`, `Confirmação`) via split de linhas | Default pobre, sem amarrar ao BC nem produzir grafo estruturado |
| Sem `navigation_mode` | Impossível distinguir “usuário omitiu de propósito” vs “esqueceu” vs “enviou fluxo próprio” | Advisor/reescrita e score misturam fontes |
| Template `ui-navigation.md` | Existe, mas não há modo `designed` vs `user_provided` explícito no estado do projeto | Handoff frágil para 07/08 |

---

## 3. Comportamento desejado (produto)

### 3.1 Submissão (Portal)

1. Business case (texto e/ou arquivos) permanece o **mínimo obrigatório** para submeter (já existente).
2. Campo **Navegação / UX** continua opcional, com copy atualizada:

   - **Título:** `Navegação / UX (opcional)`
   - **Ajuda:**  
     `Deixe em branco para a fábrica (Claude Design) desenhar o melhor fluxo a partir do business case. Preencha só se quiser um fluxo específico (telas, ordem, voltar/próximo).`

3. Placeholder sugerido:

```text
Exemplo (só se quiser impor o fluxo):
- Login
- Nova solicitação
- Upload de anexo
- Aprovação do gestor
- Acompanhamento
```

4. Checkbox de nota de corte: ajustar texto para **não** exigir jornada do usuário na entrada quando nav estiver vazia. Ex.: avaliar BC sempre; jornada/navegação entra na nota de corte **somente se o usuário enviou navegação**; se vazia, a jornada será desenhada no Design (03) e o gate de navegação estruturada ocorre no PM/03 — ver §6.

### 3.2 Dois modos

| `navigation_mode` | Condição | Responsabilidade do 03 |
|-------------------|----------|------------------------|
| `user_provided` | `navigation_spec.strip()` não vazio **ou** anexos de interface que o Intake/PM classifiquem como fluxo explícito | **Normalizar**: ids slug, telas, transitions, happy/erro; **não** reinventar o fluxo |
| `designed` | nav vazia (e sem fluxo explícito nos anexos) | **Desenhar** fluxo default completo a partir do BC (+ esboços/restrições/dados) |

Persistir `navigation_mode` na submission (`Store.memory` `_system` / submission) e no artefato `ux-design`.

### 3.3 Fluxo default mínimo (modo `designed`)

O Design **deve** produzir pelo menos:

1. `entry` (hub ou home) — objetivo claro do produto  
2. Fluxo feliz linear (3–6 telas tipicamente): entrar/contexto → ação principal (form ou lista) → confirmação  
3. Ramo de **erro** / validação  
4. Transição de retorno (`back` / brand → entry)  
5. Princípios de usabilidade + pontos de fricção  
6. Artefato humano: `specs/ui-navigation.md` preenchido  
7. Artefato máquina: `navigation-graph.json` (schema §5)

Amarrar cada tela a uma intenção do BC (problema/público/ação principal). Proibido default genérico desconectado (`Entrada` / `Ação principal` / `Confirmação` sem contexto do domínio).

### 3.4 Modo `user_provided`

1. Parser do texto/linhas + esboços → candidatos a telas.  
2. Completar só o que faltar: `id` slug, ramo de erro se ausente, `entry`.  
3. Se o texto for ambíguo demais para estruturar: `needs_input` no 03/PM com perguntas objetivas — **não** silenciar trocando pelo default designed (respeitar intenção do usuário).  
4. Manter `navigation_spec` original no submission; guardar versão estruturada nos artefatos.

---

## 4. Modelo de dados e contratos

### 4.1 Submission (estender)

Em `Submission` / dict de submission e no que a API grava:

```text
navigation_spec: str                    # como hoje; pode ser ""
navigation_mode: "user_provided" | "designed" | "pending"
```

Regras de atribuição:

- No `POST /api/submissions` (ou imediatamente no início do Intake):  
  - se `navigation_spec.strip()` → `navigation_mode = "user_provided"`  
  - senão → `navigation_mode = "designed"` (intenção: Design vai gerar; ainda `pending` de grafo até o 03 concluir)  
- Opcional fino: usar `"pending"` só até o 03 publicar o grafo; depois fixar `user_provided` | `designed`. Mínimo aceitável: setar no create e confirmar no artefato do 03.

### 4.2 Artefato `navigation-graph.json`

Caminho sugerido:

```text
data/projects/<id>/artifacts/navigation-graph.json
```

(e espelho/resumo dentro de `ux-design` / `artifacts/03-uiux.json`)

Schema mínimo:

```json
{
  "version": 1,
  "navigation_mode": "designed",
  "source": "claude_design",
  "entry": "home",
  "screens": [
    {
      "id": "home",
      "title": "Início",
      "type": "hub",
      "objective": "string",
      "fields": [],
      "notes": ""
    }
  ],
  "transitions": [
    {
      "from": "home",
      "to": "create",
      "trigger": "cta_primary",
      "when": "always"
    }
  ],
  "happy_path": ["home", "create", "confirm"],
  "error_path": ["create", "error"],
  "usability_principles": [],
  "friction_points": []
}
```

Tipos de tela permitidos (MVP): `hub | form | list | detail | confirm | error`.

### 4.3 Artefato `ux-design` (estender)

Além do que já existe (`user_journey`, `interaction_map`, …):

```text
navigation_mode
navigation_graph          # objeto ou path
navigation_source         # "user" | "claude_design"
ui_navigation_md_path     # specs/ui-navigation.md
```

`user_journey` deve ser **derivado** do grafo (happy path), não a fonte primária.

### 4.4 Template `specs/templates/ui-navigation.md`

Atualizar placeholders para incluir:

- `navigation_mode`
- ids estáveis por tela  
- fluxos feliz e erro com from→to  
- nota: “Gerado pelo Claude Design” vs “Normalizado a partir da submissão do usuário”

---

## 5. Mudanças por componente (checklist Claude Code)

### 5.1 Portal — `frontend/index.html` + `frontend/app.js`

- [ ] Copy do campo Navegação / UX (§3.1).  
- [ ] Ajustar texto do checkbox `auto_cutoff` (§3.1.4 / §6).  
- [ ] Continuar enviando `navigation_spec` (pode vazio).  
- [ ] Em Acompanhamento: exibir badge/chip  
  - `Navegação: enviada pelo usuário`  
  - `Navegação: a desenhar / desenhada pelo Design`  
  lendo `navigation_mode` / artefato intake ou ux.  
- [ ] Se existir painel de complementos/advisor: não exigir que o usuário “complete navegação” quando o modo for `designed` e o BC estiver ok — o Design cobre (§6).

### 5.2 API / schemas — `src/factory/models/schemas.py`, `api/routes.py`, `service`

- [ ] Campo `navigation_mode` na submission persistida.  
- [ ] Inferência no create/submit.  
- [ ] Expor no `GET /api/projects/{id}` (via submission memory ou campo do intake/ux summary) para a UI de acompanhamento.

### 5.3 Intake — `intake/evaluator.py`, `scorecards.py`, `registry` (01), advisor

**Regra de pontuação:**

| `navigation_mode` | Scorecard business_case | Scorecard navigability |
|-------------------|-------------------------|------------------------|
| `designed` (nav vazia) | Avaliar normalmente | **Não** usar nav vazia como falha: ou (A) **adiar** navigability para pós-03, ou (B) marcar navigability como `deferred` / `not_applicable` no intake e **não** incluir no corte automático; BC sozinho governa o gate 01 quando nav omitida |
| `user_provided` | Avaliar normalmente | Avaliar como hoje (corpus com `navigation_spec`) |

**Recomendação de implementação (B — mais simples e segura):**

1. Se nav vazia → `navigability_evaluation` com  
   `status: "deferred_to_design"`, `approved: true` **somente para efeito de não bloquear o Intake**, `total: null` ou score neutro documentado, `gaps` vazios ou informativos (“fluxo será desenhado pelo agente 03”).  
2. Gate do Intake (auto_cutoff):  
   - nav vazia: decidir **apenas** com business_case ≥ cutoff (e `is_business_case`).  
   - nav presente: manter regra atual (BC **e** navigability ≥ cutoff) **ou** documentar explicitamente se ambos continuam obrigatórios (preferência: **manter ambos** quando user_provided).  
3. Advisor (`business_case_advisor`):  
   - modo designed: **não** reescrever/forçar `adapted_navigation_spec` como se o usuário tivesse omitido por falha; pode sugerir preview opcional, mas a geração oficial é do 03.  
   - modo user_provided: manter reescrita/complementos de critérios fracos.

Atualizar testes: `tests/test_intake.py`, `tests/test_business_case_advice.py` — caso BC rico + `navigation_spec=""` **não** deve falhar só por ausência de nav.

### 5.4 Project Manager — agente 02

- [ ] Ler `navigation_mode`.  
- [ ] No skills-plan / handoff: skill explícita “Design deve emitir `navigation-graph.json`”.  
- [ ] Gate/`needs_input` se após 03 o grafo estiver ausente ou inválido (validação pode ficar no 03; PM deve listar dependência).  
- [ ] Não marcar lacuna de “falta navegação do usuário” quando modo é `designed`.

### 5.5 UX/UI (Claude Design) — agente 03 / `_uiux_builder`

- [ ] Remover fallback genérico de 3 telas sem domínio.  
- [ ] Branch por `navigation_mode`:  
  - `designed` → gerar grafo a partir do BC (e anexos). Preferir enriquecer via `router.route` / análise do modelo **e** materializar arquivos estruturados no builder (não só `content["analysis"]`).  
  - `user_provided` → normalizar spec do usuário.  
- [ ] Escrever:  
  - `artifacts/navigation-graph.json`  
  - `specs/ui-navigation.md`  
  - artefato `ux-design` estendido  
- [ ] Gate do 03: se grafo inválido (sem `entry`, &lt; 2 screens, transitions vazias, happy_path vazio) → `needs_input` / bloqueio com `blocked_status` adequado — **engenharia não segue**.  
- [ ] Atualizar `.claude/agents/03-factory-uiux.md` e skill relacionada se necessário (entrada: nav opcional; saída: grafo obrigatório).

### 5.6 Consumidores a jusante (mínimo nesta spec)

Não é obrigatório reescrever 08/09 aqui, mas:

- [ ] 05/07/08 devem preferir `navigation-graph` / `ux-design.navigation_graph` quando existir, em vez de `user_journey` feito de linhas cruas.  
- [ ] Se 08 ainda for template antigo, ao menos **ler** screens do grafo (ids/títulos) — evita regressão do default genérico.  
- [ ] Documentar handoff em `docs/agents.md` (modo navegação + artefato obrigatório pós-03).

### 5.7 Specs / docs

- [ ] `specs/templates/ui-navigation.md` — campos mode/ids/fluxos.  
- [ ] `specs/README.md` — uma linha sobre este spec.  
- [ ] `docs/agents.md` ou `docs/runbook.md` — “navegação opcional; Design gera default”.

---

## 6. Gates e critérios de aceite (produto)

### 6.1 Intake

| Caso | Resultado esperado |
|------|-------------------|
| BC forte, nav vazia, auto_cutoff on | Pode **aprovar** Intake (se BC ≥ cutoff); `navigation_mode=designed`; navigability deferred/N/A |
| BC forte, nav preenchida fraca, auto_cutoff on | Continua podendo bloquear por navigability (user_provided) |
| BC fraco, nav vazia | Bloqueia por BC (como hoje) |
| auto_cutoff off | Scorecards exibidos; usuário decide; badge de modo de navegação visível |

### 6.2 Pós-03

| Caso | Resultado esperado |
|------|-------------------|
| designed | Existe `navigation-graph.json` válido + `ui-navigation.md` com domínio do BC |
| user_provided | Grafo reflete as telas enviadas (não um fluxo paralelo inventado) |
| grafo inválido | Pipeline não segue para API/front (bloqueio) |

### 6.3 Definição de pronto (DoD)

- [ ] Submissão sem `navigation_spec` não é penalizada no Intake só por isso.  
- [ ] Todo projeto que passa do 03 tem grafo estruturado no workspace.  
- [ ] UI explica o comportamento opcional e mostra a origem da navegação no acompanhamento.  
- [ ] Testes unitários/API cobrindo: designed vs user_provided; intake gate; presença do arquivo de grafo no builder do 03 (ou teste de pipeline offline).  
- [ ] Nenhuma regressão nos casos ricos com nav preenchida (`tests/test_intake.py`, demos).

---

## 7. Fora de escopo (explicitamente)

- Orquestração assíncrona / ondas de agentes.  
- Mount `/apps/<id>/api` e contrato front↔back completo (Script 01).  
- Admin de vitrine no Consumo (Script 02).  
- Exigir preview aprovado pelo usuário do fluxo designed antes da engenharia (nice-to-have futuro; não bloquear esta entrega).  
- Auth na app gerada.

---

## 8. Plano de implementação sugerido (ordem Claude Code)

1. **Schemas + submission** — `navigation_mode` inferido no submit.  
2. **Intake** — deferred navigability + ajuste de gate + testes.  
3. **Portal copy + badge** no acompanhamento.  
4. **Agente 03** — builder designed/user_provided + arquivos grafo + md + gate.  
5. **PM handoff** — não exigir nav do usuário no modo designed.  
6. **Docs/templates** + teste de regressão `make test` / testes afetados.  
7. **Smoke manual:** submeter só BC → Intake ok → após 03, abrir `navigation-graph.json` e validar happy/erro.

---

## 9. Casos de teste (mínimo)

| ID | Entrada | Esperado |
|----|---------|----------|
| T1 | BC rico, `navigation_spec=""` | `navigation_mode=designed`; Intake não bloqueia só por nav |
| T2 | BC rico + lista de telas | `navigation_mode=user_provided`; navigability avaliada |
| T3 | designed após 03 | `navigation-graph.json` com ≥2 screens, entry, transitions, happy_path |
| T4 | user_provided “Login / Pedido / Status” | telas com ids derivados; títulos preservam intenção |
| T5 | designed com BC de domínio X | títulos/objectives mencionam domínio X (não genérico puro) |
| T6 | 03 sem grafo válido | `blocked` / `needs_input`; status coerente no Store |
| T7 | Advisor em modo designed | não trata ausência de nav como gap obrigatório de complemento do usuário |

---

## 10. Critérios de revisão (Reviewer / humano)

- Copy do portal é clara (omitir = Design desenha; preencher = fluxo imposto).  
- Não há caminho feliz em que 07/08/09 rodem sem grafo pós-03.  
- Auditoria: evento ou artefato indica `navigation_source`.  
- FinOps: designed pode usar 1 chamada de modelo no 03 — aceitável; evitar loops de reescrita Intake+Advisor+03 todos reescrevendo nav sem necessidade.

---

## 11. Referências no repositório

- Portal: `frontend/index.html`, `frontend/app.js`  
- Schema: `src/factory/models/schemas.py`  
- Intake: `src/factory/intake/evaluator.py`, `scorecards.py`, `business_case_advisor.py`  
- Agentes: `src/factory/orchestration/agents/registry.py` (`_uiux_builder`, intake builder)  
- Agent doc: `.claude/agents/03-factory-uiux.md`  
- Template: `specs/templates/ui-navigation.md`  
- Testes: `tests/test_intake.py`, `tests/test_business_case_advice.py`

---

## 12. Prompt curto para o Claude Code (copiar/colar)

```text
Implemente a spec em specs/portal/optional-navigation-claude-design.spec.md (NAV-OPT-001).

Resumo:
- navigation_spec continua opcional na submissão.
- Inferir e persistir navigation_mode: user_provided | designed.
- Intake: se nav vazia (designed), NÃO falhar navigability; gate auto_cutoff usa só business case.
- Se user_provided, manter avaliação de navigability como hoje.
- Agente 03: se designed, gerar fluxo default rico amarrado ao BC (não 3 telas genéricas);
  se user_provided, normalizar sem trocar a intenção. Sempre gravar
  artifacts/navigation-graph.json + specs/ui-navigation.md; gate se grafo inválido.
- Atualizar copy do portal e badge no acompanhamento.
- Testes T1–T7 da spec. Não implementar ondas assíncronas nem Script 01/02.
```

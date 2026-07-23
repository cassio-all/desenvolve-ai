# 🏭 Fábrica de Software com Agentes

Plataforma que transforma um **business case + esboços de UI + regras + dados** em uma
**aplicação publicada**, com código-fonte e documentação, através de **12 agentes de IA**
orquestrados por [LangGraph](https://langchain-ai.github.io/langgraph/).

Implementação local/open-source da arquitetura de referência Azure (ver o diagrama e
[`docs/architecture.md`](docs/architecture.md)).

```
   ┌──────────────── PORTAL (frontend/) ────────────────┐
   │  Submissão: upload de business case, esboços, specs │
   │  Acompanhamento: status + consumo de tokens (FinOps)│
   │  Consumo: URL da app + código-fonte + documentação  │
   └───────────────────────┬─────────────────────────────┘
                           │  FastAPI (API Management: auth, rate-limit)
   ┌───────────────────────▼─────────────────────────────┐
   │        ORQUESTRADOR LANGGRAPH  —  12 agentes         │
   │  01 Intake → 02 PM → 03 UX → 04 BA → 05 Arq.Solução  │
   │  → 06 Arq.Dados → 07 API → 08 Front → 09 Back        │
   │  → 10 QA → 11 DevSecOps → 12 Reviewer (Go-Live)      │
   └───┬─────────────┬──────────────┬────────────────┬────┘
       │ Router+Fallback │ Governança │  Memória       │  RAG
       │ (Gateway)      │ FinOps/Audit│ Postgres/Redis │  Chroma
```

## Início rápido

```bash
cp .env.example .env          # ajuste as chaves (funciona offline por padrão)
make install                  # cria .venv e instala dependências
make up                       # sobe postgres + redis + chroma via docker
make api                      # abre o portal em http://localhost:8000
```

Sem chaves de API? Deixe `FACTORY_OFFLINE=true` no `.env`: o pipeline roda ponta-a-ponta
com um provedor simulado, e toda a governança (tokens, orçamento, auditoria) continua real.

## Fluxo

1. **Submeta** um projeto no portal (business case + esboços + specs de navegação/dados).
2. O **Intake** valida valor e clareza e aplica um **dual-gate de fidelidade** (ADR-005):
   classifica a natureza da demanda (`product_bc | academic_case | news_pr | ambiguous`) e
   exige uma jornada derivável. Um **artigo/PR ou case acadêmico para no Intake** com lacunas
   claras — não vira uma aplicação falsa. O **PM** garante que as skills existem (ou as cria).
3. Os agentes de **discovery** (UX, BA), **arquitetura** (Solução, Dados, API) e
   **engenharia** (Front, Back) produzem artefatos, revisados por **QA**.
4. **DevSecOps** monta o CI/CD e publica o link local; o **Reviewer** decide o **Go-Live**.
5. **Consuma** o resultado no portal: URL da aplicação, código-fonte e documentação.

## Geração das aplicações — modos (honestidade)

Cada submissão gera um **produto distinto** (frontend próprio, backend do domínio, docs
específicas), a partir dos artefatos estruturados do pipeline (`03-ux-journey.json`,
`04-ba-rules.json`, `domain-model.json`, `openapi.json`). Dois modos:

- **Agentic (online):** com `FACTORY_OFFLINE=false` + chave de modelo, o código é escrito
  pelo modelo — geração **fiel**.
- **Scaffold por projeto (offline, padrão):** geração **determinística por projeto** —
  telas, entidades, rotas, formulários e regras derivadas do business case; app navegável,
  funcional e testada (QA executa contrato + regras). É marcada `non_faithful_demo`: o
  **Reviewer não concede Go-Live "fiel"**, apenas *"demonstração não-fiel (scaffold offline)"*.

Nunca há "Go-Live" fingindo fidelidade: o Reviewer expõe `delivery_state`
(`delivered_faithful` × `delivered_demo` × `failed`) e o portal usa um badge âmbar para a demo
não-fiel. Contrato de artefatos e plano em [`docs/agentic-codegen-plan.md`](docs/agentic-codegen-plan.md);
gates de fidelidade da jornada em [`docs/adr/ADR-005-journey-fidelity-gates.md`](docs/adr/ADR-005-journey-fidelity-gates.md)
(exemplos de submissão em [`docs/examples/journey-fidelity-submissions.md`](docs/examples/journey-fidelity-submissions.md)).

## Documentação

- [`docs/architecture.md`](docs/architecture.md) — arquitetura e mapeamento Azure ⇄ local
- [`docs/routing-fallback.md`](docs/routing-fallback.md) — roteamento e fallback de modelos
- [`docs/governance-finops.md`](docs/governance-finops.md) — FinOps, orçamento e auditoria
- [`docs/agents.md`](docs/agents.md) — os 12 agentes e seus contratos
- [`docs/runbook.md`](docs/runbook.md) — operação e troubleshooting

## Licença

Uso interno / educacional.

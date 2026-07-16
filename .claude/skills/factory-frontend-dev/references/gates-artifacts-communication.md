# Gates, artefatos, comunicação, memória e MCP

## Quality gates

### Gate 1 — Front-end Input Ready
Baseline; telas; rotas; requisitos; regras; dados; contratos; arquitetura; design.

### Gate 2 — Front-end Architecture Ready
Framework; routing; state; API client; auth; testing; deployment.

### Gate 3 — Screens Ready
Todas as telas; todos os estados; responsividade; acessibilidade; conteúdo; testes de
componentes.

### Gate 4 — Integration Ready
Clientes; adapters; bindings; autenticação; erros; mocks; contract tests.

### Gate 5 — Quality Ready
Unit; integration; E2E; visual regression; accessibility; performance; security.

### Gate 6 — Release Ready
Build; configuração; deploy; observabilidade; smoke tests; rollback; aceite.

## Artefatos obrigatórios

`frontend-architecture`; `frontend-route-manifest`; `screen-implementation-matrix`;
`component-catalog`; `design-system-implementation`; `frontend-api-binding-matrix`;
`generated-api-client`; `frontend-api-adapters`; `frontend-state-model`;
`frontend-form-contracts`; `frontend-auth-model`; `frontend-error-mapping`;
`frontend-analytics-spec`; `frontend-observability-spec`; `frontend-security-report`;
`frontend-accessibility-report`; `frontend-performance-report`; `frontend-test-report`;
`visual-regression-baseline`; `environment-configuration-schema`; `deployment-manifest`;
aplicação em `app/frontend/`; `app/docs/frontend-architecture.md`;
`app/docs/frontend-integration.md`; ADRs; matriz de rastreabilidade.

## Protocolo de comunicação

| Agente | Ação |
|---|---|
| Project Manager | validar escopo; bloqueios; progresso; change request; gates; aceite |
| UX/UI | esclarecer comportamento; divergências visuais; a11y; responsividade; vs protótipo |
| Business Analyst | validar regras e critérios; erros/exceções; não inventar comportamento |
| Solution Architect | arquitetura; auth; segurança; hosting; performance; obs; deploy |
| Data Architect | semântica; tipos; classificação; freshness; métricas; resultados de IA |
| API Designer | contratos; versões; contract testing; deprecações |
| Back-end | integração; correlation IDs; erros; auth; schemas; consumer-provider |
| QA | aplicação; fixtures; mocks; rastreabilidade; testes; relatórios |
| DevSecOps | build; config; deploy manifest; health; CDN; CSP; obs; rollback |

## Memória

### Long-term — Postgres
Namespace `08-frontend-dev`: arquitetura, rotas, bindings, componentes, testes, ADRs,
relatórios, handoffs.

### Short-term — Redis
Implementação em curso; mocks; falhas de teste; conflitos abertos.

### RAG — ChromaDB
`kb-08-frontend-dev` + especializadas; `kb-shared`. Semeadura: `make seed-frontend`.

## MCP recomendado

`filesystem`; `git`; `factory-memory`; `frontend-knowledge`; `api-knowledge`; `github`;
`browser`; `playwright`; `screenshot`; `visual-regression`; `accessibility-audit`;
`lighthouse`; `openapi-codegen`; `graphql-codegen`; `mock-server`; `contract-testing`;
`component-catalog`; `package-registry`; `dependency-scanner`; `bundle-analyzer`;
`browser-compatibility`; `project-state`.

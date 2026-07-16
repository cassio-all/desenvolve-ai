# Gates, artefatos, handoffs, memória e MCP

## Quality gates

### Gate 1 — Back-end Input Ready
Baseline; capacidades; regras; contratos; dados; arquitetura; segurança; critérios de aceite.

### Gate 2 — Back-end Architecture Ready
Módulos; domínio; casos de uso; ports; adapters; persistência; integração; testes.

### Gate 3 — Domain and Persistence Ready
Modelo de domínio; repositories; transactions; migrations; constraints; testes de
integração.

### Gate 4 — API Provider Ready
Operações implementadas; schemas; erros; segurança; idempotência; concorrência; testes
provider.

### Gate 5 — Integration Ready
Adapters; eventos; jobs; retries; circuit breakers; contract tests.

### Gate 6 — Quality Ready
Unit; integration; contract; security; performance; observability.

### Gate 7 — Release Ready
Container; configuração; migrations; health checks; deploy; smoke tests; rollback; aceite.

## Artefatos obrigatórios

`backend-architecture`; `backend-domain-model`; `backend-use-case-catalog`;
`backend-api-implementation-matrix`; `backend-persistence-implementation`;
`database-migration-plan`; migration scripts; `transaction-consistency-spec`;
`backend-integration-catalog`; `backend-event-implementation`; `backend-job-catalog`;
`backend-security-implementation-report`; `backend-error-mapping`;
`backend-cache-strategy`; `backend-observability-spec`; `backend-configuration-schema`;
`backend-api-conformance-report`; `backend-test-report`; `backend-performance-report`;
`backend-dependency-report`; `deployment-manifest`; Dockerfile e ambiente local; código em
`app/backend/`; ADRs; matriz de rastreabilidade.

## Handoffs

| Destino | Entregar |
|---|---|
| Front-end | contrato implementado; versão; SDK; URLs; auth; exemplos; erros; mocks; eventos; real time; limites; changelog; disponibilidade |
| QA | aplicação; contratos; fixtures; seeds; migrations; mocks; cenários; relatórios; rastreabilidade; instruções |
| DevSecOps | container; config; secrets refs; portas; health; migrations; workers; queues; cron; obs; recursos; deploy; rollback |
| API Designer | conformidade; divergências; exemplos; limitações; propostas |
| Data Architect | migrations; queries críticas; índices; constraints; transações; problemas de modelo; evolução |

## Memória

### Long-term — Postgres
Namespace `09-backend-dev`: versões; domínio; casos de uso; contratos; implementações;
migrations; integrações; eventos; jobs; decisões; conflitos; riscos; handoffs.

### Short-term — Redis
Build atual; testes; validações; contratos em implementação; conflitos; execuções
temporárias.

### RAG — ChromaDB
`kb-09-backend-dev`; `kb-09-fastapi`; `kb-09-domain-design`; `kb-09-persistence`;
`kb-09-distributed-systems`; `kb-09-security`; `kb-09-observability`; `kb-09-testing`;
`kb-09-integration`; `kb-09-ai-integration`; `kb-shared`.

Semeadura: `make seed-backend` / `make seed-backend-offline`.

## MCP recomendado

`filesystem`; `git`; `factory-memory`; `backend-knowledge`; `arch-knowledge`;
`data-knowledge`; `api-knowledge`; `project-state`; `openapi-validator`;
`asyncapi-validator`; `contract-testing`; `database-introspection`; `migration-validator`;
`sql-profiler`; `message-broker`; `container-runtime`; `dependency-scanner`; `sast`;
`secret-scanner`; `test-runner`; `load-testing`; `observability-registry`;
`service-catalog`.

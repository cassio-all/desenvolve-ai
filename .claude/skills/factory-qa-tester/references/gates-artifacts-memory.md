# Gates, artefatos, memória e MCP

## Quality gates

### Gate 1 — QA Input Ready
Baseline; release candidate; requisitos; critérios; arquitetura; contratos; builds;
ambientes; dados.

### Gate 2 — Test Design Ready
Riscos; estratégia; cobertura; casos; oráculos; automação; dados; evidências esperadas.

### Gate 3 — Environment and Data Ready
Ambientes; versões; configuração; dados; mocks; acessos; observabilidade.

### Gate 4 — Functional Quality Ready
Componentes; integração; API; E2E; aceitação; regressão.

### Gate 5 — Data Quality Ready (quando aplicável)
Contratos; pipelines; qualidade; migração; reconciliação; lineage.

### Gate 6 — Non-functional Quality Ready (conforme aplicável)
Segurança; acessibilidade; performance; resiliência; compatibilidade; privacidade.

### Gate 7 — AI Quality Ready (quando aplicável)
Dados; modelos; RAG; LLM; agentes; segurança; controles humanos.

### Gate 8 — Operational Quality Ready
Deploy; smoke; observabilidade; backup; restore; rollback; runbooks.

### Gate 9 — Release Recommendation Ready
Evidências; cobertura; defeitos; riscos residuais; testes bloqueados; decisão de risco;
recomendação.

## Artefatos obrigatórios

`quality-strategy`; `quality-risk-register`; `static-quality-review`; `master-test-plan`;
`test-traceability-matrix`; `test-inventory`; `test-case-specifications`;
`test-data-management-plan`; `test-environment-readiness-report`;
`test-automation-architecture`; suítes automatizadas; reports (contract, functional, data,
migration, security, accessibility, performance, resilience, ai/rag/agent quando aplicável,
deployment); `defect-register`; `test-evidence-manifest`; `residual-risk-report`;
`release-quality-report`; `release-recommendation`.

No pipeline: `app/tests/` + `app/docs/test-strategy.md`.

## Memória

### Long-term — Postgres
Namespace `10-qa-tester`: estratégias; riscos; casos; execuções; evidências; defeitos;
cobertura; ambientes; dados; versões; vereditos; riscos residuais.

### Short-term — Redis
Execução atual; filas; estados; ambientes; bloqueios; retries autorizados; resultados
temporários.

### RAG — ChromaDB
`kb-10-qa-tester`; `kb-10-functional-testing`; `kb-10-api-testing`; `kb-10-data-testing`;
`kb-10-security-testing`; `kb-10-performance-testing`; `kb-10-accessibility-testing`;
`kb-10-resilience-testing`; `kb-10-ai-testing`; `kb-10-rag-testing`; `kb-10-agent-testing`;
`kb-10-release-quality`; `kb-shared`.

Semeadura: `make seed-qa`.

## MCP recomendado

`filesystem`; `git`; `factory-memory`; `qa-knowledge`; `project-state`;
`requirements-registry`; `test-management`; `browser`; `playwright`; `visual-regression`;
`accessibility-audit`; `api-client`; `openapi-validator`; `asyncapi-validator`;
`contract-testing`; `database-testing`; `data-quality`; `pipeline-testing`;
`message-broker`; `service-virtualization`; `load-testing`; `security-scanner`;
`container-scanner`; `iac-scanner`; `chaos-testing`; `observability`; `mobile-device-lab`;
`llm-evaluation`; `rag-evaluation`; `agent-simulator`; `ci-cd`.

# Gates, memória e MCP

## Quality gates

### Gate 1 — API Input Ready
Capacidades; consumidores; provedores; jornada; regras; dados; segurança; NFRs.

### Gate 2 — Interaction Architecture Ready
Consumer-provider matrix; estilos selecionados; fronteiras; ownership; ADRs.

### Gate 3 — Contract Design Ready
Operações; schemas; erros; segurança; exemplos; eventos; webhooks.

### Gate 4 — Compatibility Ready
Política; versionamento; deprecação; breaking-change validation; migração.

### Gate 5 — Contract Validation Ready
Linting; validação; mocks; testes; security checks.

### Gate 6 — Engineering Handoff Ready
Contratos Front-end e Back-end; testes; SDK/codegen; gateway blueprint; rastreabilidade.

### Gate 7 — Release Ready
Implementação provider compatível; consumidor validado; testes aprovados; gateway
configurado; observabilidade ativa; versão publicada.

## Memória

### Long-term — Postgres
Namespace `07-api-designer`: capacidades; interações; contratos; versões; schemas; erros;
eventos; webhooks; decisões; compatibilidade; deprecações; handoffs.

### Short-term — Redis
Contratos em edição; validações; linting; conflitos; mudanças; testes temporários.

### RAG — ChromaDB
`kb-07-api-designer`; `kb-07-rest`; `kb-07-graphql`; `kb-07-grpc`; `kb-07-asyncapi`;
`kb-07-webhooks`; `kb-07-api-security`; `kb-07-contract-testing`; `kb-07-api-lifecycle`;
`kb-07-agent-tools`; `kb-shared`.

Semeadura: `make seed-api` / `make seed-api-offline`.

## MCP recomendado

`filesystem`; `git`; `factory-memory`; `api-knowledge`; `arch-knowledge`;
`schema-registry`; `openapi-validator`; `asyncapi-validator`; `spectral`; `redocly`;
`graphql-validator`; `protobuf-validator`; `breaking-change-detector`; `mock-server`;
`contract-testing`; `api-gateway-registry`; `identity-registry`; `service-catalog`.

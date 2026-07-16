# Artefatos e handoffs

## Arquitetura e inventário
- `api-landscape`
- `consumer-provider-matrix`
- `api-capability-catalog`
- `api-interaction-map`
- `api-bill-of-materials`

## Contratos síncronos
- `openapi/*.yaml`
- `graphql/schema.graphql` (quando aplicável)
- `proto/*.proto` (quando aplicável)

## Contratos assíncronos
- `asyncapi/*.yaml`
- `events/*.schema.json`
- `webhooks/*.yaml`
- `streaming-contracts`

## Contratos especializados
- `ai-api-contracts`
- `agent-tool-contracts`
- `file-integration-contracts`
- `external-api-adapter-contracts`

## Governança
- `api-style-guide`
- `api-error-catalog`
- `api-security-matrix`
- `api-compatibility-policy`
- `api-versioning-policy`
- `api-deprecation-plan`
- `api-observability-spec`
- `api-gateway-blueprint`
- ADRs

## Engenharia
- `frontend-api-consumption-contract`
- `backend-api-provider-contract`
- `mock-server-spec`
- `sdk-generation-plan`
- `contract-test-plan`
- `api-test-fixtures`
- `api-traceability-matrix`

## Handoff para Front-end
SDK; operações; schemas; exemplos; mocks; erros; paginação; cache; retry; realtime;
autenticação; versionamento; behaviors por interação.

## Handoff para Back-end
Contratos provider; regras relacionadas; schemas; segurança; idempotência; concorrência;
eventos; dependências; auditoria; SLOs; testes provider.

## Handoff para QA
Contratos; exemplos; testes positivos/negativos; segurança; consumer/provider;
compatibilidade; eventos; idempotência; concorrência.

## Handoff para DevSecOps
Gateway blueprint; rotas; scopes; rate limits; quotas; WAF; validação; certificados;
version routing; observabilidade; deprecação; canary.

## Handoff para Reviewer
Contratos validados; lint reports; breaking-change reports; testes; ADRs; rastreabilidade;
riscos residuais.

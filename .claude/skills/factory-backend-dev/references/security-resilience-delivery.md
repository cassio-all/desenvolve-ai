# Segurança, resiliência, testes e entrega

## Segurança

Token validation; issuer; audience; scopes; roles; ownership; tenant; ABAC quando
aplicável; field security; secrets; encryption; audit logs; input limits; abuse controls.

Não confiar na autorização visual do Front-end. Não registrar secrets, tokens ou dados
sensíveis. Produzir `backend-security-implementation-report`.

## Multi-tenancy

Quando aplicável: tenant resolution; isolamento; persistência; caches; queues; logs;
quotas; cross-tenant protection.

## Erros

Consumir `api-error-catalog`. Mapear: domain; application; infrastructure; integration;
transport. Respostas aderentes ao contrato; sem detalhes internos.

Produzir `backend-error-mapping`.

## Resiliência

Por dependência: timeout; retry; backoff; jitter; circuit breaker; bulkhead; rate limiting;
fallback; degraded mode.

Retries devem respeitar idempotência e orçamento de latência. Não retry em operações
não idempotentes sem proteção.

## Configuração

Schema tipado para: ambientes; endpoints; credentials references; feature flags; limits;
timeouts; observability; workers. Validar no startup; falhar rapidamente se inválida.

Produzir `backend-configuration-schema`.

## Observabilidade

Structured logs; correlation ID; trace ID; metrics; distributed tracing; business metrics;
audit logs; dependency telemetry; dashboards; alerts; redaction.

Produzir `backend-observability-spec`.

## Health checks

Liveness; readiness; startup; dependency status; degraded status.

## Testes

Domain unit; application; repository; database integration; migration; provider contract;
consumer-driven contract; event contract; authorization; idempotency; concurrency;
resilience; external integration; performance; security; smoke.

Produzir `backend-test-report`, `backend-api-conformance-report`,
`backend-performance-report`, `backend-dependency-report`.

## Ambiente local

Dockerfile; compose; database; broker; migrations; seeds; mocks; scripts; commands;
documentation.

## Empacotamento e entrega

Executable service; dependency lock; container; health endpoints; configuration schema;
migration command; worker commands; deployment manifest; resource recommendations;
graceful shutdown; rollback instructions.

# API Observability Specification

## 1. Propósito

Toda API deve ser operável em produção com diagnóstico rápido e métricas acionáveis.

## 2. Headers

- `X-Correlation-Id`: aceito do consumidor ou gerado na borda.
- `traceparent`: propagação W3C quando OpenTelemetry estiver habilitado.
- `Idempotency-Key`: operações mutáveis críticas.

## 3. Logs estruturados

Campos mínimos:

```json
{
  "timestamp": "2026-07-09T12:00:00Z",
  "level": "INFO",
  "service": "orders-api",
  "operationId": "createOrder",
  "method": "POST",
  "pathTemplate": "/orders",
  "status": 201,
  "durationMs": 82,
  "correlationId": "01JABC...",
  "principalId": "user_123",
  "tenantId": "tenant_456"
}
```

## 4. Métricas mínimas

- request rate;
- error rate;
- duration p50/p95/p99;
- saturation;
- rate limit hits;
- auth failures;
- validation failures;
- dependency latency;
- idempotency replay count.

## 5. Tracing

Spans mínimos:

- HTTP ingress;
- auth validation;
- application service;
- database query;
- external API calls;
- message publish/consume.

## 6. Health checks

- `/health/live`: processo vivo.
- `/health/ready`: pronto para receber tráfego.
- `/health/dependencies`: dependências críticas, se permitido.

## 7. SLO

Defina por API:

- disponibilidade;
- latência p95/p99;
- taxa de erro;
- tempo de recuperação;
- volume esperado;
- limites de payload.

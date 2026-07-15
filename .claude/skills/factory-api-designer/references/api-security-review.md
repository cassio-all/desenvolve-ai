---
name: API Security Review
description: Revisa segurança de APIs, incluindo autenticação, autorização, OWASP API Top 10, BOLA/BFLA, JWT, OAuth/OIDC, rate limits, validação, exposição de dados e hardening. Use antes de publicar APIs ou ao revisar contratos/código.
when_to_use: Use para security review de OpenAPI, código de endpoints, gateways, BFF, webhooks, GraphQL, gRPC ou eventos.
argument-hint: [openapi.yaml|endpoint|security concern]
allowed-tools: Read, Grep, Glob, Bash
---

# API Security Review Skill

## Objetivo

Identificar e corrigir riscos de segurança em contratos e implementações de API.

## Ameaças prioritárias

- Broken Object Level Authorization.
- Broken Function Level Authorization.
- Broken authentication.
- Excessive data exposure.
- Mass assignment.
- Unrestricted resource consumption.
- SSRF via payloads ou URLs externas.
- Unsafe file upload/download.
- Injection em filtros, queries, sort e search.
- Sensitive data leakage em logs, erros e responses.
- Insecure webhooks sem assinatura/replay protection.

## Checklist por operação

- [ ] Existe autenticação definida?
- [ ] Existe autorização por recurso, não só por role global?
- [ ] Escopos estão mínimos e específicos?
- [ ] IDs de recursos são protegidos contra enumeração ou acesso indevido?
- [ ] O response expõe apenas campos necessários?
- [ ] Campos write-only/read-only estão corretos?
- [ ] Payload bloqueia propriedades inesperadas?
- [ ] Há rate limit/quotas para endpoints caros?
- [ ] Há limite de tamanho para request body, page size e filtros?
- [ ] Erros não vazam stack trace, SQL, framework ou secrets?
- [ ] Logs mascaram tokens, documentos, emails, telefones e dados sensíveis?
- [ ] Webhooks têm assinatura, timestamp e janela anti-replay?
- [ ] Operações mutáveis têm idempotência quando sujeitas a retry?

## OAuth/OIDC

Defina por operação:

```yaml
security:
  - OAuth2:
      - orders:read
      - orders:write
```

Scopes devem ser granulares:

```text
customers:read
customers:write
orders:read
orders:write
payments:capture
admin:users:manage
```

Evite scopes amplos como:

```text
api:all
user
admin
```

## JWT

Verifique:

- assinatura via JWKS;
- issuer;
- audience;
- exp/nbf/iat;
- clock skew;
- rotação de chaves;
- algoritmo permitido;
- rejeição de `alg=none`;
- não confiar em claims sem validação de política.

## Webhooks

Exija:

```text
X-Signature: hmac-sha256=...
X-Timestamp: 2026-07-09T12:00:00Z
X-Event-Id: evt_123
```

Valide:

- assinatura HMAC ou chave assimétrica;
- timestamp recente;
- replay protection por event ID;
- retries documentados;
- idempotência no consumidor.

## Saída esperada

Classifique achados como:

- Critical
- High
- Medium
- Low
- Informational

Para cada achado, entregue:

```markdown
### [Severity] Título
**Local:** endpoint/arquivo/schema
**Risco:** impacto concreto
**Evidência:** trecho ou comportamento observado
**Correção recomendada:** ação específica
**Teste de regressão:** como validar que foi corrigido
```

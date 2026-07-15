# API Security Guardrails

## Blockers

Bloqueie entrega se existir:

- endpoint sensível sem autenticação;
- auth sem autorização por recurso;
- token/secret hardcoded;
- stack trace em response;
- PII desnecessária em response/log;
- upload sem limite/tipo/scan;
- webhook sem assinatura;
- GraphQL sem limite de complexidade/profundidade;
- endpoint caro sem rate limit;
- mutation crítica sem idempotência quando sujeita a retry.

## Defaults seguros

- TLS obrigatório.
- JWT validado por issuer/audience/exp/JWKS.
- Rejeitar propriedades desconhecidas em requests críticos.
- Máximo de page size.
- Rate limit por consumer/principal/IP quando aplicável.
- Logs mascarados.
- Erros genéricos para falhas internas.

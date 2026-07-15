---
name: API BFF Mobile Design
description: Desenha APIs Backend-for-Frontend para web/mobile, com foco em jornadas, composição de dados, performance, payloads compactos, cache, offline-first, versionamento de app e experiência do frontend. Use quando a API é consumida por telas, mobile apps ou frontends específicos.
when_to_use: Use para APIs orientadas a UI, mobile, dashboards, SPAs, Flutter/React Native ou quando REST puro gerar overfetching/underfetching.
argument-hint: [tela|jornada|mobile feature]
allowed-tools: Read, Write, Edit, Grep, Glob
---

# API BFF Mobile Design Skill

## Objetivo

Criar APIs orientadas à experiência do usuário sem comprometer governança, segurança e reutilização do domínio.

## Quando usar BFF

Use BFF quando:

- múltiplos serviços precisam ser compostos para uma tela;
- o frontend sofre com overfetching/underfetching;
- mobile precisa payload compacto e versão estável;
- há jornadas diferentes para web, app e admin;
- regras de apresentação não devem poluir APIs de domínio.

## Padrões

### Endpoint por jornada/tela

```text
GET /bff/mobile/home
GET /bff/mobile/orders/{orderId}/summary
GET /bff/admin/customers/{customerId}/dashboard
```

### Payload orientado a UI, mas sem regras sensíveis

```json
{
  "screen": "orderSummary",
  "data": {
    "orderId": "ord_123",
    "status": "paid",
    "total": {"amount": 129.9, "currency": "USD"}
  },
  "actions": [
    {"id": "cancelOrder", "enabled": true, "reason": null}
  ]
}
```

## Mobile constraints

- latência p95 por tela;
- tamanho máximo de payload;
- cache e ETag;
- retry/backoff;
- tolerância offline;
- compatibilidade com versões antigas do app;
- feature flags;
- fallback para campos ausentes.

## Checklist

- [ ] A API reduz chamadas sem virar “God endpoint”.
- [ ] Dados sensíveis são filtrados por perfil e contexto.
- [ ] Campos opcionais têm comportamento documentado.
- [ ] App antigo não quebra ao receber campo novo.
- [ ] Erros mapeiam para estados de UI.
- [ ] Métricas de tela/jornada estão definidas.
- [ ] Timeouts e fallback estão definidos.

## Saída esperada

Entregue:

- endpoint BFF proposto;
- contratos request/response;
- composição de serviços;
- estratégia de cache;
- tratamento de erro orientado à UI;
- riscos de acoplamento;
- handoff para Frontend/Mobile e Backend.

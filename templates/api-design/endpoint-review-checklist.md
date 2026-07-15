# Endpoint Review Checklist

## Endpoint

```text
<METHOD> <PATH>
```

## Design

- [ ] Nome do recurso é claro.
- [ ] Método HTTP é correto.
- [ ] Path não expõe implementação interna.
- [ ] Operação tem `operationId` único.
- [ ] Status codes são semânticos.

## Request

- [ ] Path params tipados.
- [ ] Query params documentados.
- [ ] Body validado.
- [ ] Campos extras bloqueados quando necessário.
- [ ] Exemplos realistas.

## Response

- [ ] Schema explícito.
- [ ] Campos sensíveis filtrados.
- [ ] Lista paginada se aplicável.
- [ ] Headers úteis documentados.

## Erros

- [ ] 400/422 validação.
- [ ] 401 auth ausente/inválida.
- [ ] 403 sem permissão.
- [ ] 404 recurso inexistente.
- [ ] 409 conflito.
- [ ] 429 rate limit.
- [ ] 5xx genérico sem vazamento.

## Segurança

- [ ] Authn.
- [ ] Authz por recurso.
- [ ] Scopes mínimos.
- [ ] Rate limit.
- [ ] Idempotência se mutável e sujeito a retry.

## Operação

- [ ] Logs estruturados.
- [ ] Correlation ID.
- [ ] Métricas.
- [ ] Trace.
- [ ] Testes de contrato.

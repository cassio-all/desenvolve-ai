# API Testing Specification

## 1. Camadas de teste

| Camada | Objetivo |
|---|---|
| Unit | Validar lógica isolada |
| Integration | Validar API + DB/dependências controladas |
| Contract | Validar implementação contra contrato |
| Consumer-driven | Validar compatibilidade com consumidores |
| E2E | Validar jornada crítica |
| Security | Validar authz, input, abuso e vazamento |
| Performance | Validar latência, throughput e limites |

## 2. Contract test mínimo

Para cada operação:

- request válido;
- response válido;
- request inválido;
- auth ausente;
- auth insuficiente;
- not found;
- conflito;
- rate limit quando aplicável.

## 3. Test data

- Use factories.
- Evite dependência de dados compartilhados frágeis.
- Tenha fixtures por cenário.
- Dados sensíveis devem ser sintéticos.

## 4. CI/CD

O pipeline deve falhar em:

- contrato inválido;
- breaking change não aprovado;
- testes de contrato falhando;
- security scan crítico;
- coverage mínimo não atingido;
- documentação quebrada.

## 5. Matriz de teste

```markdown
| Operation | Happy path | Validation | Authn | Authz | Not found | Conflict | Rate limit | Contract |
|---|---|---|---|---|---|---|---|---|
```

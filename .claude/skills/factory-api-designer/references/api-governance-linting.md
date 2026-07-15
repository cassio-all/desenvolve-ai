---
name: API Governance Linting
description: Aplica governança em contratos OpenAPI/AsyncAPI com style guide, Spectral/Redocly, naming conventions, versionamento, breaking change detection e scorecard de qualidade. Use ao revisar contratos, preparar pull request ou criar standards de API.
when_to_use: Use quando o usuário pedir lint, padronização, governança, API style guide, scorecard, breaking changes ou quality gates.
argument-hint: [openapi.yaml|asyncapi.yaml|pull request]
allowed-tools: Read, Write, Edit, Grep, Glob, Bash
---

# API Governance Linting Skill

## Objetivo

Garantir que contratos de API sigam padrões de organização, segurança, documentação, compatibilidade e developer experience.

## Quality gates mínimos

- Contrato parseia sem erro.
- `info`, `servers`, `tags`, `paths` e `components` estão completos.
- Toda operação tem `operationId`, `summary`, `description`, `tags` e `responses`.
- Toda operação protegida tem `security` explícito.
- Toda operação tem pelo menos um exemplo de sucesso e um exemplo de erro.
- Status codes são semânticos.
- Schemas possuem tipos explícitos, required, format e examples.
- Modelos de erro são padronizados.
- Não há breaking change sem versionamento ou aprovação.

## Naming conventions

- Paths: kebab-case plural para coleções.
- Path params: camelCase com sufixo `Id` quando identificador.
- Schemas: PascalCase.
- Properties JSON: camelCase.
- operationId: verbo + recurso + qualificadores.

Exemplos:

```yaml
operationId: listCustomers
operationId: createCustomer
operationId: getCustomerById
operationId: cancelOrder
```

## Breaking changes comuns

- Remover endpoint, método, parâmetro ou campo.
- Renomear path, campo, enum ou operationId.
- Tornar campo opcional em obrigatório em request.
- Tornar campo obrigatório ausente em response.
- Restringir enum existente.
- Alterar tipo ou formato de campo.
- Alterar semântica de status code.
- Mudar autenticação/escopos exigidos sem migração.

## Non-breaking changes comuns

- Adicionar endpoint novo.
- Adicionar campo opcional em response.
- Adicionar enum apenas quando consumidores toleram valores desconhecidos.
- Adicionar query param opcional.
- Adicionar exemplo ou documentação.

## Scorecard

Pontue de 0 a 100:

- 15: Resource model e semântica HTTP.
- 12: Consistência de naming e payload.
- 12: Segurança por operação.
- 10: Schemas e validação.
- 10: Erros padronizados.
- 8: Paginação/filtros/ordenação.
- 8: Idempotência/retry.
- 8: Versionamento e compatibilidade.
- 7: Observabilidade.
- 10: Documentação e exemplos.

## Saída esperada

```markdown
## Resultado da Governança
Score: NN/100
Status: Approved | Approved with comments | Blocked

## Violações Bloqueantes
...

## Melhorias Recomendadas
...

## Breaking Change Analysis
...

## Patch Sugerido
...
```

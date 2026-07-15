---
name: design-api-contract
description: Projeta o contrato OpenAPI (REST/JSON) entre front e back a partir do modelo de dados e da jornada. Produz app/backend/openapi.json. Use na fase de arquitetura (agente 07).
---

# design-api-contract

Gera o **contrato de API** (OpenAPI 3) que serve de fonte da verdade para front e back.

## Quando usar
- Após Data Architect (06) definir as entidades.

## Procedimento
1. Ler `data-architecture` (entidades) e `ux-design` (ações por tela).
2. Para cada entidade, gerar rotas CRUD + `/health`.
3. Definir segurança (Bearer) e versionamento (path `v1`).
4. Salvar `openapi.json` e registrar o artefato `api-contract`.

## Saída
- `data/projects/<id>/app/backend/openapi.json` válido.

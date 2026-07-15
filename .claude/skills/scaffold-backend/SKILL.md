---
name: scaffold-backend
description: Scaffold do back-end (FastAPI) da aplicação gerada, implementando o contrato de API sobre o modelo de dados. Produz app/backend/. Use na fase de engenharia (agente 09).
---

# scaffold-backend

Cria o esqueleto do **back-end** (FastAPI) da aplicação a ser entregue.

## Quando usar
- Após API Designer (07) e Data Architect (06) publicarem contrato e schema.

## Procedimento
1. Ler `api-contract` (endpoints) e `data-architecture` (entidades/schema).
2. Gerar `app/backend/main.py` (rotas), `requirements.txt`, `seed.json` e integrar o `schema.sql`.
3. Expor `GET /health` com entities/records; carregar seed no startup.
4. Aplicar regras de negócio e validações do Business Analyst (04).
5. Registrar o artefato `backend-app`.

## Saída
- `data/projects/<id>/app/backend/` executável (`uvicorn main:app` a partir de `app/backend/`).
- Compatível com o runtime do Consumo (`docs/consumo-runtime.md`).

## Fonte da verdade (runtime)
O runtime implementa esta skill em [`src/factory/codegen/app_backend.py`](../../../src/factory/codegen/app_backend.py)
(`render_backend`), gerando o CRUD do domínio a partir de `specs/domain-model.json` e
`specs/openapi.json`, com as regras de `artifacts/04-ba-rules.json`. Mesmo contrato de
artefatos do plano [`docs/agentic-codegen-plan.md`](../../../docs/agentic-codegen-plan.md).

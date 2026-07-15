---
name: scaffold-frontend
description: Scaffold do front-end da aplicação gerada a partir da jornada de UX e do contrato de API. Produz app/frontend/ navegável. Use na fase de engenharia (agente 08).
---

# scaffold-frontend

Cria o esqueleto do **front-end** da aplicação a ser entregue.

## Quando usar
- Após UX (03) e API Designer (07) publicarem jornada e contrato.

## Procedimento
1. Ler `ux-design` (telas/jornada) e `api-contract` (endpoints).
2. Gerar `app/frontend/index.html` com navegação por telas e chamadas à API.
   - Base da API: `location.pathname + '/api'` (relativa — funciona sob `/apps/<id>/` via proxy).
3. Aplicar princípios de usabilidade (feedback, prevenção de erro, consistência).
4. Registrar o artefato `frontend-app`.

## Saída
- `data/projects/<id>/app/frontend/` pronto para o runtime do Consumo (`docs/consumo-runtime.md`).

## Fonte da verdade (runtime)
O runtime implementa esta skill em [`src/factory/codegen/app_frontend.py`](../../../src/factory/codegen/app_frontend.py)
(`render_frontend`), gerando a SPA a partir de `artifacts/03-ux-journey.json` (telas, rotas,
ações, formulários, `api_calls`). Mesmo contrato de artefatos do plano
[`docs/agentic-codegen-plan.md`](../../../docs/agentic-codegen-plan.md) — uma só fonte de verdade.

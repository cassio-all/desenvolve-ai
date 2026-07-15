---
name: author-tests
description: Elabora e executa a bateria de testes da aplicação gerada (unitário, contrato, E2E, acessibilidade) e emite o veredito. Produz app/tests/. Use na fase de qualidade (agente 10).
---

# author-tests

Cria e roda os **testes** da aplicação gerada, emitindo o veredito de qualidade.

## Quando usar
- Após front (08) e back (09) entregarem o código.

## Procedimento
1. Ler `api-contract` e `backend-app` (endpoints) e `ux-design` (telas).
2. Gerar `app/tests/test_app.py` (contrato + smoke).
3. Executar (`pytest`) e coletar cobertura.
4. Emitir `test-report` com `verdict` (passed/failed) e reportar defeitos.

## Saída
- `data/projects/<id>/app/tests/` + relatório de qualidade.

# Backend da aplicação

## 1. Objetivo
Expor as entidades do domínio e o health-check via FastAPI, com seed carregado no startup.

## 2. Escopo
- Incluído: API REST das entidades, seed em memória, problem+json.
- Fora: persistência durável, autenticação de usuário.

## 3. Contexto
Implementa o contrato do agente 07 sobre o modelo do 06. Entrypoint `app/backend/main.py`.

## 4. Requisitos relacionados
- Endpoints: /health, /v1/colaboradors, /v1/colaboradors/{colaboradorId}, /v1/solicitacaos, /v1/solicitacaos/{solicitacaoId}, /v1/aprovacaos, /v1/aprovacaos/{aprovacaoId}, /v1/anexos, /v1/anexos/{anexoId}

## 5. Restrições
- Stack: FastAPI (Python 3.11), camadas rota→serviço→repositório
- Sem dependências além de `app/backend/requirements.txt`.

## 6. Premissas
- Seed sintético suficiente para a app funcionar sem fontes reais.

## 7. Arquitetura
- Estilo: camadas (apresentação, aplicação, dados) + eventos assíncronos
- Camadas: rota (I/O + validação Pydantic) → serviço (regra de negócio) → repositório (persistência)

## 8. Responsabilidades
- Servir `/health`, `/v1/<entidade>s` e `/v1/seed/catalog`.

## 9. Fluxos de execução
- Startup carrega `seed.json` (ou embutido) → `STORE` em memória → rotas de coleção/item respondem a partir do `STORE`.

## 10. Interfaces
- `/health`
- `/v1/colaboradors`
- `/v1/colaboradors/{colaboradorId}`
- `/v1/solicitacaos`
- `/v1/solicitacaos/{solicitacaoId}`
- `/v1/aprovacaos`
- `/v1/aprovacaos/{aprovacaoId}`
- `/v1/anexos`
- `/v1/anexos/{anexoId}`

## 11. Modelo de dados
- Entidades: colaborador, solicitacao, aprovacao, anexo
- Persistência: 3FN (ER)

## 12. Configuração
- `seed.json` (co-localizado) tem precedência sobre o seed embutido.
- Porta definida pela fábrica no start (`--port`).

## 13. Segurança
- validação de entrada
- authz por recurso (evitar BOLA)
- segredos fora do código
- logs mascarados

## 14. Observabilidade
- `GET /health` retorna `entities` e `records`.

## 15. Resiliência
- retry+backoff (erros transitórios)
- circuit breaker
- timeouts
- idempotência (Idempotency-Key)

## 16. Desempenho e capacidade
- Dataset de seed pequeno; respostas O(n) sobre listas em memória.

## 17. Modos de falha
- Tratamento de erros: application/problem+json (RFC 9457) com correlationId

## 18. Deployment
- `cd app/backend && uvicorn main:app --host 127.0.0.1 --port <porta>`.

## 19. Testes
- Testes de contrato/integração em `app/tests/` (ver `test_app.py`).

## 20. Decisões arquiteturais
- ADR-BE01 — FastAPI em camadas (rota→serviço→repositório) com problem+json, resiliência e seed de dados (aceito)

## 21. Limitações conhecidas
- Dados voláteis (memória); reinício recarrega o seed.

## 22. Procedimentos de manutenção
- Edite `seed.json` para alterar os dados de exemplo.

## 23. Histórico de alterações
- 2026-07-12 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).

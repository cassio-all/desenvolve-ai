# Contrato de API

## 1. Objetivo
Definir o contrato REST entre front e back da aplicação.

## 2. Escopo
- Incluído: recursos, status codes, erros problem+json.
- Fora: gateway/rate-limit de produção.

## 3. Contexto
Estilo: REST/JSON (resource-oriented, OpenAPI 3.1). Especificação em `app/backend/openapi.json`.

## 4. Requisitos relacionados
- Entidades: colaborador, solicitacao, aprovacao, anexo

## 5. Restrições
- Versionamento: path (/v1) com política de deprecação (Deprecation/Sunset)
- Erros: application/problem+json (RFC 9457: type/title/status/detail/instance + code/correlationId/errors)

## 6. Premissas
- Contrato é a fonte da verdade entre 08 e 09.

## 7. Arquitetura
- Autenticação: OAuth2 Bearer (scopes por operação) + API key
- Paginação: cursor (pageToken/nextPageToken) para coleções

## 8. Responsabilidades
- Expor coleções/itens das entidades e health.

## 9. Fluxos de execução
- Front → `/apps/<id>/api/v1/<entidade>s` → backend responde JSON.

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
- Recursos: /v1/colaboradors, /v1/solicitacaos, /v1/aprovacaos, /v1/anexos

## 12. Configuração
- OpenAPI em `app/backend/openapi.json`.

## 13. Segurança
- Status codes: [200, 201, 202, 204, 400, 401, 403, 404, 409, 422, 429, 500]
- Idempotência: Idempotency-Key em POST com efeito colateral

## 14. Observabilidade
- `/health` como probe de disponibilidade.

## 15. Resiliência
- Erros padronizados em problem+json; 404 previsível por item inexistente.

## 16. Desempenho e capacidade
- Paginação por `limit` (máx. 200).

## 17. Modos de falha
- Recurso inexistente → 404 problem+json.

## 18. Deployment
- Servido pelo backend; consumido via proxy da fábrica.

## 19. Testes
- Testes de contrato contra o OpenAPI (agente 10).

## 20. Decisões arquiteturais
- ADR-API01 — REST resource-oriented com OpenAPI 3.1, problem+json e cursor pagination (aceito)

## 21. Limitações conhecidas
- Escrita não persiste (seed em memória).

## 22. Procedimentos de manutenção
- Atualize `openapi.json` + rotas em `main.py`.

## 23. Histórico de alterações
- 2026-07-11 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).

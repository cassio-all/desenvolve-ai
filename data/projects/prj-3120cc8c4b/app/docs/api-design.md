# Design de API — Aplicação

> Gerado pelo agente **07 API Designer**, fundamentado na base de conhecimento de
> APIs (RAG) — REST guidelines, RFC 9110 (HTTP), RFC 9457 (problem+json), OpenAPI, OAuth.

## 1. Estilo e princípios
- REST/JSON (resource-oriented, OpenAPI 3.1)
- Recursos no plural, métodos padrão HTTP, ações customizadas só quando não-CRUD.

## 2. Recursos e endpoints
- `/v1/consultas` (GET, POST) · `/v1/consultas/{consultaId}` (GET, PATCH, DELETE)
- `/v1/pacientes` (GET, POST) · `/v1/pacientes/{pacienteId}` (GET, PATCH, DELETE)
- `/v1/medicos` (GET, POST) · `/v1/medicos/{medicoId}` (GET, PATCH, DELETE)
- `/v1/horarios` (GET, POST) · `/v1/horarios/{horarioId}` (GET, PATCH, DELETE)
- `/v1/especialidades` (GET, POST) · `/v1/especialidades/{especialidadeId}` (GET, PATCH, DELETE)

## 3. Erros (RFC 9457)
- application/problem+json (RFC 9457: type/title/status/detail/instance + code/correlationId/errors)

## 4. Paginação
- cursor (pageToken/nextPageToken) para coleções

## 5. Versionamento
- path (/v1) com política de deprecação (Deprecation/Sunset)

## 6. Segurança
- pública (app de demonstração sob /apps/<id>/api; sem auth no runtime)
- Idempotência: Idempotency-Key em POST com efeito colateral
- Status codes: 200, 201, 202, 204, 400, 401, 403, 404, 409, 422, 429, 500

## 7. Contrato
- OpenAPI 3.1 em `app/backend/openapi.json`.

## 8. Decisões de arquitetura (ADRs)
### ADR-API01 — REST resource-oriented com OpenAPI 3.1, problem+json e cursor pagination (aceito)
- **Contexto:** Contrato como fonte da verdade entre front (08) e back (09); consumo previsível e seguro alinhado às guidelines (Google AIP/Zalando/MS).
- **Decisão:** Recursos no plural, métodos padrão HTTP, erros em application/problem+json (RFC 9457), versão no path (/v1), paginação por cursor, OAuth2 Bearer com scopes e Idempotency-Key em criações.
- **Consequências:** Consistência e DX; disciplina de versionamento/linting (Spectral) necessária para evitar breaking changes silenciosos.

## 9. Frameworks aplicados
—

## 10. Referências (RAG — base de conhecimento de APIs)
- _(base vazia — rode `make seed-api` para ingerir as referências)_

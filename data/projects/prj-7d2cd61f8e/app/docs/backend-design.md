# Design de Back-end — Aplicação

> Gerado pelo agente **09 Back-end Dev**, fundamentado na base de back-end (RAG) e na
> leitura cruzada das bases de solução (05), dados (06), API (07) e front-end (08).

## 1. Stack e estilo
- FastAPI (Python 3.11), camadas rota→serviço→repositório
- Estilo da solução (05): camadas (apresentação, aplicação, dados) + eventos assíncronos
- Entrypoint: `app/backend/main.py`

## 2. Camadas
rota (I/O + validação Pydantic) → serviço (regra de negócio) → repositório (persistência)

## 3. Endpoints (contrato do agente 07)
/health, /v1/consultas, /v1/consultas/{consultaId}, /v1/pacientes, /v1/pacientes/{pacienteId}, /v1/medicos, /v1/medicos/{medicoId}, /v1/horarios, /v1/horarios/{horarioId}, /v1/especialidades, /v1/especialidades/{especialidadeId}

## 4. Persistência (modelo do agente 06)
- **Modelo:** 3FN (ER)
- **Padrões:** repository, migrations (Alembic), pool de conexões, evitar N+1, locking otimista, seed.json no startup se DB vazio

## 4.1 Seed de dados
- **Synthetic:** `True`
- **Registros:** 40
- Arquivos: `seed.json`, `seed.sql`, `schema.sql`, `data_catalog.json`

## 5. Tratamento de erros
- application/problem+json (RFC 9457) com correlationId

## 6. Resiliência
- retry+backoff (erros transitórios)
- circuit breaker
- timeouts
- idempotência (Idempotency-Key)

## 7. Segurança
- validação de entrada
- authz por recurso (evitar BOLA)
- segredos fora do código
- logs mascarados

## 8. Decisões de arquitetura (ADRs)
### ADR-BE01 — FastAPI em camadas (rota→serviço→repositório) com problem+json, resiliência e seed de dados (aceito)
- **Contexto:** Implementar o contrato do agente 07 sobre o modelo do agente 06, coerente com a arquitetura do agente 05 (camadas (apresentação, aplicação, dados) + eventos assíncronos). Sem fontes reais, a app ainda precisa subir com dados navegáveis.
- **Decisão:** FastAPI + Pydantic, separação em camadas, erros em problem+json, async em I/O, resiliência (retry/circuit breaker/idempotência) e dataset seed (sintético ou bootstrap) carregado no startup.
- **Consequências:** Testabilidade e clareza; disciplina de camadas necessária para não vazar infraestrutura no domínio; MVP demonstrável sem ETL do cliente.

## 9. Frameworks aplicados
Clean Architecture, Clean Code, DAMA DMBOK, DDD, FastAPI, Persistence, Raft, Resilience, arc42

## 10. Referências (RAG — back-end + leitura cruzada 05/06)
- Implementação de API (FastAPI/Python) (FastAPI) — FastAPI, p. 1 · https://fastapi.tiangolo.com/
- Clean Code (Robert C. Martin) — Clean Code, p. 1 · https://github.com/jnguyen095/clean-code/
- specs
- docs
- Acesso a dados e persistência (comunidade) — Persistence, p. 1 · https://www.postgresql.org/docs/
- Domain-Driven Design (Eric Evans) — DDD, p. 1 · https://domainlanguage.com/
- Resiliência e confiabilidade (comunidade) — Resilience, p. 1 · https://learn.microsoft.com/azure/architecture/patterns/
- In Search of an Understandable Consensus Algorithm (Raft) (Diego Ongaro & John Ousterhout (Stanford)) — Raft, p. 10 · https://raft.github.io/raft.pdf
- Clean Architecture (Robert C. Martin) (Robert C. Martin) — Clean Architecture, Fonte recomendada (referência) · https://github.com/GunterMueller/Books-3/
- Domain-Driven Design (Eric Evans) (Eric Evans) — DDD, Fonte recomendada (referência) · https://github.com/gmoral/Books/
- In Search of an Understandable Consensus Algorithm (Raft) (Diego Ongaro & John Ousterhout (Stanford)) — Raft, p. 14–15 · https://raft.github.io/raft.pdf
- arc42 documentation template (arc42 (Starke/Hruschka)) — arc42, p. 1 · https://arc42.org/
- DAMA-DMBOK (DAMA International) — DAMA DMBOK, p. 1 · https://dama.org/learning-resources/dama-data-management-body-of-knowledge-dmbok/

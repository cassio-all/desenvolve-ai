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
—

## 10. Referências (RAG — back-end + leitura cruzada 05/06)
- (fonte)
- (fonte)

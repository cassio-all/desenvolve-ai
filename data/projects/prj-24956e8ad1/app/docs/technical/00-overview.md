# Visão técnica da solução — Portal Docs

## 1. Objetivo
Entregar **Portal Docs** como aplicação web funcional (SPA + API) gerada pela fábrica. Documentação de teste.

## 2. Escopo
- Incluído: Início
- Fora: deploy em nuvem/produção, autenticação de usuário final, dados reais (usa seed sintético).

## 3. Contexto
- Aplicação de referência construída a partir do business case submetido.

## 4. Requisitos relacionados
- NFRs de arquitetura (05): ver solution-architecture.md

## 5. Restrições
- Stack: FastAPI (Python 3.11) + SPA vanilla self-contained.
- Execução local; sem dependência de nuvem em runtime.

## 6. Premissas
- Sem fontes de dados reais → seed sintético.
- A app roda no venv da fábrica (fastapi/uvicorn/pydantic presentes).

## 7. Arquitetura
- **Front** (`app/frontend/index.html`): SPA que chama a API em `location.pathname + '/api'`.
- **Back** (`app/backend/main.py`): FastAPI com seed em memória.
- **Fábrica**: sobe o backend numa porta dedicada e faz proxy de `/apps/<id>/api/*` → backend (same-origin, sem CORS).

## 8. Responsabilidades
- Front: navegação e apresentação.
- Back: expor entidades e health.
- Fábrica: runtime, proxy, entrega (ZIP/docs).

## 9. Fluxos de execução
- Consumo → **Abrir aplicação** → `runtime/start` sobe o backend → abre `/apps/<id>/` → o front consome `/apps/<id>/api/...`.

## 10. Interfaces
- Endpoints da app: /health
- Entrega: `/apps/<id>/` (app), `/api/projects/<id>/source.zip` (código), `/api/projects/<id>/docs` (docs).

## 11. Modelo de dados
- Entidades: item
- Registros no seed: 4

## 12. Configuração
- Portal da fábrica: `FACTORY_APP_PORT_BASE` (8100), `FACTORY_APP_PORT_SPAN` (200), `FACTORY_APP_START_TIMEOUT_S` (15).
- Backend da app: lê `app/backend/seed.json` no startup; se ausente, usa o seed embutido.

## 13. Segurança
- Rotas da fábrica autenticadas (cookie/API key).
- Backend da app escuta em `127.0.0.1` (não exposto diretamente).
- Sem segredos no código gerado.

## 14. Observabilidade
- `GET /health` (entities/records).
- Auditoria e FinOps da fábrica cobrem a geração.

## 15. Resiliência
- Runtime health-gated e idempotente (reusa processo saudável).
- Seed embutido como fallback do `seed.json`.

## 16. Desempenho e capacidade
- Seed pequeno, latência local baixa; app single-worker.

## 17. Modos de falha
- App sem `main.py` → `503`.
- Porta preferida ocupada → varredura da faixa.

## 18. Deployment
- Local, pelo portal (Consumo → Abrir aplicação); `uvicorn main:app`.

## 19. Testes
- Veredito QA: — · cobertura —%
- Casos: — (falhas: —)

## 20. Decisões arquiteturais
- Sem ADRs registrados neste componente.
- Sem ADRs registrados neste componente.

## 21. Limitações conhecidas
- Runtime local single-process; sem orquestrador.
- Docs completas apenas para projetos gerados após esta versão.

## 22. Procedimentos de manutenção
- Baixe o código em **Consumo → Código-fonte** (`<nome>.zip`).
- Rode localmente: `cd app/backend && uvicorn main:app --port 8100`.
- Regerar documentação: reexecute o pipeline ou `POST /api/projects/<id>/docs/regenerate`.

## 23. Histórico de alterações
- 2026-07-12 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).

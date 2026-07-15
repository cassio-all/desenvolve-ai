# Visão técnica da solução — Aplicação

## 1. Objetivo
Entregar **Aplicação** como aplicação web funcional (SPA + API) gerada pela fábrica. Portal de Reembolsos. Problema: colaboradores perdem horas com planilhas, gerando retrabalho, impacto e urgência. Estratégia: alinhado a OKR de eficiência e crescimento, reduzindo risco e melhorando a experiência do cliente com vantagem competitiva. Proposta de valor: resolve a dor do cliente com solução diferenciada e única para o negócio. Benefícios: redução de custo, produtividade, receita e qu

## 2. Escopo
- Incluído: Login e acesso, Escolher, selecionar e preencher formulário, Confirmar e acompanhar status, Menu, botão, voltar e próximo entre telas e páginas com navegação. Produto/app/plataforma simples, com foco, MVP mínimo, intuitivo, claro e rápido. MVP viável na primeira versão com escopo; futuro em fase 2/backlog. Campos: nome, status, preço, documento, histórico. Trata erro, exceção, campo incompleto, sem acesso e recusado, com validação e feedback. Usuário: cliente, gestor, operador, admin (persona). Métrica: conversão, tempo economizado, satisfação e sucesso.
- Fora: deploy em nuvem/produção, autenticação de usuário final, dados reais (usa seed sintético).

## 3. Contexto
- Problema:
- colaboradores perdem horas com planilhas, gerando retrabalho, impacto e urgência.
- resolve a dor do cliente com solução diferenciada e única para o negócio.

## 4. Requisitos relacionados
- KPIs: redução de custo, produtividade, receita e qualidade estimados em 30% e em R$., ROI e payback de 6 meses, VPL/NPV positivo, TIR, margem, CAPEX, OPEX, TCO e orçamento.
- Jobs To Be Done: Quando preciso lidar com colaborador, quero um fluxo digital claro, para concluir rápido e sem retrabalho.
- NFRs de arquitetura (05): ver solution-architecture.md

## 5. Restrições
- Stack: FastAPI (Python 3.11) + SPA vanilla self-contained.
- Execução local; sem dependência de nuvem em runtime.
- {'lgpd': 'mascarar dados'}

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
- Endpoints da app: /health, /v1/colaboradors, /v1/colaboradors/{colaboradorId}, /v1/solicitacaos, /v1/solicitacaos/{solicitacaoId}, /v1/aprovacaos, /v1/aprovacaos/{aprovacaoId}, /v1/anexos, /v1/anexos/{anexoId}
- Entrega: `/apps/<id>/` (app), `/api/projects/<id>/source.zip` (código), `/api/projects/<id>/docs` (docs).

## 11. Modelo de dados
- Entidades: colaborador, solicitacao, aprovacao, anexo
- Registros no seed: 32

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
- Veredito QA: passed · cobertura 82%
- Casos: 11 (falhas: 0)

## 20. Decisões arquiteturais
- ADR-001 — Arquitetura em camadas com API FastAPI e Postgres para o MVP (aceito)
- ADR-OPS01 — Esteira DevSecOps com gates de segurança shift-left, SBOM e assinatura (aceito)

## 21. Limitações conhecidas
- Runtime local single-process; sem orquestrador.
- Docs completas apenas para projetos gerados após esta versão.

## 22. Procedimentos de manutenção
- Baixe o código em **Consumo → Código-fonte** (`<nome>.zip`).
- Rode localmente: `cd app/backend && uvicorn main:app --port 8100`.
- Regerar documentação: reexecute o pipeline ou `POST /api/projects/<id>/docs/regenerate`.

## 23. Histórico de alterações
- 2026-07-12 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).

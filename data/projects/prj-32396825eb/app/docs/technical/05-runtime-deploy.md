# Runtime e publicação no portal de Consumo

## 1. Objetivo
Descrever como a aplicação sobe e é acessada pelo portal (Abrir aplicação).

## 2. Escopo
- Incluído: runtime por projeto, portas, proxy.
- Fora: deploy em nuvem/CI de produção.

## 3. Contexto
A fábrica sobe o backend da app sob demanda e faz proxy same-origin.

## 4. Requisitos relacionados
- Abrir aplicação em ≤ ~15s com UI + dados.

## 5. Restrições
- Execução local POSIX; venv da fábrica.

## 6. Premissas
- Projeto `delivered` com `app/backend/main.py`.

## 7. Arquitetura
- `/apps/<id>/` serve o SPA; `/apps/<id>/api/*` faz proxy para `127.0.0.1:<porta>`.

## 8. Responsabilidades
- Runtime manager: alocar porta, subir uvicorn, health-check, reusar.

## 9. Fluxos de execução
- `POST /api/projects/<id>/runtime/start` → health `/health` → libera a URL; `stop`/`shutdown_all` encerram.

## 10. Interfaces
- `POST /runtime/start`, `GET /runtime/status`, `POST /runtime/stop`.

## 11. Modelo de dados
- Registro in-process `project_id → {porta, processo}`.

## 12. Configuração
- Portal da fábrica: `FACTORY_APP_PORT_BASE` (8100), `FACTORY_APP_PORT_SPAN` (200), `FACTORY_APP_START_TIMEOUT_S` (15).
- Backend da app: lê `app/backend/seed.json` no startup; se ausente, usa o seed embutido.

## 13. Segurança
- Só projetos `delivered`; entrypoint fixo `uvicorn main:app`; sem shell; escuta em 127.0.0.1; `project_id` validado no Store.

## 14. Observabilidade
- `/runtime/status` e eventos `app_runtime_started/stopped`.

## 15. Resiliência
- Idempotente (reusa processo saudável); porta estável por projeto.

## 16. Desempenho e capacidade
- Um processo por app; portas na faixa 8100–8299.

## 17. Modos de falha
- Sem `main.py` → 503; timeout de `/health` → 503; porta ocupada → varredura.

## 18. Deployment
- Automático ao abrir a aplicação no Consumo.

## 19. Testes
- Teste de integração: start → GET /health → stop.

## 20. Decisões arquiteturais
- Proxy da fábrica (same-origin) em vez de expor a porta diretamente — compatível com a base de API relativa do front.

## 21. Limitações conhecidas
- Single-process; sem persistência de porta entre reinícios.

## 22. Procedimentos de manutenção
- Ajuste a faixa de portas via `FACTORY_APP_PORT_*`.

## 23. Histórico de alterações
- 2026-07-11 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).

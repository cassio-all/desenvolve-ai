# Visão técnica da solução — Ideia vaga

## 1. Objetivo
Entregar **Ideia vaga** como aplicação web funcional (SPA + API) gerada pela fábrica. # Business Case — Ideia vaga

## Detalhamento completo para avaliação

### Problema / oportunidade
O problema que queremos resolver é Fazer um app.: hoje o processo gera dor operacional, retrabalho e impacto mensurável no dia a dia. Há urgência porque o atraso e a ineficiência afetam prioridade de negócio e a experiência de quem executa o fluxo. Estimamos o impacto em tempo perdido e taxa de erro 

## 2. Escopo
- Incluído: Objetivo do produto: permitir que o usuário resolva Fazer um app. de ponta a ponta, com uma ação principal clara — iniciar, concluir e acompanhar o fluxo sem depender de planilhas ou e-mail., Usuários-alvo (personas): solicitante/cliente interno, gestor aprovador, operador responsável pelo processamento e admin de políticas/configuração., Jornada principal: (1) Login/acesso; (2) Escolher e selecionar o tipo de solicitação; (3) Preencher formulário e anexos; (4) Confirmar envio; (5) Acompanhar status até a conclusão., Navegação: menu com Início, Nova solicitação, Minhas solicitações e Acompanhamento. Botões Próximo, Voltar, Enviar e Salvar rascunho; links de detalhe por item; rotas/páginas claras por etapa., Produto simples, com foco no MVP mínimo: poucas telas, fluxo intuitivo, claro e rápido, sem excesso de opções na primeira versão., MVP viável na primeira versão com escopo fechado; melhorias avançadas ficam em fase 2/backlog, de forma incremental., Campos e dados: nome, status, valor/preço, documento/anexo, histórico e identificadores do fluxo (formulário completo e rastreável)., Tratamento de erros: validação de campo incompleto, anexo inválido, usuário sem acesso, solicitação recusada e falha de integração — com feedback claro na tela., Métricas de sucesso: conversão de solicitações concluídas, tempo economizado, satisfação do usuário e taxa de sucesso do ciclo ponta a ponta.
- Fora: deploy em nuvem/produção, autenticação de usuário final, dados reais (usa seed sintético).

## 3. Contexto
- processo manual
- falta de visibilidade
- retrabalho

## 4. Requisitos relacionados
- KPIs: tempo de ciclo, taxa de conversão, custo por transação
- Jobs To Be Done: Quando preciso executar o processo, quero uma ferramenta simples e clara, para concluir com rapidez e sem retrabalho.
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
- 2026-07-11 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).

# Arquitetura de Informação — Portal da Fábrica (Desenvolve A.I.)

> IA final do portal (`frontend/`, SPA vanilla, router hash). Fonte da verdade do código:
> `frontend/app.js` (`ROUTES`, `USER_MENU`, `ADMIN_MENU`, `renderCtxTabs`). Grafo de rotas
> em [`artifacts/navigation-graph.json`](../artifacts/navigation-graph.json).

## Princípios
1. **Sidebar** = macro-navegação por perfil. **Ctx-tabs** (topbar) = ações/filtros da área.
   **Conteúdo** = narrativa + dados.
2. **Usuário**: linguagem de valor (Meus projetos, Entregas). **Admin**: pulso operacional
   primeiro (`admin/ops` default).
3. **RBAC**: rotas `#/admin/*` bloqueadas para usuário (guard no `applyRoute` → redirect +
   toast). Login obrigatório em todo o portal.
4. Deep-links **LEGACY** (`#track`, `#submit`, `#monitoring`…) redirecionam para as rotas novas.
5. Gráficos (Chart.js) só onde decidem; degradam com `if (window.Chart)`. Animações respeitam
   `prefers-reduced-motion`.

## Usuário

| Sidebar | Rota | Conteúdo |
|---|---|---|
| Meus projetos | `app/projects` (default) | Hero dinâmico (N em construção · M entregues · P pendências), KPIs coloridos clicáveis, lista com barra de progresso das 12 estações, empty state + CTA |
| Acompanhamento | `app/track` | Lista + detalhe (status, stepper, scorecards com gauge/linha 80%, entregáveis, decisões, auditoria). Detalhe **persiste** no poll. Modal de celebração no Go-Live |
| Entregas | `app/consume` | Vitrine (app-store) · Meus downloads |
| Pendências | `app/inbox` | Só itens com ação pendente. Badge some com 0 |
| Como funciona | `app/help` | Mapa das 12 estações + FAQ |

**Nova submissão** vive **apenas no topbar/ctx-tabs** (`app/submit`), nunca no lateral.

**Ctx-tabs (usuário)**
- Global: `✚ Nova submissão`
- `app/projects` / `app/pipeline`: Visão geral · Pipeline · Histórico (navegação)
- `app/track`: Visão geral · Pipeline · Artefatos · Decisões · Custo (scroll-to-section)
- `app/consume`: Vitrine · Meus downloads
- `app/inbox`: Todas · Aguardando decisão · Precisa de input

## Admin (sidebar em 3 grupos)

- **Operação**: Painel operacional (`admin/ops`, default) · Projetos (`admin/projects`) · Qualidade (`admin/quality`)
- **Plataforma**: Monitoramento & FinOps (`admin/finops`) · Consumo/Vitrine (`admin/showcase`) · Bases RAG (`admin/rag`)
- **Governança**: Auditoria (`admin/audit`) · Usuários (`admin/users`) · Configuração (`admin/config`)

> "Go Live" foi removido do menu (era rótulo acoplado a Qualidade).

**Ctx-tabs (admin)**
- `admin/ops`: Custo · Auditoria · Qualidade (navega às rotas)
- `admin/finops`: Global · Por projeto · Por agente
- `admin/rag`: Coleção · Busca · Ingest
- `admin/projects`: Por usuário · Por status · Por custo

## Mapa status → cor (KPIs, cards, gráficos)

| Negócio | Cor | Status técnico |
|---|---|---|
| Sucesso | verde | `delivered` |
| Falha | vermelho | `failed` |
| Interrompido pelos agentes | amarelo | `blocked` / `needs_input` / `awaiting_decision` |
| Em execução | azul | `running` / `submitted` |

## As 12 estações (labels amigáveis)

01 Validação da ideia · 02 Planejamento · 03 Experiência · 04 Requisitos de negócio ·
05 Arquitetura · 06 Dados · 07 Contratos · 08 Interface · 09 Back-end · 10 Qualidade ·
11 Deploy · 12 Aprovação final.

## Acessibilidade
- Ctx-tabs e itens de menu são `<button>` (foco/ativação nativos); cards com `role="button"`
  respondem a Enter/Espaço.
- Modal do Go-Live: `role="dialog"`, foco no fechar, `Esc`/backdrop fecham.
- `prefers-reduced-motion` desliga confete e a animação de contagem de números.
- Mobile: sidebar vira drawer (hambúrguer + backdrop).

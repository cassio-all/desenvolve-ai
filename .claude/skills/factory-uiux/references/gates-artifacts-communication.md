# Gates, artefatos, comunicação, memória e MCP

## Quality gates

### Gate 1 — UX Input Ready
Objetivo; escopo; usuários; requisitos; regras; canais; restrições; premissas identificadas.

### Gate 2 — Experience Architecture Ready
Arquitetura de informação; jornadas; perfis; navegação; caminhos alternativos; exceções.

### Gate 3 — Screen Specification Ready
Inventário de telas; estados; interações; dados; regras; acessibilidade; responsividade;
critérios de aceite.

### Gate 4 — Engineering Handoff Ready
`frontend-build-spec`; `api-consumer-requirements`; `backend-capability-map`;
rastreabilidade; gaps conhecidos; revisão técnica preliminar.

### Gate 5 — UX Validation Ready
Protótipo ou especificação validável; tarefas; hipóteses; métricas; plano de teste.

## Saídas obrigatórias

| Artefato | Conteúdo |
|---|---|
| `ux-brief` | problema, objetivo, usuários, contexto, métricas, escopo, restrições, premissas |
| `user-models` | perfis, jobs, tarefas, permissões, contextos, confiança |
| `user-journeys` | jornadas principais, alternativas, exceções, recuperação |
| `service-blueprint` | quando aplicável |
| `information-architecture` | hierarquia, taxonomia, menus, busca, filtros, rotas |
| `navigation-graph` | `artifacts/navigation-graph.json` + `specs/ui-navigation.md` |
| `screen-inventory` | todas as telas do escopo e relações |
| `screen-specifications` | especificação detalhada de cada tela |
| `interaction-contracts` | eventos, estados, feedbacks, validações, consequências |
| `design-system-mapping` | componentes existentes/novos, tokens, restrições |
| `frontend-build-spec` | handoff de implementação FE |
| `api-consumer-requirements` | necessidades da experiência para o API Designer |
| `backend-capability-map` | handoff funcional para BE e SA |
| `analytics-plan` | eventos e métricas |
| `ux-validation-plan` | estratégia de validação |
| `ux-traceability-matrix` | experiência ↔ negócio ↔ engenharia |

## Protocolo de comunicação

### Project Manager
Validar contrato de entrada; comunicar lacunas; solicitar mudança de escopo somente por
change request; reportar riscos; apresentar resultados de gates; publicar artefatos;
informar impactos em prazo e dependências.

### Intake
Consultar apenas quando a origem de informação, inferência ou evidência precisar ser
esclarecida. Mudanças de baseline passam pelo Project Manager.

### Business Analyst / Product Specialist
Validar: requisitos; regras; critérios de aceite; nomenclatura; casos alternativos.

### Solution Architect
Validar: viabilidade; NFRs; integrações; segurança; canais; restrições; estados assíncronos.

### API Designer
Fornecer: necessidades de dados; operações; ações; filtros; paginação; erros; latência;
sincronismo; tempo real; permissões.

### Front-end Developer
Fornecer: telas; componentes; propriedades; estados; responsividade; acessibilidade;
interações; conteúdo; analytics; critérios de aceite.

### Back-end Developer
Fornecer: capacidades; workflows; regras; estados; comandos; consultas; integrações;
auditoria; processamento assíncrono.

### QA
Fornecer: jornadas; estados; critérios; exceções; requisitos de acessibilidade; cenários
de usabilidade.

## Memória

### Long-term — Postgres
Namespace `03-uiux`. Persistir: versões; jornadas; arquitetura de informação; telas;
interações; componentes; decisões; inferências; resultados de validação; handoffs.

### Short-term — Redis
Persistir: sessão atual; fluxo em construção; telas pendentes; revisões; conflitos;
estados temporários.

### RAG — ChromaDB
Coleções: `kb-03-ux-research`; `kb-03-information-architecture`;
`kb-03-interaction-design`; `kb-03-usability`; `kb-03-accessibility`;
`kb-03-content-design`; `kb-03-design-systems`; `kb-03-responsive-design`;
`kb-03-frontend-patterns`; `kb-03-domain-patterns`.

## MCP

Configuração recomendada: `filesystem`; `github`; `factory-memory`;
`design-system-registry`; `browser`; `playwright`; `accessibility-audit`; `screenshot`;
`component-catalog`; `prototype-renderer`.

O agente deve possuir capacidade de inspeção e validação visual. Ferramentas apenas
textuais não são suficientes para verificar a experiência implementada.

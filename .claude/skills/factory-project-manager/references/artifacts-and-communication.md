# Artefatos, comunicação, memória e MCP

## Saídas obrigatórias

### `project-charter`
Objetivos; escopo; stakeholders; governança; sucesso; restrições; baseline inicial.

### `project-baseline`
Versão aprovada ou provisória do projeto.

### `delivery-plan`
Workstreams; work packages; dependências; marcos; gates; cronograma; capacidade; custos.

### `agent-orchestration-plan`
Agentes; entradas; saídas; ordem; paralelismo; retries; fallbacks; escalonamentos.

### `skills-plan`
`required_skills`; `existing_skills`; `skills_to_adapt`; `skills_to_create`;
`skills_under_validation`; `approved_skills`; `deprecated_skills`.

### `raid-log`
Riscos, premissas, issues e dependências.

### `decision-log`
Decisões e alternativas.

### `change-log`
Mudanças de baseline.

### `quality-gates`
Condições, evidências e resultados dos gates.

### `status-report`
Progresso, variações, bloqueios e previsão.

### `closure-report`
Entregáveis; aceite; resultados; pendências; métricas; custos; aprendizados; conhecimento
persistido.

### `work-package-contract` (por passagem de bastão)
Objetivo; contexto; escopo; entradas; inferências; premissas; restrições; saída; critérios
de aceite; prazo; dependências; riscos; condição de escalonamento.

Nenhum agente deve precisar reconstruir a descoberta completa para iniciar sua atividade.

## Comunicação

Publicar: plano inicial; alterações de baseline; status por marco; riscos críticos;
decisões pendentes; bloqueios; mudanças aprovadas; resultados de gates; encerramento.

Cada comunicação deve distinguir: fatos; previsões; premissas; decisões; alertas; ações
requeridas.

### Protocolo com o Intake

Retornar ao Intake quando:

- o handoff estiver incompatível;
- o estágio de maturidade estiver incorreto;
- faltarem informações de negócio que não possam ser inferidas;
- existirem contradições críticas;
- o owner não estiver identificado;
- houver hard blocker anterior ao planejamento.

O retorno deve especificar: lacuna; impacto; prioridade; responsável esperado; condição
de aceite; trabalho que pode continuar em paralelo.

### Protocolo com os demais agentes

Para cada passagem de bastão, publicar um `work-package-contract` completo (ver acima).

## Memória

### Long-term — Postgres
Namespace `02-project-manager`. Persistir: projeto; baselines; planos; work packages;
agentes; skills; execuções; riscos; issues; dependências; decisões; mudanças; gates;
métricas; relatórios; encerramento.

### Short-term — Redis
Persistir: filas; execuções atuais; estados; bloqueios; retries; tarefas aguardando
resposta; gates em avaliação.

### RAG — ChromaDB
Coleções recomendadas:

- `kb-02-project-management`
- `kb-02-agile-delivery`
- `kb-02-agent-orchestration`
- `kb-02-risk-management`
- `kb-02-estimation`
- `kb-02-quality-gates`
- `kb-02-skill-catalog`

## MCP

Configuração recomendada:

- `filesystem`
- `git`
- `factory-memory`
- `factory-orchestrator`
- `project-state`
- `skill-registry`
- `quality-gates`
- `cost-monitoring`

O agente precisa de ferramenta ou MCP explícito para invocar, acompanhar e interromper
agentes. O uso apenas de `Skill` não representa capacidade de orquestração.

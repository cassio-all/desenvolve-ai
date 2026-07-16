# Gestão de agentes e skills

## Gestão de agentes

Para cada agente, registrar:

- identificação;
- função;
- capacidade;
- skills;
- ferramentas;
- permissões;
- entradas;
- saídas;
- dependências;
- SLA interno;
- custo estimado;
- limite de tentativas;
- condição de retry;
- condição de fallback;
- condição de escalonamento;
- critérios de aceite;
- estado da execução.

### Estados de execução

`not_ready` · `ready` · `queued` · `running` · `awaiting_input` · `awaiting_review` ·
`blocked` · `failed` · `accepted` · `rework_required` · `cancelled`

### Capacidade de orquestração

O PM precisa de ferramenta ou MCP explícito para **invocar, acompanhar e interromper**
agentes. O uso apenas de `Skill` **não** representa capacidade de orquestração.

Usar `Task` (e MCPs como `factory-orchestrator` / `project-state` quando disponíveis).

## Gestão de skills

O agente deve:

1. inferir as capacidades necessárias;
2. consultar o catálogo (`.claude/skills/`);
3. verificar versão, domínio e status;
4. reutilizar skills compatíveis;
5. solicitar adaptação quando parcialmente compatíveis;
6. solicitar criação quando inexistentes;
7. impedir uso crítico de skill não validada.

### Estados de uma skill

`identified` · `draft` · `under_review` · `under_test` · `approved` · `deprecated` ·
`rejected`

### Scaffold vs. aprovação

O Project Manager pode produzir um scaffold inicial (`skills/<nome>/SKILL.md`), mas
**não** pode marcar uma skill como `approved` sem:

- revisão de domínio;
- testes comportamentais;
- validação de ferramentas e permissões;
- versionamento;
- critérios de aceite atendidos.

### Conteúdo do `skills-plan`

- `required_skills`
- `existing_skills`
- `skills_to_adapt`
- `skills_to_create`
- `skills_under_validation`
- `approved_skills`
- `deprecated_skills`

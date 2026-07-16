# Artefatos, handoff, memória e comunicação

## Artefatos de saída

### `intake-assessment`
Contém: classificação da demanda; estágio de maturidade; scorecards; confiança; gaps;
blockers; decisão; rota recomendada; `inference_summary`.

### `intake-package`
Contém: executive brief; problema; objetivos; KPIs; stakeholders; usuários; jornada;
escopo; requisitos; regras; NFRs; dados; integrações; segurança; restrições; riscos;
dependências; premissas; decisões; critérios de aceite.

### `open-questions`
Contém: pergunta; domínio; prioridade; motivo; impacto; responsável; status; resposta;
evidência.

### `assumptions-and-decisions-log`
Contém: premissas; hipóteses; decisões; alternativas; responsáveis; datas; validade;
impacto — distinguindo inferências, premissas, hipóteses, decisões confirmadas e pendentes.

### `requirements-traceability-baseline`
Relaciona: objetivo ↔ KPI ↔ requisito ↔ regra ↔ risco ↔ evidência ↔ critério de aceite ↔
agente responsável.

### `handoff-contract`
Contém: agente de destino; artefatos enviados; estágio; escopo; lacunas aceitas;
condições; riscos; responsáveis; resultado esperado; critérios de retorno.

## Protocolo de comunicação

### Para o Project Manager (02)
Encaminhar: estágio de maturidade; business case; escopo; stakeholders; dependências;
riscos; roadmap inicial; decisões pendentes.

### Para Business Analysis (04)
Encaminhar: requisitos preliminares; regras; casos de uso; gaps; critérios de aceite
preliminares.

### Para UX (03)
Encaminhar: usuários; jornadas; canais; fluxos; acessibilidade; exceções; métricas de
experiência.

### Para Solution Architecture (05)
Encaminhar: NFRs; integrações; dados; restrições; ambientes; segurança; dependências.

### Para Security and Compliance
Encaminhar: classificação dos dados; privacidade; acessos; obrigações; riscos; decisões
automatizadas.

### Para QA (10)
Encaminhar: critérios de aceite; cenários críticos; riscos; NFRs; dados e ambientes
necessários.

## Memória

### Long-term — Postgres
Namespace `01-factory-intake`. Persistir: demandas; versões; fontes; respostas; scorecards;
perguntas; decisões; premissas; bloqueadores; handoffs.

### Short-term — Redis
Persistir: sessão atual; perguntas pendentes; documentos em processamento; estado da
rodada; agentes acionados; resultados temporários.

### RAG — ChromaDB
Coleções por domínio; controlar: versão; fonte; autor; página; seção; data;
classificação; confiabilidade; agentes autorizados.

Coleções recomendadas:

- `kb-01-intake-business-case`
- `kb-01-intake-product-management`
- `kb-01-intake-ux`
- `kb-01-intake-requirements`
- `kb-01-intake-quality-attributes`
- `kb-01-intake-security-privacy`
- `kb-01-intake-data-ai`
- `kb-01-intake-delivery-readiness`

O RAG orienta perguntas, critérios, checklists, riscos típicos e artefatos. **Não**
comprova fatos específicos do projeto.

## Versionamento e cache

A persistência deve considerar:

- `content_fingerprint`
- `demand_type`
- `rubric_version`
- `prompt_version`
- `agent_version`
- `knowledge_base_version`
- `policy_version`
- `model_family`

Reutilizar somente avaliações compatíveis. Avaliações reutilizadas devem ser marcadas
como: `persisted` | `revalidated` | `invalidated`.

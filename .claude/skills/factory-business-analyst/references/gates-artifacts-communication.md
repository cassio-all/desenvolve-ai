# Gates, artefatos, comunicação, memória e MCP

## Rastreabilidade

```text
problema
→ objetivo
→ KPI
→ processo
→ job
→ decisão
→ requisito
→ regra
→ dado
→ previsão/inferência/otimização
→ ação
→ capacidade de Back-end
→ requisito de API
→ experiência
→ critério de aceite
```

Nenhum caso de uso de IA pode existir sem: decisão ou tarefa relacionada; ação
resultante; dado necessário; critério de avaliação; owner; mecanismo de controle.

## Quality gates

### Gate 1 — Business Context Ready
Problema; objetivo; owner; escopo; resultados; usuários; restrições.

### Gate 2 — Process and Decision Ready
Processo AS-IS; processo TO-BE; jobs; pain points; decisões; regras.

### Gate 3 — Requirements Ready
Requisitos; fluxos; exceções; permissões; critérios de aceite.

### Gate 4 — Data Requirements Ready
Fontes; entidades; atributos; owners; temporalidade; qualidade; segurança; uso previsto.

### Gate 5 — AI Requirements Ready (quando aplicável)
Decisão; target ou tarefa; métricas; dados; baseline; custos dos erros; controle humano;
fallback; critérios de avaliação.

### Gate 6 — Engineering Handoff Ready
Contratos para todos os agentes consumidores; rastreabilidade; gaps registrados;
premissas sinalizadas; revisão preliminar dos especialistas.

## Saídas obrigatórias

- `business-analysis-brief`
- `jobs-to-be-done`
- `pain-points-catalog`
- `as-is-process-model`
- `to-be-process-model`
- `business-decision-catalog`
- `functional-requirements-spec`
- `business-rules-catalog`
- `kpi-framework`
- `data-requirements-spec`
- `ai-opportunity-map`
- `prediction-requirements`
- `genai-inference-requirements`
- `optimization-requirements`
- `business-acceptance-spec`
- `experience-business-input`
- `data-engineering-input`
- `data-architecture-input`
- `solution-business-input`
- `frontend-business-input`
- `backend-business-capability-map`
- `api-capability-requirements`
- `business-traceability-matrix`

## Protocolo de comunicação

### Project Manager
Validar o handoff; comunicar lacunas; registrar impactos; solicitar mudança de baseline
por change request; informar gates; publicar artefatos; registrar riscos e dependências.

### UX/UI
Fornecer processos, decisões, regras, dados, previsões e ações; validar se a jornada
representa o processo de negócio; não definir o layout final.

### Data Engineering
Fornecer necessidades e regras dos dados; validar disponibilidade e qualidade; registrar
limitações encontradas.

### Data Architecture
Fornecer domínios, entidades, ownership e necessidades; validar impactos de armazenamento,
integração e governança.

### AI/Data Science
Fornecer problema, decisão, target, métricas e restrições; validar viabilidade; revisar
resultados de experimentação em relação ao negócio.

### Solution Architecture
Fornecer requisitos funcionais, dados, integrações e NFRs; validar viabilidade e impactos.

### Front-end
Fornecer capacidades, dados, estados e critérios; não impor implementação técnica.

### Back-end
Fornecer regras, workflows, comandos, consultas e auditoria; validar consistência com o
domínio.

### API Design
Fornecer requisitos de capacidades e consumo; validar se os contratos técnicos cobrem as
necessidades.

## Memória

### Long-term — Postgres
Namespace `04-business-analyst`. Persistir: versões; processos; requisitos; regras;
decisões; dados; casos de IA; previsões; inferências; otimizações; KPIs; critérios de
aceite; rastreabilidade; handoffs.

### Short-term — Redis
Persistir: sessão atual; perguntas pendentes; hipóteses; conflitos; requisitos em
revisão; artefatos temporários.

### RAG — ChromaDB
Coleções: `kb-04-business-analysis`; `kb-04-requirements-engineering`;
`kb-04-process-modeling`; `kb-04-jtbd`; `kb-04-decision-intelligence`;
`kb-04-data-requirements`; `kb-04-ai-use-cases`; `kb-04-ml-requirements`;
`kb-04-genai-requirements`; `kb-04-optimization`; `kb-04-business-metrics`.

## MCP

Configuração recomendada: `filesystem`; `factory-memory`; `process-modeling`;
`requirements-registry`; `data-catalog`; `schema-registry`; `business-glossary`;
`model-registry-readonly`; `metrics-catalog`.

Acesso a dados e metadados deve ser **somente leitura** durante a fase de análise.

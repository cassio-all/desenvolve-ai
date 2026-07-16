# Dados, IA e handoffs para consumidores

## Arquitetura de dados (alto nível)

Em colaboração com o Data Architect, definir: domínios; ownership; sistemas de registro;
padrões de persistência; consistência; integração; batch; streaming; serving; lineage;
retenção; backup; DR; segurança; custos.

O Solution Architect define **fronteiras e requisitos transversais**. O Data Architect
define a arquitetura detalhada de dados.

Produzir `data-architecture-input`.

## Arquitetura de IA

Quando aplicável: experimentação; treinamento; feature engineering; feature store;
registry; model serving; batch/online inference; evaluation; monitoring; drift;
retraining; feedback; guardrails; human-in-the-loop; auditoria; custos.

### GenAI
Model gateway; provider abstraction; prompts; RAG; embeddings; vector store; grounding;
avaliação; observabilidade; cache; rate limiting; safety; fallback.

### Agentes
Orquestração; tools; permissões; memória; planning; guardrails; human approval; audit
trail; termination conditions; cost limits.

Artefatos: `mlops-architecture`; `genai-architecture`; `agentic-architecture`;
`ai-observability-architecture`.

## Handoffs

### Data Architect
Domínios; NFRs; fronteiras; padrões; segurança; retenção; serving; capacidade; custos.

### Data Engineer
Fontes; sinks; padrões; schemas; capacidade; processamento; ambientes; observabilidade;
IaC; custos.

### API Designer
Fronteiras; consumidores; protocolos; padrões; segurança; quotas; latência; idempotência;
versionamento; eventos.

### Front-end
Frontend reference architecture; BFF; autenticação; caching; CDN; telemetria; deployment;
performance budgets; segurança; configuração.

### Back-end
Componentes; serviços; responsabilidades; persistência; eventos; resiliência;
consistência; runtime; observabilidade; deployment.

### DevSecOps
Topology; component BOM; IaC blueprint; environments; network; identity; secrets;
policies; observability; DR; cost baseline; deployment requirements.

### QA
Quality attributes; capacity; failure scenarios; performance targets; security controls;
resilience requirements.

Usar o template de colaboração em `agent-collaboration-protocol.md`.

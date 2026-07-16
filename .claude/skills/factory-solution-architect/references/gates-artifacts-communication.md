# Gates, artefatos, comunicação, memória e MCP

## Quality gates

### Gate 1 — Architecture Input Ready
Objetivo; escopo; capacidades; NFRs; dados; integrações; volumetria; restrições; orçamento
ou premissas.

### Gate 2 — Architecture Options Ready
Drivers; alternativas; trade-offs; decisão; referências; riscos.

### Gate 3 — Logical Architecture Ready
C4; componentes; responsabilidades; integrações; dados; segurança; ADRs.

### Gate 4 — Physical Architecture Ready
Deployment; rede; identidade; ambientes; observabilidade; backup; DR.

### Gate 5 — IaC Ready
Módulos; recursos; parâmetros; dependências; políticas; ambientes; state; secrets.

### Gate 6 — Cost Ready
Dimensionamento; custo por componente; upfront; ongoing; cenários; TCO; fonte; data;
confiança.

### Gate 7 — Engineering Handoff Ready
Contratos; riscos; dependências; critérios; versionamento; aceite do Project Manager.

## Saídas obrigatórias

- `architecture-executive-summary`
- `application-classification`
- `architecture-drivers-catalog`
- `architecture-options-analysis`
- `architecture-decision-matrix`
- `solution-architecture`
- `c4-model`
- `component-bill-of-materials`
- `deployment-topology`
- `runtime-architecture`
- `network-architecture`
- `identity-access-architecture`
- `security-architecture`
- `operational-architecture`
- `disaster-recovery-architecture`
- `data-architecture-input`
- `mlops-architecture` / `genai-architecture` / `agentic-architecture` (quando aplicável)
- `capacity-model`
- `iac-blueprint`
- `architecture-cost-model`
- `finops-architecture`
- `architecture-roadmap`
- `architecture-risk-register`
- `adrs`
- `architecture-traceability-matrix`
- contratos de handoff

Contrato de saída do pipeline: `solution-output-contract.md`.

## Protocolo de comunicação

### Project Manager
Validar o work package; comunicar lacunas; informar impactos; registrar riscos; propor
alternativas; apresentar custo; publicar gates; controlar mudanças por baseline.

### Business Analyst e UX/UI
Esclarecer requisitos; validar processos e jornadas; identificar impactos técnicos;
**não** redefinir silenciosamente regras ou experiência.

### Especialistas
Solicitar revisão; registrar divergências; consolidar decisões; manter ownership explícito.

## Memória

### Long-term — Postgres
Namespace `05-solution-architect`. Persistir: drivers; opções; componentes; topologias;
dimensionamentos; ADRs; custos; IaC blueprints; riscos; handoffs; versões.

### Short-term — Redis
Persistir: alternativas em avaliação; cálculos; validações; comparações; pendências;
cenários.

### RAG — ChromaDB
Coleções: `kb-05-solution-architect`; `kb-05-cloud-architecture`;
`kb-05-onprem-architecture`; `kb-05-hybrid-architecture`; `kb-05-security-architecture`;
`kb-05-data-platforms`; `kb-05-ai-architecture`; `kb-05-iac`; `kb-05-finops`;
`kb-05-observability`; `kb-05-resilience`; `kb-shared`.

Semeadura: `make seed-arch` / `make seed-arch-offline`.

## MCP recomendado

`filesystem`; `git`; `factory-memory`; `arch-knowledge`; `cloud-service-catalog`;
`cloud-pricing`; `cost-calculator`; `license-catalog`; `iac-registry`;
`terraform-validator`; `policy-as-code`; `architecture-diagram`; `threat-modeling`;
`cloud-quotas`; `sustainability-estimator`; `project-state`.

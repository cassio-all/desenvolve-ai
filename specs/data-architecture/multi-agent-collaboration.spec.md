# Spec: Multi-Agent Collaboration

## 1. Objective

Define how specialist agents collaborate under the Lead Data Architect.

## 2. Collaboration pattern

```mermaid
flowchart LR
    U[User Request] --> L[Lead Data Architect]
    L --> DE[Data Engineer]
    L --> DG[Governance Steward]
    L --> ML[MLOps Architect]
    L --> GR[GenAI/RAG Architect]
    L --> AA[Agentic AI Architect]
    L --> CP[Cloud Platform Architect]
    DE --> L
    DG --> L
    ML --> L
    GR --> L
    AA --> L
    CP --> L
    L --> RV[Architecture Reviewer]
    RV --> L
    L --> OUT[Final Blueprint / ADR / Roadmap]
```

## 3. Handoff contract

Each subagent returns:

```markdown
## Findings
## Recommended decisions
## Risks and mitigations
## Dependencies
## Acceptance criteria
```

## 4. Conflict resolution

The Lead Data Architect resolves conflicts using:

1. Business value.
2. Risk reduction.
3. Operational feasibility.
4. Cost and reversibility.
5. Security and compliance.
6. Scalability and resilience.
7. Time-to-market.

## 5. Done definition

The multi-agent task is complete when final output includes consolidated architecture, trade-offs, risks, roadmap, owners and acceptance criteria.

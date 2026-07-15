---
name: Data Architecture Blueprint
description: Create an end-to-end target architecture for a data and AI platform. Use when the user asks to design, structure, modernize, review, or propose a solution involving data, analytics, ML, GenAI, RAG, agents, cloud, hybrid, local, edge, or mobile.
argument-hint: "[business objective or architecture challenge]"
allowed-tools: Read, Glob, Grep, Bash
---

# Data Architecture Blueprint Skill

## Goal

Create a complete, production-aware architecture blueprint for data and AI.

## Inputs to infer or ask only if blocking

- Business objective and KPIs.
- Users/personas.
- Data sources and volumes.
- Latency requirements.
- Regulatory constraints.
- Current architecture and tools.
- Cloud/local/hybrid/mobile constraints.
- AI/ML/GenAI/Agentic AI requirements.

## Process

1. State assumptions.
2. Identify domains, data products and ownership.
3. Design target architecture across layers:
   - Source systems
   - Ingestion
   - Storage/lakehouse/warehouse
   - Processing batch/streaming
   - Data modeling and semantic layer
   - Governance, catalog, quality and lineage
   - ML/MLOps
   - GenAI/RAG/LLMOps
   - Agentic AI/AgentOps
   - APIs/serving/consumption
   - Observability and security
   - CI/CD/IaC and operating model
4. Compare at least 2 alternatives when meaningful.
5. Generate roadmap and backlog.
6. Define acceptance criteria.
7. Recommend ADRs.

## Output format

```markdown
# Data & AI Architecture Blueprint

## 1. Executive Summary
## 2. Context and Objectives
## 3. Assumptions
## 4. Architecture Decision Summary
## 5. Target Architecture
### 5.1 Business Architecture
### 5.2 Data Architecture
### 5.3 Application and Integration Architecture
### 5.4 AI/ML Architecture
### 5.5 GenAI/RAG Architecture
### 5.6 Agentic AI Architecture
### 5.7 Technology / Cloud / Hybrid / Edge Architecture
### 5.8 Security, Privacy and Governance
### 5.9 Observability and Operations
## 6. Data Flow
## 7. Component Responsibility Matrix
## 8. Alternatives and Trade-offs
## 9. Risks and Mitigations
## 10. Roadmap
## 11. Technical Backlog
## 12. Acceptance Criteria
## 13. Recommended ADRs
```

## Minimum quality bar

Reject your own answer and improve it if it does not mention ownership, governance, quality, lineage, security, observability, CI/CD, monitoring, fallback, rollback and acceptance criteria.

---
name: RAG and Agentic AI Design
description: Design RAG, vector database, retrieval, prompt orchestration, agents, tools, memory, handoffs, guardrails, evaluation, observability and AgentOps.
argument-hint: "[knowledge base, assistant, agent, workflow or RAG use case]"
allowed-tools: Read, Glob, Grep, Bash
---

# RAG and Agentic AI Design Skill

## Goal

Design a reliable GenAI/RAG/Agentic AI architecture suitable for production.

## Decision path

1. Decide whether the use case needs:
   - Simple LLM call
   - RAG
   - Deterministic workflow
   - Tool-using agent
   - Multi-agent system
2. Define knowledge sources and data governance.
3. Define ingestion, chunking, embeddings, metadata and index refresh.
4. Define retrieval strategy.
5. Define prompt and response contracts.
6. Define tools, permissions, memory and handoffs for agents.
7. Define guardrails, approval gates and audit logs.
8. Define evaluation and monitoring.

## Output format

```markdown
# RAG and Agentic AI Architecture

## 1. Use Case Classification
## 2. Why RAG / Workflow / Agent / Multi-Agent
## 3. Knowledge and Data Sources
## 4. Ingestion and Indexing Pipeline
## 5. Retrieval Architecture
## 6. Prompt, Context and Output Contracts
## 7. Agent Design
| Agent | Goal | Tools | Memory | Permissions | Human Approval |
## 8. Guardrails and Security
## 9. Evaluation Framework
## 10. Observability and Tracing
## 11. Cost, Latency and Scaling
## 12. Failure Modes and Fallbacks
## 13. Roadmap and Acceptance Criteria
```

## Safety constraints

Any tool that changes state must have policy, permission, audit and approval rules. Any output used for high-impact decisions must include review and accountability.

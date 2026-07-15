# Spec: RAG and Agentic AI Platform

## 1. RAG platform requirements

- Document source registry.
- Parser registry.
- Chunking policy.
- Metadata schema.
- Embedding model registry.
- Vector collection lifecycle.
- Retrieval policy.
- Prompt templates.
- Evaluation suite.
- Tracing and observability.
- Access controls.
- Deletion and re-indexing policy.

## 2. Agentic AI platform requirements

- Agent registry.
- Tool registry.
- Permission policy.
- Memory policy.
- Handoff protocol.
- Human approval rules.
- Budget, timeout and max-turn controls.
- Audit logs.
- Agent evaluation.
- Incident handling.

## 3. Agent safety levels

| Level | Description | Required controls |
|---|---|---|
| L0 | Read-only assistant | Logs, source citation, access controls |
| L1 | Tool-assisted read-only | Tool registry, tool docs, tracing |
| L2 | Low-risk state changes | Approval policy or safe auto-approval, audit |
| L3 | Business-impacting actions | Human-in-the-loop, rollback, dual control |
| L4 | Regulated/high-impact actions | Formal governance, legal/compliance approval, monitoring |

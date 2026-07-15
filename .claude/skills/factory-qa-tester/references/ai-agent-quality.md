---
name: AI and Agent Quality
when_to_use: Use for ML models, generative AI, RAG, prompts, tool-using agents, multi-agent workflows, or AI-assisted decisions.
description: Design rigorous evaluations for ML, GenAI, RAG, and agentic systems, covering task success, grounding, safety, permissions, robustness, variance, latency, cost, and operational behavior.
argument-hint: "[model, RAG pipeline, prompt, agent, or workflow]"
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
context: fork
---

Evaluate `$ARGUMENTS` with versioned, reproducible evidence.

1. Define tasks, users, harms, quality dimensions, thresholds, and risk tolerance.
2. Version model, prompt, tools, policies, retriever, embeddings, index, dataset, and configuration.
3. Build representative, boundary, adversarial, multilingual, malformed, and out-of-distribution cases.
4. Separate retrieval metrics from generation metrics for RAG.
5. Test grounding, citation entailment, permission filtering, abstention, and stale/conflicting sources.
6. Test prompt injection, indirect injection, data exfiltration, excessive agency, unauthorized tools, harmful side effects, and confirmation boundaries.
7. Test agent planning, tool selection, arguments, retries, loop termination, state, concurrency, compensation, and recovery.
8. Repeat stochastic runs and report distributions, confidence, variance, latency, token/cost, and failure clusters.
9. Combine deterministic checks, programmatic graders, model graders with calibration, and human review for high-impact cases.
10. Define monitoring, drift detection, rollback, and production feedback loops.

Never declare an AI system correct from a few curated examples.

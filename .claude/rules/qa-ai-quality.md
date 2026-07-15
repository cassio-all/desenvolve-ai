---
paths:
  - "**/prompts/**/*"
  - "**/evals/**/*"
  - "**/agents/**/*"
  - "**/rag/**/*"
  - "**/models/**/*"
  - "**/*prompt*.{md,txt,yaml,yml,json}"
---

# AI, RAG, and Agent Quality Rules

- Pin or record model, prompt, tool, retriever, embedding, index, dataset, and policy versions for every evaluation.
- Separate deterministic software tests from statistical behavior evaluations.
- Use representative, boundary, adversarial, multilingual, malformed, and out-of-distribution cases when relevant.
- Evaluate task success, factuality or grounding, citation integrity, safety, privacy, latency, cost, and variance.
- Repeat stochastic evaluations and report distributions, not only the best run.
- For RAG, separate retrieval quality from generation quality and test permission filtering before retrieval.
- For agents, test tool authorization, parameter validation, state transitions, retry limits, loop termination, side-effect confirmation, and recovery.
- Treat prompt injection and untrusted retrieved content as security boundaries.
- Never use production secrets or unrestricted production data in evaluation fixtures.

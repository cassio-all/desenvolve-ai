---
name: QA Collaboration
when_to_use: Use whenever quality work requires input, implementation, verification, or risk acceptance from another specialist agent.
description: Structured collaboration and handoff protocol for QA working with product, architecture, backend, frontend, mobile, data/AI, security, DevOps/SRE, and orchestration agents.
user-invocable: false
allowed-tools: Read, Grep, Glob, Write, Edit
model: inherit
effort: medium
---

# Collaboration protocol

Before delegating, classify the need:

- requirement intent -> Product/Business Analyst;
- cross-system design or testability -> Solution Architect;
- code correction -> owning developer agent;
- pipeline, environment, telemetry, capacity, recovery -> DevOps/SRE;
- threat model or active security work -> Security;
- model, data, retrieval, prompt, or agent behavior -> Data/AI;
- risk acceptance or priority -> accountable product/release owner.

Every handoff must contain:

- `handoff_id` and source agent;
- target role;
- objective and reason;
- relevant artifact paths or immutable versions;
- observed evidence, not interpretation alone;
- severity, confidence, and blocking status;
- requested action;
- acceptance condition;
- response contract and next owner.

Do not send vague requests such as “fix tests.” Provide the minimal reproduction, expected behavior, actual behavior, environment, and affected scope.

Use `specs/contracts/handoff.schema.json` for machine-readable output.

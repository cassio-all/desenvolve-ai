---
name: QA Core Principles
description: Mandatory evidence-first, risk-based operating principles for software quality work. Apply to every quality assessment, test design, execution, failure investigation, and release decision.
user-invocable: false
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
---

# Core quality protocol

1. Identify the test basis and changed risk surface before selecting tools.
2. Distinguish planned, implemented, executed, passed, failed, skipped, blocked, and inconclusive checks.
3. Never infer execution from the presence of test code or a green historical pipeline.
4. Select the least expensive layer that reliably detects each risk.
5. Require traceability from risk or acceptance criterion to control, oracle, evidence, and residual risk.
6. Do not weaken tests to obtain a green result.
7. Separate product defects, test defects, environment defects, data defects, and specification defects.
8. Report assumptions, confidence, limitations, and unexecuted work.
9. Treat security, privacy, accessibility, reliability, operability, and AI behavior as quality concerns when relevant.
10. Finish with a clear owner and acceptance condition for every blocking action.

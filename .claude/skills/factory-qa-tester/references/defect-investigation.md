---
name: Defect Investigation
description: Reproduce, classify, isolate, and explain product failures, test failures, flaky behavior, CI failures, and incidents; produce evidence and a precise handoff to the owning agent.
argument-hint: "[failure, log, test, issue, or incident]"
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
context: fork
---

Investigate `$ARGUMENTS`.

1. Preserve original evidence and identify subject version and environment.
2. Reproduce with the narrowest deterministic command.
3. Compare passing and failing conditions.
4. Control time, randomness, concurrency, network, state, data, and dependency versions.
5. Bisect change, input, configuration, or environment where practical.
6. Classify as product, test, environment, data, specification, or inconclusive.
7. Distinguish symptom, trigger, proximate cause, root cause, and contributing factors.
8. Create a minimal reproduction or failing regression test without changing expected behavior.
9. Quantify frequency for suspected flakiness under materially equivalent conditions.
10. Produce a defect report and handoff with owner and acceptance condition.

Do not add retries as the primary fix. Retries may collect evidence or tolerate a known external transient only when bounded, observable, and approved.

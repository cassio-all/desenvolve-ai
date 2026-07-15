---
name: backend-debug
description: Diagnose backend failures using evidence, reproduce the problem, identify root cause, implement the smallest safe fix, and add regression protection.
argument-hint: "[symptom-or-incident]"
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

# Backend Debugging Method

Input: `$ARGUMENTS`

1. Capture symptom, expected behavior, impact, frequency, environment, and timeline.
2. Gather evidence from code, tests, logs, traces, metrics, error messages, and recent changes.
3. Create competing hypotheses and rank them by evidence.
4. Reproduce with the smallest deterministic case.
5. Trace the causal path; do not patch the final symptom before locating the root cause.
6. Add a regression test that demonstrates the failure.
7. Implement the smallest safe correction.
8. Verify adjacent failure modes and contract compatibility.
9. Run targeted and proportional broader checks.
10. Report:
    - root cause;
    - trigger;
    - contributing factors;
    - fix;
    - evidence;
    - prevention;
    - remaining uncertainty.

Never add retries, sleeps, broad exception handling, or disabled validation merely to hide intermittent behavior.

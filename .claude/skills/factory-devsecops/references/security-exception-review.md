---
name: security-exception-review
description: Reviews a security exception for necessity, scope, risk, compensating controls, ownership, monitoring, remediation, and expiration.
argument-hint: "[exception request or finding ID]"
disable-model-invocation: true
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash
effort: high
---

Review `$ARGUMENTS`.

An exception is incomplete without affected asset, environment, control/finding, business justification, threat and impact, alternatives, compensating preventive and detective controls, accountable owner, technical owner, start and expiry dates, remediation milestone, monitoring, review plan, and evidence.

Return APPROVE, APPROVE_WITH_CONDITIONS, REJECT, or INCOMPLETE as a technical recommendation. Human risk acceptance remains mandatory.

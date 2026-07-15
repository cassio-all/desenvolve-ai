---
name: compliance-evidence
description: Collects and organizes technical security evidence mapped to controls without unsupported legal or certification claims.
argument-hint: "[framework, controls, system, or release]"
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash, Write
effort: high
---

Collect evidence for `$ARGUMENTS`.

Identify control version and period. Map each control to implementation, owner, test, evidence source, timestamp, commit/artifact identity, retention, and limitations.

Use statuses: implemented, partially implemented, not implemented, not applicable, or not assessed.

Separate design evidence from operating-effectiveness evidence. Sanitize secrets and personal data. Escalate legal and certification conclusions.

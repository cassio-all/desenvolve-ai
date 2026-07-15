---
name: incident-readiness
description: Assesses incident readiness, logging, containment, artifact revocation, secret rotation, recovery, and runbooks.
argument-hint: "[service, platform, pipeline, or scenario]"
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
effort: high
---

Assess `$ARGUMENTS`.

Cover detection, ownership, log integrity, alerting, escalation, credential rotation, builder/signing compromise, dependency or registry compromise, workload and pipeline containment, revocation, rebuild, redeployment, backup integrity, recovery testing, communications, evidence preservation, and root-cause prevention.

Create runbooks only when authorized. Do not execute live containment actions.

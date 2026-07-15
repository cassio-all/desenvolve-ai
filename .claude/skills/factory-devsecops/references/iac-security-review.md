---
name: iac-security-review
description: Reviews Terraform, Pulumi, CloudFormation, Bicep, and related infrastructure for identity, network, encryption, logging, resilience, and policy gaps.
argument-hint: "[IaC path or change]"
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
effort: high
---

Review `$ARGUMENTS`.

Inspect providers, modules, state, variables, outputs, environment separation, IAM, trust policies, network exposure, encryption, keys, logging, retention, backup, deletion protection, and cross-account access.

Run format, validate, plan, and policy checks only in safe non-production contexts. Verify scanner findings directly. Propose minimal IaC and policy changes, acceptance criteria, and rollback or recovery notes.

Never run apply or destruction without exact target authorization.

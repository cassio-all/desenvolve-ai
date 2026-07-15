---
name: migration-plan
description: Plan safe database, API, event, configuration, or service migrations with compatibility, rollout, verification, rollback, and data reconciliation.
argument-hint: "[change]"
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

# Migration Plan

Input: `$ARGUMENTS`

Use `specs/DATA_CHANGE_SPEC_TEMPLATE.md` for data changes.

Prefer phases:

1. **Expand**: add backward-compatible schema/contract capability.
2. **Dual support**: old and new readers/writers coexist when needed.
3. **Backfill/migrate**: bounded, resumable, observable, idempotent.
4. **Validate**: reconcile counts, invariants, checksums, and application behavior.
5. **Cut over**: progressive rollout with clear decision threshold.
6. **Contract**: remove old behavior only after consumers and rollback windows are satisfied.

Define:

- volume and duration assumptions;
- lock and load impact;
- batch size and throttling;
- checkpoint/resume;
- failure isolation;
- rollback limitations;
- backup/recovery prerequisite;
- compatibility window;
- telemetry and alert thresholds;
- owner and approval gates.

Never describe a destructive migration as reversible when data cannot actually be recovered.

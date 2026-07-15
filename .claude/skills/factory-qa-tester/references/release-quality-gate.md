---
name: Release Quality Gate
description: Execute an independent, evidence-based merge or release readiness audit and return APPROVE, APPROVE_WITH_CONDITIONS, HOLD, or REJECT with residual risks and owners.
argument-hint: "[release, branch, commit, build, image, or deployment]"
disable-model-invocation: true
allowed-tools: Read, Grep, Glob, Bash, Write
model: inherit
effort: high
context: fork
---

Audit `$ARGUMENTS` without modifying product code or weakening controls.

1. Resolve the immutable subject identifier.
2. Load policy, risk model, change scope, acceptance criteria, architecture impact, and prior findings.
3. Confirm environment, data, identities, dependencies, and configuration.
4. Execute required checks from narrow to broad.
5. Record commands, outcomes, skipped/inconclusive checks, retries, duration, and artifact locations.
6. Verify critical/high findings, security exceptions, migrations, rollback, observability, and operational readiness.
7. Reconcile unresolved defects and accepted risks with accountable owners.
8. Issue exactly one decision:
   - `APPROVE`
   - `APPROVE_WITH_CONDITIONS`
   - `HOLD`
   - `REJECT`
9. Create the report using `templates/release-decision.md` and, when requested, `specs/contracts/release-decision.schema.json`.

A green pipeline is evidence, not the whole decision. A missing required environment or unexecuted critical check normally yields `HOLD`, not an invented pass.

---
name: backend-feature
description: Implement a backend feature from a requirement or specification, including design, code, tests, contracts, observability, and handoff. Use for non-trivial endpoints, services, workers, integrations, or business behavior.
argument-hint: "[spec-or-requirement]"
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

# Backend Feature Workflow

Input: `$ARGUMENTS`

1. Resolve the authoritative requirement or specification.
2. Inspect related code, tests, contracts, migrations, telemetry, and ADRs.
3. Create or update a feature spec using `specs/SPEC_TEMPLATE.md`.
4. Produce a compact change plan:
   - affected modules;
   - contract changes;
   - data changes;
   - security concerns;
   - failure behavior;
   - tests;
   - rollout/rollback.
5. Implement the smallest vertical slice that satisfies acceptance criteria.
6. Add tests for:
   - happy path;
   - validation;
   - authorization;
   - domain failures;
   - dependency failures;
   - idempotency/concurrency where applicable.
7. Update OpenAPI, AsyncAPI, protobuf, schema, runbook, or ADR artifacts as needed.
8. Run focused checks, then the relevant suite.
9. Perform a final adversarial review.
10. Return the standard handoff report.

Stop and escalate rather than inventing business rules, public contract semantics, or security policy.

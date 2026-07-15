---
name: backend-review
description: Perform an adversarial backend code review focused on correctness, security, data integrity, compatibility, reliability, maintainability, performance, tests, and operations.
allowed-tools: Read, Glob, Grep, Bash
---

# Backend Review

Review the current diff and directly affected code.

Dynamic context:

`git diff --stat`
`git diff --check`

Classify findings:

- **Blocker**: likely security incident, data loss/corruption, severe outage, or invalid requirement.
- **High**: exploitable weakness, major correctness/reliability problem, breaking contract.
- **Medium**: meaningful maintainability, performance, or operational risk.
- **Low**: localized improvement with limited impact.

For each finding provide:

1. severity;
2. file and precise location;
3. observed behavior;
4. failure scenario;
5. recommended correction;
6. missing test or evidence.

Review dimensions:

- business invariants;
- input validation;
- authentication/authorization;
- transaction and concurrency;
- retries/idempotency;
- API/event/schema compatibility;
- error handling;
- external call timeouts;
- query behavior;
- sensitive logging;
- configuration/secrets;
- observability;
- tests;
- unnecessary complexity.

Do not report style preferences as defects when tooling already governs them.
If no material issue is found, explicitly state residual test/inspection limitations.

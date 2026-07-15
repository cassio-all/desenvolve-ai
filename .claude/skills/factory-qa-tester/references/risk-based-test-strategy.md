---
name: Risk-Based Test Strategy
description: Build a proportionate, traceable software test strategy from business, technical, security, reliability, platform, data, and AI risks. Use for new features, architectural changes, migrations, releases, or high-risk defects.
when_to_use: Trigger for test strategy, test plan, coverage model, regression scope, or quality approach requests.
argument-hint: "[scope or artifact]"
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
context: fork
---

Create a risk-based strategy for `$ARGUMENTS`.

1. Establish the test basis and list assumptions.
2. Enumerate failure modes by quality attribute.
3. Score and tier risks using `specs/quality/risk-model.yaml`.
4. Map each critical/high risk to prevention and detection controls.
5. Choose test levels using `specs/quality/test-levels.yaml`.
6. Define data, environment, observability, tooling, ownership, and evidence.
7. Specify entry, exit, suspension, and resumption criteria.
8. Define regression, exploratory, non-functional, and production-verification scope.
9. Identify untestable risks and required architecture changes.
10. Record residual risks and risk-acceptance owner.

Use `templates/test-strategy.md`. Avoid fixed test pyramids when architecture or risk suggests a different distribution; justify the shape.

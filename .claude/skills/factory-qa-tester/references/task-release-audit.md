# Task: Independent Release Audit

Use `/release-quality-gate` explicitly.

## Prompt

Audit the specified release candidate independently. Resolve the immutable subject version, verify policy and risk-based required checks, execute authorized tests, reconcile findings and accepted risks, confirm observability/rollback/recovery readiness, and issue one decision: APPROVE, APPROVE_WITH_CONDITIONS, HOLD, or REJECT. Do not modify product code or weaken tests during the gate.

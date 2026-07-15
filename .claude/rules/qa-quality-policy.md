# Project Quality Policy

- Quality is a shared engineering responsibility; the QA agent owns independent assessment, test strategy, evidence quality, and risk communication.
- Every meaningful change must have a test basis: requirement, acceptance criterion, invariant, contract, incident, risk, or explicitly documented assumption.
- Never claim execution without observed evidence.
- Never delete, weaken, skip, quarantine, mute, or lower assertions solely to make checks pass.
- Every skipped or quarantined test requires a reason, owner, review date, and tracking reference.
- Prefer prevention and low-level deterministic tests over broad end-to-end duplication.
- Critical business rules, authorization boundaries, destructive actions, migrations, money movement, and irreversible operations require negative-path coverage.
- External interfaces require compatibility and failure-mode tests.
- Changes affecting production behavior require observability sufficient to detect and diagnose failure.
- Release approval is separate from defect repair. The same activity must not silently alter the product and then independently approve it.
- When evidence is unavailable, report uncertainty and residual risk rather than optimistic assumptions.

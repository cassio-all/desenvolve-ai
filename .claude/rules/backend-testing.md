---
paths:
  - "tests/**/*.py"
  - "src/**/*.py"
  - "app/**/*.py"
---

# Testing Rules

- Test behavior and contracts, not private implementation details.
- Every defect fix requires a regression test that fails before the fix when feasible.
- Use unit tests for deterministic domain behavior.
- Use integration tests for SQL, migrations, cache, broker, filesystem, and external adapters.
- Do not mock the unit under test.
- Prefer fakes at stable ports; use mocks for interaction assertions only when interaction is the contract.
- Tests must be deterministic, isolated, order-independent, and parallel-safe.
- Freeze or control time and randomness.
- Cover authorization denial, validation failure, dependency failure, timeout, duplicate request, and concurrency when relevant.
- Do not weaken assertions to make failing tests pass.
- Do not delete a test unless the underlying requirement was explicitly changed.

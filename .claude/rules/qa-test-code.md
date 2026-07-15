---
paths:
  - "tests/**/*"
  - "test/**/*"
  - "spec/**/*"
  - "specs/**/*"
  - "**/*.{test,spec}.{js,jsx,ts,tsx}"
  - "**/test_*.py"
  - "**/*_test.py"
  - "**/*Test.java"
  - "**/*Tests.cs"
  - "playwright/**/*"
  - "cypress/**/*"
  - "k6/**/*"
---

# Test Code Standards

- Name tests by observable behavior and condition, not implementation method.
- Keep arrange/act/assert or given/when/then visually clear.
- One test may contain several assertions only when they describe one behavioral outcome.
- Tests must not depend on execution order, wall-clock time, uncontrolled randomness, or shared mutable state.
- Replace arbitrary sleeps with observable readiness conditions and bounded timeouts.
- Use deterministic factories/builders and make important data values visible in the test.
- Mock at architectural boundaries; prefer fakes or real disposable dependencies when behavior matters.
- Assert outputs, state transitions, emitted events, persisted effects, and relevant side effects.
- Include useful failure context without leaking secrets or personal data.
- Avoid selectors based on styling or DOM position; prefer role, accessible name, label, stable test id, or domain identifier.
- Keep setup proportional. If a fixture hides the reason for a test, make the critical values explicit.
- Tag slow, destructive, external, flaky, security, performance, and quarantine tests when supported.
- Every test added for a defect must fail against the defective state and pass after the fix, unless technically impossible and documented.

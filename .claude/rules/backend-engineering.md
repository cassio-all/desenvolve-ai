---
paths:
  - "src/**/*.py"
  - "app/**/*.py"
  - "services/**/*.py"
  - "packages/**/*.py"
---

# Backend Engineering Rules

- Preserve dependency direction: transport → application → domain; infrastructure implements inward-facing interfaces.
- Keep domain rules out of HTTP handlers, CLI glue, ORM models, and message consumers.
- A handler coordinates; it does not become the business layer.
- Validate external input once at the trust boundary and preserve typed internal representations.
- Return intentional domain/application errors and translate them at transport boundaries.
- Do not expose stack traces, SQL, secret values, or internal topology in client responses.
- All external I/O must have explicit timeout behavior.
- Retries require transient-error classification and idempotency analysis.
- Mutating operations must define transaction and concurrency behavior.
- Public contract changes require a specification and compatibility assessment.
- New dependencies require purpose, maintenance, license, security, and replacement assessment.
- Prefer composition over inheritance.
- Prefer small modules with explicit interfaces over generic utility modules.

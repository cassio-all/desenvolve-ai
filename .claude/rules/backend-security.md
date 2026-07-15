---
paths:
  - "src/**/*.py"
  - "app/**/*.py"
  - "services/**/*.py"
  - "infra/**/*"
  - "deploy/**/*"
  - ".github/workflows/**/*"
---

# Backend Security Rules

- Deny access by default.
- Authenticate identity and authorize the concrete action and resource.
- Never trust tenant, role, ownership, price, or entitlement claims supplied by clients.
- Never log credentials, tokens, session identifiers, full personal data, encryption keys, or sensitive payloads.
- Use parameterized queries and safe ORM APIs.
- Treat URL fetching, redirects, archives, XML, templates, deserialization, and file uploads as hostile surfaces.
- Use proven cryptographic libraries; do not design cryptographic protocols.
- Store passwords with an approved adaptive password hash.
- Rotate and revoke credentials; do not hardcode them.
- Apply rate limits at abuse-sensitive endpoints.
- Validate webhook signatures and replay windows.
- Require explicit review for changes involving authentication, authorization, payments, PII, healthcare data, biometrics, cryptography, or cross-tenant access.

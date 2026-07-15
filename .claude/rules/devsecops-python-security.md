---
paths:
  - "**/*.py"
  - "**/pyproject.toml"
  - "**/requirements*.txt"
  - "**/poetry.lock"
  - "**/uv.lock"
---

# Python security

- Never use `eval`, `exec`, unsafe `pickle`, or unsafe YAML loading on untrusted input.
- Prefer `yaml.safe_load`.
- Avoid shell invocation; use argument arrays and `shell=False`.
- Parameterize database queries.
- Validate external data with explicit schemas.
- Enforce authentication and authorization server-side and test denied paths.
- Use `secrets` for security tokens.
- Set HTTP timeouts, size limits, and redirect policy.
- Defend SSRF with scheme, host, IP-range, redirect, and DNS controls.
- Do not log tokens, credentials, sessions, personal data, or sensitive prompts.
- Pin production dependencies and retain lockfiles.

---
paths:
  - "**/*.py"
  - "pyproject.toml"
  - "alembic/**/*.py"
---

# Python Backend Rules

- Target the Python version declared by the repository; default to Python 3.12+.
- Add type annotations to public functions and meaningful internal boundaries.
- Use modern typing and avoid `Any` unless integration boundaries require it.
- Use Pydantic models for external validation, not as domain entities by default.
- Use SQLAlchemy 2.x explicit sessions and transaction scopes.
- Do not share sessions across concurrent tasks.
- Do not perform blocking I/O inside `async def`; use async libraries or isolate blocking work.
- Use structured logging, not `print`.
- Preserve exception chaining with `raise ... from exc`.
- Never use mutable default arguments.
- Avoid global mutable state.
- Keep imports acyclic; fix architecture rather than adding import-time hacks.
- Use UTC internally and timezone-aware datetimes.
- Use `Decimal` or integer minor units for financial values.
- Use Ruff formatting/lint and mypy according to repository configuration.

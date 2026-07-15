---
name: api-integration
description: Design, review or implement frontend integration with REST, GraphQL, BFF, authentication, pagination, errors, retries, schema validation and API handoff.
---

# API Integration Skill

Use this skill for frontend/backend contract work.

## Integration checklist

- Endpoint or operation name.
- Auth/session requirement.
- Request schema.
- Response schema.
- Error schema.
- Pagination/filter/sort.
- Idempotency.
- Retry policy.
- Cache/revalidation.
- Loading/empty/error states.
- Latency expectation.
- Versioning/deprecation.
- PII and security constraints.

## Preferred frontend pattern

```text
feature/
├── services/
│   ├── client.ts
│   ├── queries.ts
│   └── mutations.ts
├── schemas/
│   └── api.schema.ts
├── types/
│   └── domain.ts
└── hooks/
    └── use-feature-data.ts
```

## Contract validation

- Validate untrusted API responses at boundary when risk is material.
- Map transport/API types into domain/view models.
- Keep API concerns out of presentational components.
- Never make UI depend on undocumented fields.

## Output

```markdown
# Frontend API Handoff

## Needed contracts
...

## Assumptions
...

## UI states dependent on API
...

## Error handling
...

## Open questions for Backend/API Agent
...

## Implementation plan
...
```

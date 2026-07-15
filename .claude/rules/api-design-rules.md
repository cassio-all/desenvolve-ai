# API Design Rules

## Paths

- Use plural nouns for collections.
- Use kebab-case for multi-word path segments.
- Use camelCase for path parameters.
- Do not expose database or framework names in paths.

Good:

```text
/customers/{customerId}/payment-methods
```

Bad:

```text
/customer_tbl/{id}/payment_methods
```

## Methods

- GET must be safe.
- PUT should replace a resource.
- PATCH should partially update.
- POST creates resources or triggers custom actions.
- DELETE removes or schedules removal.

## Payloads

- JSON properties use camelCase.
- IDs are strings.
- Dates use RFC 3339.
- Money must avoid floating-point ambiguity.
- Unknown request properties should be rejected unless extensibility is intentional.

## Errors

- Use problem details.
- Do not leak internals.
- Include correlationId.
- Keep error codes stable.

## Security

- Public endpoints must be explicitly marked.
- Protected endpoints must define security schemes/scopes.
- Authorization must check ownership/resource policy.
- Sensitive fields must not be returned by default.

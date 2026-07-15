# API Contract Specification: <capability>

- Owner:
- Consumers:
- Protocol:
- Version:
- Lifecycle: Experimental | Stable | Deprecated
- Source contract file:

## Purpose

## Authentication and authorization

## Operations

For every operation define:

- identifier;
- method/path or RPC;
- intent and semantics;
- required permission;
- headers/metadata;
- input schema;
- output schema;
- validation;
- success codes;
- error codes;
- idempotency;
- concurrency;
- timeout/cancellation;
- rate and size limits;
- audit event.

## Common error envelope

```json
{
  "type": "stable_error_code",
  "title": "Human-readable summary",
  "status": 400,
  "detail": "Safe actionable detail",
  "instance": "request-or-resource-reference",
  "trace_id": "correlation-reference",
  "errors": [
    {"field": "field_name", "code": "validation_code", "message": "safe message"}
  ]
}
```

Do not expose stack traces or infrastructure internals.

## Pagination, filtering and sorting

Define cursor stability, maximum page size, filter operators, sort tie-breakers, and consistency semantics.

## Compatibility

- additive changes allowed:
- breaking-change policy:
- deprecation period:
- consumer migration:
- version negotiation:

## Examples

Include successful and failed requests/responses.

## Contract verification

List schema validation, consumer/provider contract tests, and compatibility checks.

# Event Specification: <event-name>

- Owner:
- Producers:
- Consumers:
- Broker/topic:
- Schema version:
- Classification:
- Retention:

## Semantics

State whether this is a command, domain event, integration event, or notification.

## Trigger and timing

## Envelope

```json
{
  "event_id": "uuid",
  "event_type": "bounded_context.entity.fact",
  "event_version": 1,
  "occurred_at": "RFC3339 UTC",
  "producer": "service-name",
  "correlation_id": "uuid",
  "causation_id": "uuid",
  "tenant_id": "when applicable",
  "data": {}
}
```

## Payload schema

## Delivery contract

- delivery guarantee:
- ordering:
- partition key:
- idempotency key:
- maximum size:
- retry:
- dead-letter:
- replay:
- expiration:

## Consumer obligations

## Compatibility and schema evolution

## Sensitive data

## Observability

## Failure and reconciliation

## Examples

## Tests

- schema;
- producer;
- consumer;
- duplicate;
- reorder;
- retry;
- replay;
- poison message.

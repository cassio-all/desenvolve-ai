---
name: API and Contract Testing
description: Design, implement, or review tests for REST, GraphQL, gRPC, events, queues, webhooks, schemas, and service contracts, including compatibility and failure behavior.
argument-hint: "[API, schema, event, service, or specification]"
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
---

Evaluate `$ARGUMENTS` across:

- request/response or message schema and semantic invariants;
- authentication, authorization, tenant isolation, and field-level access;
- status/error taxonomy and machine-readable error contracts;
- boundary, malformed, unknown, missing, duplicate, and oversized inputs;
- idempotency, retries, concurrency, ordering, deduplication, and timeouts;
- pagination, filtering, sorting, caching, and conditional requests;
- backward/forward compatibility, versioning, deprecation, and tolerant readers;
- consumer-driven contracts and provider verification;
- dependency failures, partial failure, circuit breaking, and recovery;
- observability and correlation identifiers.

Prefer schema/property-based generation and contract tests over manually enumerating equivalent examples. Verify behavior, not only HTTP status or schema shape. Never point destructive tests at production without explicit authorization and safe test data.

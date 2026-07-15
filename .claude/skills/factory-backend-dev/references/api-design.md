---
name: api-design
description: Design or evolve REST, gRPC, GraphQL, WebSocket, or event-facing backend contracts with compatibility, validation, security, errors, pagination, and operational semantics.
argument-hint: "[capability-or-contract-file]"
allowed-tools: Read, Write, Edit, Glob, Grep
---

# API Design Procedure

Input: `$ARGUMENTS`

## Decide the interface

Choose based on requirements:

- REST: public/resource-oriented request-response APIs.
- gRPC: strongly typed, low-latency internal service calls and streaming.
- GraphQL: client-driven aggregation with strict complexity controls.
- WebSocket/SSE: server push or interactive streams.
- Events: asynchronous decoupling, temporal workflows, integration facts.

Do not choose multiple styles without a concrete benefit.

## Define

- consumers and owners;
- resource/message semantics;
- authentication and authorization;
- request/message validation;
- stable identifiers;
- success and error model;
- idempotency;
- concurrency controls;
- pagination/filter/sort semantics;
- rate and size limits;
- timeout and cancellation;
- compatibility/versioning;
- deprecation;
- observability;
- examples.

For REST, create/update an OpenAPI artifact and use `specs/API_SPEC_TEMPLATE.md`.
For events, use `specs/EVENT_SPEC_TEMPLATE.md`.

## Review checklist

- No persistence entities leak into the contract.
- Errors are stable, actionable, and do not leak internals.
- Optional versus nullable is explicit.
- Time, money, enum, binary, and large integer semantics are explicit.
- Mutation retry behavior is safe.
- Authorization is resource-aware.
- Breaking changes have migration and sunset plans.
- Contract tests can be generated or implemented.

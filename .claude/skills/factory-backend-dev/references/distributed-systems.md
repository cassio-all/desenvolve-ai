---
name: distributed-systems
description: Design reliable asynchronous or cross-service workflows involving queues, events, retries, idempotency, sagas, outbox, consistency, backpressure, and recovery.
argument-hint: "[workflow]"
allowed-tools: Read, Write, Edit, Glob, Grep
---

# Distributed Systems Design

Input: `$ARGUMENTS`

Model the workflow as a state machine.

Document:

- initiator and completion condition;
- participants and ownership;
- commands versus facts;
- consistency requirement;
- transaction boundaries;
- delivery guarantee;
- ordering requirement;
- deduplication identity and retention;
- retryable and terminal failures;
- timeout and cancellation;
- compensation;
- reconciliation;
- dead-letter and replay;
- backpressure and capacity;
- schema evolution;
- observability;
- operator controls.

Use:

- transactional outbox when state mutation and event publication must agree;
- idempotent consumers for at-least-once delivery;
- inbox/deduplication store when effects cannot naturally be idempotent;
- saga/process manager for long-running cross-boundary workflows;
- reconciliation jobs for uncertainty and orphaned state.

Reject claims of exactly-once unless end-to-end effects and failure recovery prove it.
Create an event spec and ADR for material choices.

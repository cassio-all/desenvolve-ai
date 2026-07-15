# Data Change Specification: <change>

- Owner:
- Database/store:
- Environment scope:
- Related feature:
- Risk level:

## Current model

## Target model

## Invariants

## Volume and distribution

- rows/documents:
- growth:
- largest tenant/partition:
- hot keys:
- retention:

## Query patterns and indexes

## Migration phases

### Expand

### Backfill

### Dual read/write

### Validation and reconciliation

### Cutover

### Contract/remove

## Online-operation analysis

- locks;
- transaction duration;
- replication;
- disk;
- CPU/IO;
- application compatibility;
- deployment order.

## Backfill design

- batch size;
- checkpoint;
- retry/idempotency;
- throttling;
- observability;
- pause/resume;
- failure quarantine.

## Rollback and recovery

State clearly what is reversible and what requires restore or forward-fix.

## Verification queries

## Security, privacy, retention and deletion

## Approvals

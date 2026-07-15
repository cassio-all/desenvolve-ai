---
name: Data and Migration Quality
description: Design and review quality controls for databases, schemas, ETL/ELT pipelines, data contracts, backfills, migrations, reconciliation, lineage, retention, and rollback across local, hybrid, and cloud environments.
when_to_use: Use for schema changes, large backfills, data-platform changes, persistence migrations, event reprocessing, or any change that can corrupt, duplicate, lose, or expose data.
argument-hint: "[migration, schema, pipeline, database, or dataset]"
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
context: fork
---

Assess `$ARGUMENTS` as a data-integrity and operational-risk problem.

Cover:

- source and target contracts, nullability, precision, encoding, timezone, identifiers, and referential integrity;
- volume, skew, duplicates, late/out-of-order data, retries, replay, and exactly/at-least-once implications;
- lineage, ownership, classification, consent, retention, deletion, masking, and access control;
- forward/backward application compatibility during rolling deployment;
- online/offline migration strategy, locking, transaction size, replication lag, and capacity;
- rehearsal with production-like volume and distribution;
- invariants, pre/post counts, checksums, sampling, business reconciliation, and anomaly thresholds;
- backup, restore, rollback, roll-forward, compensation, and irreversible steps;
- pause/resume, idempotent reruns, checkpoints, progress telemetry, and alerting;
- downstream consumers, caches, search indexes, features, reports, models, and events.

Require an immutable migration version and auditable evidence. Do not accept row counts alone when semantic corruption is possible. For destructive or large-scale operations, define stop criteria and accountable owners before execution.

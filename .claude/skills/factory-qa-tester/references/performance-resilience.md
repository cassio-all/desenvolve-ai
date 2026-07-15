---
name: Performance and Resilience Testing
description: Plan and evaluate performance, scalability, endurance, capacity, reliability, degradation, chaos, backup, restore, failover, and recovery behavior. Use only with authorized environments and explicit stop conditions.
argument-hint: "[service, architecture, journey, or workload]"
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
---

For `$ARGUMENTS`, define:

- user and system workload model, arrival pattern, concurrency, payload mix, data volume, and seasonality;
- service-level objectives and percentile-based latency/error/resource thresholds;
- baseline, load, stress, spike, soak, scalability, and capacity scenarios;
- dependency limits, queueing, backpressure, timeout/retry budgets, and cost ceilings;
- fault hypotheses, steady-state metrics, blast radius, abort criteria, and recovery checks;
- backup/restore, failover, RTO, RPO, data consistency, and operational runbook validation;
- telemetry and artifact collection needed for diagnosis.

Do not run active load, chaos, or destructive recovery tests until authorization, environment ownership, data safety, rate limits, cleanup, monitoring, and emergency stop conditions are confirmed.

Report distributions and bottleneck evidence. Do not reduce performance to an average response time.

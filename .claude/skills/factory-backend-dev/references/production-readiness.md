---
name: production-readiness
description: Assess whether a backend service or change is ready for production across correctness, security, resilience, observability, capacity, deployment, recovery, ownership, and support.
argument-hint: "[service-or-change]"
allowed-tools: Read, Glob, Grep, Bash
---

# Production Readiness Review

Input: `$ARGUMENTS`

Score each gate as PASS, CONDITIONAL, FAIL, or NOT APPLICABLE with evidence.

## Gates

- requirements and acceptance criteria;
- automated tests;
- contract compatibility;
- migration safety;
- authentication/authorization;
- secrets and data protection;
- dependency timeouts and resilience;
- idempotency and concurrency;
- logs, metrics, traces;
- dashboards and actionable alerts;
- SLI/SLO and error budget;
- capacity and scaling;
- resource limits and backpressure;
- deployment strategy;
- rollback or forward-fix;
- backups and restore test;
- runbook and incident ownership;
- dependency and vulnerability posture;
- compliance/privacy;
- cost expectations.

Output:

- release recommendation;
- blocking findings;
- conditions and owners;
- evidence links/files;
- rollback trigger;
- post-release verification;
- residual risks.

A readiness review without evidence is not a pass.

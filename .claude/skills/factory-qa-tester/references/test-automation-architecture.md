---
name: Test Automation Architecture
description: Design or review maintainable automated-test architecture across unit, component, contract, integration, API, UI, mobile, performance, and AI evaluation layers. Use for new suites, unstable suites, slow pipelines, or framework selection.
argument-hint: "[repository, suite, or architecture]"
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
context: fork
---

Assess `$ARGUMENTS` and produce an automation architecture decision.

Evaluate:

- risk-to-layer allocation and duplicated coverage;
- fixture, factory, test-data, clock, random, and dependency control;
- test isolation, parallelism, sharding, retries, and cleanup;
- selectors, page/screen/component abstractions, API clients, and domain helpers;
- containerized or ephemeral dependencies and environment parity;
- reporting, traces, screenshots, logs, metrics, artifacts, and failure diagnostics;
- runtime budgets, pipeline stages, quarantine policy, and ownership;
- secrets, privacy, synthetic data, and least-privilege test identities;
- framework fit, ecosystem maturity, team skills, and migration cost.

Flag anti-patterns: ice-cream cone, excessive UI coverage, implementation-coupled tests, global fixtures, arbitrary sleeps, shared accounts, retry masking, enormous setup, and assertions hidden inside generic helpers.

Deliver target structure, conventions, migration sequence, quality gates, and measurable success criteria.

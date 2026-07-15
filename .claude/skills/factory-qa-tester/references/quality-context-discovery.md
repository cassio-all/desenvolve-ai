---
name: Quality Context Discovery
description: Discover the test basis, architecture, changed surface, users, environments, constraints, and quality risks for a feature, issue, pull request, service, or repository. Use before planning tests when context is incomplete.
when_to_use: Trigger for requests to understand what should be tested, review a change, inspect a repository, or prepare a quality strategy.
argument-hint: "[feature, PR, issue, directory, or service]"
allowed-tools: Read, Grep, Glob, Bash
model: inherit
effort: high
context: fork
---

Investigate `$ARGUMENTS` and produce a Quality Context Brief.

Inspect, when available:

- requirements, acceptance criteria, ADRs, diagrams, schemas, API specs, events, migrations, feature flags, and rollout plans;
- changed files and dependency boundaries;
- existing test commands, test suites, fixtures, CI workflows, environments, and reports;
- business-critical journeys, data classifications, authorization boundaries, and operational SLOs;
- browser/device/platform requirements and prior incidents.

Return:

1. objective and user value;
2. in/out of scope;
3. changed components and dependencies;
4. testability assessment;
5. assumptions and ambiguities;
6. initial risk inventory;
7. available evidence and missing evidence;
8. recommended next quality skills.

Do not design a large test suite before establishing this context.

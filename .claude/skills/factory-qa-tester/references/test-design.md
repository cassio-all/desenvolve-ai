---
name: Test Design
description: Convert requirements, invariants, risks, workflows, and defects into high-value test conditions, charters, properties, data sets, and traceability. Use before writing tests or when coverage is weak.
argument-hint: "[requirement, risk, workflow, or defect]"
allowed-tools: Read, Grep, Glob, Write, Edit
model: inherit
effort: high
---

Design tests for `$ARGUMENTS`.

Select techniques deliberately:

- equivalence partitions and boundary values;
- decision tables for rule combinations;
- state transitions for lifecycle behavior;
- pairwise/combinatorial coverage for configuration matrices;
- property-based tests for invariants and broad input spaces;
- metamorphic tests where exact outputs are difficult but relations are known;
- model-based tests for protocols and workflows;
- exploratory charters for uncertainty and emergent behavior;
- fault injection for dependency and recovery behavior;
- mutation testing to assess assertion strength.

For each test condition define risk, preconditions, data, action, oracle, expected observable evidence, layer, automation suitability, priority, and cleanup.

Prefer conditions and properties over verbose step-by-step scripts. Use examples only when they reveal boundaries or business meaning.

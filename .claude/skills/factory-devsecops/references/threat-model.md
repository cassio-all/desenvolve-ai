---
name: threat-model
description: Creates or updates a threat model for an application, feature, pipeline, agentic workflow, cloud workload, mobile app, or architecture change.
argument-hint: "[feature, component, diagram, or path]"
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
effort: high
---

Create or update a threat model for `$ARGUMENTS`.

1. Define scope, capability, security objectives, and assumptions.
2. Inventory assets, actors, identities, entry points, dependencies, and data classes.
3. Describe components, flows, trust boundaries, and privileged operations.
4. Use STRIDE as a completeness aid.
5. Add abuse cases for business logic, authorization, supply chain, CI/CD, cloud control plane, data/AI, mobile, and recovery when relevant.
6. Assess threats with `specs/risk-model.yaml`.
7. Map preventive, detective, responsive, and recovery controls.
8. Define validation tests and receiving agents.
9. Save under `security/threat-models/` only when authorized.
10. Create a formal handoff for unresolved high or critical threats.

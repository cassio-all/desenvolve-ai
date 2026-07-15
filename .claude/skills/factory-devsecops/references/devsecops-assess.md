---
name: devsecops-assess
description: Performs a risk-based DevSecOps assessment of a repository or bounded system. Use for posture reviews, architecture reviews, production readiness, project onboarding, and prioritized roadmaps.
argument-hint: "[scope or path]"
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash
effort: high
---

Assess `$ARGUMENTS` or the current repository.

1. Establish authorized scope and limitations.
2. Inventory architecture, languages, dependencies, CI/CD, IaC, containers, deployment, data classes, and controls.
3. Identify trust boundaries and attack surfaces.
4. Review source, configuration, pipelines, manifests, dependency metadata, and tests.
5. Run only installed, non-destructive checks. Record commands and versions.
6. Verify findings with `specs/risk-model.yaml`.
7. Map material gaps to `specs/control-baseline.yaml`.
8. Produce executive posture, strengths, findings, quick wins, 30/60/90-day roadmap, handoffs, and gate recommendation.

Use `specs/finding.schema.json`. Never expose sensitive values.

---
name: secure-pipeline
description: Designs or hardens CI/CD with least privilege, isolated builds, security testing, artifact integrity, evidence, and deployment gates.
argument-hint: "[pipeline path or platform]"
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
effort: high
---

Harden `$ARGUMENTS`.

1. Map untrusted contribution, reviewed source, trusted build, release, deployment, and runtime.
2. Set least-privilege permissions.
3. Isolate untrusted code from secrets and protected networks.
4. Pin external actions, plugins, templates, and images.
5. Prefer ephemeral runners.
6. Add proportionate secret, SAST, SCA, IaC, container, DAST, and regression checks.
7. Build once in a trusted context.
8. Generate SBOM and provenance during build.
9. Sign immutable artifacts.
10. Verify digest, signature, provenance, policy, and environment authorization before deployment.
11. Preserve sanitized evidence.
12. Apply `specs/security-gates.yaml`.

Explain coverage, overlap, false-positive handling, runtime cost, and ownership.

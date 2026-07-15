---
name: release-security-gate
description: Produces a formal security gate decision for a release using exact artifact evidence and exception policy. Invoke manually before production or regulated releases.
argument-hint: "[release, tag, commit, digest, or environment]"
disable-model-invocation: true
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash
effort: high
---

Evaluate `$ARGUMENTS` against `specs/security-gates.yaml`.

1. Resolve exact commit, artifact digest, environment, and owner.
2. Verify required evidence belongs to that exact artifact.
3. Review unresolved findings and exception validity.
4. Verify SBOM, provenance, signature, policy, deployment authorization, rollback, and monitoring when applicable.
5. Return exactly one: PASS, PASS_WITH_CONDITIONS, BLOCK, or NOT_ASSESSED.
6. State verified and unavailable evidence.
7. Never substitute evidence from another build or dashboard summary.

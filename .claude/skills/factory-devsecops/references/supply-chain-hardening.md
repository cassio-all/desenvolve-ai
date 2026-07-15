---
name: supply-chain-hardening
description: Hardens dependency governance, SBOM, provenance, signing, trusted builders, registries, VEX, and release verification.
argument-hint: "[repository, artifact, ecosystem, or release]"
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
effort: high
---

Assess and harden `$ARGUMENTS`.

Cover protected source, reviewed changes, dependency pinning, trusted package sources, isolated builders, CycloneDX 1.7 or SPDX 3.0.1 SBOM, SLSA-aligned provenance, immutable digests, signing, registry immutability, deployment verification, vulnerability and license triage, evidence-based VEX, and artifact revocation/rebuild.

Do not claim a SLSA level unless all required evidence exists.

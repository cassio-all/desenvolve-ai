---
name: container-k8s-hardening
description: Reviews Docker, Compose, Kubernetes, Helm, admission controls, network policy, workload identity, and runtime security.
argument-hint: "[image, manifest, chart, namespace, or path]"
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
effort: high
---

Review `$ARGUMENTS`.

Cover build context, base-image provenance, digest pinning, non-root, read-only filesystems, capabilities, seccomp, privilege escalation, host access, resources, probes, secret delivery, service accounts, RBAC, workload identity, namespace and network isolation, registry allowlists, signature and provenance verification, admission policy, runtime detection, audit logs, and containment.

Do not alter a production cluster without explicit authorization.

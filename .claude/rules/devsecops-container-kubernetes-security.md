---
paths:
  - "**/Dockerfile*"
  - "**/docker-compose*.{yml,yaml}"
  - "**/k8s/**/*.{yml,yaml,json}"
  - "**/kubernetes/**/*.{yml,yaml,json}"
  - "**/helm/**/*"
  - "**/charts/**/*"
---

# Container and Kubernetes security

- Use minimal trusted base images pinned by digest.
- Build and run as non-root.
- Use multi-stage builds; exclude credentials and build tools from runtime.
- Never copy `.env`, VCS metadata, caches, or keys into images.
- Prefer read-only root filesystems.
- Drop capabilities and prohibit privilege escalation.
- Avoid privileged, host-network, host-PID, host-IPC, and hostPath access.
- Define resource controls and probes.
- Apply namespace isolation, RBAC least privilege, NetworkPolicy, admission policy, and workload identity.
- Verify image signature, provenance, allowed registry, and immutable digest.

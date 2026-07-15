---
paths:
  - "**/*.tf"
  - "**/*.tfvars"
  - "**/*.bicep"
  - "**/cloudformation/**/*"
  - "**/Pulumi*.{yaml,yml,json}"
---

# Infrastructure-as-Code security

- Never put secret values in IaC, state, plans, examples, or outputs.
- Encrypt and restrict state; retain audit history.
- Avoid wildcard principals, actions, resources, ports, and CIDRs.
- Prefer private networking and explicit ingress and egress.
- Enable encryption, logs, backup, retention, and deletion protection based on criticality.
- Use managed identities.
- Validate plans with policy-as-code.
- Pin providers and modules.
- Separate environments and cloud accounts.
- Require review for privilege, exposure, destruction, and cross-account trust changes.

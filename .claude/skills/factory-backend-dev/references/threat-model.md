---
name: threat-model
description: Create a backend threat model and concrete mitigations for authentication, authorization, APIs, data, files, webhooks, integrations, multi-tenancy, and infrastructure boundaries.
argument-hint: "[feature-or-system]"
allowed-tools: Read, Write, Edit, Glob, Grep
---

# Backend Threat Model

Input: `$ARGUMENTS`

Document:

1. assets and sensitivity;
2. actors and trust levels;
3. entry points;
4. trust boundaries and data flows;
5. abuse cases;
6. threats using STRIDE as a prompt, not a checkbox;
7. likelihood and impact;
8. preventive, detective, and recovery controls;
9. validation tests;
10. residual risk and owner.

At minimum evaluate:

- identity spoofing;
- broken object/function authorization;
- tenant escape;
- injection;
- SSRF;
- unsafe file handling;
- webhook forgery/replay;
- sensitive data exposure;
- secret compromise;
- excessive resource consumption;
- supply chain;
- audit tampering;
- insecure defaults.

Escalate elevated-risk decisions to the security engineer. Do not state that a system is secure; state reviewed scope, controls, and residual risk.

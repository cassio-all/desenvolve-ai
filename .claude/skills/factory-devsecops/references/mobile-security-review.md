---
name: mobile-security-review
description: Reviews Android or iOS applications and backend integration using MASVS/MASTG-aligned requirements, signing, storage, networking, permissions, SDKs, and privacy.
argument-hint: "[mobile path, package, feature, or build]"
context: fork
agent: devsecops-specialist
allowed-tools: Read, Grep, Glob, Bash
effort: high
---

Review `$ARGUMENTS`.

Identify platform, build variants, signing, backend APIs, data classes, and threat model. Review storage, logs, backups, screenshots, clipboard, IPC, links, WebViews, transport, certificate handling, tokens, sessions, biometrics, permissions, and SDKs.

Verify production hardening and debug separation. Map findings to current MASVS controls. Define static, dynamic, backend, and manual validation.

Do not treat obfuscation, root detection, or pinning as substitutes for server-side authorization.

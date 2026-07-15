---
name: Security and Accessibility Review
description: Perform an authorized QA review of security controls, privacy behavior, abuse cases, and accessibility conformance; define regression tests and hand off specialist penetration work when needed.
argument-hint: "[authorized scope]"
disable-model-invocation: true
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
---

Review `$ARGUMENTS` only within explicitly authorized scope.

Security-quality coverage:

- authentication, session lifecycle, authorization, tenant isolation, and least privilege;
- input handling, output encoding, file handling, redirects, SSRF-sensitive boundaries, and unsafe deserialization;
- secrets, logging, privacy, consent, retention, export, and deletion behavior;
- rate limits, abuse cases, replay, enumeration, and business-logic bypass;
- dependency, configuration, headers, transport, and error disclosure;
- regression tests for agreed security requirements and previously fixed findings.

Accessibility-quality coverage:

- keyboard access, focus order/visibility, semantic roles, names, labels, instructions, and errors;
- contrast, text resize, zoom, reflow, motion, timing, target size, and alternative content;
- screen-reader announcements and dynamic content;
- manual checks that automated tools cannot establish.

Clearly separate passive review, automated checks, manual validation, and active penetration testing. Delegate exploit development or intrusive tests to the Security agent.

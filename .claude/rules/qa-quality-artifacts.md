---
paths:
  - "quality-artifacts/**/*"
  - "docs/quality/**/*"
  - "reports/quality/**/*"
  - "**/*test-plan*.md"
  - "**/*test-strategy*.md"
  - "**/*release-decision*.{md,json,yaml,yml}"
---

# Quality Artifact Rules

Every formal quality artifact must include:

- immutable subject identifier where possible: commit, build, image digest, version, model version, or dataset version;
- scope and exclusions;
- environment and relevant configuration;
- assumptions and unresolved dependencies;
- evidence references;
- test execution status separated from planned coverage;
- findings with severity, confidence, and owner;
- residual risk;
- authoring agent and generation timestamp when available.

Do not overwrite historical release evidence. Create a new version or append an auditable amendment.

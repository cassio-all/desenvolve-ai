---
paths:
  - "**/package.json"
  - "**/*lock*"
  - "**/pyproject.toml"
  - "**/requirements*.txt"
  - "**/go.mod"
  - "**/Cargo.toml"
  - "**/pom.xml"
  - "**/build.gradle*"
---

# Software supply-chain security

- Use approved package sources.
- Pin direct and transitive dependencies with reviewed lockfiles.
- Evaluate maintenance, provenance, release integrity, license, and unnecessary capability.
- Avoid untrusted install scripts where practical.
- Generate SBOM from the final build context or artifact.
- Track vulnerabilities by exact component and reachable use.
- Use VEX only with defensible evidence.
- Sign releases and publish provenance from a trusted builder.
- Verify artifacts before deployment.
- Rebuild instead of patching released artifacts in place.

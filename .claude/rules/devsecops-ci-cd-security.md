---
paths:
  - ".github/workflows/**/*.{yml,yaml}"
  - ".gitlab-ci.yml"
  - ".gitlab/ci/**/*.{yml,yaml}"
  - "Jenkinsfile"
  - "azure-pipelines*.yml"
  - ".circleci/**/*.{yml,yaml}"
---

# CI/CD security

- Pin third-party actions, plugins, images, and templates to immutable revisions.
- Set explicit least-privilege workflow permissions.
- Separate untrusted pull-request execution from release credentials.
- Do not expose secrets to forks or pull-request-controlled scripts.
- Prefer ephemeral isolated runners.
- Use workload identity and short-lived credentials.
- Build once in a trusted context.
- Generate SBOM and provenance during the build.
- Sign immutable artifacts and verify before deployment.
- Redact sensitive values from logs and evidence.
- Fail securely when mandatory controls cannot execute.

# Tooling matrix

| Capability | Examples | Evidence |
|---|---|---|
| Secret scanning | Gitleaks, TruffleHog, detect-secrets | commit/path and exposure disposition |
| SAST | Semgrep, CodeQL, language-native tools | source and data/control flow |
| SCA | OSV-Scanner, Dependency-Check, dep-scan | exact component and advisory |
| SBOM | Syft, CycloneDX tools, Microsoft SBOM Tool | BOM linked to digest |
| Container | Grype, Trivy, registry-native | image digest and packages |
| IaC | Checkov, KICS, Terrascan, Conftest | source/plan and policy |
| Kubernetes policy | Kyverno, Gatekeeper | policy and admission result |
| DAST/API | ZAP, Schemathesis, RESTler | controlled request/response |
| Runtime | Falco, Tetragon, Tracee | event, rule, workload |
| Signing | Cosign/Sigstore | signature and transparency evidence |
| Workflow | DefectDojo, Dependency-Track | deduplicated lifecycle |

Selection criteria: stack coverage, provenance, maintenance, false positives, runtime cost, data handling, output interoperability, ownership, licensing, local/hybrid/cloud support, and immutable artifact linkage.

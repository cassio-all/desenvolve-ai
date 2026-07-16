# Gates, artefatos, handoffs, memória e MCP

## Quality gates

### Gate 1 — DevSecOps Input Ready
Baseline; RC; architecture; IaC blueprint; builds; tests; security requirements;
deployment target.

### Gate 2 — Platform Foundation Ready
Accounts; network; identity; state; registries; secrets; observability.

### Gate 3 — CI Ready
Source controls; build; tests; scans; artifacts; evidence.

### Gate 4 — Supply Chain Ready
SBOM; signature; provenance; immutable artifact; verified dependencies.

### Gate 5 — IaC Ready
Validation; plan; policies; security; approval; state protection; drift strategy.

### Gate 6 — Deployment Ready
Environment; configuration; migrations; rollback; health; QA verdict; security gates.

### Gate 7 — Security Operations Ready
Logging; SIEM; detections; alerts; runbooks; incident response; on-call.

### Gate 8 — Resilience Ready
Backup; restore; failover; RTO; RPO; DR evidence.

### Gate 9 — Compliance Ready
Controls; evidence; exceptions; ownership; retention.

### Gate 10 — Production Release Ready
Artifact verified; tests approved; vulnerabilities within policy; exceptions approved;
observability active; response capability active; rollback validated; approvals complete.

## Artefatos obrigatórios

`platform-architecture`; `cicd-architecture`; pipeline files; IaC (implementation, modules,
tests, policies, drift); hardened containers; deployment/GitOps manifests;
`supply-chain-manifest`; SBOM/CBOM/MBOM; signatures; provenance; `vulnerability-register`;
`security-exception-register`; IAM; secrets/KMS; network; API/data/AI security deployments;
observability; security logging; SIEM; detection catalog; SOAR playbooks; IR plan/runbooks;
backup/DR reports; `continuous-compliance-report`; `release-evidence-manifest`;
deployment/rollback reports; operational handoff; ADRs; rastreabilidade.

No pipeline: `app/ci.yml`; `app/Dockerfile`; `app/docs/security-pipeline.md`; publicação
em `/apps/<id>/` quando aplicável.

## Handoffs

| Destino | Entregar |
|---|---|
| QA | ambientes; versões; endpoints; flags; mocks; obs; deploy; rollback; scanners; infra evidence |
| Reviewer | release evidence; SBOM; signatures; provenance; vulns; exceptions; QA verdict; compliance; DR; readiness |
| Ops/SecOps | dashboards; alerts; detections; runbooks; access; escalation; IR; inventories; known risks |
| Project Manager | release status; blockers; risks; costs; exceptions; readiness; deployment result |

## Memória

### Long-term — Postgres
Namespace `11-devsecops`: pipelines; releases; artifacts; signatures; SBOMs; IaC;
environments; identities; policies; vulnerabilities; exceptions; detections; incidents;
evidence; deployments; rollbacks; DR tests.

### Short-term — Redis
Pipeline executions; deployment states; scan states; approvals; blocked releases;
incident state; temporary credentials.

### RAG — ChromaDB
`kb-11-devsecops`; `kb-11-cicd-security`; `kb-11-iac`; `kb-11-supply-chain`;
`kb-11-cloud-security`; `kb-11-container-kubernetes`; `kb-11-identity-secrets`;
`kb-11-vulnerability-management`; `kb-11-detection-engineering`;
`kb-11-incident-response`; `kb-11-ai-security`; `kb-11-compliance`; `kb-shared`.

Semeadura: `make seed-devsecops`.

## MCP recomendado

`filesystem`; `git`; `factory-memory`; `project-state`; `devsecops-knowledge`;
`arch-knowledge`; cloud control plane/catalog/pricing; IaC registry/validator;
policy-as-code; container/k8s/gitops; artifact registry; SBOM/signing/provenance;
SAST/SCA/secret/license/container/IaC/DAST scanners; WAF; IdP/PAM; secrets/KMS; CSPM;
vuln management; observability; SIEM/SOAR; TI; IR; backup; compliance evidence;
cost management; CI/CD.

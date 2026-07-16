# Gates, artefatos, memória e MCP

## Quality gates do Reviewer

### Gate 1 — Review Input Ready
Baseline; release; manifestos; artefatos; versões; owners; critérios.

### Gate 2 — Evidence Ready
Testes; scans; deploy; operação; custos; segurança; evidências verificáveis.

### Gate 3 — Convergence Ready
Rastreabilidade; ausência de contradições críticas; alinhamento entre agentes; gaps
conhecidos.

### Gate 4 — Independent Verification Ready
Validadores executados; amostras verificadas; ambiente consultado; integridade confirmada.

### Gate 5 — Risk Decision Ready
Findings; riscos residuais; owners; autoridade; condições.

### Gate 6 — Release Authorization Ready
Hard gates; recomendação; aprovações; evidências; documentação; handoff operacional.

### Continuous Remediation Gate
Findings materiais tratados; remediações concluídas; dependentes atualizados; QA/DevSecOps
sobre versão corrigida; histórico preservado.

## Artefatos obrigatórios

`release-assurance-report`; `cross-artifact-convergence-report`;
`final-traceability-matrix`; `hard-gate-report`; `review-findings-register`;
`residual-risk-register`; `release-authorization-matrix`; `release-evidence-index`;
`known-limitations`; `final-release-readme`; artefatos do closed-loop remediation.

No pipeline: `app/docs/review-report.md` (+ docs técnicos/usuário quando aplicável).

## Memória

### Long-term — Postgres
Namespace `12-reviewer`: reviews; manifests; rubrics; hard gates; findings; evidences;
risks; acceptances; authorizations; decisions; re-reviews; post-release validation;
remediation ledgers.

### Short-term — Redis
Revisão atual; validadores; findings em triagem; evidências pendentes; blockers;
reavaliações; status de gates.

### RAG — ChromaDB
`kb-12-reviewer`; `kb-12-release-assurance`; `kb-12-architecture-review`;
`kb-12-product-conformance`; `kb-12-software-evaluation`; `kb-12-agent-evaluation`;
`kb-12-security-review`; `kb-12-operational-readiness`; `kb-12-ai-assurance`;
`kb-12-risk-governance`; `kb-shared`.

Semeadura: `make seed-reviewer` / `make seed-reviewer-offline`.

## MCP recomendado

`filesystem`; `git`; `factory-memory`; `project-state`; `artifact-registry`;
`release-registry`; `requirements-registry`; `reviewer-knowledge`; OpenAPI/AsyncAPI/
breaking-change/schema validators; contract-testing; browser; playwright; api-client;
database-introspection; migration-validator; test-management; quality-evidence;
signature/SBOM/provenance verification; container-runtime; cloud-control-plane;
iac-validator; policy-as-code; vulnerability-management; observability; SIEM;
backup-restore; cost-management; llm/rag/agent evaluation.

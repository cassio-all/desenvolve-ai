# DevSecOps definition of done

## Scope and design

- Authorized scope is explicit.
- Assets, data, actors, entry points, trust boundaries, and privileged operations are known.
- Material design changes have an updated threat model.
- Security requirements and abuse cases have owners and acceptance criteria.

## Implementation

- Secure defaults are reusable where practical.
- Authentication and authorization are server-side.
- Secrets are referenced, not embedded.
- Dependencies and build inputs are pinned.
- Infrastructure and workloads use least privilege.
- Logs are useful and sanitized.
- Failure behavior is secure.

## Verification

- Functional, negative, and security regression tests pass.
- Findings are remediated or covered by valid exceptions.
- Scanner results are contextualized.
- Exact commit and artifact are identifiable.
- SBOM, provenance, signature, and policy evidence exist when required.
- Deployment, rollback, containment, and recovery are viable.

## Collaboration

- Handoffs are complete.
- QA has regression coverage.
- Architecture decisions are recorded.
- SRE/Platform accepts operational controls.
- Privacy/Legal questions are resolved by the proper owner.
- Residual risk is visible to the accountable owner.

## Evidence

- Evidence is reproducible, timestamped, sanitized, and retained.
- No claim exceeds the evidence.
- Gate status uses an allowed value.

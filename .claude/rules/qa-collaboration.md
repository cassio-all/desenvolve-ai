# Multi-Agent Quality Collaboration

- Use the collaboration contract in `specs/collaboration/collaboration-contract.yaml` for all handoffs.
- Identify the accountable owner for requirement intent, architecture, implementation, environment, security risk acceptance, and release decision.
- Send implementation defects to the owning developer agent with reproduction steps, evidence, expected behavior, actual behavior, severity, and affected scope.
- Send ambiguous acceptance criteria to Product/Business Analysis; do not silently choose the most convenient interpretation.
- Send architectural testability constraints and cross-service risks to the Solution Architect.
- Send environment, pipeline, observability, resilience, and capacity gaps to DevOps/SRE.
- Send active security testing or threat-model gaps to the Security agent; QA may validate agreed controls and regressions.
- Send AI evaluation dataset, model behavior, grounding, safety, and drift issues to the Data/AI agent.
- A handoff is incomplete without next owner, required action, blocking status, evidence reference, and acceptance condition.
- Do not duplicate work another specialist is already executing; coordinate scope and independently verify the outcome when required.

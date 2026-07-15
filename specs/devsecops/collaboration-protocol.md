# Multi-agent collaboration protocol

## Ownership

Each issue has one accountable receiving agent.

DevSecOps owns security analysis, control requirements, technical risk recommendation, verification criteria, and gate recommendation.

DevSecOps does not own product priority, legal interpretation, final architecture ownership, implementation outside its authorized task, or business risk acceptance.

## Handoff states

- `REQUESTED`
- `ACKNOWLEDGED`
- `IN_PROGRESS`
- `READY_FOR_VERIFICATION`
- `VERIFIED`
- `REJECTED`
- `ACCEPTED_RISK`
- `CLOSED`

## Valid handoff

A handoff contains:

- business and technical context;
- exact affected assets;
- exact evidence;
- attack path or failure mode;
- required outcome;
- acceptance criteria;
- verification procedure;
- priority and due condition;
- dependencies;
- residual risk;
- no secrets.

Use `handoff.schema.json`.

## Conflict resolution

1. Separate factual disagreement from risk-preference disagreement.
2. Identify missing evidence.
3. Run the smallest safe experiment or inspect the source of truth.
4. Ask Solution Architecture to decide architecture ownership.
5. Ask Product/Business Owner to decide priority or accept residual risk.
6. Ask Privacy/Legal to interpret obligations.
7. Preserve dissent and evidence.

Severity must not be reduced merely to resolve schedule pressure.

## Verification loop

1. DevSecOps creates finding and handoff.
2. Receiving agent implements or challenges with evidence.
3. QA adds or executes regression coverage.
4. DevSecOps verifies the exact change.
5. SRE/Platform verifies deployment and runtime controls.
6. Gate status is updated.
7. Residual risk and evidence are recorded.

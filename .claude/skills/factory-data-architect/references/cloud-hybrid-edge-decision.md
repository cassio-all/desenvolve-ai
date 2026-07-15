---
name: Cloud Hybrid Edge Decision
description: Compare local, cloud, hybrid, edge and mobile/on-device architectures for data and AI workloads using trade-offs, cost, latency, security, sovereignty and operational feasibility.
argument-hint: "[workload and constraints]"
allowed-tools: Read, Glob, Grep
---

# Cloud / Hybrid / Edge Decision Skill

## Goal

Recommend the right deployment topology for a data/AI workload.

## Compare these options when relevant

- Fully local/on-prem.
- Private cloud.
- Public cloud.
- Hybrid cloud.
- Multi-cloud.
- Edge AI.
- Mobile/on-device AI.

## Evaluation criteria

| Criterion | Questions |
|---|---|
| Data gravity | Where is the data generated and consumed? |
| Latency | Is real-time/near-real-time required? |
| Connectivity | Can the workload tolerate intermittent network? |
| Privacy | Can data leave the device/site/country? |
| Compute | Are GPUs/accelerators needed? |
| Cost | CAPEX vs OPEX, GPU, storage, network, tokens. |
| Operations | Who supports the workload? |
| Resilience | What happens when cloud/local/edge fails? |
| Portability | How reversible is the decision? |
| Compliance | Are there residency, audit or sector rules? |

## Output format

```markdown
# Deployment Topology Decision

## 1. Workload Context
## 2. Constraints
## 3. Options Compared
## 4. Decision Matrix
| Option | Fit | Cost | Risk | Latency | Governance | Operations | Verdict |
## 5. Recommended Topology
## 6. Target Architecture
## 7. Migration / Implementation Steps
## 8. Risks and Mitigations
## 9. Acceptance Criteria
```

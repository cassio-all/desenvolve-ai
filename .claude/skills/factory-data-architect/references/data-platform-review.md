---
name: Data Platform Review
description: Review a data, analytics, ML, GenAI or agentic AI architecture proposal and score it. Use when the user provides a design, draft, diagram, RFP, proposal, slide, spec or architecture and asks for evaluation or improvement.
argument-hint: "[file, proposal, diagram or pasted architecture]"
allowed-tools: Read, Glob, Grep
---

# Data Platform Review Skill

## Goal

Evaluate an architecture proposal using a structured rubric and produce an executive-quality review.

## Rubric

| Dimension | Weight |
|---|---:|
| Business value and KPI alignment | 10 |
| Architecture coherence and modularity | 15 |
| Data architecture and modeling | 15 |
| Governance, security and privacy | 15 |
| AI/ML/GenAI/Agentic AI lifecycle | 15 |
| Observability, resilience and operations | 15 |
| Viability, cost and roadmap | 10 |
| Clarity and decision readiness | 5 |

## Review process

1. Summarize what the proposal is trying to achieve.
2. Identify explicit and implicit assumptions.
3. Score each dimension from 0 to full weight.
4. Separate blockers, major gaps and enhancements.
5. Recommend target-state improvements.
6. Generate a prioritized action plan.
7. Define acceptance criteria for revised architecture.

## Output format

```markdown
# Architecture Review Report

## Executive Verdict
Score: X/100
Decision: Approved / Approved with conditions / Rework required / Not production-ready

## Summary of the Proposal

## Scorecard
| Dimension | Weight | Score | Evidence | Improvement |

## Blockers

## Major Gaps

## Recommended Architecture Improvements

## Risk Register
| Risk | Severity | Probability | Mitigation | Owner |

## 30/60/90-Day Remediation Plan

## Acceptance Criteria for Approval
```

## Review stance

Be firm. A visually good diagram is not sufficient. Production readiness requires ownership, control, testability, observability and operability.

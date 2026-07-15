# AI / RAG / Agent Evaluation Plan

## System under evaluation

- Task and users:
- Model/version:
- Prompt/version:
- Tools and permissions:
- Retriever/embedding/index versions:
- Dataset/version:
- Policies/guardrails:

## Risks and thresholds

| Dimension | Risk | Metric/criteria | Threshold | Owner |
|---|---|---|---|---|
| Task success | | | | |
| Grounding/factuality | | | | |
| Safety/privacy | | | | |
| Robustness | | | | |
| Agent/tool behavior | | | | |
| Latency/cost | | | | |

## Evaluation dataset

- Representative cases:
- Boundary cases:
- Adversarial cases:
- Multilingual/locale cases:
- Out-of-distribution cases:
- Sensitive-data handling:

## Evaluation methods

- Deterministic assertions:
- Programmatic metrics:
- Model-based graders and calibration:
- Human review:
- Repeated stochastic runs:

## RAG-specific checks

- Retrieval relevance/recall:
- Permission filtering:
- Grounding and citation entailment:
- Conflicting/stale sources:
- Abstention:

## Agent-specific checks

- Tool selection and arguments:
- Authorization and confirmation:
- State and memory:
- Retry/loop bounds:
- Side effects and compensation:
- Failure recovery:

## Reporting

- Number of runs and randomization controls:
- Distribution/confidence reporting:
- Failure clustering:
- Latency/token/cost:
- Monitoring and drift plan:

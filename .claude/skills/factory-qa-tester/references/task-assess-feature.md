# Task: Assess a Feature Before Implementation

Use `@qa-quality-engineer`.

## Input

- Feature or issue:
- Requirements and acceptance criteria:
- Architecture references:
- Critical users/data:
- Target release:

## Prompt

Review this feature before implementation. Identify ambiguity, missing acceptance criteria, quality-attribute requirements, failure modes, testability constraints, observability needs, and a risk-based coverage plan. Do not write implementation code. Return structured handoffs to Product, Architecture, Security, Data/AI, or SRE where needed.

## Expected output

- quality context brief;
- risks scored by the project model;
- improved testable acceptance criteria;
- coverage by test layer;
- required test seams and telemetry;
- blocking decisions and owners.

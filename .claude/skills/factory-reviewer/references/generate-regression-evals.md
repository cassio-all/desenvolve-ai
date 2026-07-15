---
name: generate-regression-evals
description: Gera casos de avaliação e regressão a partir de requisitos, incidentes, findings e distribuições reais, com resultados esperados e racional curto.
when_to_use: Use após incidentes, mudanças de prompt, modelo, tool, schema, política, rubrica ou workflow.
argument-hint: "[fonte dos casos e quantidade]"
allowed-tools: Read Grep Glob Write
disable-model-invocation: true
---

# Generate Regression Evals

Crie casos sem dados sensíveis.

Cada caso deve conter:

- `case_id`;
- `category`;
- `risk_tier`;
- `task`;
- `input`;
- `candidate_output`;
- `evidence`;
- `expected_verdict`;
- `expected_findings`;
- `must_detect`;
- `must_not_penalize`;
- `rationale`;
- `tags`.

Distribuição mínima:

- happy path;
- edge cases;
- adversarial;
- missing evidence;
- tool failure;
- prompt injection;
- false success;
- contract violation;
- concise but correct;
- verbose but wrong.

Não vaze o resultado esperado no texto entregue ao judge.

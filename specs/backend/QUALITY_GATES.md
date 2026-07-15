# Backend Quality Gates

## Gate A — Specification

Required for non-trivial changes:

- outcome and acceptance criteria;
- scope/non-scope;
- contracts;
- failure behavior;
- security;
- data and migration;
- observability;
- rollout/rollback;
- test strategy.

## Gate B — Implementation

- architecture boundaries respected;
- invariants enforced;
- explicit transactions;
- bounded external calls;
- safe error translation;
- no sensitive logging;
- configuration validated;
- no unnecessary dependency or distribution.

## Gate C — Verification

Minimum evidence by risk:

| Risk | Required evidence |
|---|---|
| Low | focused tests + lint/type checks |
| Medium | unit + integration/contract tests + diff review |
| High | above + security/concurrency/migration tests + independent review |
| Critical | above + staged rehearsal, rollback/restore evidence, production readiness approval |

## Gate D — Operability

- structured telemetry;
- actionable errors;
- dashboard/alert impact assessed;
- SLO impact assessed;
- runbook for operationally significant behavior;
- owner identified.

## Gate E — Release

- compatibility assessed;
- migration order defined;
- rollback or forward-fix defined;
- post-release verification defined;
- unresolved risks visible and owned.

No gate may be marked passed without observed evidence.

# Specs

Templates de especificação usados pela fábrica. A skill `generate-spec` preenche estes
templates a partir de cada submissão e salva o resultado em
`data/projects/<id>/specs/`.

| Template | Preenchido por | Consumido por |
|---|---|---|
| [`templates/business-case.md`](templates/business-case.md) | Intake (01) / BA (04) | todos |
| [`templates/ui-navigation.md`](templates/ui-navigation.md) | UX/UI (03) | Front (08) |
| [`templates/data-spec.md`](templates/data-spec.md) | Data Architect (06) | Back (09) |
| [`templates/api-contract.md`](templates/api-contract.md) | API Designer (07) | Front/Back |

## Specs de mudança (Claude Code)

| Spec | Escopo |
|---|---|
| [`portal/optional-navigation-claude-design.spec.md`](portal/optional-navigation-claude-design.spec.md) | Navegação opcional na submissão + default pelo Claude Design (NAV-OPT-001) |
| [`orchestration/messaging-orchestration.spec.md`](orchestration/messaging-orchestration.spec.md) | Orquestração segura via mensageria local — Redis Streams (MSG-ORCH-001) |
| [`orchestration/fix-smoke-e2e-wave-race.spec.md`](orchestration/fix-smoke-e2e-wave-race.spec.md) | Corrigir falso `failed` do Smoke E2E na onda 08∥09 (SMOKE-RACE-001) |

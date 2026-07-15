---
name: frontend-testing
description: Create frontend testing strategy or tests using unit, component, integration, E2E, accessibility, visual regression and CI gates.
---

# Frontend Testing Skill

Use this skill to design or implement testing for frontend work.

## Testing pyramid

- Static: TypeScript, ESLint, schema validation.
- Unit: pure functions, formatters, reducers.
- Component: rendering, interaction, accessibility affordances.
- Integration: API mocks, forms, routing and state.
- E2E: critical user journeys.
- Visual: design system and critical UI states.
- Accessibility: automated plus manual keyboard checks.

## Test selection rules

- Critical money/legal/security path: E2E + component + edge cases.
- Design-system component: component tests + stories + visual tests.
- Complex state machine: unit tests for transitions.
- API integration: mock success, loading, error, retry and empty.

## Output

```markdown
# Frontend Test Plan

## Scope
...

## Test cases
| ID | Type | Scenario | Expected result | Priority |
|---|---|---|---|---|

## Automation recommendation
...

## Manual checks
...

## CI gates
...
```

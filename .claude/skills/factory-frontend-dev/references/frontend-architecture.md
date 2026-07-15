---
name: frontend-architecture
description: Design or review frontend architecture for React, Next.js, Vite, TypeScript, design systems, state management, routing, rendering strategy, local/cloud/hybrid deployment, or multi-agent delivery.
---

# Frontend Architecture Skill

Use this skill to create or review frontend architecture.

## Inputs to collect or infer

- Product goal.
- User personas and journeys.
- Deployment target: local, cloud, hybrid, mobile, desktop or PWA.
- Stack constraints.
- Existing codebase conventions.
- Backend/API style.
- Authentication model.
- Performance requirements.
- Accessibility requirements.
- Design system maturity.
- Team skill level.
- CI/CD and observability constraints.

## Architecture decisions

Produce decisions for:

1. Framework and rendering model.
2. Folder/module structure.
3. Component taxonomy.
4. Styling and token strategy.
5. State management.
6. API/data fetching layer.
7. Form strategy.
8. Error/loading/empty-state strategy.
9. Auth/session strategy.
10. Testing pyramid.
11. Accessibility validation.
12. Performance budget.
13. Observability.
14. Deployment model.
15. Ownership boundaries with other agents.

## Preferred architecture shape

```text
src/
├── app/ or pages/
├── components/
│   ├── ui/
│   ├── layout/
│   ├── domain/
│   └── feedback/
├── features/
│   └── <feature>/
│       ├── components/
│       ├── hooks/
│       ├── services/
│       ├── types/
│       ├── schemas/
│       ├── tests/
│       └── index.ts
├── lib/
├── styles/
├── tokens/
├── test/
└── types/
```

## Required output

```markdown
# Frontend Architecture Spec

## Context
...

## Recommended stack
...

## Rendering strategy
...

## Module structure
...

## State management
...

## API integration
...

## Design system strategy
...

## Accessibility strategy
...

## Performance budget
...

## Testing strategy
...

## Risks
...

## Handoff to other agents
...
```

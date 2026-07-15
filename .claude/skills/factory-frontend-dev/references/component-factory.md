---
name: component-factory
description: Create or refactor reusable frontend components with TypeScript, React, accessibility, variants, states, tests and Storybook documentation.
---

# Component Factory Skill

Use this skill to create high-quality frontend components.

## Component creation protocol

1. Search for existing components.
2. Identify whether this is a primitive, composition or domain component.
3. Define API before implementation.
4. Define all UI states.
5. Define accessibility behavior.
6. Implement with typed props.
7. Add tests proportional to complexity.
8. Add Storybook stories if reusable.
9. Document usage and misuse.

## Required component states

Consider:

- Default.
- Hover.
- Focus.
- Active.
- Disabled.
- Loading.
- Error.
- Empty.
- Success.
- Skeleton.
- Long content.
- Small viewport.
- High contrast.
- Reduced motion.

## Component API rules

- Prefer explicit props over implicit magic.
- Avoid boolean explosion.
- Use variants when visual alternatives are constrained.
- Use composition for flexible children.
- Do not expose low-level styling knobs unless the design system allows it.
- Avoid APIs that allow inaccessible states.

## Output

```markdown
## Component plan
- Name:
- Type:
- Responsibility:
- Props:
- States:
- Accessibility:
- Tests:
- Stories:

## Implementation notes
...

## Handoff
...
```

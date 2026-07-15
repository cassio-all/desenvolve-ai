# Design System Spec

## Foundations

### Color

- Primitive tokens:
- Semantic tokens:
- Contrast policy:

### Typography

- Scale:
- Line height:
- Font loading:
- Responsive behavior:

### Spacing

- Scale:
- Layout grid:
- Density modes:

### Radius, Shadow, Elevation

- Radius tokens:
- Shadow tokens:
- Elevation semantics:

### Motion

- Duration:
- Easing:
- Reduced motion policy:

## Components

| Component | Type | Status | Accessibility | Stories | Tests |
|---|---|---|---|---|---|

## Token Naming

Use semantic naming:

```text
color.background.default
color.background.subtle
color.text.primary
color.text.secondary
color.border.default
space.1
space.2
radius.sm
shadow.md
motion.duration.fast
```

## Governance

- Contribution process:
- Review process:
- Versioning:
- Deprecation:
- Migration notes:

## Quality Gates

- No hardcoded color when token exists.
- No inaccessible interactive primitive.
- No component without documented states.
- No design-system change without Storybook story.

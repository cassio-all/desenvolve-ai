# Rule — Design System

## Use-first principle

Before creating a new component, search for:

- Existing primitive.
- Existing variant.
- Existing token.
- Existing pattern.
- Existing story.
- Existing test.

Create new components only when existing ones cannot express the requirement cleanly.

## Tokens

Use tokens for:

- Color.
- Spacing.
- Typography.
- Radius.
- Shadow.
- Z-index.
- Motion.
- Breakpoints.

Never hardcode values if a token exists.

## Component API

A design-system component should be:

- Predictable.
- Accessible.
- Typed.
- Theme-aware.
- Variant-constrained.
- Hard to misuse.
- Documented with examples.

## Storybook

For reusable components, add stories covering:

- Default.
- Variants.
- Disabled.
- Loading.
- Error.
- Empty.
- Long text.
- Small viewport.
- Accessibility-relevant interaction.

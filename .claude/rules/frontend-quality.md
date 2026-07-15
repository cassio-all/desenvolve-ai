# Rule — Frontend Quality

Apply to all frontend files.

## Mandatory behavior

- Prefer simple code over clever abstractions.
- Keep components cohesive.
- Extract components only when reuse, clarity or testability improves.
- Keep domain logic away from dense JSX.
- Represent impossible states with types where possible.
- Do not use `any` unless justified.
- Do not silently swallow errors.
- Do not introduce dependencies without explaining why.
- Prefer existing project conventions over personal preference.

## Component boundaries

A component should normally have one primary responsibility:

- Layout.
- Visual primitive.
- Domain widget.
- Data container.
- Form section.
- Page composition.

Avoid components that fetch data, transform domain rules, render complex layout and handle analytics all at once.

## Naming

- Use business-oriented names for domain components.
- Use visual names for design-system primitives.
- Use hooks named by intent, e.g. `useCustomerSearch`, not `useData`.
- Use booleans that read naturally, e.g. `isLoading`, `hasPermission`, `canSubmit`.

## Anti-patterns

- Copy/paste components with small differences.
- CSS overrides that fight the design system.
- Magic numbers for spacing, color, z-index or breakpoints.
- Inline business rules hidden inside JSX.
- API shape leaking into presentation components.
- Components that are only understandable by their author.

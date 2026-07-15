# Frontend Definition of Done

A frontend task is done only when the following items are true or explicitly waived.

## Functional

- [ ] Main happy path works.
- [ ] Required user actions are implemented.
- [ ] Edge states are handled.
- [ ] API integration matches contract.
- [ ] Errors are shown with useful recovery actions.

## UX/UI

- [ ] Visual hierarchy is clear.
- [ ] Copy and labels are understandable.
- [ ] Loading state is appropriate.
- [ ] Empty state is useful.
- [ ] Error state is recoverable.
- [ ] Motion, if present, improves the experience.
- [ ] Responsive layout works across target breakpoints.

## Accessibility

- [ ] Semantic HTML used where possible.
- [ ] Keyboard navigation works.
- [ ] Focus states are visible.
- [ ] Forms have labels and error associations.
- [ ] Color is not the only signal.
- [ ] Reduced motion respected when relevant.
- [ ] Automated a11y check run or manual alternative documented.

## Engineering

- [ ] TypeScript types are sound.
- [ ] No unjustified `any`.
- [ ] No secrets or sensitive data leaked.
- [ ] No unnecessary dependency added.
- [ ] Code follows project conventions.
- [ ] Components are cohesive and maintainable.
- [ ] Design tokens/components reused where possible.

## Performance

- [ ] No obvious unnecessary client-side rendering.
- [ ] Images/fonts/scripts considered.
- [ ] No unnecessary large bundle addition.
- [ ] Large lists are paginated/virtualized if needed.
- [ ] Layout shift avoided.

## Testing

- [ ] Relevant tests added or updated.
- [ ] Manual validation steps documented.
- [ ] Critical journey covered when risk justifies.

## Handoff

- [ ] Changed files listed.
- [ ] Technical decisions documented.
- [ ] Risks/pending items documented.
- [ ] QA scenarios shared.
- [ ] Backend/API questions captured if any.

# Rule — Accessibility

Accessibility is required for every user-facing change.

## Baseline

- Use semantic HTML before custom ARIA.
- Every interactive element must be keyboard operable.
- Visible focus state is mandatory.
- Form inputs need labels, help text and error association.
- Images need meaningful alt text or explicit decorative treatment.
- Color cannot be the only carrier of meaning.
- Modals must trap focus, restore focus and be dismissible.
- Menus, comboboxes and tabs must follow expected keyboard behavior.
- Dynamic updates should be announced when materially relevant.
- Respect reduced motion preferences.

## Review checklist

- Can a keyboard-only user complete the flow?
- Can a screen-reader user understand purpose, state and errors?
- Are headings hierarchical?
- Are touch targets reasonable?
- Does zoom/reflow preserve usability?
- Are loading and error states announced or understandable?

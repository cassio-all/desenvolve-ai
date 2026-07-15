# Example — Frontend PR Review Output

## Summary

The PR implements the new search page and follows the existing feature structure. The main risks are incomplete keyboard behavior in the result list and lack of error-state tests.

## Blocking issues

### P1 — Result rows are clickable but not keyboard accessible

Use a semantic link/button or add correct keyboard support and focus state.

### P1 — API error state is not tested

Add component/integration test for 500 and network timeout.

## Recommended changes

- Replace clickable `div` with semantic element.
- Add visible focus ring using existing token.
- Add empty/error stories.
- Validate response schema at API boundary.

## Positive notes

- Clear separation between service, hook and UI.
- Good loading skeleton.
- Reuses existing design tokens.

## Merge recommendation

- Decision: request changes.
- Reason: accessibility issue blocks keyboard users in the primary flow.

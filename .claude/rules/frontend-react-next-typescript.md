# Rule — React, Next.js and TypeScript

## React

- Prefer function components.
- Prefer composition over configuration-heavy components.
- Use controlled forms only when needed.
- Use memoization only when it solves a measured or likely render problem.
- Do not use `useEffect` for derived state.
- Keep effects explicit, cancellable when necessary and dependency-safe.
- Use error boundaries for risky UI regions.

## Next.js

- Use Server Components when they simplify data access and reduce client JavaScript.
- Use Client Components only when interactivity, browser APIs, hooks or state are required.
- Keep route-level data loading predictable.
- Treat metadata, SEO, cache, redirects and not-found states as part of page quality.
- Do not move everything to client side for convenience.

## TypeScript

- Prefer precise types at boundaries.
- Use schema validation for untrusted data.
- Model remote data states explicitly.
- Avoid broad `Record<string, unknown>` when a domain type is known.
- Avoid unsafe casts; explain unavoidable casts.

## State

- Server state: TanStack Query or framework-native loading/cache mechanisms.
- Client UI state: local state or small global store.
- Complex state machines: XState or explicit reducer.
- Do not duplicate server state into client state without reason.

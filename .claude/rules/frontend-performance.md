# Rule — Frontend Performance

Performance is a UX requirement.

## Mandatory checks

- Avoid unnecessary client JavaScript.
- Split large routes or heavy components.
- Lazy-load non-critical UI.
- Optimize images, fonts and third-party scripts.
- Avoid layout shift.
- Avoid rendering huge lists without virtualization or pagination.
- Avoid expensive derived computations in render.
- Keep bundle growth visible.

## Core Web Vitals mindset

- LCP: optimize hero content, server response, images and fonts.
- INP: avoid long main-thread tasks and heavy hydration.
- CLS: reserve dimensions and avoid late layout movement.

## Data loading

- Prefer parallel fetching when independent.
- Avoid waterfalls.
- Cache and revalidate intentionally.
- Show skeletons only when they reduce perceived waiting.
- Provide retry for transient failures.

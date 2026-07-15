---
name: frontend-performance
description: Analyze or improve frontend performance, Core Web Vitals, bundle size, rendering, hydration, image/font optimization, cache, pagination and perceived speed.
---

# Frontend Performance Skill

Use this skill when performance, slowness, bundle size, rendering, hydration or Core Web Vitals are relevant.

## Investigation checklist

- Framework/rendering model.
- Bundle size and chunking.
- Hydration cost.
- Client-only components.
- Third-party scripts.
- Image strategy.
- Font loading.
- Data fetching waterfalls.
- Cache and revalidation.
- Lists, tables and virtualization.
- Expensive rendering.
- Layout shift.
- Main-thread blocking.
- Network constraints.

## Performance budget template

```yaml
performance_budget:
  lcp_target: "<= 2.5s"
  inp_target: "<= 200ms"
  cls_target: "<= 0.1"
  js_initial_budget: "<= 200KB gzip when realistic"
  image_policy: "optimized, sized, lazy where non-critical"
  third_party_policy: "explicit approval required"
```

## Output

```markdown
# Performance Review

## Bottlenecks
...

## Quick wins
...

## Structural improvements
...

## Code-level recommendations
...

## Measurement plan
...

## Risks
...
```

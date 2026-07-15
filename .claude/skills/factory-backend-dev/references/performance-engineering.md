---
name: performance-engineering
description: Investigate and improve backend latency, throughput, memory, CPU, I/O, database, cache, or cost using measurable budgets and profiling.
argument-hint: "[performance-goal-or-symptom]"
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

# Performance Engineering

Input: `$ARGUMENTS`

1. Define workload and budget:
   - throughput;
   - p50/p95/p99 latency;
   - concurrency;
   - payload and dataset size;
   - resource/cost limit;
   - error rate.
2. Establish a reproducible baseline.
3. Profile before changing code.
4. Attribute time and resources across:
   - application CPU;
   - allocation/memory;
   - event loop/blocking;
   - SQL and locks;
   - network/dependencies;
   - serialization;
   - cache;
   - queue/backpressure.
5. Optimize the dominant bottleneck.
6. Protect correctness and consistency.
7. Re-run the same benchmark and compare.
8. Add a regression budget or test where stable.
9. Document workload limitations and production extrapolation risk.

Do not use averages alone. Do not optimize synthetic microbenchmarks that do not represent the target workload.

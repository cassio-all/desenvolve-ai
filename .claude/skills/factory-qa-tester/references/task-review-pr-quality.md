# Task: Review Pull Request Quality

Use `@qa-quality-engineer`.

## Prompt

Review the current pull request or diff for product risk and test adequacy. Establish the changed behavior and dependencies, inspect existing and changed tests, identify missing or misleading coverage, run the narrowest relevant checks, and return findings with evidence. Do not equate code coverage with behavioral confidence. Do not change product code unless explicitly authorized; hand defects to the owning agent.

## Required checks

- changed behavior and contract impact;
- negative paths and boundaries;
- data, authorization, concurrency, and error behavior;
- test determinism and diagnostic quality;
- compatibility and migration impact;
- observability and rollback impact;
- executed versus unexecuted evidence.

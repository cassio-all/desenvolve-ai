---
name: data-access
description: Design or implement repositories, transactions, SQL, ORM mappings, constraints, indexes, and persistence behavior with integrity and performance.
argument-hint: "[use-case-or-files]"
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

# Data Access Procedure

Input: `$ARGUMENTS`

1. Identify invariants and query patterns before designing tables or repositories.
2. Decide aggregate and transaction boundaries.
3. Put critical integrity in database constraints where possible.
4. Keep ORM mappings separate from API schemas and domain types when coupling would be harmful.
5. Use explicit unit-of-work/session ownership.
6. Avoid network calls while holding database transactions.
7. Analyze:
   - cardinality;
   - selectivity;
   - join paths;
   - locking;
   - isolation;
   - contention;
   - pagination;
   - N+1 risk;
   - retention and deletion.
8. Add indexes from actual query patterns; verify plans for high-risk queries.
9. Add integration tests against the real database engine.
10. For schema changes, invoke `/migration-plan`.

Repository methods should express domain/application intent rather than expose arbitrary ORM querying.

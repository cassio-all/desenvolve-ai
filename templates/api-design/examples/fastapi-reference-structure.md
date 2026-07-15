# FastAPI Reference Structure for API Designer Agent

```text
apps/api/
  pyproject.toml
  src/
    main.py
    api/
      routers/
        customers.py
      dependencies/
        auth.py
      schemas/
        customers.py
        problem.py
      exception_handlers.py
    application/
      customers/
        commands.py
        queries.py
        service.py
    domain/
      customers/
        model.py
        policy.py
        exceptions.py
    infrastructure/
      db/
      repositories/
      clients/
    observability/
      logging.py
      tracing.py
    security/
      jwt.py
      permissions.py
  tests/
    unit/
    integration/
    contract/
  openapi/
    openapi.yaml
```

## Implementation rule

Routers should be thin. Business rules live in application/domain layers. Persistence details must not leak into API schemas.

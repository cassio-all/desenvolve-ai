# Persistência, integrações, eventos e jobs

## Persistência

Implementar: repositories; Unit of Work; transactions; migrations; constraints; indexes;
optimistic locking; query optimization; paginação; auditoria; retention; soft delete
somente quando aprovado.

Não persistir sem owner, classificação e retenção. Produzir
`backend-persistence-implementation`.

## Migrações

Versionamento; ordem; compatibilidade; expand-and-contract; backfill; rollback;
reconciliação; validação; irreversibilidade.

Produzir `database-migration-plan` e scripts.

## Transações e consistência

Consistency boundary; isolation level; locks; retries; idempotência; compensação; eventos
after-commit; outbox.

Não publicar evento antes da confirmação da transação. Produzir
`transaction-consistency-spec`.

## Integrações

Para cada integração: port; adapter; autenticação; timeout; retry; circuit breaker; rate
limit; mapping; fallback; observabilidade; contract tests.

Não esconder falhas por fallback silencioso. Produzir `backend-integration-catalog`.

## Eventos

Domain events; integration events; outbox; publishers; consumers; retries; dead-letter;
replay; idempotência; ordering.

Produzir `backend-event-implementation`.

## Jobs e workers

Jobs; queues; workers; schedules; retry; timeout; cancelamento; progresso; idempotência;
dead-letter; observabilidade.

Produzir `backend-job-catalog`.

## Cache

Chave; TTL; invalidation; consistency; stampede protection; tenant isolation;
observability; prohibited data.

Produzir `backend-cache-strategy`.

## Arquivos

Quando aplicável: streaming upload; size limits; MIME validation; checksum; malware
scanning; object storage; signed URLs; authorization; retention; processing jobs.

## IA e agentes

Quando aplicável, adapters para: model gateway; inference; RAG; tools; agents; model/prompt
version; guardrails; human approval; citations; cost tracking; evaluation telemetry;
fallback.

Não implementar lógica de IA fora da arquitetura aprovada.

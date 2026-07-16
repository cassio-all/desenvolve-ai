# Processo de design

## 1. Inventário de interações
Mapear: consumidor; provedor; capacidade; requisito; jornada; frequência; latência; dados;
classificação; owner. Produzir `consumer-provider-matrix`.

## 2. Catálogo de capacidades
`api-capability-catalog`: domínio; capacidade; operações; consumidores; regras; dados;
owner; segurança.

## 3. Seleção do estilo
Avaliar: REST; GraphQL; gRPC; AsyncAPI; webhook; WebSocket; SSE; file exchange; agent tool
contract. Critérios: acoplamento; latência; throughput; flexibilidade; consistência;
evolução; streaming; consumidores; skills; operação; segurança. ADRs para decisões
relevantes. Não tratar tudo como REST.

## 4. Modelo de recursos e operações
Recursos; comandos; consultas; subscriptions; long-running; bulk; importação; exportação;
callbacks; webhooks. Ação customizada só quando semântica de recurso for insuficiente.

## 5. Schemas
Request; response; evento; webhook; erro; identificadores; enums; formatos; nullability;
precisão; limites; exemplos; classificação. Reutilizar modelo canônico — **não** acoplar ao
físico.

## 6. Segurança
Por operação: autenticação; scopes; roles; ownership; tenant; atributos; finalidade;
campos; auditoria; rate limits; proteção contra abuso. Autenticação ≠ autorização.

## 7. Erros
`api-error-catalog` baseado em `application/problem+json` (REST) e equivalentes nos demais
protocolos. Cada erro: código; significado; status; retryable; ação esperada; log; alerta;
sensibilidade.

## 8. Concorrência e idempotência
Idempotency-Key; escopo; janela de retenção; resposta repetida; conflito; ETag; If-Match;
optimistic locking; ordenação; deduplicação. Não usar idempotência sem escopo/retenção.

## 9. Coleções
Paginação; filtros; ordenação; busca; projeções; agregações; exportação. Estratégia conforme
workload — não exigir cursor universalmente.

## 10. Processos assíncronos
Submissão; status; estados; polling; callback; webhook; cancelamento; retry; dead-letter;
idempotência.

## 11. Eventos
Nome; versão; owner; producer; consumers; trigger; partition key; schema; ordering;
delivery; replay; retenção; classificação. Produzir AsyncAPI e schemas versionados.

## 12. Webhooks
Registro; assinatura; segredo; replay protection; retry; backoff; idempotência; timeout;
desativação; versionamento.

## 13. APIs de IA
Inputs; outputs; confiança; explicação; versão do modelo; timestamps; human review; status
assíncrono; erros; limites; auditoria.

## 14. Contratos para agentes
Tool name; descrição; input/output schema; permissões; agentes autorizados; limites;
efeitos colaterais; aprovação; observabilidade; falhas.

## 15. Compatibilidade e ciclo de vida
Versionamento; compatibilidade; deprecação; sunset; migração; suporte; breaking-change
detection; emergency changes. Breaking change exige plano de migração.

## 16. Observabilidade
Por operação: métricas; logs; traces; correlation IDs; SLOs; alertas; redaction; dados
proibidos em logs.

## 17. Gateway
Blueprint: rotas; autenticação; rate limits; quotas; CORS; timeout; retry; cache;
validação; WAF; transformação; logging; tracing; canary; version routing.

## 18. Validação
OpenAPI/AsyncAPI/JSON Schema; linting; breaking-change; exemplos; testes negativos;
security linting; contract tests; mock tests.

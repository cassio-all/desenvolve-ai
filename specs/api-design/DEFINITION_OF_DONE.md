# API Definition of Done

Uma API só está pronta quando todos os itens críticos abaixo estão completos.

## Design

- [ ] Resource model aprovado.
- [ ] Estilo de API justificado: REST, GraphQL, gRPC, AsyncAPI, Webhook ou BFF.
- [ ] Contrato versionado.
- [ ] Exemplos realistas.
- [ ] Erros padronizados.

## Segurança

- [ ] Authn definida.
- [ ] Authz por operação/recurso.
- [ ] Scopes documentados.
- [ ] Dados sensíveis classificados.
- [ ] Rate limit/quota definidos.
- [ ] Security review sem critical/high aberto.

## Implementação

- [ ] Código segue contrato.
- [ ] Validação de entrada.
- [ ] Tratamento de erros centralizado.
- [ ] Idempotência em operações críticas.
- [ ] Transações/retries definidos.

## Testes

- [ ] Unit tests.
- [ ] Integration tests.
- [ ] Contract tests.
- [ ] Negative tests.
- [ ] Breaking change check.

## Operação

- [ ] Logs estruturados.
- [ ] Correlation ID.
- [ ] Métricas.
- [ ] Tracing.
- [ ] Health checks.
- [ ] Alertas.

## Documentação

- [ ] Developer guide.
- [ ] Changelog.
- [ ] Migration/deprecation notes quando aplicável.
- [ ] Runbook.
- [ ] Handoff para todos os agentes concluído.

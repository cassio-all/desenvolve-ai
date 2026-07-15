# AsyncAPI Event Specification

## 1. Propósito

Definir padrões para eventos, comandos, filas, tópicos, webhooks e mensagens assíncronas.

## 2. Escolha de comunicação

| Necessidade | Padrão |
|---|---|
| Notificar consumidores externos | Webhook |
| Integrar serviços internos por evento | Pub/Sub/Kafka/RabbitMQ |
| Processar comando assíncrono | Command queue |
| Sincronizar analytics/data lake | Event stream |
| Responder em tempo real | WebSocket/SSE |

## 3. Nome de evento

```text
<domain>.<entity>.<event>.v<major>
```

Exemplos:

```text
commerce.order.created.v1
commerce.order.cancelled.v1
billing.payment.captured.v1
identity.user.locked.v1
```

## 4. Envelope

Campos obrigatórios:

- `eventId`;
- `eventType`;
- `occurredAt`;
- `producer`;
- `correlationId`;
- `subject`;
- `data`.

Campos recomendados:

- `causationId`;
- `traceparent`;
- `schemaVersion`;
- `tenantId`;
- `partitionKey`.

## 5. Garantias

Documente:

- entrega at-least-once, at-most-once ou exactly-once aparente;
- ordering por chave;
- retention;
- retry;
- DLQ;
- replay;
- idempotência;
- schema evolution.

## 6. Consumers

Consumidores devem:

- ser idempotentes;
- tolerar campos novos;
- ignorar eventos desconhecidos se possível;
- registrar offset/checkpoint;
- não depender de ordem global;
- validar schema.

## 7. AsyncAPI mínimo

- `asyncapi`;
- `info`;
- `servers`;
- `channels`;
- `operations`;
- `components.messages`;
- `components.schemas`.

## 8. Segurança

- Criptografia em trânsito.
- ACL por tópico/fila.
- Autorização por producer/consumer.
- Classificação de PII/sensibilidade.
- Mascaramento ou tokenização quando necessário.
- Auditoria de publicação e consumo.

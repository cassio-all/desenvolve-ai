---
name: API Event Driven Design
description: Desenha eventos, comandos assíncronos, tópicos, filas, webhooks e contratos AsyncAPI para arquiteturas event-driven. Use quando houver Kafka, RabbitMQ, MQTT, pub/sub, processamento assíncrono ou integração por eventos.
when_to_use: Use para modelagem de eventos, AsyncAPI, webhooks, outbox, idempotência, retries, DLQ e contratos assíncronos.
argument-hint: [evento|fila|topico|asyncapi]
allowed-tools: Read, Write, Edit, Grep, Glob
---

# API Event Driven Design Skill

## Objetivo

Criar contratos assíncronos seguros, rastreáveis, versionados e compatíveis entre produtores e consumidores.

## Diferencie eventos e comandos

Evento: algo que aconteceu.

```text
customer.created
order.paid
payment.failed
```

Comando: solicitação para fazer algo.

```text
payment.capture.requested
invoice.generate.requested
```

## Naming

Use domínio + entidade + ação no passado para eventos:

```text
commerce.order.created.v1
commerce.order.cancelled.v1
billing.payment.captured.v1
```

## Envelope padrão

```json
{
  "eventId": "evt_123",
  "eventType": "commerce.order.created.v1",
  "occurredAt": "2026-07-09T12:00:00Z",
  "producer": "orders-service",
  "correlationId": "01JABC...",
  "causationId": "cmd_456",
  "subject": "orders/ord_123",
  "data": {}
}
```

## Regras obrigatórias

- Eventos devem ser imutáveis.
- Consumidores devem ser idempotentes.
- Reentrega deve ser esperada.
- Ordem não deve ser assumida globalmente sem chave de particionamento.
- DLQ deve ter política de replay.
- Schema evolution deve preservar consumidores existentes.
- Não publique PII sem necessidade, classificação e proteção.

## AsyncAPI mínimo

Defina:

- servers/brokers;
- channels;
- operations;
- messages;
- schemas;
- bindings quando aplicável;
- exemplos;
- política de retry e DLQ.

## Handoff

Para Backend:
- tópico/fila;
- schema;
- producer/consumer;
- idempotency key;
- outbox/inbox;
- retries.

Para DevOps/SRE:
- broker;
- partições;
- retention;
- DLQ;
- métricas;
- alertas.

Para Data/AI:
- eventos analíticos;
- data contract;
- lineage;
- classificação de sensibilidade.

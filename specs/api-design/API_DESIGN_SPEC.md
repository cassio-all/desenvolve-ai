# API Design Specification

## 1. Propósito

Esta spec define como o agente deve desenhar APIs para produtos digitais, integrações corporativas, mobile/web frontends, sistemas internos e agentes de IA.

## 2. Princípios

1. API é contrato de produto.
2. Design vem antes da implementação.
3. Semântica HTTP deve ser respeitada.
4. Segurança é parte do contrato.
5. Compatibilidade retroativa é default.
6. Erros devem ser previsíveis e acionáveis.
7. Observabilidade deve nascer no design.
8. Documentação deve ser executável sempre que possível.

## 3. Tipos de API

| Tipo | Uso recomendado | Contrato |
|---|---|---|
| REST | Recursos, integrações externas, CRUD, B2B | OpenAPI |
| GraphQL | Composição para UI, múltiplas entidades, consultas flexíveis | SDL/schema |
| gRPC | Comunicação interna, baixa latência, streaming | Protobuf |
| Async/Event | Pub/sub, Kafka, RabbitMQ, workflows assíncronos | AsyncAPI |
| Webhook | Notificações externas | OpenAPI + assinatura |
| BFF | APIs específicas para web/mobile/admin | OpenAPI/GraphQL |

## 4. Processo Design-First

```text
Business requirement
  → API resource canvas
  → contract draft
  → governance review
  → security review
  → mock/examples
  → consumer feedback
  → implementation
  → contract tests
  → documentation
  → release/deprecation management
```

## 5. Resource Modeling

Para cada recurso, defina:

- nome canônico;
- identidade;
- lifecycle/state machine;
- owner/bounded context;
- relações;
- operações permitidas;
- eventos produzidos;
- regras de autorização;
- classificação de dados;
- SLAs/SLOs.

## 6. Operações REST

| Operação | Método | Exemplo |
|---|---|---|
| Listar | GET | `/customers` |
| Criar | POST | `/customers` |
| Obter | GET | `/customers/{customerId}` |
| Substituir | PUT | `/customers/{customerId}` |
| Atualizar parcial | PATCH | `/customers/{customerId}` |
| Remover | DELETE | `/customers/{customerId}` |
| Ação customizada | POST | `/orders/{orderId}:cancel` |

## 7. Request Design

- Query params para filtros simples.
- Request body para criação/atualização ou queries complexas quando suportado pela organização/tooling.
- Headers para metadados transversais: auth, correlation, idempotency, locale.
- Não usar body em GET se houver risco de incompatibilidade com proxies/tooling.

## 8. Response Design

- Responses devem ser previsíveis, tipados e consistentes.
- Listas devem ter envelope com `data` e paginação.
- Campos de data/hora devem usar ISO 8601/RFC 3339.
- Dinheiro deve evitar float; use decimal/string ou minor units conforme padrão.
- IDs devem ser strings opacas.

## 9. Error Design

Adote problem details:

- `type`: URI estável da classe de problema.
- `title`: resumo curto.
- `status`: HTTP status.
- `detail`: mensagem acionável.
- `instance`: ocorrência específica.
- `code`: código interno estável para suporte.
- `correlationId`: rastreio.
- `errors`: lista de validações quando aplicável.

## 10. Versionamento

- Compatibilidade retroativa é obrigatória dentro da mesma major version.
- Use versionamento por URL ou header conforme governança do ecossistema.
- Nunca remova campos sem depreciação.
- Novos campos em response devem ser tolerados por consumidores.
- Mudanças breaking exigem changelog, migration guide e janela de depreciação.

## 11. Definition of Done

A API está pronta quando:

- contrato é válido;
- segurança foi revisada;
- exemplos existem;
- testes de contrato passam;
- observabilidade está definida;
- documentação de consumo está pronta;
- handoff entre agentes foi concluído.

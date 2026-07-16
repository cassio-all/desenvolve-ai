# Contrato de API e Integração — Portal de Reembolsos corporativos. Problema: colaboradores g

> **Contexto derivado da submissão** — extraído automaticamente por `generate-spec`; o documento canônico é aprofundado pelo agente responsável.

- **Recursos/entidades:** reembolso, despesa, colaborador, centro
- **Operações candidatas (reembolso):** listReembolsos, createReembolso, getReembolso, updateReembolso, deleteReembolso
- **Erros:** `application/problem+json` (RFC 9457)


> **Documento canônico de API:** este arquivo define os princípios, entradas, responsabilidades, artefatos e critérios utilizados para projetar o contrato de integração entre frontend, backend e consumidores externos.
>
> O contrato deverá ser derivado dos requisitos de negócio e dos artefatos produzidos pelo `ui-navigation.md`, incluindo telas, jornadas, interações, estados de interface, permissões e rotas frontend.
>
> As telas fornecidas pelo usuário deverão ser analisadas como referências de experiência e requisitos de consumo de dados. Elas não deverão ser convertidas automaticamente em endpoints sem análise do domínio, das regras de negócio e da granularidade adequada das operações.

---

## 1. Identificação do contrato

```yaml
project:
  name: "Portal de Reembolsos corporativos. Problema: colaboradores g"
  version: "(pendente)"

api:
  title: "(pendente)"
  description: "(pendente)"
  contract_version: "(pendente)"
  openapi_version: "(pendente)"
  lifecycle_status: "draft | under_review | approved | implemented | deprecated"
  style: "REST/JSON"
  ownership: "(pendente)"
  base_path: "/api/v1"
  canonical_contract: "specs/api/openapi.yaml"
  generated_bundle: "app/backend/openapi.json"
  last_updated_at: "(pendente)"
```

A versão do OpenAPI deverá ser definida uma única vez no início do projeto e validada contra:

* framework backend;
* gerador de clientes;
* linter;
* ferramenta de documentação;
* servidor de mocks;
* ferramentas de testes contratuais.

---

## 2. Objetivo

O contrato deverá permitir que:

1. o agente de frontend conheça exatamente quais operações, schemas, parâmetros, estados e erros deverá consumir;
2. o agente de backend implemente as operações sem reinterpretar requisitos de UX;
3. o agente de integração conecte cada interação da interface a uma operação identificada por `operationId`;
4. o agente de QA gere testes de contrato, integração e jornada;
5. o agente de segurança valide autenticação, autorização, exposição de dados e abuso;
6. mudanças futuras sejam avaliadas quanto à compatibilidade;
7. documentação, mocks, clientes e stubs sejam gerados a partir da mesma fonte.

---

## 3. Fonte de verdade

A fonte de verdade deverá ser:

```text
specs/api/openapi.yaml
```

Quando o contrato for modularizado, o arquivo principal poderá utilizar referências para:

```text
specs/api/
├── openapi.yaml
├── paths/
├── components/
│   ├── schemas/
│   ├── parameters/
│   ├── responses/
│   ├── headers/
│   ├── examples/
│   └── security-schemes/
├── examples/
├── operation-catalog.yaml
├── error-catalog.yaml
├── security-model.yaml
├── api-changelog.md
└── ui-api-traceability.json
```

O arquivo:

```text
app/backend/openapi.json
```

deverá ser um **artefato gerado**, empacotado a partir do contrato canônico.

Ele não deverá ser alterado manualmente.

### 3.1 Regra de não divergência

A implementação backend deverá ser validada continuamente contra `specs/api/openapi.yaml`.

O pipeline deverá falhar quando detectar:

* endpoint implementado e não documentado;
* endpoint documentado e não implementado;
* schema incompatível;
* status code divergente;
* parâmetro não documentado;
* autenticação ou autorização diferente do contrato;
* breaking change sem nova versão ou aprovação;
* exemplo inválido;
* operação sem `operationId`;
* operação sem rastreabilidade.

---

## 4. Relação com `ui-navigation.md`

O contrato de API deverá consumir, quando disponíveis:

```text
ui-navigation.md

artifacts/ux/
├── navigation-graph.json
├── screen-catalog.json
├── interaction-contracts.json
├── ui-state-matrix.json
├── reference-analysis.md
├── design-decisions.md
└── ux-traceability-matrix.md

artifacts/engineering/
├── frontend-routes.json
├── backend-operation-requirements.json
└── frontend-backend-integration-map.json
```

### 4.1 Rastreabilidade obrigatória

Toda interação da interface que necessite do backend deverá ser relacionada a:

```text
requisito
→ jornada
→ tela
→ componente
→ interação
→ rota frontend
→ operação de API
→ schema
→ resultado
→ estado de interface
→ cenário de teste
```

Toda operação da API deverá possuir uma justificativa em pelo menos uma das categorias:

* interação de interface;
* integração externa;
* processo interno;
* rotina administrativa;
* automação;
* evento;
* requisito operacional.

Não deverão existir endpoints órfãos.

---

## 5. Precedência das fontes

Em caso de conflito, utilizar a seguinte ordem:

1. requisitos legais, regulatórios, segurança e privacidade;
2. regras de negócio aprovadas;
3. modelo de domínio;
4. requisitos funcionais;
5. contrato de API aprovado;
6. decisões de arquitetura;
7. `ui-navigation.md` e seus artefatos;
8. telas aprovadas pelo usuário;
9. referências visuais não aprovadas;
10. premissas propostas pelos agentes.

Toda divergência entre a experiência desejada e a modelagem técnica deverá ser registrada em:

```text
specs/api/api-design-decisions.md
```

---

## 6. Processo de derivação da API

O contrato deverá ser produzido em etapas.

### Etapa 1 — Análise das jornadas

Identificar:

* atores;
* entradas;
* ações;
* dados necessários;
* dados produzidos;
* permissões;
* resultados;
* falhas esperadas;
* processos assíncronos;
* integrações externas.

### Etapa 2 — Análise das telas

Para cada tela, identificar:

* dados necessários para renderização inicial;
* buscas;
* filtros;
* ordenações;
* paginação;
* detalhes;
* formulários;
* comandos;
* uploads;
* downloads;
* atualizações em tempo real;
* operações em lote;
* validações;
* permissões;
* estados de erro;
* estados vazios;
* dependências entre componentes.

### Etapa 3 — Modelagem do domínio

Identificar:

* recursos;
* entidades;
* agregados;
* relacionamentos;
* identificadores;
* invariantes;
* ciclos de vida;
* comandos;
* consultas;
* eventos.

A API deverá modelar o domínio e não copiar literalmente a estrutura visual das telas.

### Etapa 4 — Catálogo de operações

Consolidar necessidades semelhantes e evitar:

* um endpoint por botão;
* um endpoint por componente;
* chamadas excessivamente fragmentadas;
* operações duplicadas;
* endpoints genéricos sem semântica;
* exposição direta de tabelas ou detalhes de persistência.

### Etapa 5 — Desenho do OpenAPI

Definir:

* paths;
* métodos;
* parâmetros;
* headers;
* request bodies;
* responses;
* schemas;
* autenticação;
* autorização;
* exemplos;
* erros;
* rastreabilidade.

### Etapa 6 — Mock e validação com o frontend

Disponibilizar um servidor de mocks gerado pelo contrato para validar:

* aderência às telas;
* suficiência dos dados;
* estados de carregamento;
* estados vazios;
* erros;
* paginação;
* filtros;
* transições;
* mensagens;
* desempenho percebido.

### Etapa 7 — Implementação e testes contratuais

Frontend e backend deverão ser implementados em paralelo contra o contrato aprovado.

---

## 7. Uso de telas anexadas pelo usuário

Quando o usuário anexar telas, wireframes, protótipos, desenhos ou capturas de tela, o agente deverá utilizá-los como evidência para identificar necessidades de integração.

Para cada referência:

```yaml
reference:
  id: "REF-(pendente)"
  source: "(pendente)"
  related_screen_id: "(pendente)"
  fidelity: "low | medium | high"

  detected_requirements:
    reads:
      - "(pendente)"
    writes:
      - "(pendente)"
    filters:
      - "(pendente)"
    validations:
      - "(pendente)"
    permissions:
      - "(pendente)"
    asynchronous_operations:
      - "(pendente)"
    real_time_updates:
      - "(pendente)"
    uploads:
      - "(pendente)"
    downloads:
      - "(pendente)"

  assumptions:
    - "(pendente)"

  unanswered_questions:
    - "(pendente)"

  confidence: "high | medium | low"
```

### 7.1 Regras de interpretação

O agente deverá:

* identificar quais dados alimentam cada componente;
* distinguir dados calculados no frontend de dados calculados no backend;
* identificar operações de leitura e escrita;
* mapear filtros e ordenações;
* identificar validações locais e remotas;
* identificar informações condicionadas a permissões;
* detectar ações destrutivas ou irreversíveis;
* identificar necessidades de agregação;
* identificar atualizações em tempo real;
* identificar dependências entre chamadas;
* registrar premissas e lacunas.

O agente não deverá:

* gerar um endpoint para cada elemento clicável;
* copiar nomes visuais inadequados para o domínio;
* expor entidades internas apenas porque aparecem em uma tela;
* presumir regras de negócio não representadas;
* inferir dados sensíveis;
* vincular a API permanentemente a um layout;
* criar respostas diferentes apenas para pequenas variações visuais.

### 7.2 Ausência dos artefatos de UX

Quando houver telas anexadas, mas os artefatos do `ui-navigation.md` ainda não existirem, o agente poderá produzir provisoriamente:

```text
artifacts/engineering/screen-derived-api-needs.md
```

Esse documento deverá registrar:

* requisitos identificados;
* premissas;
* riscos;
* lacunas;
* nível de confiança;
* operações candidatas.

O contrato final somente deverá ser aprovado após a consolidação com o modelo de domínio e as regras de negócio.

---

## 8. Perfil arquitetural da API

```yaml
api_profile:
  primary_style: "REST"
  representation: "JSON"
  transport: "HTTPS"
  specification: "OpenAPI"
  synchronous_protocol: "HTTP"
  asynchronous_specification: "AsyncAPI, quando aplicável"
  authentication: "OAuth 2.0/OIDC Bearer access token"
  error_format: "application/problem+json"
```

REST deverá ser o padrão, mas não deverá ser aplicado artificialmente.

Quando necessário, poderão ser utilizados:

* recursos de consulta;
* recursos de comandos;
* operações assíncronas;
* webhooks;
* Server-Sent Events;
* WebSockets;
* mensageria;
* Backend for Frontend;
* endpoints agregadores.

A decisão deverá ser registrada quando fugir do padrão REST de recursos.

---

## 9. Convenções de URI

### 9.1 Base path

```text
/api/v1
```

Endpoints operacionais, como health checks, poderão permanecer fora do versionamento funcional:

```text
/health/live
/health/ready
/health/startup
```

### 9.2 Nomenclatura

Utilizar:

* substantivos;
* nomes no plural;
* letras minúsculas;
* segmentos em `kebab-case`;
* identificadores como parâmetros de path;
* hierarquia apenas quando houver dependência real.

Exemplos:

```text
GET    /api/v1/customers
POST   /api/v1/customers
GET    /api/v1/customers/{customerId}
PATCH  /api/v1/customers/{customerId}
DELETE /api/v1/customers/{customerId}

GET    /api/v1/customers/{customerId}/orders
POST   /api/v1/customers/{customerId}/orders
```

Evitar:

```text
/getCustomers
/createCustomer
/customerList
/processData
/doAction
/api/v1/customer/get/{id}
```

### 9.3 Ações de domínio

Quando uma ação não puder ser representada adequadamente por CRUD, utilizar uma operação de domínio explícita.

Exemplo:

```text
POST /api/v1/orders/{orderId}/cancellations
POST /api/v1/accounts/{accountId}/activation-requests
```

Preferir a criação de um recurso que represente a ação ou seu resultado.

---

## 10. Métodos HTTP

| Método    | Uso                                                                     |
| --------- | ----------------------------------------------------------------------- |
| `GET`     | Consultar recursos sem alterar estado                                   |
| `POST`    | Criar recursos ou iniciar operações                                     |
| `PUT`     | Substituir integralmente um recurso quando essa semântica for suportada |
| `PATCH`   | Alterar parcialmente um recurso                                         |
| `DELETE`  | Remover ou solicitar remoção                                            |
| `HEAD`    | Consultar metadados sem conteúdo                                        |
| `OPTIONS` | Descobrir opções de comunicação quando necessário                       |

A semântica de `PATCH` deverá ser definida explicitamente. Não deverá ser presumido que todo campo ausente permanecerá inalterado sem essa definição.

---

## 11. Versionamento

O versionamento principal deverá ser realizado no path:

```text
/api/v1
```

### 11.1 Mudanças compatíveis

São normalmente compatíveis:

* novo endpoint;
* novo campo opcional;
* novo parâmetro opcional;
* novo valor de resposta quando o consumidor foi projetado para tolerá-lo;
* novo status de sucesso documentado previamente como possibilidade;
* ampliação não restritiva de limites.

### 11.2 Mudanças incompatíveis

São consideradas breaking changes:

* remoção ou renomeação de campo;
* mudança de tipo;
* campo opcional tornando-se obrigatório;
* alteração de semântica;
* remoção de endpoint;
* alteração de identificador;
* mudança de formato;
* restrição de enum;
* mudança de status code esperável;
* mudança de autenticação;
* alteração de permissão;
* mudança de paginação incompatível.

Breaking changes deverão exigir:

* nova versão principal;
* ou estratégia de migração explicitamente aprovada.

---

## 12. Estrutura obrigatória de cada operação

Toda operação deverá definir:

```yaml
operation:
  operationId: "(pendente)"
  summary: "(pendente)"
  description: "(pendente)"
  tags:
    - "(pendente)"

  traceability:
    requirement_ids:
      - "REQ-F-001"
    journey_ids:
      - "JRN-001"
    screen_ids:
      - "customer-list"
    interaction_ids:
      - "INT-012"
    frontend_route_ids:
      - "ROUTE-FE-004"

  security:
    authentication_required: true
    permissions:
      - "customer:read"

  request:
    path_parameters: []
    query_parameters: []
    headers: []
    body: null

  responses:
    success: []
    errors: []

  behavior:
    idempotent: true
    cacheable: false
    asynchronous: false
    supports_retry: true

  non_functional:
    target_response_time_ms: 1500
    rate_limit_policy: "(pendente)"
    audit_required: false
```

---

## 13. Extensões de rastreabilidade no OpenAPI

Cada operação deverá utilizar uma extensão `x-traceability`.

Exemplo:

```yaml
paths:
  /api/v1/customers:
    get:
      operationId: searchCustomers
      summary: Pesquisa clientes
      tags:
        - Customers

      x-traceability:
        requirementIds:
          - REQ-F-012
        journeyIds:
          - JRN-003
        screenIds:
          - customer-list
        interactionIds:
          - INT-028
        frontendRouteIds:
          - ROUTE-FE-006
        uiStates:
          loading: customer-list.loading
          empty: customer-list.empty
          success: customer-list.populated
          forbidden: customer-list.permission-denied
          unavailable: customer-list.integration-error

      responses:
        "200":
          description: Clientes encontrados
```

Essas extensões não substituem os elementos nativos do OpenAPI. Elas complementam o contrato com rastreabilidade interna.

---

## 14. Catálogo de operações

Arquivo obrigatório:

```text
specs/api/operation-catalog.yaml
```

Estrutura:

```yaml
operations:
  - operation_id: "searchCustomers"
    method: "GET"
    path: "/api/v1/customers"
    domain: "customers"
    purpose: "Pesquisar e paginar clientes"
    consumers:
      screens:
        - "customer-list"
      integrations: []
    request_schema: null
    response_schema: "CustomerSearchResult"
    permissions:
      - "customer:read"
    status: "proposed | approved | implemented | deprecated"
```

Resumo visual:

| `operationId`     | Método | Path                             | Consumidor        | Request                 | Sucesso | Permissão         |
| ----------------- | ------ | -------------------------------- | ----------------- | ----------------------- | ------- | ----------------- |
| `searchCustomers` | GET    | `/api/v1/customers`              | `customer-list`   | Query                   | 200     | `customer:read`   |
| `createCustomer`  | POST   | `/api/v1/customers`              | `customer-create` | `CreateCustomerRequest` | 201     | `customer:create` |
| `getCustomer`     | GET    | `/api/v1/customers/{customerId}` | `customer-detail` | Path                    | 200     | `customer:read`   |

---

## 15. Schemas

Todos os requests e responses deverão referenciar schemas nomeados.

Exemplo:

```yaml
components:
  schemas:
    Customer:
      type: object
      required:
        - id
        - name
        - status
        - createdAt
      properties:
        id:
          type: string
          format: uuid
          readOnly: true
        name:
          type: string
          minLength: 1
          maxLength: 200
        status:
          $ref: "#/components/schemas/CustomerStatus"
        createdAt:
          type: string
          format: date-time
          readOnly: true

    CreateCustomerRequest:
      type: object
      additionalProperties: false
      required:
        - name
      properties:
        name:
          type: string
          minLength: 1
          maxLength: 200
```

### 15.1 Regras de schemas

Todo schema deverá especificar, quando aplicável:

* tipo;
* formato;
* obrigatoriedade;
* nulabilidade;
* valores mínimos e máximos;
* tamanho mínimo e máximo;
* pattern;
* enum;
* valor padrão;
* exemplo;
* descrição;
* propriedades somente leitura;
* propriedades somente escrita;
* campos sensíveis;
* comportamento para propriedades desconhecidas.

### 15.2 Convenções de dados

```yaml
data_conventions:
  json_properties: "lowerCamelCase"
  identifiers: "opaque string or UUID"
  dates: "YYYY-MM-DD"
  date_times: "ISO 8601 com timezone"
  timezone_storage: "UTC"
  enum_values: "UPPER_SNAKE_CASE ou lower_snake_case, definido por projeto"
  decimal_numbers: "não utilizar ponto flutuante para valores monetários"
  nullability: "sempre explícita"
```

### 15.3 Valores monetários

Preferir:

```json
{
  "amount": "1299.90",
  "currency": "USD"
}
```

ou unidades monetárias inteiras, desde que a convenção seja única e documentada.

### 15.4 Enums

Valores de enum deverão ser estáveis e independentes do texto exibido ao usuário.

Exemplo:

```json
{
  "status": "PENDING_APPROVAL"
}
```

O frontend será responsável pela tradução e apresentação do label correspondente.

---

## 16. Requests

Toda operação deverá documentar:

* path parameters;
* query parameters;
* headers;
* cookies, quando indispensáveis;
* request body;
* media type;
* obrigatoriedade;
* limites;
* validações;
* exemplos.

### 16.1 Path parameters

Todo parâmetro de path deverá ser obrigatório.

```yaml
parameters:
  - name: customerId
    in: path
    required: true
    schema:
      type: string
      format: uuid
```

### 16.2 Query parameters

Filtros não deverão ser enviados como JSON arbitrário em uma string.

Exemplo:

```text
GET /api/v1/customers?search=ana&status=ACTIVE&sort=-createdAt&page=1&size=20
```

### 16.3 Headers transversais

Quando aplicáveis:

```text
Authorization
Accept
Content-Type
Idempotency-Key
If-Match
If-None-Match
X-Correlation-Id
Accept-Language
```

Headers customizados deverão possuir justificativa e documentação.

---

## 17. Responses

### 17.1 Recurso individual

Uma resposta de recurso individual deverá retornar diretamente o recurso, salvo quando houver uma necessidade real de metadados adicionais.

```json
{
  "id": "a7526ab6-1b90-48bf-a4a4-b17e3c89d720",
  "name": "Cliente Exemplo",
  "status": "ACTIVE",
  "createdAt": "2026-07-14T21:30:00Z"
}
```

### 17.2 Coleções

Coleções deverão retornar estrutura consistente:

```json
{
  "items": [
    {
      "id": "a7526ab6-1b90-48bf-a4a4-b17e3c89d720",
      "name": "Cliente Exemplo"
    }
  ],
  "pageInfo": {
    "page": 1,
    "size": 20,
    "totalItems": 157,
    "totalPages": 8,
    "hasNext": true,
    "hasPrevious": false
  }
}
```

Para paginação por cursor:

```json
{
  "items": [],
  "pageInfo": {
    "nextCursor": "opaque-cursor",
    "previousCursor": null,
    "hasNext": true,
    "hasPrevious": false
  }
}
```

### 17.3 Envelopes

Não criar envelopes redundantes como:

```json
{
  "success": true,
  "status": 200,
  "data": {}
}
```

O protocolo HTTP já comunica sucesso e status. Um envelope somente deverá ser utilizado quando possuir finalidade concreta e consistente.

---

## 18. Status codes

| Código                       | Uso                                                                   |
| ---------------------------- | --------------------------------------------------------------------- |
| `200 OK`                     | Consulta, atualização ou operação síncrona concluída                  |
| `201 Created`                | Recurso criado                                                        |
| `202 Accepted`               | Operação aceita para processamento assíncrono                         |
| `204 No Content`             | Operação concluída sem representação de resposta                      |
| `304 Not Modified`           | Recurso não alterado em requisição condicional                        |
| `400 Bad Request`            | Requisição malformada ou parâmetro sintaticamente inválido            |
| `401 Unauthorized`           | Credencial ausente, inválida ou expirada                              |
| `403 Forbidden`              | Identidade válida, mas sem autorização                                |
| `404 Not Found`              | Recurso inexistente ou não revelável                                  |
| `409 Conflict`               | Conflito de estado, duplicidade ou concorrência                       |
| `412 Precondition Failed`    | Precondição, como `If-Match`, não atendida                            |
| `413 Content Too Large`      | Conteúdo acima do limite                                              |
| `415 Unsupported Media Type` | Formato não suportado                                                 |
| `422 Unprocessable Content`  | Conteúdo válido sintaticamente, mas rejeitado por validação semântica |
| `429 Too Many Requests`      | Limite de requisições excedido                                        |
| `500 Internal Server Error`  | Falha interna inesperada                                              |
| `502 Bad Gateway`            | Resposta inválida de dependência                                      |
| `503 Service Unavailable`    | Serviço temporariamente indisponível                                  |
| `504 Gateway Timeout`        | Timeout em dependência                                                |

Não utilizar sempre `200` com um campo interno indicando erro.

---

## 19. Modelo de erros

Todos os erros HTTP deverão utilizar:

```text
Content-Type: application/problem+json
```

Estrutura básica:

```json
{
  "type": "urn:problem-type:validation-error",
  "title": "A requisição contém dados inválidos",
  "status": 422,
  "detail": "Um ou mais campos precisam ser corrigidos.",
  "instance": "/api/v1/customers",
  "code": "CUSTOMER_VALIDATION_FAILED",
  "traceId": "d4d7f663f66d4d75960103e74b1f7357",
  "errors": [
    {
      "field": "email",
      "code": "INVALID_EMAIL_FORMAT",
      "message": "Informe um endereço de e-mail válido."
    }
  ]
}
```

### 19.1 Campos

| Campo      | Finalidade                                     |
| ---------- | ---------------------------------------------- |
| `type`     | Identificador estável da categoria do problema |
| `title`    | Resumo legível e estável                       |
| `status`   | Status HTTP                                    |
| `detail`   | Explicação específica da ocorrência            |
| `instance` | Identificação da ocorrência ou recurso         |
| `code`     | Código de domínio estável                      |
| `traceId`  | Correlação com logs e tracing                  |
| `errors`   | Erros específicos, como validações de campos   |

### 19.2 Catálogo de erros

Arquivo obrigatório:

```text
specs/api/error-catalog.yaml
```

Exemplo:

```yaml
errors:
  CUSTOMER_NOT_FOUND:
    http_status: 404
    title: "Cliente não encontrado"
    retryable: false
    ui_state: "customer-detail.not-found"

  CUSTOMER_VERSION_CONFLICT:
    http_status: 409
    title: "O cliente foi alterado por outro usuário"
    retryable: true
    ui_state: "customer-edit.concurrent-update"

  DEPENDENCY_UNAVAILABLE:
    http_status: 503
    title: "Serviço temporariamente indisponível"
    retryable: true
    ui_state: "integration-error"
```

### 19.3 Mapeamento para estados da interface

Todo erro esperado deverá indicar:

* estado da interface;
* mensagem recomendada;
* ação permitida;
* possibilidade de retry;
* preservação ou descarte dos dados inseridos;
* necessidade de redirecionamento;
* telemetria esperada.

### 19.4 Segurança dos erros

Erros não deverão expor:

* stack trace;
* SQL;
* estrutura de tabelas;
* caminhos internos;
* tokens;
* segredos;
* dados pessoais desnecessários;
* detalhes de infraestrutura;
* informações úteis para enumeração indevida de recursos.

---

## 20. Autenticação

O termo `Bearer token` deverá ser detalhado no contrato.

```yaml
components:
  securitySchemes:
    OAuth2:
      type: oauth2
      description: Access token utilizado para acessar recursos protegidos.
      flows:
        authorizationCode:
          authorizationUrl: "(pendente)"
          tokenUrl: "(pendente)"
          scopes:
            customer:read: "Consultar clientes"
            customer:create: "Criar clientes"
            customer:update: "Alterar clientes"
            customer:delete: "Remover clientes"
```

### 20.1 Regras

* utilizar HTTPS;
* não enviar tokens em query parameters;
* não registrar tokens em logs;
* validar issuer, audience, expiração e assinatura quando aplicável;
* diferenciar autenticação de autorização;
* retornar `401` para credencial ausente ou inválida;
* retornar `403` para permissão insuficiente;
* usar tokens de curta duração;
* não utilizar ID token como access token;
* não confiar exclusivamente em regras do frontend.

---

## 21. Autorização

Toda operação protegida deverá declarar permissions ou scopes.

Exemplo:

```yaml
security:
  - OAuth2:
      - customer:read
```

O contrato deverá especificar:

* permissões necessárias;
* regras por role;
* regras por recurso;
* segregação por tenant;
* acesso somente leitura;
* acesso administrativo;
* políticas de propriedade;
* comportamento para recursos não autorizados.

A ocultação de um botão na interface não substitui a autorização no backend.

---

## 22. Paginação

A paginação deverá ser escolhida por operação.

```yaml
pagination_mode: "offset | cursor | none"
```

### 22.1 Paginação por offset

Indicada para listas simples nas quais a interface precisa navegar por números de página.

```text
?page=1&size=20
```

Definir:

* página inicial;
* tamanho padrão;
* tamanho máximo;
* total de itens;
* total de páginas;
* comportamento para página inexistente;
* ordenação estável.

### 22.2 Paginação por cursor

Indicada para conjuntos grandes, dinâmicos ou com carregamento contínuo.

```text
?cursor=(pendente)&limit=20
```

O cursor deverá ser:

* opaco para o consumidor;
* validado pelo servidor;
* associado a uma ordenação determinística;
* expirável quando necessário.

### 22.3 Relação com a UI

A escolha deverá considerar:

* paginação numerada;
* scroll infinito;
* botão “carregar mais”;
* necessidade de total;
* atualização frequente;
* preservação de posição;
* retorno à lista após visualizar um detalhe.

---

## 23. Filtros, busca e ordenação

### 23.1 Busca

```text
?search=(pendente)
```

O contrato deverá esclarecer:

* campos pesquisados;
* busca exata ou aproximada;
* sensibilidade a acentos;
* tamanho mínimo;
* tamanho máximo;
* comportamento para termos vazios;
* limites de resultado.

### 23.2 Filtros

```text
?status=ACTIVE&country=PA
```

Filtros múltiplos deverão possuir semântica explícita:

```text
?status=ACTIVE&status=PENDING
```

ou:

```text
?status=ACTIVE,PENDING
```

O projeto deverá adotar uma única convenção.

### 23.3 Ordenação

```text
?sort=name,-createdAt
```

Convenção:

* `name`: ascendente;
* `-createdAt`: descendente.

Definir:

* campos permitidos;
* ordenação padrão;
* critério de desempate;
* comportamento para campo não permitido.

---

## 24. Idempotência e prevenção de duplicidade

Operações com risco de duplicidade deverão utilizar uma estratégia explícita.

Exemplos:

* pagamentos;
* criação de pedidos;
* submissão de formulários críticos;
* upload;
* execução de jobs;
* acionamento de integrações.

Quando definido pelo projeto:

```text
Idempotency-Key: (pendente)
```

O contrato deverá especificar:

* operações que exigem a chave;
* formato;
* tempo de retenção;
* escopo por usuário ou cliente;
* comportamento para repetição;
* comportamento quando a mesma chave for reutilizada com conteúdo diferente;
* status retornado;
* persistência do resultado;
* tratamento de falhas temporárias.

A interface também deverá impedir duplo envio enquanto a primeira requisição estiver em andamento.

---

## 25. Concorrência e atualização simultânea

Recursos editáveis por múltiplos usuários deverão possuir estratégia de concorrência.

Preferencialmente:

```text
ETag: "customer-version-12"
If-Match: "customer-version-12"
```

Quando a versão estiver desatualizada, retornar:

```text
412 Precondition Failed
```

ou `409 Conflict`, conforme a convenção aprovada pelo projeto.

O erro deverá ser relacionado ao estado de interface:

```text
customer-edit.concurrent-update
```

A UI deverá saber se deve:

* recarregar;
* comparar versões;
* reaplicar alterações;
* permitir sobrescrita;
* cancelar;
* abrir um fluxo de resolução.

---

## 26. Operações assíncronas

Operações que não possam concluir dentro do tempo esperado deverão retornar:

```text
202 Accepted
```

Exemplo:

```json
{
  "operationId": "op_01J2Y0M8H9X5M6XKZ7",
  "status": "PENDING",
  "submittedAt": "2026-07-14T21:30:00Z",
  "statusUrl": "/api/v1/operations/op_01J2Y0M8H9X5M6XKZ7"
}
```

Endpoint de acompanhamento:

```text
GET /api/v1/operations/{operationId}
```

Possíveis estados:

```text
PENDING
RUNNING
SUCCEEDED
FAILED
PARTIALLY_SUCCEEDED
CANCELLED
EXPIRED
```

O contrato deverá definir:

* possibilidade de cancelamento;
* expiração;
* progresso;
* retry;
* resultado;
* erro final;
* polling recomendado;
* webhook ou evento, quando aplicável.

---

## 27. Uploads e downloads

### 27.1 Uploads

Definir:

* media types aceitos;
* tamanho máximo;
* quantidade;
* validação;
* checksum, quando aplicável;
* processamento síncrono ou assíncrono;
* armazenamento temporário;
* expiração;
* antivírus;
* permissões;
* erro por arquivo;
* progresso.

Exemplo:

```yaml
content:
  multipart/form-data:
    schema:
      type: object
      required:
        - file
      properties:
        file:
          type: string
          format: binary
```

### 27.2 Downloads

Definir:

* media type;
* nome do arquivo;
* tamanho;
* autorização;
* expiração de links;
* streaming;
* suporte a range, quando necessário;
* auditoria;
* tratamento de arquivo ainda não disponível.

---

## 28. Cache e requisições condicionais

Para operações de leitura, definir:

```yaml
cache:
  enabled: true
  visibility: "private | public | no-store"
  max_age_seconds: 300
  etag: true
```

Dados sensíveis deverão utilizar políticas adequadas, normalmente impedindo armazenamento indevido em caches compartilhados.

Quando suportado:

```text
If-None-Match
ETag
304 Not Modified
```

---

## 29. Rate limiting

Operações sujeitas a abuso ou alto custo deverão documentar:

* limite;
* janela;
* escopo;
* comportamento por usuário, token, tenant ou IP;
* headers retornados;
* status `429`;
* `Retry-After`;
* política para chamadas críticas;
* limites específicos de uploads, buscas e IA.

O frontend deverá mapear `429` para um estado que:

* informe temporariamente a indisponibilidade;
* impeça retries agressivos;
* preserve dados digitados;
* respeite o tempo de nova tentativa.

---

## 30. Performance

Cada operação deverá classificar sua expectativa:

```yaml
performance:
  target_response_time_ms: 1500
  timeout_ms: 5000
  expected_payload_bytes: 50000
  maximum_payload_bytes: 1000000
  supports_cancellation: true
```

Operações lentas deverão ser:

* otimizadas;
* paginadas;
* fragmentadas quando semanticamente adequado;
* convertidas para processamento assíncrono;
* acompanhadas por estado de progresso.

O contrato deverá evitar respostas excessivamente grandes apenas para eliminar uma chamada.

---

## 31. Observabilidade

Toda requisição deverá possuir correlação ponta a ponta.

Headers recomendados pelo projeto:

```text
X-Correlation-Id
```

O backend deverá retornar ou propagar o identificador.

Erros deverão incluir:

```json
{
  "traceId": "d4d7f663f66d4d75960103e74b1f7357"
}
```

Registrar, respeitando privacidade:

* `operationId`;
* método;
* rota normalizada;
* status;
* duração;
* tamanho da resposta;
* tenant;
* identidade técnica;
* erro;
* dependência;
* retry;
* timeout.

Não registrar:

* access tokens;
* senhas;
* segredos;
* conteúdo sensível;
* dados pessoais completos sem necessidade.

---

## 32. Auditoria

Operações críticas deverão indicar:

```yaml
x-audit:
  required: true
  action: "CUSTOMER_UPDATED"
  captures:
    - actor
    - timestamp
    - resourceId
    - changedFields
    - result
  excludes:
    - password
    - accessToken
```

Exemplos de ações auditáveis:

* autenticação;
* alteração de permissão;
* alteração de dados sensíveis;
* aprovação;
* cancelamento;
* exclusão;
* exportação;
* download;
* impersonation;
* execução administrativa.

---

## 33. Multi-tenancy

Quando aplicável, definir explicitamente:

* como o tenant é identificado;
* como a autorização é realizada;
* se o tenant vem do token, path, header ou contexto;
* prevenção de acesso entre tenants;
* filtros obrigatórios;
* logs;
* auditoria;
* comportamento em troca de organização.

Não confiar em um `tenantId` enviado livremente pelo frontend sem validação contra a identidade autenticada.

---

## 34. Health checks

### Liveness

```text
GET /health/live
```

Verifica se o processo está operacional.

### Readiness

```text
GET /health/ready
```

Verifica se a instância está pronta para receber tráfego.

### Startup

```text
GET /health/startup
```

Utilizado quando a inicialização exige tempo ou dependências específicas.

Resposta:

```json
{
  "status": "UP",
  "timestamp": "2026-07-14T21:30:00Z"
}
```

Health checks públicos não deverão expor:

* credenciais;
* endereços internos;
* versões vulneráveis;
* detalhes completos de dependências;
* configurações;
* stack traces.

---

## 35. Depreciação

Operações depreciadas deverão:

* permanecer documentadas;
* possuir motivo;
* indicar alternativa;
* definir data de depreciação;
* definir data prevista de descontinuação;
* produzir headers de depreciação quando suportado;
* possuir plano de migração;
* gerar telemetria de consumidores remanescentes.

Exemplo conceitual:

```text
Deprecation: (pendente)
Sunset: (pendente)
Link: <(pendente)>; rel="deprecation"
```

Nenhum endpoint deverá ser removido apenas porque deixou de ser usado pela interface atual. Consumidores externos e automações deverão ser verificados.

---

## 36. Exemplos obrigatórios

Toda operação deverá possuir exemplos de:

* request válido;
* response de sucesso;
* validação;
* não autenticado;
* não autorizado;
* não encontrado;
* conflito, quando aplicável;
* rate limit, quando aplicável;
* indisponibilidade, quando aplicável.

Os exemplos deverão:

* ser válidos contra o schema;
* usar dados fictícios;
* evitar dados pessoais reais;
* representar casos úteis para frontend e testes;
* ser executáveis pelo servidor de mocks.

---

## 37. Integração frontend-backend

Arquivo obrigatório:

```text
artifacts/engineering/frontend-backend-integration-map.json
```

Exemplo:

```json
{
  "integrations": [
    {
      "integrationId": "INTEGRATION-012",
      "screenId": "customer-create",
      "frontendRouteId": "ROUTE-FE-008",
      "interactionId": "INT-042",
      "componentId": "save-customer-button",
      "operationId": "createCustomer",
      "method": "POST",
      "path": "/api/v1/customers",
      "requestSchema": "CreateCustomerRequest",
      "success": {
        "status": 201,
        "uiState": "customer-create.success",
        "transitionTo": "customer-detail"
      },
      "errors": [
        {
          "status": 422,
          "code": "CUSTOMER_VALIDATION_FAILED",
          "uiState": "customer-create.validation-error"
        },
        {
          "status": 409,
          "code": "CUSTOMER_ALREADY_EXISTS",
          "uiState": "customer-create.duplicate"
        }
      ]
    }
  ]
}
```

### 37.1 Regra de cobertura

Cada `interactionId` que dependa do servidor deverá possuir exatamente um ou mais `operationId` associados.

Cada `operationId` deverá possuir pelo menos um consumidor ou justificativa não visual.

---

## 38. Geração de código

A partir de `specs/api/openapi.yaml`, o pipeline poderá gerar:

```text
app/frontend/src/generated/api/
├── client/
├── models/
└── validators/

app/backend/generated/
├── interfaces/
├── models/
└── validators/

app/backend/openapi.json

artifacts/generated/api/
├── documentation/
├── mock-server/
└── sdk/
```

Arquivos gerados não deverão ser alterados manualmente.

Customizações deverão ser implementadas fora das pastas geradas.

---

## 39. Testes obrigatórios

### 39.1 Validação estática

* OpenAPI sintaticamente válido;
* referências resolvidas;
* schemas válidos;
* exemplos válidos;
* `operationId` único;
* paths consistentes;
* padrões de naming respeitados;
* security definida;
* responses documentadas.

### 39.2 Testes de contrato

Validar:

* request real contra o contrato;
* response real contra o contrato;
* status codes;
* headers;
* media types;
* autenticação;
* erros;
* nulabilidade;
* enums;
* compatibilidade.

### 39.3 Testes de integração

Cobrir:

* frontend com mock;
* frontend com backend;
* backend com dependências;
* autenticação;
* autorização;
* timeout;
* retry;
* idempotência;
* concorrência;
* paginação;
* upload;
* processamento assíncrono.

### 39.4 Testes de jornada

Derivar cenários de:

* happy path;
* fluxo alternativo;
* erro de validação;
* acesso negado;
* sessão expirada;
* recurso inexistente;
* conflito;
* indisponibilidade;
* retry;
* abandono;
* retomada.

---

## 40. Pipeline de qualidade

O pipeline deverá executar:

```text
1. validar sintaxe OpenAPI
2. resolver referências
3. aplicar lint
4. validar exemplos
5. validar regras organizacionais
6. detectar breaking changes
7. gerar bundle openapi.json
8. gerar mock server
9. gerar cliente frontend
10. gerar interfaces backend
11. executar testes contratuais
12. validar implementação contra contrato
13. publicar documentação
```

O merge deverá ser bloqueado quando houver:

* breaking change não autorizada;
* contrato inválido;
* exemplo incompatível;
* operação sem segurança;
* operação sem erro padrão;
* divergência entre contrato e implementação;
* falha na rastreabilidade;
* arquivo gerado alterado manualmente.

---

## 41. Responsabilidade dos agentes

### Agente 03 — UX/UI Designer

Responsável por fornecer:

* telas;
* jornadas;
* interações;
* estados;
* permissões percebidas;
* necessidades de dados;
* requisitos de operações;
* referências do Claude Design;
* mapeamento entre mensagens de erro e estados da interface.

Não deverá definir sozinho contratos técnicos definitivos.

### Agente de Design de API

Responsável por:

* analisar os artefatos de UX;
* analisar o domínio;
* consolidar operações;
* definir paths;
* definir métodos;
* definir schemas;
* definir errors;
* definir autenticação e autorização;
* garantir consistência;
* evitar acoplamento excessivo à UI;
* criar o OpenAPI;
* garantir rastreabilidade;
* avaliar compatibilidade.

### Agente 05 — Frontend Developer

Deverá:

* utilizar o cliente gerado;
* não criar chamadas fora do contrato;
* mapear respostas e erros para estados de UI;
* preservar correlation IDs;
* respeitar paginação, retry e idempotência;
* reportar lacunas no contrato.

### Agente 07 — Backend Developer

Deverá:

* implementar o contrato aprovado;
* não alterar schemas unilateralmente;
* validar requests;
* produzir responses compatíveis;
* aplicar autenticação e autorização;
* implementar erros padronizados;
* manter idempotência, concorrência e auditoria;
* evitar exposição de detalhes internos.

### Agente 08 — Integration Engineer

Deverá:

* validar cada `interactionId`;
* validar cada `operationId`;
* manter o mapa frontend-backend;
* testar schemas;
* testar erros;
* testar autenticação;
* testar transições;
* detectar drift.

### Agente de QA

Deverá:

* gerar testes a partir do OpenAPI;
* gerar testes a partir das jornadas;
* validar exemplos;
* validar compatibilidade;
* testar casos negativos;
* testar autorização;
* testar contratos em runtime.

### Agente de Segurança

Deverá revisar:

* autenticação;
* autorização;
* scopes;
* exposição de dados;
* mass assignment;
* rate limits;
* enumeração de recursos;
* uploads;
* logs;
* erros;
* multi-tenancy;
* dados sensíveis.

---

## 42. Artefatos obrigatórios

```text
specs/api/
├── openapi.yaml
├── operation-catalog.yaml
├── error-catalog.yaml
├── security-model.yaml
├── api-design-decisions.md
├── api-changelog.md
├── ui-api-traceability.json
├── paths/
├── components/
└── examples/

artifacts/engineering/
├── backend-operation-requirements.json
├── frontend-backend-integration-map.json
└── screen-derived-api-needs.md

artifacts/generated/api/
├── openapi.json
├── documentation/
├── mock-server/
└── sdk/

app/backend/
└── openapi.json

tests/
├── contract/
├── integration/
└── e2e/
```

---

## 43. Critérios de aceite

O contrato somente poderá receber o status `approved` quando:

* [ ] o arquivo OpenAPI é válido;
* [ ] a versão OpenAPI está fixada;
* [ ] todos os endpoints possuem `operationId`;
* [ ] todos os endpoints possuem descrição funcional;
* [ ] todos os endpoints possuem rastreabilidade;
* [ ] todas as interações remotas da UI possuem operação associada;
* [ ] todas as operações possuem consumidor ou justificativa;
* [ ] requests e responses utilizam schemas;
* [ ] campos obrigatórios estão explícitos;
* [ ] nulabilidade está explícita;
* [ ] autenticação está definida;
* [ ] autorização está definida por operação;
* [ ] erros utilizam `application/problem+json`;
* [ ] erros estão relacionados a estados da UI;
* [ ] paginação está definida por operação;
* [ ] filtros e ordenação estão documentados;
* [ ] idempotência foi avaliada;
* [ ] concorrência foi avaliada;
* [ ] operações assíncronas estão modeladas;
* [ ] uploads e downloads estão especificados;
* [ ] exemplos válidos foram fornecidos;
* [ ] requisitos não funcionais foram registrados;
* [ ] políticas de rate limiting foram avaliadas;
* [ ] observabilidade está definida;
* [ ] dados sensíveis foram identificados;
* [ ] breaking changes são detectadas pelo pipeline;
* [ ] mock server foi validado pelo frontend;
* [ ] implementação backend foi validada contra o contrato;
* [ ] matriz frontend-backend está completa;
* [ ] testes contratuais foram aprovados;
* [ ] não existem endpoints órfãos;
* [ ] não existem interações sem integração.

---

## 44. Definition of Done

O contrato de API será considerado concluído quando existir correspondência explícita entre:

```text
problema de negócio
→ requisito
→ jornada
→ tela
→ interação
→ necessidade de dados
→ operação
→ endpoint
→ request
→ response
→ erro
→ estado de UI
→ teste de contrato
→ teste de jornada
```

Se qualquer elo necessário estiver ausente, o contrato deverá permanecer como:

```text
under_review
```

---

## 45. Restrições

Os agentes não deverão:

* gerar endpoints diretamente a partir de botões;
* utilizar o banco de dados como modelo público da API;
* expor nomes de tabelas;
* criar operações genéricas como `/process` ou `/execute`;
* retornar sempre `200`;
* utilizar formatos de erro diferentes por endpoint;
* omitir autorização;
* confiar apenas nas validações do frontend;
* produzir schemas sem limites;
* utilizar exemplos com dados reais;
* alterar o contrato canônico por meio de arquivos gerados;
* implementar operações não documentadas;
* introduzir breaking changes silenciosamente;
* vincular o contrato permanentemente a um layout específico;
* declarar o contrato concluído sem testar a integração com os estados da interface.

---

## 46. Resultado esperado

Ao final, o projeto deverá possuir:

1. um contrato OpenAPI canônico e versionado;
2. operações derivadas das jornadas e necessidades reais da interface;
3. rastreabilidade entre Claude Design, frontend e backend;
4. schemas de request e response completos;
5. autenticação e autorização por operação;
6. erros padronizados e associados a estados da UI;
7. paginação, filtros, ordenação e busca consistentes;
8. suporte documentado a idempotência e concorrência;
9. tratamento de operações assíncronas;
10. mocks utilizáveis pelo frontend;
11. clientes e interfaces gerados;
12. testes contratuais automatizados;
13. detecção de divergência entre contrato e implementação;
14. governança de compatibilidade, depreciação e versionamento;
15. um mapa executável de integração entre cada interação e sua respectiva operação.

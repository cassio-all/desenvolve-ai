# Especificação e Contrato de Dados — Portal de Reembolsos corporativos. Problema: colaboradores g

> **Documento canônico de requisitos de dados:** este arquivo define como os dados necessários ao produto deverão ser identificados, obtidos, criados, modelados, armazenados, governados, disponibilizados e rastreados.
>
> Toda necessidade de dados deverá ser derivada dos requisitos de negócio, das jornadas, das telas, dos componentes, dos estados e das interações definidos em `ui-navigation.md`.
>
> Quando o usuário fornecer arquivos, exemplos, planilhas, documentos, imagens, payloads, schemas ou registros de referência, esses materiais deverão ser analisados, perfilados e associados ao modelo de dados.
>
> Quando um dado necessário não existir, o agente deverá determinar se ele deve ser:
>
> * informado pelo usuário;
> * criado pelo próprio produto;
> * calculado;
> * obtido de uma fonte externa;
> * cadastrado como dado de referência;
> * ou gerado sinteticamente para desenvolvimento e testes.
>
> Dados sintéticos não deverão ser tratados como dados reais de produção.

---

## 1. Identificação

```yaml
project:
  name: "Portal de Reembolsos corporativos. Problema: colaboradores g"
  version: "TODO: versao_do_projeto"

data_specification:
  version: "TODO: versao_da_especificacao"
  status: "draft | under_review | approved | implemented | deprecated"
  owner_agent: "data-architect"
  canonical_document: "specs/data/data-spec.md"
  last_updated_at: "TODO: timestamp_iso_8601"
  approved_by: "TODO: responsavel_aprovacao"

related_contracts:
  ui_navigation: "specs/ux/ui-navigation.md"
  api_contract: "specs/api/api-contract.md"
  openapi: "specs/api/openapi.yaml"
  domain_model: "architecture/domain-model.md"
```

---

## 2. Objetivo

Esta especificação deverá permitir que:

1. o agente de UX identifique os dados necessários em cada tela e estado;
2. o arquiteto de dados modele entidades, eventos, documentos, métricas e relacionamentos;
3. o agente de API defina requests, responses, filtros, paginação e schemas;
4. o agente de backend implemente persistência, consultas, validações e regras de integridade;
5. o agente de integração conecte fontes, pipelines, APIs e interfaces;
6. o agente de IA identifique documentos, metadados, chunks, embeddings e datasets;
7. o agente de QA gere fixtures, massas de teste e cenários de qualidade;
8. o agente de segurança aplique classificação, mascaramento, retenção e controle de acesso;
9. toda informação exibida ou alterada pela interface possua origem, regra e responsável conhecidos.

---

## 3. Princípio de rastreabilidade

Toda necessidade de dados deverá possuir rastreabilidade ponta a ponta:

```text
problema de negócio
→ requisito
→ jornada
→ tela
→ componente
→ interação
→ necessidade de dados
→ atributo
→ entidade
→ fonte
→ transformação
→ armazenamento
→ operação de API
→ estado da interface
→ regra de qualidade
→ cenário de teste
```

Não deverão existir:

* campos de interface sem origem definida;
* atributos persistidos sem consumidor ou justificativa;
* respostas de API sem associação a um modelo;
* entidades órfãs;
* dados sensíveis sem classificação;
* transformações sem linhagem;
* dados sintéticos confundidos com dados reais;
* métricas sem fórmula e granularidade definidas.

---

## 4. Fontes de entrada obrigatórias

O agente de dados deverá consultar, quando disponíveis:

```text
specs/
├── ux/
│   └── ui-navigation.md
├── api/
│   ├── api-contract.md
│   └── openapi.yaml
├── product/
│   ├── functional-requirements.md
│   └── non-functional-requirements.md
└── data/
    └── data-spec.md

business/
├── business-case.md
├── business-rules.md
├── personas.md
└── user-journeys.md

architecture/
├── domain-model.md
├── solution-architecture.md
├── authentication-authorization.md
└── integration-architecture.md

artifacts/ux/
├── navigation-graph.json
├── screen-catalog.json
├── interaction-contracts.json
├── ui-state-matrix.json
├── reference-analysis.md
└── ux-traceability-matrix.md

artifacts/engineering/
├── frontend-routes.json
├── backend-operation-requirements.json
└── frontend-backend-integration-map.json
```

Quando alguma entrada não existir, o agente deverá:

1. continuar com as informações disponíveis;
2. registrar a ausência;
3. documentar as premissas adotadas;
4. indicar o nível de confiança;
5. não inventar dados críticos, pessoais, financeiros ou regulatórios.

---

## 5. Relação com `ui-navigation.md`

O `ui-navigation.md` define a experiência. Esta especificação transforma essa experiência em necessidades de dados implementáveis.

Para cada tela, deverão ser identificados:

* dados necessários para a renderização inicial;
* dados exibidos em componentes;
* dados informados pelo usuário;
* dados editáveis;
* dados calculados;
* dados agregados;
* dados condicionados a permissões;
* dados utilizados em filtros;
* dados utilizados em ordenações;
* dados utilizados em buscas;
* dados utilizados em gráficos;
* dados utilizados em decisões;
* dados necessários para estados vazios;
* dados necessários para mensagens de erro;
* dados necessários para auditoria;
* dados que devem ser atualizados em tempo real;
* dados temporários ou persistentes.

Arquivo obrigatório:

```text
artifacts/data/ui-data-requirements.json
```

Estrutura mínima:

```json
{
  "screens": [
    {
      "screenId": "customer-list",
      "frontendRouteId": "ROUTE-FE-006",
      "requirements": [
        {
          "requirementId": "DATA-REQ-001",
          "componentId": "customer-table",
          "interactionIds": [
            "INT-028"
          ],
          "purpose": "Exibir e pesquisar clientes",
          "dataElements": [
            "customer.id",
            "customer.name",
            "customer.status",
            "customer.createdAt"
          ],
          "accessMode": "read",
          "freshness": "near-real-time",
          "paginationRequired": true,
          "filteringRequired": true,
          "sortingRequired": true,
          "sourceStatus": "identified"
        }
      ]
    }
  ]
}
```

---

## 6. Modos de obtenção dos dados

Cada elemento de dados deverá ser classificado por modo de obtenção.

```yaml
acquisition_mode:
  - existing_internal_source
  - existing_external_source
  - user_input
  - product_generated
  - derived
  - reference_data
  - event_generated
  - document_extracted
  - model_generated
  - synthetic_for_testing
```

### 6.1 `existing_internal_source`

Dado já disponível em sistemas internos, bancos, arquivos ou serviços.

Exemplos:

* ERP;
* CRM;
* banco transacional;
* data warehouse;
* planilhas corporativas;
* sistemas legados.

### 6.2 `existing_external_source`

Dado obtido de APIs, parceiros, provedores públicos ou serviços contratados.

### 6.3 `user_input`

Dado informado explicitamente pelo usuário por meio de:

* formulário;
* upload;
* seleção;
* importação;
* configuração;
* confirmação.

### 6.4 `product_generated`

Dado criado pelo próprio produto.

Exemplos:

* identificador;
* timestamp;
* status;
* token interno;
* registro de auditoria;
* resultado de workflow;
* notificação.

### 6.5 `derived`

Dado calculado a partir de outros dados.

Exemplos:

* score;
* total;
* média;
* percentual;
* classificação;
* indicador;
* duração;
* idade calculada;
* status consolidado.

Todo dado derivado deverá possuir fórmula e dependências documentadas.

### 6.6 `reference_data`

Dado controlado utilizado para padronização.

Exemplos:

* países;
* moedas;
* tipos;
* categorias;
* motivos;
* status;
* parâmetros de negócio.

### 6.7 `event_generated`

Dado produzido por ações ou mudanças de estado.

Exemplos:

* cliente criado;
* pagamento aprovado;
* documento processado;
* sessão expirada.

### 6.8 `document_extracted`

Dado extraído de conteúdo não estruturado.

Exemplos:

* PDF;
* imagem;
* contrato;
* currículo;
* laudo;
* formulário digitalizado.

### 6.9 `model_generated`

Dado produzido por modelo estatístico, machine learning ou IA generativa.

Esse dado deverá possuir:

* modelo e versão;
* data de geração;
* entrada utilizada;
* score ou confiança;
* status de revisão;
* distinção entre fato e inferência.

### 6.10 `synthetic_for_testing`

Dado criado exclusivamente para:

* desenvolvimento;
* testes;
* demonstrações;
* mocks;
* treinamento técnico.

Dados sintéticos deverão ser identificados e segregados.

---

## 7. Uso de exemplos de dados fornecidos pelo usuário

Quando o usuário anexar exemplos de dados, o agente deverá:

1. preservar o arquivo original;
2. registrar origem e data de recebimento;
3. identificar o formato;
4. executar profiling;
5. identificar schema;
6. identificar chaves;
7. identificar relacionamentos;
8. detectar dados sensíveis;
9. detectar problemas de qualidade;
10. mapear os campos para o modelo canônico;
11. gerar exemplos válidos para APIs e testes;
12. registrar campos não utilizados;
13. registrar lacunas;
14. registrar premissas.

Formatos possíveis:

```text
CSV
XLSX
JSON
JSONL
XML
Parquet
Avro
SQL
PDF
DOCX
TXT
imagem
payload de API
captura de tela
diagrama
schema existente
```

Arquivo obrigatório:

```text
artifacts/data/source-sample-analysis.json
```

Exemplo:

```yaml
sample:
  id: "SAMPLE-001"
  source_file: "clientes_exemplo.xlsx"
  format: "xlsx"
  received_at: "TODO: timestamp"
  intended_domain: "customers"
  contains_real_data: "TODO: true | false | unknown"
  sensitivity: "public | internal | confidential | restricted"

  profiling:
    row_count: 1500
    column_count: 12
    duplicate_rows: 14
    null_percentage: 3.4
    encoding: "UTF-8"
    detected_primary_key:
      - "customer_id"

  field_mapping:
    - source_field: "Cod Cliente"
      canonical_field: "customer.id"
      transformation: "trim"
      confidence: "high"

    - source_field: "Nome"
      canonical_field: "customer.name"
      transformation: "trim and normalize whitespace"
      confidence: "high"

  quality_issues:
    - rule: "customer.email must be valid"
      affected_records: 31

  unused_fields:
    - "observacao_interna"

  assumptions:
    - "Cada customer_id representa um cliente único."
```

### 7.1 Regras para dados anexados

O agente não deverá:

* presumir que o exemplo representa todos os casos;
* presumir que o nome da coluna é semanticamente correto;
* copiar dados reais para fixtures sem anonimização;
* alterar o arquivo original;
* remover campos sem registrar a decisão;
* inferir consentimento para uso em produção;
* utilizar exemplos como única definição do domínio.

---

## 8. Dados ausentes e geração de dados

Quando um dado necessário à navegação não existir, o agente deverá classificá-lo.

```yaml
missing_data_resolution:
  - request_from_user
  - collect_during_product_usage
  - obtain_from_external_source
  - derive_from_existing_data
  - create_reference_dataset
  - generate_synthetic_dataset
  - remove_or_redesign_requirement
```

### 8.1 Dados reais de produção

Dados reais não deverão ser fabricados apenas para completar uma tela.

Quando um dado real não existir, deverá ser definido um processo para:

* coleta;
* cadastro;
* integração;
* cálculo;
* aprovação;
* enriquecimento;
* validação.

### 8.2 Dados de referência

O agente poderá criar datasets de referência quando:

* forem necessários ao funcionamento do sistema;
* possuírem fonte confiável;
* possuírem responsável;
* possuírem versionamento;
* possuírem regra de atualização.

### 8.3 Dados sintéticos

O agente poderá gerar dados sintéticos para desenvolvimento e testes.

Arquivo obrigatório:

```text
artifacts/data/synthetic-data-specification.yaml
```

Exemplo:

```yaml
synthetic_dataset:
  id: "SYNTH-CUSTOMERS-001"
  entity: "Customer"
  purpose:
    - "frontend-development"
    - "contract-testing"
    - "demonstration"
  record_count: 500
  random_seed: 42017
  locale: "pt_BR"

  distributions:
    status:
      ACTIVE: 0.70
      INACTIVE: 0.20
      PENDING: 0.10

  constraints:
    - "customer.id must be unique"
    - "customer.email must be unique when present"
    - "createdAt must not be in the future"

  edge_cases:
    - "name at maximum supported length"
    - "record without optional phone"
    - "inactive customer"
    - "unicode characters"

  labeling:
    synthetic: true
```

A geração deverá ser:

* reproduzível;
* determinística quando necessário;
* aderente aos schemas;
* aderente às regras de negócio;
* livre de dados pessoais reais;
* capaz de representar casos normais e extremos.

---

## 9. Catálogo de fontes

Arquivo obrigatório:

```text
specs/data/source-registry.yaml
```

Estrutura:

```yaml
sources:
  - source_id: "SRC-ERP-001"
    name: "TODO: nome_da_fonte"
    category: "internal | external | user | generated"
    type: "database | api | file | stream | document | manual"
    owner: "TODO: responsavel"
    system_of_record: true

    connection:
      environment: "local | on-premises | cloud | hybrid"
      protocol: "TODO: jdbc | https | sftp | filesystem | kafka"
      location: "TODO: referencia_segura"

    data_domains:
      - "customers"
      - "orders"

    refresh:
      mode: "batch | streaming | on-demand | manual"
      frequency: "TODO: frequencia"
      expected_latency: "TODO: latencia"

    security:
      classification: "internal"
      authentication: "TODO: metodo"
      encryption_in_transit: true
      encryption_at_rest: true

    quality:
      reliability: "high | medium | low"
      known_issues:
        - "TODO: problema"

    retention:
      source_retention_days: "TODO: dias"
```

Credenciais, tokens e segredos não deverão ser armazenados nesse arquivo.

---

## 10. Classificação das estruturas de dados

Os dados do projeto deverão ser classificados em:

### 10.1 Estruturados

Exemplos:

* entidades relacionais;
* tabelas;
* payloads JSON;
* catálogos;
* registros de eventos.

### 10.2 Semiestruturados

Exemplos:

* JSON variável;
* XML;
* logs;
* eventos;
* metadados;
* respostas de terceiros.

### 10.3 Não estruturados

Exemplos:

* documentos;
* imagens;
* áudio;
* vídeo;
* mensagens;
* textos livres.

### 10.4 Dados vetoriais

Exemplos:

* embeddings de documentos;
* embeddings de imagens;
* representações semânticas;
* índices para busca por similaridade.

### 10.5 Dados analíticos

Exemplos:

* fatos;
* dimensões;
* snapshots;
* agregações;
* métricas;
* features;
* datasets de treinamento.

---

## 11. Modelo conceitual de domínio

O modelo conceitual deverá descrever os principais conceitos do negócio, sem dependência de tecnologia.

Arquivo obrigatório:

```text
specs/data/conceptual-data-model.md
```

Para cada entidade:

```yaml
conceptual_entity:
  id: "customer"
  name: "Customer"
  description: "Representa uma pessoa ou organização atendida pelo produto."
  aggregate_root: true
  owner_domain: "customer-management"

  business_identifiers:
    - "customerId"

  relationships:
    - target: "Order"
      type: "one-to-many"
      description: "Um cliente pode possuir vários pedidos."

  lifecycle:
    initial_state: "PENDING"
    allowed_states:
      - "PENDING"
      - "ACTIVE"
      - "INACTIVE"

  business_rules:
    - "BR-CUSTOMER-001"
```

---

## 12. Catálogo de entidades e atributos

Arquivo obrigatório:

```text
specs/data/entity-catalog.yaml
```

Exemplo:

```yaml
entities:
  - entity_id: "customer"
    physical_name: "customers"
    description: "Cadastro canônico de clientes."
    domain: "customer-management"
    aggregate_root: true
    system_of_record: "application-database"

    keys:
      primary_key:
        - "id"
      natural_keys:
        - "externalReference"

    attributes:
      - name: "id"
        business_name: "Identificador do cliente"
        type: "uuid"
        nullable: false
        generated: true
        acquisition_mode: "product_generated"
        sensitivity: "internal"
        read_only: true

      - name: "name"
        business_name: "Nome"
        type: "string"
        nullable: false
        min_length: 1
        max_length: 200
        acquisition_mode: "user_input"
        sensitivity: "personal"
        searchable: true
        sortable: true

      - name: "email"
        business_name: "E-mail"
        type: "string"
        format: "email"
        nullable: true
        acquisition_mode: "user_input"
        sensitivity: "personal"
        masking_rule: "partial-email-mask"

      - name: "status"
        business_name: "Status"
        type: "enum"
        nullable: false
        allowed_values:
          - "PENDING"
          - "ACTIVE"
          - "INACTIVE"
        acquisition_mode: "product_generated"
        filterable: true

      - name: "createdAt"
        business_name: "Data de criação"
        type: "datetime"
        timezone: "UTC"
        nullable: false
        acquisition_mode: "product_generated"
        read_only: true
        sortable: true
```

### 12.1 Informações obrigatórias por atributo

Cada atributo deverá definir, quando aplicável:

* nome técnico;
* nome de negócio;
* descrição;
* tipo lógico;
* tipo físico;
* tamanho;
* formato;
* nulabilidade;
* obrigatoriedade;
* default;
* regra de geração;
* origem;
* sensibilidade;
* validação;
* unicidade;
* pesquisabilidade;
* filtrabilidade;
* ordenação;
* possibilidade de atualização;
* regra de mascaramento;
* retenção;
* consumidores;
* correspondência com campos da API;
* correspondência com componentes da UI.

---

## 13. Dicionário de dados

Arquivo obrigatório:

```text
specs/data/data-dictionary.md
```

| Domínio   | Entidade | Atributo | Definição de negócio              | Tipo   | Obrigatório | Sensibilidade | Fonte   |
| --------- | -------- | -------- | --------------------------------- | ------ | ----------- | ------------- | ------- |
| Customers | Customer | `id`     | Identificador imutável do cliente | UUID   | Sim         | Interno       | Produto |
| Customers | Customer | `name`   | Nome oficial do cliente           | String | Sim         | Pessoal       | Usuário |
| Customers | Customer | `status` | Estado atual do cadastro          | Enum   | Sim         | Interno       | Produto |

Definições não deverão ser circulares, como “status é o status do cliente”.

---

## 14. Modelo lógico transacional

O modelo transacional deverá priorizar:

* integridade;
* consistência;
* isolamento;
* normalização adequada;
* clareza de domínio;
* restrições explícitas;
* evolução controlada.

A terceira forma normal deverá ser utilizada como referência, não como regra absoluta.

Denormalizações somente deverão ser aplicadas com justificativa documentada.

Arquivo obrigatório:

```text
specs/data/logical-transactional-model.md
```

Para cada tabela ou coleção, definir:

* chave primária;
* chaves estrangeiras;
* índices;
* restrições;
* unicidade;
* valores default;
* soft delete ou hard delete;
* auditoria;
* versionamento;
* multi-tenancy;
* estratégia de concorrência.

Exemplo:

```yaml
table:
  name: "customers"
  primary_key:
    - "id"

  foreign_keys: []

  unique_constraints:
    - name: "uq_customers_external_reference"
      columns:
        - "external_reference"

  indexes:
    - name: "idx_customers_status_created_at"
      columns:
        - "status"
        - "created_at"

  lifecycle:
    deletion_strategy: "soft-delete"
    version_column: "version"

  tenancy:
    tenant_scoped: true
    tenant_column: "tenant_id"
```

---

## 15. Modelo físico

O modelo físico deverá considerar a tecnologia selecionada.

Arquivo obrigatório:

```text
specs/data/physical-data-model.yaml
```

Definir:

* banco ou tecnologia;
* schemas;
* tabelas;
* colunas;
* tipos físicos;
* índices;
* particionamento;
* distribuição;
* compressão;
* constraints;
* sequences;
* estratégias de migração;
* limites de armazenamento;
* configuração por ambiente.

O modelo físico não deverá ser exposto diretamente como contrato público de API.

---

## 16. Persistência por tipo de dado

Cada conjunto de dados deverá possuir uma tecnologia de persistência justificada.

```yaml
storage_profile:
  transactional:
    technology: "TODO: PostgreSQL | SQL Server | MySQL | document database"
    purpose: "Operações transacionais e consistência"

  analytical:
    technology: "TODO: warehouse | lakehouse | relational analytical store"
    purpose: "Relatórios, métricas e análises"

  object_storage:
    technology: "TODO: object storage | filesystem"
    purpose: "Documentos, imagens e arquivos"

  vector:
    technology: "TODO: vector database"
    purpose: "Busca semântica e recuperação contextual"

  cache:
    technology: "TODO: Redis | memory cache"
    purpose: "Redução de latência e dados temporários"

  event_store:
    technology: "TODO: stream | queue | event store"
    purpose: "Eventos e integração assíncrona"
```

Não utilizar múltiplas tecnologias sem necessidade clara.

---

## 17. Modelo analítico

Quando houver necessidades analíticas, deverão ser definidos:

* fatos;
* dimensões;
* granularidade;
* métricas;
* periodicidade;
* histórico;
* dimensões lentamente mutáveis;
* snapshots;
* regras de agregação;
* reconciliação com a origem.

Arquivo obrigatório:

```text
specs/data/analytical-model.md
```

Exemplo:

```yaml
fact:
  name: "fact_customer_interaction"
  grain: "Uma linha por interação realizada por cliente"
  measures:
    - "interactionCount"
    - "durationSeconds"
  dimensions:
    - "dimCustomer"
    - "dimDate"
    - "dimChannel"
    - "dimInteractionType"
```

### 17.1 Métricas

Toda métrica deverá possuir:

```yaml
metric:
  id: "active_customer_count"
  business_name: "Quantidade de clientes ativos"
  description: "Número de clientes com status ACTIVE na data de referência."
  formula: "COUNT(DISTINCT customer_id)"
  filters:
    - "status = 'ACTIVE'"
  grain: "daily"
  owner: "TODO: responsavel"
  source_entities:
    - "Customer"
  consumers:
    - "management-dashboard"
```

---

## 18. Documentos e dados não estruturados

Para cada tipo de documento:

```yaml
document_type:
  id: "customer-document"
  supported_formats:
    - "pdf"
    - "png"
    - "jpg"

  metadata:
    - "documentId"
    - "customerId"
    - "fileName"
    - "mediaType"
    - "sizeBytes"
    - "checksum"
    - "uploadedAt"
    - "classification"

  storage:
    content_store: "TODO: object_storage"
    metadata_store: "TODO: relational_database"

  processing:
    virus_scan: true
    text_extraction: true
    ocr: "conditional"
    language_detection: true
    classification: true

  retention:
    policy_id: "RET-DOC-001"
```

O conteúdo binário não deverá ser armazenado em banco relacional sem justificativa.

---

## 19. Pipeline para documentos, chunking e embeddings

O fluxo para RAG ou busca semântica deverá ser separado do ETL transacional.

```text
ingestão
→ validação
→ armazenamento do original
→ extração de texto
→ normalização
→ segmentação
→ enriquecimento de metadados
→ geração de embeddings
→ indexação vetorial
→ validação
→ disponibilização
```

### 19.1 Especificação de chunking

```yaml
chunking:
  strategy: "semantic | recursive | structural | fixed"
  target_size_tokens: "TODO: quantidade"
  overlap_tokens: "TODO: quantidade"
  preserve_boundaries:
    - "sections"
    - "paragraphs"
    - "tables"
  minimum_chunk_size: "TODO: quantidade"
  maximum_chunk_size: "TODO: quantidade"
```

### 19.2 Metadados mínimos dos chunks

```yaml
chunk_metadata:
  required:
    - "chunkId"
    - "documentId"
    - "source"
    - "documentType"
    - "version"
    - "createdAt"
    - "contentHash"
    - "chunkIndex"
    - "language"
    - "sensitivity"
    - "allowedAgents"
    - "projectId"
```

### 19.3 Embeddings

```yaml
embedding:
  model: "TODO: modelo"
  model_version: "TODO: versao"
  dimensions: "TODO: dimensoes"
  generated_at: "TODO: timestamp"
  normalization: "TODO: regra"
  reindex_policy: "TODO: politica"
```

A troca de modelo de embeddings deverá considerar reindexação e compatibilidade das coleções.

---

## 20. Processos de ingestão, ETL e ELT

Cada pipeline deverá possuir especificação própria.

Arquivo obrigatório:

```text
specs/data/pipeline-catalog.yaml
```

Exemplo:

```yaml
pipelines:
  - pipeline_id: "PIPE-CUSTOMER-001"
    name: "Customer synchronization"
    purpose: "Sincronizar clientes do ERP com o modelo canônico."

    source:
      source_id: "SRC-ERP-001"
      extraction_mode: "incremental"
      watermark_field: "updated_at"

    stages:
      - "extract"
      - "validate"
      - "standardize"
      - "deduplicate"
      - "map"
      - "load"
      - "reconcile"

    destination:
      entity: "Customer"
      load_strategy: "upsert"

    schedule:
      mode: "batch"
      frequency: "every 15 minutes"

    quality_gates:
      - "DQ-CUSTOMER-001"
      - "DQ-CUSTOMER-002"

    failure_handling:
      retries: 3
      dead_letter: true
      alert_owner: "TODO: responsavel"
```

### 20.1 Requisitos por pipeline

Cada pipeline deverá definir:

* origem;
* destino;
* frequência;
* latência;
* volume;
* schema;
* estratégia de carga;
* chave incremental;
* deduplicação;
* reconciliação;
* reprocessamento;
* retry;
* dead-letter;
* observabilidade;
* qualidade;
* segurança;
* retenção;
* lineage.

---

## 21. Contratos de dados

Cada produtor deverá publicar um contrato para seus consumidores.

Arquivo obrigatório:

```text
specs/data/data-contracts/
```

Exemplo:

```yaml
data_contract:
  id: "DC-CUSTOMER-001"
  name: "Customer canonical contract"
  version: "1.0.0"
  owner: "customer-domain"
  consumers:
    - "customer-api"
    - "analytics-platform"
    - "notification-service"

  schema:
    entity: "Customer"
    compatibility: "backward"

  service_levels:
    availability: "99.9%"
    freshness: "15 minutes"
    maximum_delay: "30 minutes"

  quality:
    completeness:
      customer_id: "100%"
      name: "99.9%"
    uniqueness:
      customer_id: "100%"

  security:
    classification: "confidential"
    permitted_purposes:
      - "customer-service"
      - "operational-analytics"
```

---

## 22. Qualidade de dados

A qualidade deverá ser especificada por regra, e não apenas por uma declaração genérica de SLA.

Dimensões mínimas:

* completude;
* validade;
* unicidade;
* consistência;
* precisão;
* atualidade;
* integridade;
* conformidade;
* rastreabilidade.

Arquivo obrigatório:

```text
specs/data/data-quality-rules.yaml
```

Exemplo:

```yaml
rules:
  - rule_id: "DQ-CUSTOMER-001"
    entity: "Customer"
    attribute: "id"
    dimension: "uniqueness"
    expression: "COUNT(id) = COUNT(DISTINCT id)"
    severity: "critical"
    threshold: "100%"
    blocking: true
    owner: "TODO: responsavel"

  - rule_id: "DQ-CUSTOMER-002"
    entity: "Customer"
    attribute: "email"
    dimension: "validity"
    expression: "email is null or matches approved email pattern"
    severity: "medium"
    threshold: "99%"
    blocking: false
```

### 22.1 Tratamento de violações

Cada regra deverá definir:

* severidade;
* threshold;
* bloqueio ou alerta;
* quarentena;
* correção automática;
* correção manual;
* responsável;
* prazo;
* impacto sobre a UI;
* impacto sobre a API.

Dados inválidos não deverão ser silenciosamente descartados.

---

## 23. Linhagem

A linhagem deverá permitir identificar:

```text
fonte
→ campo de origem
→ transformação
→ atributo canônico
→ tabela ou coleção
→ operação de API
→ tela
→ relatório ou modelo
```

Arquivo obrigatório:

```text
artifacts/data/data-lineage.json
```

Exemplo:

```json
{
  "lineage": [
    {
      "target": "customer.email",
      "source": "SRC-ERP-001.CLIENT.EMAIL_ADDRESS",
      "transformations": [
        "trim",
        "lowercase",
        "validate-email"
      ],
      "storage": "application.customers.email",
      "apiFields": [
        "Customer.email"
      ],
      "screenComponents": [
        "customer-detail.email"
      ]
    }
  ]
}
```

---

## 24. Governança e ownership

Cada domínio, entidade, métrica e dataset deverá possuir responsáveis.

```yaml
ownership:
  business_owner: "TODO: responsavel_negocio"
  data_owner: "TODO: responsavel_dado"
  data_steward: "TODO: responsavel_qualidade"
  technical_owner: "TODO: responsavel_tecnico"
  security_owner: "TODO: responsavel_seguranca"
```

Deverão ser definidos:

* processo de criação;
* processo de alteração;
* aprovação;
* versionamento;
* comunicação de mudança;
* depreciação;
* exclusão;
* gestão de incidentes.

---

## 25. Classificação de dados

Todo atributo deverá ser classificado.

```yaml
data_classification:
  - public
  - internal
  - confidential
  - restricted
```

Também deverá indicar categorias específicas:

```yaml
sensitivity_category:
  - personal_data
  - sensitive_personal_data
  - financial_data
  - authentication_data
  - health_data
  - legal_data
  - proprietary_data
  - operational_data
```

Dados não classificados deverão ser tratados como `confidential` até revisão.

---

## 26. Privacidade e proteção de dados

A especificação deverá considerar, conforme jurisdição e escopo:

* finalidade;
* base legal;
* minimização;
* consentimento;
* transparência;
* retenção;
* anonimização;
* pseudonimização;
* mascaramento;
* exclusão;
* portabilidade;
* correção;
* acesso;
* auditoria;
* transferência internacional;
* compartilhamento com terceiros.

Arquivo obrigatório:

```text
specs/data/privacy-data-register.yaml
```

Exemplo:

```yaml
personal_data:
  - entity: "Customer"
    attribute: "email"
    purpose: "Comunicação relacionada à conta"
    legal_basis: "TODO: base_legal"
    retention_policy: "RET-CUSTOMER-002"
    masking_rule: "MASK-EMAIL-001"
    access_roles:
      - "customer-support"
      - "customer-administrator"
    exposed_in_logs: false
    used_for_model_training: false
```

---

## 27. Mascaramento, anonimização e pseudonimização

Para cada dado protegido, definir:

```yaml
protection_rule:
  id: "MASK-EMAIL-001"
  attribute: "Customer.email"
  technique: "masking"
  display_example: "r*****@example.com"
  applicable_environments:
    - "development"
    - "testing"
    - "support"
  privileged_roles:
    - "privacy-administrator"
```

Ambientes de desenvolvimento e teste não deverão utilizar dados pessoais reais sem aprovação e proteção formal.

---

## 28. Retenção e descarte

Arquivo obrigatório:

```text
specs/data/retention-policy.yaml
```

Exemplo:

```yaml
retention_policies:
  - policy_id: "RET-CUSTOMER-001"
    data_scope:
      - "Customer"
    retention_period: "TODO: periodo"
    retention_start: "TODO: evento_inicial"
    legal_hold_supported: true
    disposal_method: "secure-delete"
    archive_before_disposal: false
    owner: "TODO: responsavel"
```

Deverão ser considerados:

* dados ativos;
* dados inativos;
* backups;
* logs;
* documentos;
* vetores;
* caches;
* datasets analíticos;
* fixtures;
* dados de auditoria.

Excluir o registro transacional sem remover cópias derivadas não constitui descarte completo.

---

## 29. Segurança de acesso

O acesso deverá aplicar:

* menor privilégio;
* segregação de funções;
* autorização por domínio;
* autorização por entidade;
* autorização por atributo, quando necessário;
* segregação por tenant;
* criptografia em trânsito;
* criptografia em repouso;
* rotação de credenciais;
* gestão de segredos;
* auditoria;
* acesso emergencial controlado.

O frontend não deverá receber atributos que não possa exibir ou utilizar.

Ocultar um campo na interface não substitui a filtragem no backend.

---

## 30. Auditoria de dados

Operações críticas deverão registrar:

```yaml
audit_event:
  event_id: "TODO: identificador"
  actor_id: "TODO: identidade"
  actor_type: "user | service | agent"
  action: "TODO: acao"
  entity_type: "TODO: entidade"
  entity_id: "TODO: identificador_entidade"
  changed_fields:
    - "TODO: campo"
  occurred_at: "TODO: timestamp_utc"
  result: "success | failure"
  correlation_id: "TODO: correlation_id"
```

Não armazenar segredos ou valores sensíveis completos em logs de auditoria.

---

## 31. Eventos e integração assíncrona

Eventos deverão possuir contratos versionados.

Arquivo obrigatório:

```text
specs/data/event-catalog.yaml
```

Exemplo:

```yaml
events:
  - event_id: "customer.created"
    version: "1.0.0"
    producer: "customer-service"
    description: "Emitido após a criação bem-sucedida de um cliente."

    payload:
      schema: "CustomerCreatedEvent"

    metadata:
      required:
        - "eventId"
        - "eventType"
        - "eventVersion"
        - "occurredAt"
        - "correlationId"
        - "producer"

    delivery:
      semantic: "at-least-once"
      ordering: "per-customer"
      idempotency_required: true
```

Consumidores deverão ser tolerantes a duplicidade conforme a semântica definida.

---

## 32. Relação com o contrato de API

O modelo de dados deverá apoiar o contrato de API sem expor diretamente a persistência.

Para cada campo da API, deverá existir um mapeamento:

```text
campo da API
→ atributo canônico
→ transformação
→ origem
→ regra de autorização
→ regra de mascaramento
```

Arquivo obrigatório:

```text
artifacts/data/api-data-mapping.json
```

Exemplo:

```json
{
  "operations": [
    {
      "operationId": "getCustomer",
      "responseSchema": "CustomerDetail",
      "mappings": [
        {
          "apiField": "id",
          "dataAttribute": "Customer.id",
          "transformation": null
        },
        {
          "apiField": "displayName",
          "dataAttribute": "Customer.name",
          "transformation": "trim"
        }
      ]
    }
  ]
}
```

### 32.1 Regras

O modelo de resposta da API poderá:

* agregar várias entidades;
* omitir atributos internos;
* transformar nomes;
* aplicar mascaramento;
* apresentar campos derivados;
* adaptar estruturas para o consumidor.

A API não deverá:

* retornar tabelas diretamente;
* expor chaves internas desnecessárias;
* devolver dados não autorizados;
* reutilizar modelos de persistência como contratos públicos sem avaliação.

---

## 33. Necessidades de rotas e operações de backend

O agente de dados deverá fornecer ao agente de API e backend os requisitos necessários para acesso e manipulação dos dados.

Arquivo obrigatório:

```text
artifacts/data/backend-data-operation-requirements.json
```

Exemplo:

```json
{
  "operations": [
    {
      "requirementId": "DATA-OP-001",
      "screenIds": [
        "customer-list"
      ],
      "interactionIds": [
        "INT-028"
      ],
      "purpose": "Pesquisar clientes com paginação e filtros",
      "accessMode": "read",
      "entities": [
        "Customer"
      ],
      "requiredAttributes": [
        "Customer.id",
        "Customer.name",
        "Customer.status",
        "Customer.createdAt"
      ],
      "filters": [
        "Customer.status",
        "Customer.name"
      ],
      "sorting": [
        "Customer.name",
        "Customer.createdAt"
      ],
      "pagination": "offset",
      "authorization": [
        "customer:read"
      ],
      "freshness": "near-real-time",
      "suggestedOperationId": "searchCustomers",
      "suggestedMethod": "GET",
      "suggestedPath": "/api/v1/customers"
    }
  ]
}
```

O agente de dados poderá sugerir uma operação, mas o desenho definitivo da API continuará sob responsabilidade do agente de design de API.

---

## 34. Mapa frontend, API e dados

Arquivo obrigatório:

```text
artifacts/data/frontend-api-data-traceability.json
```

Exemplo:

```json
{
  "mappings": [
    {
      "screenId": "customer-detail",
      "componentId": "customer-summary",
      "interactionId": "INT-031",
      "frontendRouteId": "ROUTE-FE-007",
      "operationId": "getCustomer",
      "apiSchema": "CustomerDetail",
      "entities": [
        "Customer"
      ],
      "attributes": [
        "Customer.id",
        "Customer.name",
        "Customer.email",
        "Customer.status"
      ],
      "sourceIds": [
        "SRC-APP-DB-001"
      ],
      "qualityRules": [
        "DQ-CUSTOMER-001",
        "DQ-CUSTOMER-002"
      ]
    }
  ]
}
```

---

## 35. Performance e capacidade

Para cada entidade, dataset ou operação de dados, definir:

```yaml
capacity:
  current_volume: "TODO: quantidade"
  expected_volume_12_months: "TODO: quantidade"
  annual_growth_rate: "TODO: percentual"
  average_record_size_bytes: "TODO: tamanho"
  read_transactions_per_second: "TODO: taxa"
  write_transactions_per_second: "TODO: taxa"
  peak_multiplier: "TODO: fator"
  retention_period: "TODO: periodo"
```

Também deverão ser consideradas:

* cardinalidade;
* seletividade;
* padrões de consulta;
* necessidade de índices;
* particionamento;
* arquivamento;
* replicação;
* cache;
* batch windows;
* tempo de resposta esperado pela UI.

---

## 36. Disponibilidade, atualidade e SLAs

Cada conjunto de dados deverá definir:

```yaml
service_level:
  availability: "TODO: percentual"
  freshness: "TODO: tempo"
  maximum_staleness: "TODO: tempo"
  recovery_time_objective: "TODO: RTO"
  recovery_point_objective: "TODO: RPO"
  support_window: "TODO: janela"
```

A interface deverá conhecer o comportamento quando os dados estiverem:

* atrasados;
* incompletos;
* indisponíveis;
* parcialmente carregados;
* desatualizados;
* em processo de sincronização.

---

## 37. Ambientes

```yaml
environments:
  development:
    real_personal_data_allowed: false
    synthetic_data: true

  testing:
    real_personal_data_allowed: false
    synthetic_or_anonymized_data: true

  staging:
    production_like_schema: true
    masked_data_only: true

  production:
    real_data: true
    strict_access_control: true
```

Migrações e schemas deverão permanecer consistentes entre ambientes.

---

## 38. Seed data, fixtures e mocks

Arquivo obrigatório:

```text
data/
├── seeds/
├── fixtures/
├── mocks/
└── reference/
```

### 38.1 Seeds

Utilizados para dados necessários ao funcionamento:

* roles;
* permissões;
* status;
* categorias;
* configurações padrão.

### 38.2 Fixtures

Utilizadas em testes automatizados.

Cada fixture deverá declarar:

* cenário;
* entidades;
* dependências;
* resultado esperado;
* limpeza;
* classificação como sintética.

### 38.3 Mocks

Utilizados para frontend, API e integrações ainda não disponíveis.

Mocks deverão ser válidos contra:

* OpenAPI;
* JSON Schema;
* contratos de dados;
* regras de domínio.

### 38.4 Casos mínimos

As massas deverão incluir:

* registro válido mínimo;
* registro completo;
* campos opcionais ausentes;
* valores nos limites;
* caracteres internacionais;
* lista vazia;
* grande volume;
* duplicidade;
* conflito;
* dado desatualizado;
* permissão insuficiente;
* dado sinteticamente inconsistente para testes negativos.

---

## 39. Migrações e evolução de schema

Toda alteração deverá possuir:

* identificador;
* descrição;
* motivação;
* impacto;
* estratégia de migração;
* estratégia de rollback;
* compatibilidade;
* validação;
* data;
* responsável.

Arquivo obrigatório:

```text
specs/data/schema-changelog.md
```

Mudanças incompatíveis deverão considerar:

* consumidores existentes;
* APIs;
* eventos;
* pipelines;
* relatórios;
* modelos;
* índices vetoriais;
* fixtures;
* dados históricos.

Não remover um campo imediatamente após deixar de ser usado por uma tela.

---

## 40. Reconciliação

Dados integrados deverão possuir regras de reconciliação.

Exemplo:

```yaml
reconciliation:
  id: "REC-CUSTOMER-001"
  source: "SRC-ERP-001"
  target: "Customer"
  frequency: "daily"
  checks:
    - "record_count"
    - "key_coverage"
    - "status_distribution"
    - "updated_record_count"
  tolerance:
    record_count_difference: "0.1%"
  owner: "TODO: responsavel"
```

---

## 41. Observabilidade de dados

Monitorar:

* volume;
* latência;
* freshness;
* falhas;
* retries;
* duplicidades;
* nulls;
* schema drift;
* violações de qualidade;
* registros em quarentena;
* tempo de processamento;
* custo;
* utilização;
* erros de integração;
* reindexações;
* falhas de embeddings.

Todo pipeline deverá possuir:

* logs estruturados;
* métricas;
* tracing ou correlação;
* alertas;
* runbook;
* responsável.

---

## 42. Artefatos obrigatórios

```text
specs/data/
├── data-spec.md
├── conceptual-data-model.md
├── logical-transactional-model.md
├── physical-data-model.yaml
├── analytical-model.md
├── data-dictionary.md
├── entity-catalog.yaml
├── source-registry.yaml
├── pipeline-catalog.yaml
├── data-quality-rules.yaml
├── event-catalog.yaml
├── privacy-data-register.yaml
├── retention-policy.yaml
├── schema-changelog.md
├── synthetic-data-specification.yaml
└── data-contracts/

artifacts/data/
├── ui-data-requirements.json
├── source-sample-analysis.json
├── api-data-mapping.json
├── backend-data-operation-requirements.json
├── frontend-api-data-traceability.json
├── data-lineage.json
├── data-profile-report.json
└── data-gap-analysis.md

data/
├── raw-samples/
├── normalized-samples/
├── reference/
├── seeds/
├── fixtures/
├── mocks/
└── synthetic/
```

---

## 43. Responsabilidades dos agentes

### Agente 03 — UX/UI Designer

Deverá fornecer:

* telas;
* componentes;
* estados;
* interações;
* filtros;
* buscas;
* ordenações;
* campos;
* mensagens;
* requisitos de atualização;
* permissões percebidas.

Não deverá inventar estruturas físicas de banco.

### Arquiteto de Dados

Responsável por:

* levantar necessidades de dados;
* analisar amostras;
* identificar fontes;
* modelar entidades;
* definir contratos de dados;
* definir qualidade;
* definir linhagem;
* definir persistência;
* definir proteção;
* definir retenção;
* definir dados sintéticos;
* manter rastreabilidade.

### Agente de Design de API

Deverá:

* consumir os requisitos de operações de dados;
* mapear atributos para schemas;
* evitar exposição do modelo físico;
* definir operações e respostas;
* registrar transformações;
* garantir compatibilidade.

### Agente de Backend

Deverá:

* implementar o modelo físico aprovado;
* criar migrações;
* aplicar constraints;
* implementar consultas;
* implementar persistência;
* implementar validações;
* aplicar autorização;
* aplicar mascaramento;
* manter auditoria;
* evitar divergência entre código e schema.

### Agente de Integração

Deverá:

* implementar pipelines;
* integrar fontes;
* validar schemas;
* tratar falhas;
* implementar idempotência;
* implementar reconciliação;
* manter lineage;
* monitorar qualidade.

### Agente de IA

Deverá:

* documentar datasets;
* documentar features;
* documentar modelos;
* registrar versões;
* separar fato de inferência;
* implementar chunking;
* implementar embeddings;
* controlar metadados;
* impedir acesso não autorizado ao conteúdo vetorial.

### Agente de QA

Deverá:

* validar schemas;
* validar qualidade;
* validar migrações;
* gerar massas;
* testar casos extremos;
* testar anonimização;
* testar autorização;
* testar reconciliação;
* testar rastreabilidade.

### Agente de Segurança e Privacidade

Deverá revisar:

* classificação;
* finalidade;
* acesso;
* criptografia;
* mascaramento;
* retenção;
* logs;
* transferência;
* dados de terceiros;
* dados utilizados por modelos.

---

## 44. Critérios de aceite

A especificação somente poderá receber status `approved` quando:

* [ ] todas as telas possuem requisitos de dados identificados;
* [ ] todos os componentes que exibem dados possuem origem;
* [ ] todos os campos de formulário possuem destino;
* [ ] todos os dados ausentes possuem estratégia de obtenção;
* [ ] exemplos anexados foram analisados;
* [ ] campos das amostras foram mapeados;
* [ ] dados sensíveis foram identificados;
* [ ] dados sintéticos estão claramente identificados;
* [ ] entidades possuem definição de negócio;
* [ ] atributos possuem tipos e nulabilidade;
* [ ] chaves e relacionamentos estão definidos;
* [ ] regras de integridade estão definidas;
* [ ] modelo lógico está aprovado;
* [ ] modelo físico está especificado;
* [ ] necessidades analíticas foram avaliadas;
* [ ] dados não estruturados foram modelados;
* [ ] estratégia de chunking foi definida, quando aplicável;
* [ ] metadados de embeddings foram definidos, quando aplicável;
* [ ] fontes possuem ownership;
* [ ] pipelines possuem origem, destino e tratamento de falhas;
* [ ] regras de qualidade possuem thresholds;
* [ ] linhagem está completa;
* [ ] retenção está definida;
* [ ] mascaramento está definido;
* [ ] autorização de dados está definida;
* [ ] operações necessárias ao backend foram especificadas;
* [ ] campos da API estão mapeados para o modelo canônico;
* [ ] fixtures e mocks são válidos contra os schemas;
* [ ] migrações possuem rollback ou estratégia de recuperação;
* [ ] SLAs de disponibilidade e atualidade estão definidos;
* [ ] não existem entidades órfãs;
* [ ] não existem atributos sem finalidade;
* [ ] não existem telas com dados sem origem;
* [ ] não existem campos de API sem mapeamento;
* [ ] testes de qualidade foram executados.

---

## 45. Definition of Done

A especificação de dados será considerada concluída quando existir uma correspondência explícita entre:

```text
necessidade de negócio
→ requisito
→ jornada
→ tela
→ componente
→ dado
→ atributo
→ entidade
→ fonte ou processo de criação
→ transformação
→ armazenamento
→ operação de API
→ resposta
→ estado de interface
→ qualidade
→ segurança
→ teste
```

Quando qualquer elo obrigatório estiver ausente, a especificação deverá permanecer como:

```text
under_review
```

---

## 46. Restrições

Os agentes não deverão:

* criar dados reais fictícios para preencher telas;
* tratar dados sintéticos como verdade de produção;
* modelar o banco diretamente a partir do layout;
* expor tabelas diretamente pela API;
* armazenar dados sem finalidade;
* coletar dados que não sejam necessários;
* utilizar dados pessoais reais em desenvolvimento sem autorização;
* omitir nulabilidade;
* omitir timezone;
* omitir unidade ou moeda;
* criar métricas sem fórmula;
* criar embeddings sem metadados;
* gerar chunks sem vínculo com o documento original;
* alterar schemas sem migração;
* alterar contratos sem versionamento;
* apagar dados sem considerar derivados e backups;
* copiar dados anexados para fixtures sem proteção;
* declarar a entrega concluída sem validar o fluxo completo entre UI, API e persistência.

---

## 47. Resultado esperado

Ao final, o projeto deverá possuir:

1. necessidades de dados derivadas de todas as telas e interações;
2. estratégia para obter ou criar cada dado necessário;
3. exemplos do usuário incorporados ao modelo com rastreabilidade;
4. modelo conceitual, lógico e físico;
5. catálogo de entidades e atributos;
6. contratos de dados versionados;
7. mapeamento entre dados, APIs e componentes da interface;
8. requisitos de operações para backend e integração;
9. fontes, pipelines e transformações documentados;
10. regras mensuráveis de qualidade;
11. linhagem ponta a ponta;
12. governança, ownership e privacidade;
13. políticas de retenção e descarte;
14. datasets sintéticos reproduzíveis;
15. seeds, fixtures e mocks válidos;
16. suporte a dados estruturados, não estruturados, analíticos e vetoriais;
17. rastreabilidade completa entre UX, API, backend e armazenamento.

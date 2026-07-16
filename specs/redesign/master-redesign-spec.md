# Especificação Mestre de Redesenho e Adequação Executável — Desenvolve-AI

> **Tipo:** especificação de execução para Claude Code  
> **Status inicial:** `draft`  
> **Objetivo:** redesenhar o projeto a partir de todos os templates Markdown existentes em `specs/templates`, preservar requisitos válidos, eliminar divergências entre artefatos e entregar a solução executável, testada e documentada.  
> **Princípio central:** nenhuma alteração é considerada concluída enquanto o repositório não puder ser instalado, inicializado, migrado, executado e validado por comandos reproduzíveis.

---

## 1. Ordem de execução obrigatória

Claude Code deverá executar este trabalho na ordem abaixo:

```text
inventário do repositório
→ baseline executável
→ inventário e validação dos templates
→ grafo de contratos e rastreabilidade
→ análise de impacto
→ plano de migração
→ redesenho dos artefatos
→ adequação da arquitetura
→ adequação de dados e banco
→ adequação de APIs e backend
→ adequação de UX e frontend
→ adequação da orquestração de agentes
→ testes e segurança
→ execução local integrada
→ smoke tests e E2E
→ documentação e evidências
```

Não iniciar alterações estruturais antes de concluir o inventário, a baseline e a análise de impacto.

---

## 2. Resultado obrigatório

Ao final, o projeto deverá possuir:

1. todos os templates `.md` catalogados, validados e conectados aos respectivos produtores e consumidores;
2. contratos coerentes entre negócio, produto, UX, dados, API, arquitetura, frontend, backend, QA e DevSecOps;
3. rastreabilidade ponta a ponta entre requisito, jornada, tela, dado, operação, código e teste;
4. banco inicializável por migration e seed;
5. contrato OpenAPI válido e sincronizado com o backend;
6. frontend integrado exclusivamente a operações documentadas;
7. orquestração de agentes capaz de produzir e revisar os artefatos na ordem correta;
8. modo local executável sem dependência obrigatória de cloud;
9. comandos únicos para setup, validação, execução, testes e encerramento;
10. evidência de build, testes e smoke test;
11. documentação de rollback e limitações remanescentes.

A entrega não poderá ser classificada como concluída apenas porque os arquivos foram alterados.

---

## 3. Escopo de leitura inicial

Antes de editar, localizar e ler, quando existirem:

```text
CLAUDE.md
README.md
CONTRIBUTING.md
Makefile
Taskfile.yml
pyproject.toml
requirements*.txt
package.json
pnpm-workspace.yaml
package-lock.json
pnpm-lock.yaml
yarn.lock
Dockerfile*
docker-compose*.yml
compose*.yaml
.env.example
.github/workflows/**
.azure-pipelines/**
.claude/agents/**
.claude/skills/**
.claude/rules/**
.claude/settings*.json
specs/templates/**/*.md
specs/**/*.md
specs/**/*.yaml
specs/**/*.json
architecture/**
artifacts/**
apps/**
modules/**
packages/**
scripts/**
tests/**
```

Também identificar:

- framework real do backend;
- framework real do frontend;
- ORM e banco utilizados;
- estratégia atual de autenticação;
- estrutura de módulos e bounded contexts;
- orquestrador de agentes;
- provedores de modelos;
- mecanismos de RAG e armazenamento vetorial;
- ferramentas de build e testes;
- convenções de código;
- comandos atualmente documentados.

Não presumir stack, estrutura ou comando que possa ser descoberto no repositório.

---

## 4. Proteção do estado atual

Antes de alterar qualquer arquivo:

1. verificar `git status`;
2. registrar branch e commit atuais;
3. identificar alterações não commitadas;
4. não descartar alterações do usuário;
5. criar branch de trabalho, quando permitido;
6. registrar um snapshot dos arquivos afetados;
7. evitar operações destrutivas e sobrescritas globais.

Sugestão de branch:

```text
refactor/template-driven-redesign
```

Se o repositório não estiver sob Git, criar um relatório de risco e fazer cópias dos arquivos antes da edição.

---

## 5. Baseline executável antes das mudanças

Claude Code deverá tentar executar o projeto antes da refatoração e registrar:

```yaml
baseline:
  repository_commit: "{{commit}}"
  operating_system: "{{sistema}}"
  runtime_versions:
    python: "{{versao}}"
    node: "{{versao}}"
    package_manager: "{{gerenciador_e_versao}}"
    docker: "{{versao}}"
  commands:
    install: "{{comando}}"
    lint: "{{comando}}"
    typecheck: "{{comando}}"
    unit_tests: "{{comando}}"
    integration_tests: "{{comando}}"
    build: "{{comando}}"
    run: "{{comando}}"
  results:
    install: "PASSED | FAILED | NOT_AVAILABLE"
    lint: "PASSED | FAILED | NOT_AVAILABLE"
    typecheck: "PASSED | FAILED | NOT_AVAILABLE"
    tests: "PASSED | FAILED | NOT_AVAILABLE"
    build: "PASSED | FAILED | NOT_AVAILABLE"
    run: "PASSED | FAILED | NOT_AVAILABLE"
  known_failures:
    - "{{falha_preexistente}}"
```

Falhas preexistentes deverão ser separadas de regressões introduzidas pelo redesenho.

---

## 6. Inventário obrigatório dos templates

Todos os arquivos `specs/templates/**/*.md` deverão ser catalogados em:

```text
artifacts/redesign/template-inventory.yaml
```

Estrutura mínima:

```yaml
templates:
  - template_id: "TPL-BUSINESS-CASE"
    path: "specs/templates/business_case.md"
    checksum: "{{sha256}}"
    domain: "business"
    purpose: "Estruturar o business case"
    owner_agent: "business-strategist"
    required_inputs:
      - "user-context"
      - "attached-business-material"
    produced_artifacts:
      - "business/business-case.md"
      - "artifacts/business/business-to-ux-requirements.json"
    consumed_by:
      - "product-manager"
      - "ux-ui-designer"
      - "solution-architect"
      - "data-architect"
      - "api-designer"
    placeholders:
      - "nome_do_projeto"
    references:
      - "specs/templates/ui-navigation.md"
    validation_status: "valid | invalid | warning"
    findings:
      - "{{achado}}"
```

Para cada template, identificar:

- objetivo;
- domínio;
- agente produtor;
- agentes consumidores;
- entradas obrigatórias e opcionais;
- placeholders;
- artefatos gerados;
- arquivos referenciados;
- schemas de saída;
- critérios de aceite;
- Definition of Done;
- comandos ou ações esperadas;
- contradições com outros templates;
- campos sem consumidor;
- consumidores sem produtor;
- referências quebradas;
- nomenclaturas divergentes.

---

## 7. Validação estrutural dos templates

Criar ou atualizar:

```text
scripts/validate_templates.py
```

O validador deverá verificar, no mínimo:

1. existência e legibilidade dos templates;
2. títulos e seções obrigatórias;
3. placeholders não declarados;
4. referências a arquivos inexistentes;
5. IDs duplicados em exemplos canônicos;
6. diretórios de saída conflitantes;
7. artefatos produzidos sem consumidor;
8. artefatos consumidos sem produtor;
9. inconsistência entre nomes como `business_case.md` e `business-case.md`;
10. inconsistência entre `openapi.yaml` canônico e `openapi.json` gerado;
11. ciclos de dependência inválidos;
12. ausência de critérios de aceite;
13. ausência de rastreabilidade;
14. ausência de owner;
15. blocos YAML ou JSON exemplificativos sintaticamente inválidos, quando extraíveis;
16. caminhos absolutos dependentes da máquina do usuário;
17. comandos que não correspondem ao stack real.

Saída obrigatória:

```text
artifacts/redesign/template-validation-report.json
```

O comando deverá retornar exit code diferente de zero para erros bloqueantes.

---

## 8. Grafo canônico de contratos

Criar:

```text
artifacts/redesign/contract-graph.yaml
```

O grafo mínimo deverá respeitar:

```mermaid
flowchart LR
    INPUT[Contexto e anexos do usuário]
    BC[Business Case]
    PRD[Produto e requisitos]
    UX[UX, navegação e Claude Design]
    DATA[Dados]
    API[Contrato de API]
    ARCH[Arquitetura]
    FE[Frontend]
    BE[Backend]
    QA[Qualidade]
    SEC[Segurança]
    OPS[DevSecOps e execução]

    INPUT --> BC
    BC --> PRD
    BC --> UX
    BC --> DATA
    BC --> API
    PRD --> UX
    PRD --> ARCH
    UX --> DATA
    UX --> API
    UX --> FE
    DATA --> API
    DATA --> BE
    API --> FE
    API --> BE
    ARCH --> DATA
    ARCH --> API
    ARCH --> FE
    ARCH --> BE
    FE --> QA
    BE --> QA
    DATA --> QA
    API --> QA
    SEC --> QA
    QA --> OPS
```

### 8.1 Regra de precedência

Em caso de conflito:

1. legislação, segurança, privacidade e compliance;
2. decisões formalmente aprovadas;
3. business case e regras de negócio;
4. requisitos de produto;
5. UX e navegação aprovadas;
6. modelo canônico de dados;
7. contrato OpenAPI;
8. arquitetura aprovada;
9. implementação;
10. exemplos e mocks.

A implementação não poderá redefinir silenciosamente contratos superiores.

---

## 9. IDs e rastreabilidade canônica

Adotar identificadores estáveis:

| Artefato | Prefixo |
|---|---|
| Objetivo | `OBJ-` |
| Problema | `PROBLEM-` |
| Stakeholder | `STK-` |
| Persona | `PERSONA-` |
| Jornada | `JRN-` |
| Capacidade | `CAP-` |
| Requisito de negócio | `BRQ-` |
| Regra de negócio | `BR-` |
| Requisito funcional | `FR-` |
| Requisito não funcional | `NFR-` |
| Tela | `SCREEN-` ou slug canônico |
| Interação | `INT-` |
| Rota frontend | `ROUTE-FE-` |
| Requisito de dados | `DATA-REQ-` |
| Entidade | identificador semântico estável |
| Operação de dados | `DATA-OP-` |
| Operação API | `operationId` único |
| Integração | `INTEGRATION-` |
| Cenário de teste | `TEST-` |
| Risco | `RISK-` |
| Decisão arquitetural | `ADR-` |

Criar:

```text
artifacts/traceability/master-traceability.json
```

Cada funcionalidade deverá conectar:

```text
problema
→ capacidade
→ requisito
→ jornada
→ tela
→ interação
→ dado
→ operação API
→ módulo backend
→ componente frontend
→ teste
```

---

## 10. Análise de impacto das alterações dos templates

Comparar os templates atuais com:

- artefatos já gerados no projeto;
- código existente;
- migrations;
- OpenAPI;
- rotas frontend;
- agentes e skills;
- pipelines;
- testes;
- documentação.

Criar:

```text
artifacts/redesign/change-impact-analysis.md
```

Classificar cada impacto:

```yaml
change:
  id: "CHANGE-001"
  source_template: "specs/templates/ui-navigation.md"
  description: "Claude Design passa a ser responsável pela navegação integral"
  affected_assets:
    - "apps/frontend"
    - "artifacts/ux/navigation-graph.json"
    - "specs/templates/api-contract.md"
  change_type: "compatible | migration_required | breaking"
  risk: "high | medium | low"
  required_actions:
    - "{{acao}}"
  validation:
    - "{{teste}}"
  rollback:
    - "{{procedimento}}"
```

Nenhum arquivo deverá ser reescrito apenas porque o template foi ampliado. Alterações devem ser justificadas por impacto real.

---

## 11. Plano de migração

Criar:

```text
artifacts/redesign/migration-plan.md
```

O plano deverá conter ondas incrementais:

### Onda 0 — Preparação

- proteger o estado atual;
- registrar baseline;
- criar validadores;
- padronizar comandos;
- corrigir bloqueios que impedem a execução básica.

### Onda 1 — Contratos e documentação

- alinhar business case;
- alinhar produto e requisitos;
- alinhar UX e navegação;
- alinhar dados;
- alinhar API;
- alinhar arquitetura;
- criar schemas e rastreabilidade.

### Onda 2 — Domínio, dados e backend

- ajustar bounded contexts;
- ajustar entidades;
- criar migrations;
- criar seeds;
- implementar repositórios e casos de uso;
- implementar operações OpenAPI.

### Onda 3 — UX, frontend e integração

- implementar rotas;
- implementar telas e estados;
- gerar ou atualizar cliente de API;
- eliminar mocks não autorizados;
- conectar interações.

### Onda 4 — Orquestração multiagente

- atualizar estados do LangGraph;
- atualizar handoffs;
- atualizar validação dos outputs;
- adicionar checkpoints e reprocessamento;
- impedir avanço com artefatos inválidos.

### Onda 5 — Qualidade, segurança e operação

- testes;
- scans;
- observabilidade;
- Docker;
- scripts de execução;
- smoke test;
- documentação final.

Cada onda deverá terminar com um checkpoint executável e reversível.

---

## 12. Modelo de estados da geração

A orquestração deverá adotar estados explícitos:

```text
DRAFT
INTAKE_VALIDATION
BUSINESS_DISCOVERY
BUSINESS_REVIEW
PRODUCT_DEFINITION
UX_DESIGN
UX_REVIEW
DATA_DESIGN
API_DESIGN
ARCHITECTURE_REVIEW
IMPLEMENTATION_PLANNING
BACKEND_IMPLEMENTATION
FRONTEND_IMPLEMENTATION
INTEGRATION
QUALITY_VALIDATION
SECURITY_VALIDATION
STAGING_READY
ACCEPTANCE
COMPLETED
FAILED
CANCELLED
```

Transições deverão possuir:

- precondições;
- artefatos obrigatórios;
- validações automáticas;
- owner;
- timeout;
- retry;
- fallback;
- estado de falha;
- checkpoint persistido.

Exemplo:

```yaml
transition:
  from: "UX_REVIEW"
  to: "DATA_DESIGN"
  preconditions:
    - "navigation_graph_valid"
    - "screen_catalog_valid"
    - "interaction_contracts_valid"
  required_artifacts:
    - "artifacts/ux/navigation-graph.json"
    - "artifacts/ux/screen-catalog.json"
    - "artifacts/ux/interaction-contracts.json"
  on_failure: "UX_DESIGN"
```

---

## 13. Adequação do Business Case

O agente de negócios deverá usar o novo template para:

- analisar todos os materiais anexados;
- separar fatos, evidências, inferências, hipóteses e decisões;
- estruturar Business Model Canvas e Value Proposition Canvas;
- identificar capacidades, jornadas, regras, métricas e benefícios;
- produzir requisitos de UX, dados e integração;
- registrar lacunas e incertezas.

Artefatos mínimos:

```text
business/business-case.md
business/business-model-canvas.yaml
business/value-proposition-canvases.yaml
business/business-rules.yaml
business/stakeholder-map.yaml
business/assumption-register.yaml
business/risk-register.yaml
artifacts/business/business-to-ux-requirements.json
artifacts/business/business-traceability-matrix.json
```

O processo não poderá avançar para implementação com regras críticas classificadas como `unknown`, salvo risco formalmente aceito.

---

## 14. Adequação do UX e da navegação

O agente de UX deverá:

- desenhar integralmente a experiência;
- utilizar anexos visuais como referência, não como contrato técnico completo;
- produzir arquitetura da informação;
- modelar happy paths, fluxos alternativos e exceções;
- especificar estados de tela;
- definir rotas frontend;
- identificar necessidades de backend;
- produzir handoff para implementação.

Artefatos mínimos:

```text
artifacts/design/claude-design-handoff/**
artifacts/ux/navigation-graph.json
artifacts/ux/screen-catalog.json
artifacts/ux/interaction-contracts.json
artifacts/ux/ui-state-matrix.json
artifacts/ux/accessibility-specification.md
artifacts/engineering/frontend-routes.json
artifacts/engineering/backend-operation-requirements.json
```

### 14.1 Validador de navegação

Criar ou atualizar:

```text
scripts/validate_navigation.py
```

Validar:

- telas órfãs;
- rotas duplicadas;
- transições sem origem ou destino;
- ações sem resultado;
- telas sem permissão;
- operações remotas sem requisito de backend;
- estados de erro ausentes;
- referências a componentes inexistentes.

---

## 15. Adequação de dados

O arquiteto de dados deverá derivar necessidades de todas as telas e interações.

Para cada dado, determinar:

- finalidade;
- origem;
- modo de aquisição;
- entidade e atributo;
- transformação;
- qualidade;
- classificação;
- retenção;
- consumidor;
- operação de acesso;
- dado de teste correspondente.

Quando o dado real não existir:

1. coletar durante o uso;
2. integrar fonte confiável;
3. derivar de dados existentes;
4. criar catálogo de referência;
5. gerar dado sintético apenas para teste ou demonstração;
6. redesenhar a necessidade quando ela não puder ser sustentada.

Artefatos mínimos:

```text
specs/data/conceptual-data-model.md
specs/data/logical-transactional-model.md
specs/data/physical-data-model.yaml
specs/data/entity-catalog.yaml
specs/data/data-dictionary.md
specs/data/source-registry.yaml
specs/data/data-quality-rules.yaml
specs/data/privacy-data-register.yaml
artifacts/data/ui-data-requirements.json
artifacts/data/api-data-mapping.json
artifacts/data/backend-data-operation-requirements.json
artifacts/data/data-lineage.json
```

### 15.1 Banco executável

O projeto deverá possuir:

- migration inicial ou incremental válida;
- migration de rollback quando a tecnologia permitir;
- seeds mínimos;
- dados sintéticos identificados;
- constraints e índices;
- comando idempotente de inicialização;
- teste de migration em banco vazio;
- teste de upgrade a partir da versão anterior, quando aplicável.

---

## 16. Adequação do contrato de API

Adotar `specs/api/openapi.yaml` como fonte canônica.

`app/backend/openapi.json` deverá ser gerado, nunca editado manualmente.

Toda operação deverá possuir:

- `operationId` único;
- rastreabilidade;
- autenticação;
- autorização;
- parâmetros;
- request schema;
- response schema;
- status codes;
- erros `application/problem+json`;
- exemplos;
- idempotência quando necessária;
- concorrência quando necessária;
- paginação, filtro e ordenação;
- requisitos de desempenho;
- mapeamento para estados da UI.

Artefatos mínimos:

```text
specs/api/openapi.yaml
specs/api/operation-catalog.yaml
specs/api/error-catalog.yaml
specs/api/security-model.yaml
specs/api/api-changelog.md
artifacts/engineering/frontend-backend-integration-map.json
```

### 16.1 Contract-first obrigatório

A ordem deverá ser:

```text
necessidade da UX e do domínio
→ operação candidata
→ revisão do API Designer
→ atualização do OpenAPI
→ geração de mocks e cliente
→ implementação backend
→ testes contratuais
```

O backend não deverá adicionar rotas não documentadas.

---

## 17. Adequação da arquitetura

A arquitetura deverá ser revisada a partir dos novos contratos, não apenas atualizada textualmente.

Avaliar:

- bounded contexts;
- dependências entre módulos;
- estilo arquitetural real;
- fronteiras transacionais;
- tarefas síncronas e assíncronas;
- orquestração com LangGraph;
- uso de MCP;
- provedores de modelos;
- RAG;
- persistência;
- cache;
- eventos;
- segurança;
- observabilidade;
- execução local e cloud;
- custo operacional.

Criar ou atualizar ADRs para decisões modificadas.

### 17.1 Regra de simplicidade

Preservar um modular monolith para o core quando ele atender aos requisitos. Separar serviços apenas por necessidade comprovada de:

- escalabilidade independente;
- isolamento de falhas;
- segurança;
- ciclo de vida;
- tecnologia especializada;
- ownership distinto.

Não introduzir microsserviços apenas para corresponder a um diagrama.

---

## 18. Adequação do backend

O backend deverá implementar módulos orientados ao domínio e contratos aprovados.

Cada módulo deverá conter, conforme a arquitetura real:

```text
module/
├── domain/
├── application/
├── infrastructure/
├── api/
└── tests/
```

ou a convenção equivalente já estabelecida no repositório.

Exigir:

- tipagem;
- validação de entrada;
- tratamento centralizado de erros;
- autenticação;
- autorização no servidor;
- transações;
- idempotência;
- concorrência;
- logs estruturados;
- correlation ID;
- auditoria para ações críticas;
- testes unitários e de integração;
- aderência ao OpenAPI.

Nenhuma regra de negócio crítica deverá existir apenas no frontend.

---

## 19. Adequação do frontend

O frontend deverá ser gerado ou ajustado a partir de:

- catálogo de telas;
- grafo de navegação;
- contratos de interação;
- estados da UI;
- rotas frontend;
- cliente gerado do OpenAPI;
- design system;
- handoff do Claude Design.

Exigir:

- tipagem estrita;
- roteamento canônico;
- autenticação e guards;
- tratamento de loading, empty, success e errors;
- acessibilidade;
- responsividade;
- prevenção de duplo envio;
- preservação de dados em erros recuperáveis;
- nenhuma URL de API hard-coded fora da configuração;
- nenhuma chamada manual divergente do cliente gerado;
- testes de componentes e E2E dos fluxos críticos.

Mocks poderão existir somente em modo de desenvolvimento e deverão obedecer ao OpenAPI.

---

## 20. Adequação dos agentes e skills

Revisar todos os agentes e skills para garantir que:

- leiam os novos templates;
- produzam os novos artefatos;
- validem precondições;
- não inventem informação crítica;
- classifiquem premissas e confiança;
- gerem handoffs estruturados;
- executem testes antes de declarar conclusão;
- usem paths reais do projeto;
- não sobrescrevam código customizado sem análise;
- reportem `NOT_EXECUTED` quando não houver evidência de execução.

Criar uma matriz:

```text
artifacts/redesign/agent-contract-matrix.yaml
```

```yaml
agents:
  - agent_id: "ux-ui-designer"
    reads:
      - "business/business-case.md"
      - "artifacts/business/business-to-ux-requirements.json"
    writes:
      - "artifacts/ux/navigation-graph.json"
      - "artifacts/ux/screen-catalog.json"
    validators:
      - "scripts/validate_navigation.py"
    next_agents:
      - "data-architect"
      - "api-designer"
      - "frontend-developer"
```

---

## 21. Schemas de artefatos

Artefatos JSON e YAML críticos deverão possuir JSON Schema ou validação Pydantic equivalente.

Criar:

```text
specs/contracts/
├── business-to-ux.schema.json
├── navigation-graph.schema.json
├── screen-catalog.schema.json
├── interaction-contracts.schema.json
├── ui-state-matrix.schema.json
├── data-requirements.schema.json
├── entity-catalog.schema.json
├── backend-operation-requirements.schema.json
├── integration-map.schema.json
├── traceability.schema.json
└── agent-handoff.schema.json
```

O pipeline deverá validar os artefatos antes que agentes consumidores sejam executados.

---

## 22. Execução local obrigatória

A conclusão exige um modo local reproduzível.

Criar ou padronizar:

```text
Makefile
scripts/bootstrap.sh
scripts/validate.sh
scripts/run-local.sh
scripts/stop-local.sh
scripts/smoke-test.sh
```

Interface mínima:

```bash
make setup
make validate
make migrate
make seed
make run
make smoke
make test
make stop
```

Se o projeto não usar `make`, fornecer comandos equivalentes com um único entrypoint documentado.

### 22.1 Perfis de execução

O projeto deverá suportar:

```text
mock     — sem credenciais externas; modelos, cloud e integrações simulados
local    — serviços locais reais; provedores externos opcionais
cloud    — integrações e infraestrutura de destino
```

O perfil `mock` ou `local` deverá ser suficiente para comprovar a jornada principal.

### 22.2 Dependências locais

Preferir Docker Compose para dependências como:

- banco relacional;
- Redis;
- broker ou fila;
- armazenamento compatível com objetos, se necessário;
- banco vetorial;
- servidor de mocks.

Não exigir credenciais de produção para executar o smoke test.

---

## 23. Configuração e segredos

Criar ou atualizar `.env.example` com todas as variáveis necessárias, sem valores secretos.

Classificar variáveis:

```text
REQUIRED_LOCAL
OPTIONAL_LOCAL
REQUIRED_CLOUD
SECRET
GENERATED
```

A aplicação deverá falhar rapidamente com mensagem clara quando uma variável obrigatória estiver ausente.

Credenciais não poderão ser commitadas.

---

## 24. Jornada de smoke test obrigatória

O smoke test deverá validar, no mínimo:

1. aplicação e dependências iniciam;
2. health checks respondem;
3. usuário de teste consegue autenticar ou usar modo mock autorizado;
4. um projeto é criado;
5. um contexto de negócio é submetido;
6. uma referência visual ou fixture equivalente é associada;
7. o fluxo de geração inicia;
8. os artefatos mínimos são produzidos ou carregados;
9. o status do projeto evolui;
10. uma tela de acompanhamento apresenta dados;
11. uma operação backend persiste e recupera dados;
12. o OpenAPI está acessível e válido;
13. um fluxo frontend-backend é concluído;
14. logs não apresentam erros críticos;
15. o ambiente é encerrado corretamente.

Criar:

```text
tests/smoke/test_primary_journey.*
```

O smoke test deverá retornar exit code diferente de zero quando qualquer etapa obrigatória falhar.

---

## 25. Estratégia de testes

### 25.1 Unitários

Cobrir:

- regras de negócio;
- casos de uso;
- transformações de dados;
- validadores;
- transições do orquestrador;
- políticas de roteamento de modelos.

### 25.2 Contrato

Cobrir:

- todas as operações públicas;
- request e response;
- status codes;
- erros;
- autenticação;
- exemplos OpenAPI.

### 25.3 Integração

Cobrir:

- repositórios com banco real de teste;
- filas;
- armazenamento;
- RAG;
- frontend-backend;
- migrations;
- geração de cliente.

### 25.4 E2E

Cobrir 100% dos fluxos críticos definidos no `navigation-graph.json`.

### 25.5 Segurança

Cobrir:

- autenticação;
- autorização horizontal e vertical;
- multi-tenancy;
- uploads;
- validação;
- exposição de segredos;
- dependências;
- imagens;
- containers;
- prompt injection e tool misuse quando houver IA.

### 25.6 Resiliência

Cobrir:

- timeout de modelo;
- indisponibilidade de API externa;
- retry;
- circuit breaker;
- retomada por checkpoint;
- mensagem duplicada;
- falha parcial de agente;
- reprocessamento.

---

## 26. Quality gates

O merge ou a conclusão deverá ser bloqueado quando ocorrer:

- template inválido;
- rastreabilidade incompleta em item crítico;
- OpenAPI inválido;
- migration inválida;
- build quebrado;
- typecheck quebrado;
- teste crítico falhando;
- vulnerabilidade crítica;
- segredo detectado;
- rota frontend sem tela;
- operação backend sem OpenAPI;
- tela com dado sem origem;
- interação remota sem integração;
- artifact schema inválido;
- ambiente local não inicializável;
- smoke test falhando.

Metas mínimas, salvo padrões mais rigorosos já existentes:

| Gate | Mínimo |
|---|---:|
| Backend unit coverage | 80% |
| Frontend coverage | 70% |
| Fluxos E2E críticos | 100% |
| Contrato de APIs públicas | 100% |
| Vulnerabilidades críticas | 0 |
| Build reproduzível | obrigatório |
| Migration em banco vazio | obrigatório |
| Smoke test local | obrigatório |

Não reduzir gates existentes para fazer a refatoração passar.

---

## 27. Observabilidade

Garantir:

- logs JSON estruturados;
- correlation ID;
- project ID;
- tenant ID quando aplicável;
- agent run ID;
- `operationId` de API;
- duração;
- status;
- erro sanitizado;
- métricas de tokens e custo;
- métricas de pipeline;
- traces entre portal, API, orquestrador e workers.

Criar dashboard ou especificação mínima para:

- projetos por status;
- duração por etapa;
- falhas por agente;
- retries;
- custo por projeto;
- sucesso de builds;
- violações de quality gates.

---

## 28. Segurança e privacidade

Aplicar:

- menor privilégio;
- autenticação e autorização server-side;
- segregação por tenant;
- secret management;
- criptografia em trânsito;
- proteção de dados em repouso;
- mascaramento;
- classificação;
- retenção;
- auditoria;
- validação de uploads;
- limites de tamanho;
- prevenção de path traversal;
- prevenção de SSRF;
- sanitização de conteúdo;
- proteção contra prompt injection;
- allowlist de ferramentas para agentes;
- aprovação humana para ações de alto impacto.

Nenhum agente deverá executar deploy, exclusão, alteração de permissão ou operação cloud destrutiva sem autorização compatível com a política do projeto.

---

## 29. Compatibilidade e migração de dados

Para breaking changes:

1. registrar ADR;
2. registrar changelog;
3. manter compatibilidade temporária quando necessário;
4. criar migration de dados;
5. adaptar consumidores;
6. validar rollback;
7. remover legado somente após evidência de não utilização.

Não remover campos ou endpoints apenas porque uma nova tela deixou de utilizá-los.

---

## 30. Proibição de placeholders na entrega executável

Na entrega final, não poderão permanecer placeholders não resolvidos em arquivos operacionais, como:

```text
{{nome_do_projeto}}
{{entidade}}
{{rota}}
TODO_IMPLEMENT
CHANGE_ME
example-secret
```

Placeholders poderão permanecer apenas nos próprios templates, onde forem intencionais e validados.

Criar uma verificação automática para placeholders proibidos fora de `specs/templates` e diretórios de exemplos.

---

## 31. Relatório de execução

Criar:

```text
artifacts/redesign/execution-report.md
```

O relatório deverá conter:

- resumo das mudanças;
- arquivos alterados;
- decisões;
- migrations;
- comandos executados;
- versões das ferramentas;
- resultados;
- testes aprovados;
- testes não executados;
- falhas preexistentes;
- riscos residuais;
- limitações;
- rollback;
- próximos passos não bloqueantes.

Um teste somente poderá ser marcado como `PASSED` com evidência observável.

---

## 32. Evidências obrigatórias

Armazenar, quando aplicável:

```text
artifacts/redesign/evidence/
├── template-validation.json
├── openapi-validation.txt
├── migration-test.txt
├── backend-tests.txt
├── frontend-tests.txt
├── contract-tests.txt
├── e2e-tests.txt
├── security-scan.txt
├── build.txt
├── startup.txt
├── smoke-test.txt
└── runtime-health.json
```

Saídas poderão ser resumidas, mas devem manter comando, timestamp, exit code e resultado.

---

## 33. Critérios de aceite globais

A adequação somente poderá ser aprovada quando:

- [ ] todos os templates foram inventariados;
- [ ] todos os templates passaram pelo validador ou possuem exceção formal;
- [ ] o grafo de contratos está completo;
- [ ] não existem produtores ou consumidores órfãos em artefatos críticos;
- [ ] business case, UX, dados e API estão alinhados;
- [ ] os IDs canônicos são rastreáveis;
- [ ] o modelo de dados suporta todas as necessidades aprovadas da UI;
- [ ] o OpenAPI suporta todas as interações remotas aprovadas;
- [ ] o backend implementa todas as operações aprovadas;
- [ ] o frontend utiliza somente contratos aprovados;
- [ ] migrations e seeds funcionam em banco vazio;
- [ ] agentes e skills consomem e produzem os novos artefatos;
- [ ] o orquestrador impede avanço com artefatos inválidos;
- [ ] configuração local está documentada;
- [ ] nenhum segredo está versionado;
- [ ] `make setup` ou equivalente funciona;
- [ ] `make validate` ou equivalente funciona;
- [ ] `make run` ou equivalente inicia a solução;
- [ ] health checks respondem;
- [ ] smoke test conclui a jornada principal;
- [ ] testes críticos passam;
- [ ] vulnerabilidades críticas são zero;
- [ ] o relatório de execução foi produzido;
- [ ] rollback está documentado.

---

## 34. Definition of Done executável

O redesenho será considerado concluído somente quando, em um ambiente limpo e usando apenas a documentação versionada, for possível executar:

```bash
git clone {{repositorio}}
cd {{repositorio}}
cp .env.example .env
make setup
make validate
make migrate
make seed
make run
make smoke
make test
make stop
```

ou uma sequência equivalente oficialmente documentada.

A execução deverá comprovar:

```text
instalação
→ configuração
→ inicialização de dependências
→ migrations
→ seed
→ backend disponível
→ frontend disponível
→ contrato OpenAPI válido
→ persistência funcional
→ integração frontend-backend
→ jornada crítica concluída
→ testes aprovados
→ encerramento limpo
```

Se qualquer elo obrigatório falhar, o status final deverá ser `PARTIALLY_COMPLETED` ou `FAILED`, nunca `COMPLETED`.

---

## 35. Formato da resposta final do Claude Code

Ao concluir, responder com:

```markdown
## Resultado
COMPLETED | PARTIALLY_COMPLETED | FAILED

## Alterações principais
- ...

## Contratos alinhados
- Business
- UX
- Data
- API
- Architecture
- Implementation

## Comandos executados
| Comando | Resultado | Evidência |
|---|---|---|

## Execução local
- Frontend: ...
- Backend: ...
- OpenAPI: ...
- Health: ...

## Testes
| Suíte | Resultado | Quantidade |
|---|---|---:|

## Migrations
- ...

## Riscos residuais
- ...

## Rollback
- ...
```

Não declarar sucesso sem evidência de execução.

---

## 36. Comando sugerido para iniciar no Claude Code

```text
Leia integralmente `specs/redesign/master-redesign-spec.md` e trate-o como contrato de execução. Comece pelo inventário do repositório e pela baseline, sem editar código antes de produzir `artifacts/redesign/template-inventory.yaml`, `template-validation-report.json`, `contract-graph.yaml` e `change-impact-analysis.md`. Preserve todas as alterações existentes do usuário. Depois execute as ondas de migração incrementalmente. A tarefa somente termina quando a solução puder ser instalada, migrada, iniciada e validada por smoke test em ambiente local limpo, com evidências registradas. Não declare testes como aprovados sem executá-los.
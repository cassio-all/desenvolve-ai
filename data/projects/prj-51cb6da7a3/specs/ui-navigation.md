#

# UI, Experiência e Navegação — Business case incompleto

> **Documento canônico de UX:** este arquivo define como a experiência do usuário deve ser descoberta, desenhada, prototipada, validada e entregue aos agentes de frontend, backend, integração e qualidade.
>
> A interface e toda a navegação devem ser desenhadas no **Claude Design** antes da implementação, salvo quando houver uma justificativa técnica registrada para não utilizá-lo.
>
> Nenhum agente de engenharia deve criar, remover ou alterar telas, rotas, transições ou comportamentos de navegação sem atualizar os artefatos definidos neste documento.

---

## 1. Identificação

```yaml
project:
  name: "Business case incompleto"
  version: "TODO: versao_da_especificacao"
  business_case: "TODO: caminho_business_case"
  product_specification: "TODO: caminho_product_spec"
  design_system: "TODO: caminho_ou_url_design_system"

ux:
  owner_agent: "03-ux-ui-designer"
  design_tool: "Claude Design"
  navigation_status: "draft | under_review | approved | implemented"
  last_updated_at: "TODO: timestamp_iso_8601"
  approved_by: "TODO: responsavel_aprovacao"
```

---

## 2. Objetivo

O agente responsável por UX/UI deverá transformar:

* o business case;
* os requisitos funcionais e não funcionais;
* as personas;
* as jornadas;
* as regras de negócio;
* o design system;
* as telas, wireframes ou referências anexadas pelo usuário;
* e as restrições técnicas do projeto;

em uma experiência completa, navegável, acessível, responsiva e implementável.

A entrega deverá permitir que:

1. o agente de frontend implemente as telas sem precisar inventar comportamentos;
2. o agente de backend identifique todos os serviços, dados, validações e endpoints necessários;
3. o agente de integração conecte interfaces e APIs com contratos explícitos;
4. o agente de QA derive cenários de teste diretamente dos fluxos e estados documentados;
5. alterações futuras mantenham rastreabilidade entre requisito, tela, interação, rota e endpoint.

---

## 3. Princípio de responsabilidade

O Claude Design é responsável pelo **desenho da experiência**, e não apenas pela aparência das telas.

Isso inclui obrigatoriamente:

* arquitetura da informação;
* hierarquia de conteúdo;
* navegação global e contextual;
* jornadas ponta a ponta;
* fluxos principais e alternativos;
* estados intermediários;
* tratamento de erros;
* permissões e restrições por perfil;
* responsividade;
* acessibilidade;
* feedback visual;
* microinterações;
* prevenção e recuperação de erros;
* consistência entre telas;
* comportamento dos componentes;
* necessidades de integração com o backend.

Uma coleção de telas estáticas sem transições, estados e contratos de interação não deverá ser considerada uma entrega válida.

---

## 4. Modo de concepção da interface

```yaml
navigation_mode: "TODO: navigation_mode"
```

Valores permitidos:

### `designed`

Utilizar quando o usuário não forneceu telas ou fluxos suficientemente detalhados.

O agente deverá conceber integralmente:

* arquitetura da informação;
* mapa de telas;
* navegação;
* fluxos;
* layout;
* componentes;
* estados;
* interações;
* mensagens;
* responsividade;
* requisitos de integração.

### `reference_guided`

Utilizar quando o usuário anexar telas, desenhos, wireframes, mockups, capturas de tela, documentos ou protótipos.

As referências deverão ser analisadas e utilizadas como base para o projeto, sem presumir que estejam completas, consistentes ou tecnicamente implementáveis.

### `existing_product`

Utilizar quando a solução já possuir uma interface implementada.

O agente deverá analisar a experiência existente, preservar os padrões válidos e propor mudanças somente quando houver justificativa funcional, de usabilidade, acessibilidade ou consistência.

---

## 5. Precedência das fontes

Em caso de conflito, utilizar a seguinte ordem de precedência:

1. requisitos legais, segurança, privacidade e acessibilidade;
2. regras de negócio aprovadas;
3. requisitos funcionais;
4. design system oficial;
5. telas explicitamente aprovadas pelo usuário;
6. padrões existentes do produto;
7. referências visuais anexadas;
8. decisões propostas pelo agente de UX/UI.

Todo conflito relevante deverá ser registrado em:

```text
artifacts/ux/design-decisions.md
```

Nenhuma referência visual deverá se sobrepor a uma regra de negócio obrigatória ou requisito de acessibilidade.

---

## 6. Entradas obrigatórias

Antes de desenhar a solução, o agente deverá consultar, quando disponíveis:

```text
business/
├── business-case.md
├── personas.md
├── user-journeys.md
└── business-rules.md

specs/
├── product-requirements.md
├── functional-requirements.md
├── non-functional-requirements.md
├── security-requirements.md
└── accessibility-requirements.md

design/
├── design-system.md
├── brand-guidelines.md
├── references/
└── user-provided-screens/

architecture/
├── solution-architecture.md
├── domain-model.md
├── api-standards.md
└── authentication-authorization.md
```

Quando algum artefato não existir, o agente deverá:

1. continuar com as informações disponíveis;
2. registrar a ausência;
3. documentar a premissa adotada;
4. atribuir um nível de confiança;
5. evitar inventar regras críticas de negócio.

---

## 7. Uso de telas e referências fornecidas pelo usuário

Quando o usuário anexar telas ou desenhos de interação, o agente deverá analisá-los individualmente.

Para cada referência, registrar:

```yaml
reference:
  id: "REF-TODO: numero"
  source: "TODO: arquivo_ou_url"
  type: "screenshot | wireframe | mockup | sketch | prototype | existing_screen"
  fidelity: "low | medium | high"
  intended_screen: "TODO: screen_id"
  usage:
    layout: "preserve | adapt | redesign"
    visual_style: "preserve | inspire | ignore"
    content: "preserve | adapt | replace"
    interaction: "preserve | complete | redesign"
  confidence: "high | medium | low"
  observations:
    - "TODO: observacao"
  gaps:
    - "TODO: informacao_ausente"
  risks:
    - "TODO: risco_de_usabilidade_ou_implementacao"
```

### 7.1 Regras para interpretação das referências

O agente deverá:

* preservar a intenção principal do usuário;
* identificar padrões visuais recorrentes;
* detectar inconsistências entre telas;
* completar transições ausentes;
* especificar elementos clicáveis;
* definir destinos de cada ação;
* identificar dados exibidos e suas possíveis origens;
* mapear formulários e validações;
* identificar perfis e permissões implícitas;
* propor estados de carregamento, vazio, sucesso e erro;
* adaptar a experiência para diferentes resoluções;
* garantir coerência com o design system.

O agente não deverá:

* tratar um desenho como contrato técnico completo;
* reproduzir automaticamente problemas de usabilidade;
* inventar funcionalidades sem registrar a premissa;
* assumir que todos os elementos visuais são clicáveis;
* assumir que uma tela representa apenas um estado;
* omitir exceções por não estarem representadas no desenho;
* utilizar dados sensíveis ou reais presentes em capturas de tela.

### 7.2 Grau de fidelidade

```yaml
reference_fidelity: "TODO: reference_fidelity"
```

Valores permitidos:

* `strict`: preservar estrutura e identidade visual, alterando somente o necessário para viabilidade, acessibilidade ou responsividade;
* `balanced`: preservar intenção e padrões principais, permitindo melhorias de UX;
* `conceptual`: usar as referências apenas como inspiração;
* `redesign`: redesenhar a experiência e documentar as razões.

Na ausência de definição, utilizar `balanced`.

---

## 8. Processo obrigatório no Claude Design

O agente de UX/UI deverá executar as seguintes etapas.

### Etapa 1 — Descoberta

Analisar:

* problema de negócio;
* objetivos do produto;
* personas;
* contexto de uso;
* dispositivos;
* necessidades de acessibilidade;
* restrições técnicas;
* requisitos funcionais;
* regras de negócio;
* referências fornecidas.

### Etapa 2 — Arquitetura da informação

Definir:

* áreas funcionais;
* agrupamento de funcionalidades;
* navegação primária;
* navegação secundária;
* hierarquia entre páginas;
* mecanismos de busca;
* filtros;
* breadcrumbs;
* menus contextuais;
* pontos de entrada;
* pontos de saída.

### Etapa 3 — Modelagem das jornadas

Construir:

* happy paths;
* fluxos alternativos;
* fluxos de exceção;
* fluxos interrompidos;
* recuperação de erros;
* reentrada após abandono;
* expiração de sessão;
* acesso não autorizado;
* indisponibilidade de serviços;
* ausência de dados;
* ações irreversíveis.

### Etapa 4 — Projeto visual

Criar no Claude Design:

* direção visual;
* layouts;
* telas;
* componentes;
* variantes;
* tokens;
* conteúdo;
* ícones;
* estados;
* interações;
* comportamentos responsivos;
* protótipo navegável.

### Etapa 5 — Avaliação

Executar uma revisão separada da geração, avaliando:

* clareza;
* consistência;
* hierarquia;
* eficiência;
* prevenção de erros;
* acessibilidade;
* responsividade;
* completude dos fluxos;
* aderência às referências;
* viabilidade de implementação.

### Etapa 6 — Handoff

Exportar ou organizar o pacote de handoff do Claude Design e gerar todos os artefatos técnicos especificados neste documento.

---

## 9. Mapa de telas

Cada tela deverá possuir um registro único.

```yaml
screen:
  id: "TODO: screen_slug"
  title: "TODO: titulo_da_tela"
  domain: "TODO: dominio_funcional"
  type: >
    auth | dashboard | list | search | create | edit | detail |
    confirmation | wizard | settings | administration | error | generic
  purpose: "TODO: objetivo_da_tela"
  primary_actor: "TODO: persona_ou_role"
  allowed_roles:
    - "TODO: role"
  entry_points:
    - "TODO: origem"
  exit_points:
    - "TODO: destino"
  frontend_route: "TODO: rota_frontend"
  reference_ids:
    - "TODO: REF-001"
  requirements:
    - "TODO: REQ-F-001"
  status: "proposed | designed | approved | implemented | deprecated"
```

### Inventário

1. `TODO: screen_id` — TODO: título — TODO: tipo — TODO: objetivo
2. `TODO: screen_id` — TODO: título — TODO: tipo — TODO: objetivo

O inventário completo deverá ser materializado em:

```text
artifacts/ux/screen-catalog.json
```

---

## 10. Especificação obrigatória por tela

Cada tela deverá conter as seguintes informações.

### 10.1 Estrutura

* cabeçalho;
* navegação;
* conteúdo principal;
* áreas auxiliares;
* rodapé;
* ações persistentes;
* áreas roláveis;
* modais;
* drawers;
* popovers;
* tooltips;
* elementos fixos ou sticky.

### 10.2 Conteúdo

* título;
* subtítulo;
* textos explicativos;
* rótulos;
* placeholders;
* mensagens;
* chamadas para ação;
* formatação de datas;
* moedas;
* números;
* unidades;
* timezone;
* localização.

### 10.3 Componentes

Para cada componente:

```yaml
component:
  id: "TODO: component_id"
  type: "TODO: component_type"
  design_system_component: "TODO: componente_equivalente"
  purpose: "TODO: finalidade"
  data_source: "TODO: origem_dos_dados"
  states:
    - default
    - hover
    - focus
    - active
    - disabled
    - loading
    - success
    - warning
    - error
  interactions:
    - "TODO: acao"
  accessibility:
    keyboard: true
    screen_reader_label: "TODO: label"
    focus_order: "TODO: ordem"
```

### 10.4 Ações

Para cada ação:

```yaml
action:
  id: "TODO: action_id"
  label: "TODO: texto_da_acao"
  trigger: "click | submit | change | keyboard | automatic"
  preconditions:
    - "TODO: precondicao"
  confirmation_required: true
  confirmation_screen: "TODO: screen_id_ou_modal"
  frontend_behavior: "TODO: comportamento"
  backend_operation: "TODO: operation_id"
  success_transition: "TODO: destino"
  failure_transition: "TODO: destino_ou_estado"
  analytics_event: "TODO: evento"
```

---

## 11. Estados obrigatórios

Cada tela que consome dados ou executa operações deverá especificar, quando aplicável:

* `initial`;
* `loading`;
* `skeleton`;
* `empty`;
* `populated`;
* `filtered_empty`;
* `partial_data`;
* `stale_data`;
* `offline`;
* `read_only`;
* `permission_denied`;
* `validation_error`;
* `business_error`;
* `integration_error`;
* `timeout`;
* `rate_limited`;
* `success`;
* `unexpected_error`.

Os estados deverão ser consolidados em:

```text
artifacts/ux/ui-state-matrix.json
```

Exemplo:

```json
{
  "screen_id": "customer-list",
  "states": [
    {
      "id": "loading",
      "trigger": "Initial request in progress",
      "visual_behavior": "Display table skeleton and disable filters",
      "allowed_actions": ["cancel-navigation"],
      "next_states": ["populated", "empty", "integration-error"]
    },
    {
      "id": "empty",
      "trigger": "Request succeeded with zero records",
      "message": "Nenhum cliente encontrado.",
      "primary_action": "create-customer",
      "next_states": ["customer-create"]
    }
  ]
}
```

---

## 12. Formulários e validações

Para cada campo:

```yaml
field:
  id: "TODO: field_id"
  label: "TODO: label"
  type: "TODO: input_type"
  required: true
  editable: true
  default_value: "TODO: valor_padrao"
  placeholder: "TODO: placeholder"
  mask: "TODO: mascara"
  format: "TODO: formato"
  constraints:
    min_length: null
    max_length: null
    min_value: null
    max_value: null
    pattern: null
  validation:
    client_side: true
    server_side: true
    on: "blur | change | submit"
  error_messages:
    required: "TODO: mensagem"
    invalid: "TODO: mensagem"
  data_binding: "TODO: campo_do_contrato"
  sensitive_data: false
```

Também deverão ser definidos:

* dependência entre campos;
* campos condicionais;
* preenchimento automático;
* persistência de rascunho;
* prevenção de duplo envio;
* confirmação de abandono;
* tratamento de concorrência;
* comportamento após expiração de sessão.

---

## 13. Grafo de navegação

O grafo de navegação é a fonte canônica das transições da aplicação.

Arquivo obrigatório:

```text
artifacts/ux/navigation-graph.json
```

Estrutura mínima:

```json
{
  "version": "1.0.0",
  "entry_points": [
    {
      "id": "default-entry",
      "path": "/",
      "conditions": ["public"]
    }
  ],
  "screens": [
    {
      "id": "login",
      "route": "/login",
      "type": "auth",
      "access": "public"
    },
    {
      "id": "dashboard",
      "route": "/dashboard",
      "type": "dashboard",
      "access": "authenticated"
    }
  ],
  "transitions": [
    {
      "id": "TR-001",
      "from": "login",
      "action": "submit-valid-credentials",
      "to": "dashboard",
      "conditions": ["authentication-success"],
      "fallback": "login.authentication-error"
    }
  ],
  "happy_paths": [
    {
      "id": "HP-001",
      "name": "Successful authentication",
      "actor": "registered-user",
      "steps": [
        "login",
        "submit-valid-credentials",
        "dashboard"
      ]
    }
  ],
  "alternative_paths": [],
  "exception_paths": []
}
```

### 13.1 Regras do grafo

Toda ação navegável deverá possuir:

* origem;
* gatilho;
* destino;
* precondições;
* guardas;
* permissões;
* estado de sucesso;
* estado de falha;
* comportamento quando o destino não estiver disponível.

Não deverão existir:

* telas órfãs;
* transições sem destino;
* destinos inexistentes;
* ações sem resultado;
* rotas inacessíveis;
* loops não intencionais;
* becos sem saída sem orientação ao usuário.

---

## 14. Rotas de frontend

Arquivo obrigatório:

```text
artifacts/engineering/frontend-routes.json
```

Estrutura mínima:

```json
{
  "routes": [
    {
      "id": "ROUTE-FE-001",
      "screen_id": "customer-detail",
      "path": "/customers/:customerId",
      "layout": "authenticated-layout",
      "access": "authenticated",
      "allowed_roles": ["analyst", "manager"],
      "parameters": [
        {
          "name": "customerId",
          "location": "path",
          "required": true,
          "type": "uuid"
        }
      ],
      "query_parameters": [
        {
          "name": "tab",
          "required": false,
          "allowed_values": ["overview", "history", "documents"]
        }
      ],
      "guards": [
        "authentication",
        "customer-read-permission"
      ],
      "loader": "load-customer-detail",
      "error_boundary": "customer-detail-error"
    }
  ]
}
```

Para cada rota, definir:

* URL;
* parâmetros;
* query strings;
* layout;
* título;
* autenticação;
* autorização;
* guardas;
* redirecionamentos;
* carregamento inicial;
* tratamento de rota inexistente;
* preservação de filtros;
* comportamento do botão voltar;
* deep linking;
* refresh;
* expiração da sessão;
* telemetria.

---

## 15. Requisitos de backend derivados da experiência

O agente de UX/UI não deverá implementar a API, mas deverá explicitar todas as capacidades exigidas pela interface.

Arquivo obrigatório:

```text
artifacts/engineering/backend-operation-requirements.json
```

Exemplo:

```json
{
  "operations": [
    {
      "operation_id": "search-customers",
      "consumer_screens": ["customer-list"],
      "purpose": "Search and paginate customers",
      "suggested_method": "GET",
      "suggested_path": "/api/v1/customers",
      "authentication": "required",
      "authorization": ["customer:read"],
      "request": {
        "query": [
          {
            "name": "search",
            "type": "string",
            "required": false
          },
          {
            "name": "page",
            "type": "integer",
            "required": false,
            "default": 1
          },
          {
            "name": "pageSize",
            "type": "integer",
            "required": false,
            "default": 20
          }
        ]
      },
      "response_requirements": {
        "data": "CustomerSummary[]",
        "pagination": true,
        "total_count": true
      },
      "expected_errors": [
        {
          "code": "UNAUTHORIZED",
          "ui_state": "permission_denied"
        },
        {
          "code": "SERVICE_UNAVAILABLE",
          "ui_state": "integration_error"
        }
      ],
      "ux_constraints": {
        "target_response_time_ms": 1500,
        "supports_cancellation": true,
        "supports_retry": true
      }
    }
  ]
}
```

### 15.1 Informações obrigatórias por operação

* identificador da operação;
* telas consumidoras;
* finalidade;
* método sugerido;
* recurso;
* autenticação;
* autorização;
* dados de entrada;
* dados de saída;
* paginação;
* ordenação;
* filtros;
* validações;
* erros esperados;
* idempotência;
* upload ou download;
* processamento síncrono ou assíncrono;
* polling, streaming ou atualização em tempo real;
* limites de tamanho;
* expectativa de desempenho;
* relação com estados de interface.

A definição definitiva da API continua sendo responsabilidade do agente de arquitetura/API e do agente de backend.

---

## 16. Contratos de interação

Arquivo obrigatório:

```text
artifacts/ux/interaction-contracts.json
```

Cada interação deverá conectar:

```text
componente
→ ação do usuário
→ alteração local
→ operação de backend
→ resposta esperada
→ feedback visual
→ transição
→ evento analítico
```

Exemplo:

```json
{
  "interaction_id": "INT-042",
  "screen_id": "customer-create",
  "component_id": "save-customer-button",
  "trigger": "click",
  "preconditions": [
    "form-valid",
    "user-has-customer-create-permission"
  ],
  "optimistic_update": false,
  "backend_operation": "create-customer",
  "during_request": {
    "disable_trigger": true,
    "show_loading": true,
    "prevent_duplicate_submission": true
  },
  "on_success": {
    "feedback": "success-toast",
    "transition": "customer-detail"
  },
  "on_failure": {
    "validation_error": "display-inline-errors",
    "conflict": "display-conflict-dialog",
    "unexpected": "display-retryable-error"
  },
  "analytics_event": "customer_creation_submitted"
}
```

---

## 17. Autenticação, autorização e perfis

A experiência deverá explicitar:

* telas públicas;
* telas autenticadas;
* permissões por role;
* permissões por recurso;
* elementos ocultos;
* elementos desabilitados;
* acesso somente leitura;
* redirecionamentos;
* sessão expirada;
* renovação de sessão;
* logout;
* troca de contexto ou organização;
* impersonation, quando aplicável.

Ocultar um botão não substitui autorização no backend.

Quando o usuário não tiver permissão, definir se a interface deverá:

* ocultar a funcionalidade;
* exibir desabilitada com explicação;
* redirecionar;
* apresentar página de acesso negado;
* solicitar elevação de acesso.

---

## 18. Responsividade

Cada tela deverá ser projetada para os breakpoints definidos pelo design system.

Na ausência de definição:

```yaml
breakpoints:
  mobile: "320px–767px"
  tablet: "768px–1023px"
  desktop: "1024px–1439px"
  wide: "1440px+"
```

Para cada breakpoint, especificar:

* reorganização do layout;
* menus;
* tabelas;
* formulários;
* modais;
* ações;
* densidade de informação;
* truncamento;
* scroll;
* touch targets;
* elementos ocultos ou condensados.

A versão móvel não deverá ser apenas uma redução proporcional da interface desktop.

---

## 19. Acessibilidade

Adotar como referência mínima o nível **WCAG 2.2 AA**, salvo exigência superior do projeto.

O design deverá prever:

* navegação completa por teclado;
* foco visível;
* ordem lógica de foco;
* contraste adequado;
* labels acessíveis;
* mensagens associadas aos campos;
* alternativas textuais;
* uso não dependente exclusivamente de cor;
* suporte a zoom;
* redução de movimento;
* áreas de toque adequadas;
* anúncios para leitores de tela;
* semântica correta;
* comportamento acessível de modais e drawers.

Arquivo obrigatório:

```text
artifacts/ux/accessibility-specification.md
```

---

## 20. Conteúdo e mensagens

Toda mensagem deverá ser:

* clara;
* específica;
* acionável;
* adequada ao contexto;
* consistente com o idioma e o tom do produto;
* segura, sem exposição indevida de dados técnicos.

Para erros, informar quando possível:

1. o que ocorreu;
2. o impacto;
3. como corrigir;
4. como tentar novamente;
5. onde obter suporte.

Não apresentar stack traces, códigos internos, nomes de tabelas, tokens ou detalhes sensíveis.

---

## 21. Analytics e observabilidade da experiência

Definir eventos para os principais momentos da jornada:

```yaml
analytics_event:
  name: "TODO: domain_TODO: entity_TODO: action"
  trigger: "TODO: momento"
  screen_id: "TODO: screen_id"
  properties:
    - "TODO: propriedade_nao_sensivel"
  excludes_sensitive_data: true
```

Mapear, no mínimo:

* entrada na jornada;
* conclusão;
* abandono;
* erro;
* tentativa de recuperação;
* conversão;
* uso de ações críticas;
* mudança de etapa;
* tempo de conclusão, quando pertinente.

---

## 22. Rastreabilidade

Arquivo obrigatório:

```text
artifacts/ux/ux-traceability-matrix.md
```

Cada requisito deverá estar ligado a:

```text
requisito
→ persona
→ jornada
→ tela
→ componente
→ interação
→ rota frontend
→ operação backend
→ cenário de teste
```

Exemplo:

| Requisito | Jornada | Tela            | Interação | Rota FE        | Operação BE     | Teste   |
| --------- | ------- | --------------- | --------- | -------------- | --------------- | ------- |
| REQ-F-012 | JRN-003 | customer-create | INT-042   | /customers/new | create-customer | E2E-018 |

Requisitos sem representação na experiência deverão ser identificados como lacunas.

---

## 23. Artefatos obrigatórios

O agente de UX/UI deverá produzir:

```text
artifacts/
├── design/
│   └── claude-design-handoff/
│       ├── README.md
│       ├── prototype/
│       ├── screens/
│       ├── assets/
│       ├── design-tokens.json
│       ├── component-inventory.json
│       └── asset-manifest.json
│
├── ux/
│   ├── navigation-graph.json
│   ├── screen-catalog.json
│   ├── interaction-contracts.json
│   ├── ui-state-matrix.json
│   ├── design-decisions.md
│   ├── reference-analysis.md
│   ├── content-specification.md
│   ├── accessibility-specification.md
│   └── ux-traceability-matrix.md
│
└── engineering/
    ├── frontend-routes.json
    ├── backend-operation-requirements.json
    └── frontend-backend-integration-map.json
```

O pacote de handoff deverá conter referências suficientes para que os agentes de engenharia identifiquem:

* tela;
* variante;
* componente;
* estado;
* asset;
* comportamento;
* rota;
* operação;
* regra associada.

---

## 24. Responsabilidades dos agentes

### Agente 03 — UX/UI Designer

Responsável por:

* descoberta;
* análise das referências;
* arquitetura da informação;
* jornadas;
* Claude Design;
* protótipo;
* estados;
* contratos de interação;
* requisitos de rotas;
* requisitos de operações;
* acessibilidade;
* handoff;
* rastreabilidade.

### Agente 05 — Frontend Developer

Deverá:

* implementar as telas aprovadas;
* utilizar as rotas definidas;
* reproduzir estados e interações;
* aplicar o design system;
* respeitar responsividade e acessibilidade;
* não inventar regras de negócio;
* reportar lacunas ao artefato de decisões;
* manter rastreabilidade com `screen_id`, `component_id` e `interaction_id`.

### Agente 07 — Backend Developer

Deverá:

* analisar os requisitos de operações;
* definir contratos técnicos definitivos;
* implementar autenticação e autorização;
* garantir validações no servidor;
* padronizar erros;
* suportar paginação, filtros e ordenação;
* documentar divergências entre necessidade de UX e contrato técnico.

### Agente 08 — Integration Engineer

Deverá:

* conectar cada interação à operação correspondente;
* validar schemas;
* mapear erros para estados de UI;
* garantir tratamento de timeout, retry e cancelamento;
* validar autenticação;
* validar transições;
* produzir a matriz final de integração.

### Agente de QA

Deverá derivar testes de:

* happy paths;
* fluxos alternativos;
* exceções;
* permissões;
* estados;
* responsividade;
* acessibilidade;
* contratos;
* navegação;
* integração.

---

## 25. Critérios de aceite

A especificação somente poderá ser marcada como `approved` quando:

* [ ] todas as funcionalidades possuem representação em uma jornada;
* [ ] todas as jornadas possuem telas identificadas;
* [ ] todas as telas possuem rota ou justificativa para não possuir;
* [ ] todas as ações possuem resultado definido;
* [ ] todas as operações remotas possuem requisito de backend;
* [ ] estados de carregamento, vazio, sucesso e erro estão definidos;
* [ ] permissões estão documentadas;
* [ ] fluxos alternativos e de exceção estão modelados;
* [ ] referências fornecidas pelo usuário foram analisadas;
* [ ] decisões de preservação ou alteração das referências estão registradas;
* [ ] o protótipo no Claude Design está navegável;
* [ ] responsividade foi especificada;
* [ ] acessibilidade foi avaliada;
* [ ] não existem telas órfãs;
* [ ] não existem transições quebradas;
* [ ] não existem ações críticas sem confirmação;
* [ ] não existem campos sem validação definida;
* [ ] frontend e backend conseguem implementar sem inferir comportamentos essenciais;
* [ ] a matriz de rastreabilidade está completa;
* [ ] o pacote de handoff foi gerado.

---

## 26. Definition of Done de UX

A entrega de UX será considerada concluída quando existir uma correspondência explícita entre:

```text
problema de negócio
→ necessidade do usuário
→ requisito
→ jornada
→ tela
→ componente
→ interação
→ estado
→ rota
→ operação de backend
→ cenário de teste
```

Caso qualquer elo esteja ausente, a entrega deverá permanecer como `under_review`.

---

## 27. Restrições

O agente não deverá:

* iniciar a implementação frontend antes do desenho mínimo das jornadas;
* gerar apenas telas estáticas;
* omitir estados negativos;
* tratar referências visuais como requisitos completos;
* criar rotas sem associação a telas;
* solicitar endpoints genéricos sem descrever sua finalidade;
* misturar decisões visuais com contratos definitivos de API;
* duplicar componentes existentes no design system sem justificativa;
* utilizar lorem ipsum na entrega aprovada;
* inserir dados pessoais reais nas telas;
* alterar fluxos aprovados silenciosamente;
* declarar a experiência concluída sem validar o protótipo.

---

## 28. Resultado esperado

Ao final, o projeto deverá possuir:

1. um protótipo interativo no Claude Design;
2. um inventário completo de telas;
3. um grafo de navegação executável e validável;
4. rotas frontend claramente especificadas;
5. requisitos de operações de backend derivados da experiência;
6. contratos de interação entre interface e serviços;
7. estados normais, alternativos e excepcionais;
8. rastreabilidade ponta a ponta;
9. um pacote de handoff suficiente para implementação pelos agentes de engenharia.

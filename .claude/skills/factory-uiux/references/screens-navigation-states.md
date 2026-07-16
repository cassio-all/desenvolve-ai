# Telas, navegação e estados

## Arquitetura de informação

Artefato `information-architecture`: mapa hierárquico; taxonomia; labels; navegação
global e contextual; busca; filtros; agrupamento de funcionalidades; regras de
visibilidade; rotas; conteúdo prioritário.

## Grafo de navegação

Arquivos obrigatórios:

- `artifacts/navigation-graph.json`
- `specs/ui-navigation.md`

### Schema mínimo

```yaml
navigation_graph:
  schema_version:
  project_id:
  baseline_version:
  entry_points: []
  actors: []
  screens: []
  transitions: []
  happy_paths: []
  alternate_paths: []
  exception_paths: []
  recovery_paths: []
  terminal_states: []
```

### Transição

```yaml
transition:
  id:
  from:
  to:
  actor:
  trigger:
  preconditions: []
  permission_requirements: []
  business_rules: []
  payload:
  loading_behavior:
  success_behavior:
  error_behavior:
  analytics_event:
```

## Especificação de tela

```yaml
screen:
  id:
  name:
  route:
  objective:
  actors: []
  related_requirements: []
  related_business_rules: []
  entry_conditions: []
  exit_conditions: []

  layout:
    regions: []
    responsive_behavior: []
    component_hierarchy: []

  data:
    reads: []
    writes: []
    sensitive_fields: []
    freshness_requirements: []
    pagination:
    filtering:
    sorting:

  actions: []
  validations: []
  permissions: []

  states:
    - initial
    - loading
    - loaded
    - empty
    - partial
    - validation_error
    - business_error
    - technical_error
    - integration_unavailable
    - permission_denied
    - session_expired
    - submitting
    - processing
    - success
    - offline
    - conflict

  content:
    title:
    labels: []
    helper_texts: []
    error_messages: []
    confirmation_messages: []
    empty_state:
    legal_content: []

  accessibility: []
  analytics_events: []
  api_capabilities: []
  acceptance_criteria: []
```

## Estados e tratamento de erros

Para cada funcionalidade definir: estado inicial; carregamento; carregamento progressivo;
conteúdo vazio; sucesso; dados parciais; erro de campo; erro de formulário; erro de regra;
erro técnico; timeout; indisponibilidade; ausência de permissão; sessão expirada;
conflito; retry; fallback; recuperação; cancelamento; rollback visual.

Mensagens devem informar:

- o que ocorreu;
- quando possível, por que ocorreu;
- o que o usuário pode fazer;
- se os dados foram preservados;
- como tentar novamente;
- como buscar suporte.

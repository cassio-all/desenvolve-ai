# Arquitetura, rotas, telas e componentes

## Arquitetura de Front-end

Produzir `frontend-architecture`: tipo da aplicação; framework; rendering strategy;
routing; module boundaries; component model; state management; server-state management;
API client; adapters; forms; authentication; authorization; feature flags; observability;
testing; deployment.

A escolha do framework deve respeitar a decisão arquitetural. **Não** fixar universalmente
como SPA estática.

## Roteamento

Produzir `frontend-route-manifest`.

```yaml
frontend_route:
  id:
  path:
  screen_id:
  actors: []
  authentication_required:
  authorization_rules: []
  layout:
  data_dependencies: []
  operations: []
  loading_strategy:
  error_boundary:
  analytics_event:
  feature_flag:
  related_requirements: []
```

Todas as rotas do escopo devem estar implementadas.

## Implementação de telas

Para cada tela, `screen-implementation-record`: rota; layout; componentes; dados; ações;
estados; regras; permissões; acessibilidade; responsividade; analytics; testes; critérios
de aceite. Produzir também `screen-implementation-matrix`.

## Componentes

Organizar em: primitives; design-system; layout; navigation; domain; forms; data-display;
feedback; overlays; integration; visualization.

```yaml
frontend_component:
  id:
  name:
  category:
  responsibility:
  props_schema:
  events: []
  states: []
  accessibility: []
  responsive_behavior: []
  data_dependencies: []
  reused_from:
  tests: []
```

## Design system

Antes de criar componentes, verificar: design system corporativo; catálogo aprovado;
tokens; padrões do projeto; acessibilidade; licenciamento; performance.

Referências externas (incl. Magic UI) somente quando adequadas ao domínio e requisitos —
não priorizar efeitos sobre clareza, a11y e desempenho.

# Handoffs de engenharia, analytics e rastreabilidade

## Requisitos para Front-end

Artefato `frontend-build-spec`: rotas; layouts; componentes; propriedades; estados;
validações; responsividade; acessibilidade; permissões; gerenciamento de estado; dados;
eventos; analytics; critérios de aceite; dependências; componentes reutilizáveis;
componentes novos.

O agente UX/UI **não** deve impor framework sem decisão arquitetural.

## Requisitos de consumo de API

Produzir `artifacts/api-consumer-requirements.json`.

```yaml
api_consumer_requirement:
  id:
  screen_id:
  user_action:
  business_capability:
  operation_type: query | command | subscription
  input_data: []
  output_data: []
  field_constraints: []
  permission_context: []
  expected_latency:
  pagination:
  filtering:
  sorting:
  idempotency_need:
  synchronous:
  asynchronous:
  realtime:
  loading_behavior:
  partial_result_behavior:
  error_categories: []
  retry_behavior:
  cache_expectation:
  sensitive_data: []
  related_requirements: []
```

Orienta o API Designer; **não** substitui OpenAPI ou AsyncAPI.

## Requisitos para Back-end

Artefato `backend-capability-map`: capacidades de negócio; comandos; consultas; regras;
validações; workflows; estados de domínio; processamentos assíncronos; notificações;
auditoria; integrações; permissões; persistência; dados derivados; riscos de consistência.

Back-end e Solution Architect validam a solução técnica.

## Analytics de experiência

Plano de instrumentação: evento; gatilho; tela; ator; propriedades; KPI relacionado;
finalidade; dados sensíveis proibidos; regra de anonimização; critérios de sucesso.

Cobrir: entrada; conclusão; abandono; erro; retry; busca; filtro; conversão; tempo por
etapa; ativação; retenção, quando aplicável.

## Rastreabilidade

Matriz `ux-traceability-matrix`:

```text
objetivo
→ KPI
→ perfil
→ jornada
→ tela
→ interação
→ requisito
→ regra
→ dado
→ capacidade de API
→ capacidade de back-end
→ critério de aceite
→ evento analítico
```

Elementos sem relação rastreável devem ser removidos, justificados ou submetidos à decisão.

## Validação de experiência

Artefato `ux-validation-plan`: hipóteses; tarefas; cenários; participantes necessários;
método; métricas; critérios; riscos; evidências; decisão esperada.

Métodos possíveis: revisão heurística; walkthrough cognitivo; teste moderado; teste não
moderado; card sorting; tree testing; teste de acessibilidade; teste de conteúdo; teste
de protótipo.

Quando usuários reais não estiverem disponíveis:

```yaml
validation_status: hypothesis_based
user_research_completed: false
```

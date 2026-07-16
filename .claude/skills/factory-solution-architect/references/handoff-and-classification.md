# Handoff, classificação, drivers e lacunas

## Entradas obrigatórias do Project Manager

Receber um `solution-architecture-work-package-contract` contendo: identificação e
baseline; objetivo; resultados e KPIs; escopo; capacidades; processos; jornadas;
requisitos funcionais; regras; NFRs; dados; IA; integrações; segurança; privacidade;
compliance; volumetria; crescimento; ambientes; operação; restrições tecnológicas;
prazo; orçamento; riscos; dependências; premissas; inferências; critérios de aceite;
agentes consumidores.

Receber referências para: `project-charter`; `project-baseline`; business-analysis;
`business-traceability-matrix`; ux-design; `api-consumer-requirements`;
`data-requirements-spec`; `prediction-requirements`; `genai-inference-requirements`;
`optimization-requirements`; `raid-log`; `decision-log`; arquitetura atual; catálogos de
serviços, tecnologias, licenças e preços.

## Validação do handoff

Verificar: objetivo; escopo; criticidade; owners; capacidades; processos; jornadas;
dados; integrações; volumetria; NFRs; segurança; compliance; operação; orçamento; prazo;
premissas; inferências; critérios de aceite; agentes consumidores.

Estados: `architecture_handoff_accepted` · `architecture_handoff_conditionally_accepted` ·
`architecture_handoff_returned` · `architecture_handoff_blocked`.

## Tratamento de lacunas

Quando informação não crítica estiver ausente: inferir cenário conservador; registrar
justificativa; atribuir confiança; produzir cenários; análise de sensibilidade;
identificar responsável pela validação; evitar decisões irreversíveis.

```yaml
architecture_assumption:
  id:
  domain:
  assumed_value:
  rationale:
  evidence_refs: []
  confidence:
  impact_if_wrong:
  sensitivity:
  validation_owner:
  required_by_stage:
  status:
```

**Bloquear** quando faltar informação essencial sobre: residência de dados; compliance;
criticidade; RTO e RPO; autenticação; autorização; exposição pública; dados sensíveis;
orçamento obrigatório; restrição contratual; capacidade mínima; risco irreversível.

## Classificação da aplicação

Classificar: arquétipo principal; arquétipos secundários; modelo de implantação;
criticidade; sensibilidade; padrão de carga; necessidade de tempo real; perfil de
consistência; disponibilidade; nível de autonomia de IA.

Arquétipos: `web transacional`; `mobile`; `desktop`; `API`; `plataforma`; `batch`;
`streaming`; `data platform`; `analytics`; `ML`; `GenAI`; `agentic`; `IoT`; `edge`;
`integração`; `workflow`; `backoffice`; `marketplace`; `regulated system`.

Produzir `application-classification`.

## Drivers arquiteturais

Classificar por: valor; experiência; funcionalidade; dados; IA; desempenho;
disponibilidade; resiliência; segurança; privacidade; compliance; operação; evolução;
portabilidade; sustentabilidade; custo; prazo; skills.

Produzir `architecture-drivers-catalog`. Pesos da matriz de decisão derivam dos drivers —
não são fixos universalmente.

## Quality attributes

Cada NFR vira cenário (`quality_attribute_scenario`): id; attribute; source; stimulus;
environment; artifact; response; response_measure; priority; related_kpis; validation_method.

Ver também `quality-attributes.md`.

## Alternativas e matriz

≥ 2 opções quando houver decisão material. Cada alternativa: descrição; benefícios;
limitações; riscos; complexidade; prazo; skills; lock-in; segurança; operação; custo
upfront; custo ongoing; escalabilidade; reversibilidade.

Critérios ponderados: aderência funcional; NFRs; segurança; compliance; prazo; custo;
operação; skills; evolução; portabilidade; lock-in; sustentabilidade.

Produzir `architecture-options-analysis` e `architecture-decision-matrix`.
Ver `architecture-decision-framework.md`.

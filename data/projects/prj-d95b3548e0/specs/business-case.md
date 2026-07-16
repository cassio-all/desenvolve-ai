# Business Case e Modelo de Negócio — Portal de Reembolsos corporativos. Problema: colaboradores g

> **Documento canônico de negócio:** este arquivo define por que o produto ou iniciativa deve existir, para quem gera valor, quais resultados deverá produzir, como funcionará operacional e economicamente e quais capacidades deverão ser materializadas pela experiência, pelos dados, pelas APIs e pela arquitetura.
>
> O documento deverá ser construído a partir dos materiais fornecidos pelo usuário e complementado por inferências explícitas, rastreáveis e classificadas por nível de confiança.
>
> Fatos, evidências, inferências, hipóteses e decisões aprovadas não deverão ser tratados como equivalentes.
>
> Quando o usuário anexar apresentações, textos, planilhas, imagens, telas, processos, políticas, contratos, pesquisas, exemplos ou outros materiais de contexto, esses conteúdos deverão ser analisados e incorporados ao registro de contexto de negócio.
>
> Nenhum dado financeiro, regulatório, operacional ou estratégico crítico deverá ser inventado para completar o business case.

---

## 1. Identificação

```yaml
project:
  name: "Portal de Reembolsos corporativos. Problema: colaboradores g"
  project_id: "TODO: identificador_do_projeto"
  initiative_type: >
    new_business | new_product | process_improvement |
    digital_transformation | regulatory | cost_reduction |
    revenue_growth | risk_reduction | internal_platform
  business_unit: "TODO: unidade_de_negocio"
  executive_sponsor: "TODO: patrocinador"
  business_owner: "TODO: responsavel_de_negocio"

business_case:
  version: "TODO: versao"
  status: >
    discovery | draft | under_review | validated |
    approved | rejected | suspended | implemented
  maturity: "idea | concept | validated_problem | validated_solution | scaling"
  owner_agent: "business-strategist"
  canonical_document: "business/business-case.md"
  created_at: "TODO: timestamp_iso_8601"
  last_updated_at: "TODO: timestamp_iso_8601"
  approved_by: "TODO: responsavel_aprovacao"

related_documents:
  ui_navigation: "specs/ux/ui-navigation.md"
  data_specification: "specs/data/data-spec.md"
  api_contract: "specs/api/api-contract.md"
  product_requirements: "specs/product/product-requirements.md"
  solution_architecture: "architecture/solution-architecture.md"
```

---

## 2. Objetivo deste documento

Este business case deverá permitir que:

1. executivos compreendam a oportunidade e decidam se ela merece investimento;
2. gestores entendam os resultados, riscos, custos, benefícios e responsabilidades;
3. o agente de UX transforme necessidades de negócio em jornadas e navegação;
4. o agente de produto transforme objetivos em requisitos priorizados;
5. o arquiteto de dados identifique informações necessárias para as decisões e operações;
6. o agente de API identifique capacidades que deverão ser disponibilizadas;
7. a engenharia implemente somente o que estiver ligado a uma necessidade de negócio;
8. o agente de QA derive critérios de aceite orientados a resultados;
9. hipóteses sejam testadas antes de investimentos irreversíveis;
10. o valor realizado possa ser comparado ao valor previsto.

---

## 3. Princípios de elaboração

O agente deverá:

* partir do problema e não da solução;
* separar necessidade, requisito e funcionalidade;
* distinguir usuário, cliente, comprador, beneficiário e patrocinador;
* identificar o processo atual antes de propor o futuro;
* quantificar a linha de base;
* associar cada benefício a uma métrica;
* explicitar custos e impactos negativos;
* registrar hipóteses e evidências;
* considerar alternativas, incluindo não fazer nada;
* analisar desejabilidade, viabilidade, exequibilidade e adaptabilidade;
* produzir entradas implementáveis para UX, dados, API e arquitetura;
* manter rastreabilidade entre estratégia, resultado e funcionalidade.

O agente não deverá:

* presumir que a solução sugerida pelo usuário é necessariamente a melhor;
* apresentar inferências como fatos;
* criar números financeiros sem premissas;
* confundir atividade com resultado;
* considerar entrega técnica como benefício de negócio;
* criar personas sem base mínima;
* omitir impactos operacionais;
* omitir custos recorrentes;
* declarar validação sem evidência;
* completar lacunas críticas silenciosamente.

---

## 4. Classificação epistemológica das informações

Toda informação relevante deverá receber uma classificação.

```yaml
knowledge_classification:
  fact:
    description: "Informação confirmada por fonte confiável."
    requires_source: true

  evidence_backed_inference:
    description: "Conclusão derivada de uma ou mais evidências."
    requires_reasoning: true
    requires_confidence: true

  hypothesis:
    description: "Suposição importante ainda não validada."
    requires_test: true

  assumption:
    description: "Premissa adotada temporariamente para permitir avanço."
    requires_owner: true
    requires_review_date: true

  decision:
    description: "Escolha formalmente aprovada."
    requires_approver: true

  unknown:
    description: "Informação necessária ainda não disponível."
    requires_resolution_plan: true
```

### 4.1 Estrutura de registro

```yaml
statement:
  id: "STMT-TODO: numero"
  description: "TODO: afirmacao"
  classification: >
    fact | evidence_backed_inference | hypothesis |
    assumption | decision | unknown
  source_ids:
    - "TODO: SOURCE-001"
  confidence: "high | medium | low"
  rationale: "TODO: justificativa"
  owner: "TODO: responsavel"
  validation_method: "TODO: como_validar"
  review_date: "TODO: data"
```

---

## 5. Precedência das fontes

Em caso de conflito, utilizar a seguinte ordem:

1. legislação, regulação e obrigações contratuais;
2. decisões formais aprovadas;
3. políticas corporativas vigentes;
4. dados operacionais confiáveis;
5. regras de negócio validadas;
6. pesquisas e evidências obtidas com usuários;
7. documentos oficiais fornecidos;
8. processos atuais documentados;
9. contexto narrado por stakeholders;
10. telas e protótipos aprovados;
11. referências conceituais;
12. inferências do agente;
13. hipóteses ainda não testadas.

Toda divergência deverá ser registrada em:

```text
business/business-decisions.md
```

---

## 6. Materiais de entrada

O agente deverá analisar, quando disponíveis:

```text
inputs/business/
├── presentations/
├── documents/
├── spreadsheets/
├── process-maps/
├── policies/
├── contracts/
├── regulations/
├── financial-data/
├── operational-data/
├── customer-research/
├── market-research/
├── screenshots/
├── prototypes/
├── emails/
├── meeting-notes/
└── examples/

business/
├── strategy.md
├── objectives-and-key-results.md
├── business-rules.md
├── stakeholder-map.md
└── current-process.md

specs/ux/
└── ui-navigation.md

artifacts/ux/
├── screen-catalog.json
├── navigation-graph.json
├── interaction-contracts.json
└── reference-analysis.md
```

---

## 7. Registro das fontes de negócio

Arquivo obrigatório:

```text
business/source-register.yaml
```

Estrutura:

```yaml
sources:
  - source_id: "SOURCE-001"
    name: "TODO: nome_do_material"
    type: >
      document | presentation | spreadsheet | interview |
      process | system_data | policy | regulation |
      screenshot | prototype | email | external_research
    location: "TODO: arquivo_ou_referencia"
    provided_by: "TODO: origem"
    received_at: "TODO: timestamp"
    period_represented: "TODO: periodo_dos_dados"
    reliability: "high | medium | low"
    confidentiality: "public | internal | confidential | restricted"
    contains_personal_data: "TODO: true | false | unknown"
    relevance:
      - "TODO: tema"
    limitations:
      - "TODO: limitacao"
```

---

## 8. Incorporação de contexto fornecido pelo usuário

Quando o usuário anexar contexto de negócio, o agente deverá:

1. preservar o material original;
2. registrar sua origem;
3. resumir os principais pontos;
4. extrair fatos, regras, objetivos, problemas e restrições;
5. identificar atores e stakeholders;
6. identificar métricas e números;
7. identificar processos atuais;
8. identificar decisões já tomadas;
9. detectar contradições;
10. registrar informações ausentes;
11. associar o conteúdo às seções correspondentes do business case;
12. classificar cada conclusão como fato, inferência, hipótese ou premissa.

Arquivo obrigatório:

```text
artifacts/business/input-context-analysis.json
```

Exemplo:

```yaml
input_analysis:
  source_id: "SOURCE-004"
  document_type: "executive-presentation"
  business_domain: "customer-service"

  extracted:
    stated_problems:
      - "Alto tempo de atendimento"

    stated_metrics:
      - metric: "average_handling_time"
        value: 18
        unit: "minutes"
        period: "2026-Q2"

    stakeholders:
      - "Customer Service Director"
      - "Service Agent"
      - "Customer"

    business_rules:
      - "Solicitações críticas devem ser respondidas em até 24 horas."

    proposed_features:
      - "Painel de priorização"

  contradictions:
    - description: "O SLA aparece como 24 horas em uma página e 48 horas em outra."
      resolution_status: "open"

  inferred_needs:
    - description: "A interface provavelmente precisará destacar solicitações próximas ao vencimento."
      confidence: "high"
      classification: "evidence_backed_inference"

  unknowns:
    - "Volume diário de solicitações"
    - "Percentual atual de violações do SLA"
```

---

## 9. Sumário executivo

O sumário executivo deverá ser produzido por último, após a análise completa.

```yaml
executive_summary:
  opportunity: "TODO: oportunidade_em_uma_frase"
  affected_audience: "TODO: publico_impactado"
  proposed_response: "TODO: resposta_recomendada"
  expected_value: "TODO: valor_esperado"
  required_investment: "TODO: investimento_estimado"
  payback: "TODO: payback_estimado"
  primary_risk: "TODO: principal_risco"
  recommendation: "proceed | test | revise | pause | reject"
  confidence: "high | medium | low"
```

O sumário deverá responder:

* qual é o problema;
* por que importa agora;
* quem é afetado;
* qual solução está sendo considerada;
* qual valor poderá ser gerado;
* quanto custará;
* quais riscos existem;
* qual decisão está sendo solicitada.

---

## 10. Contexto estratégico

Descrever:

* estratégia organizacional;
* objetivos corporativos;
* pressões externas;
* mudanças de mercado;
* necessidades regulatórias;
* situação competitiva;
* transformação tecnológica;
* capacidades existentes;
* restrições;
* urgência.

```yaml
strategic_context:
  strategic_objectives:
    - objective_id: "OBJ-001"
      description: "TODO: objetivo"
      source_id: "TODO: fonte"

  strategic_alignment:
    - initiative_contribution: "TODO: contribuicao"
      objective_id: "OBJ-001"
      strength: "direct | indirect | weak"

  urgency_drivers:
    - "TODO: fator_de_urgencia"

  consequences_of_delay:
    - "TODO: consequencia"
```

---

## 11. Declaração do problema

A declaração deverá descrever a situação sem prescrever a solução.

Modelo:

```text
[Quem] enfrenta [problema observável] durante [contexto ou processo],
provocando [impacto mensurável], devido principalmente a [causas conhecidas].
```

Estrutura:

```yaml
problem:
  id: "PROBLEM-001"
  affected_group: "TODO: grupo"
  current_condition: "TODO: situacao_atual"
  occurrence_context: "TODO: quando_e_onde"
  measurable_impact: "TODO: impacto"
  frequency: "TODO: frequencia"
  scale: "TODO: volume"
  first_observed_at: "TODO: data_ou_periodo"
  root_causes:
    confirmed:
      - "TODO: causa_confirmada"
    suspected:
      - "TODO: causa_suspeita"
  evidence_ids:
    - "TODO: EVIDENCE-001"
  confidence: "high | medium | low"
```

### 11.1 Problema, sintoma e causa

O documento deverá distinguir:

| Tipo         | Exemplo                                           |
| ------------ | ------------------------------------------------- |
| Sintoma      | Clientes reclamam de demora                       |
| Problema     | O tempo médio de conclusão é superior ao esperado |
| Causa        | Aprovações manuais e dados distribuídos           |
| Consequência | Abandono, custo e perda de receita                |

---

## 12. Árvore do problema

Arquivo obrigatório:

```text
artifacts/business/problem-tree.md
```

Estrutura:

```text
causas estruturais
→ causas diretas
→ problema central
→ efeitos diretos
→ impactos estratégicos
```

Para cada causa:

```yaml
cause:
  id: "CAUSE-001"
  description: "TODO: causa"
  type: "confirmed | suspected"
  controllability: "high | medium | low"
  evidence_ids:
    - "TODO: fonte"
  related_capabilities:
    - "TODO: capacidade"
```

---

## 13. Processo atual — As Is

Descrever o processo atual antes de projetar o futuro.

```yaml
current_process:
  process_id: "PROC-ASIS-001"
  name: "TODO: processo"
  trigger: "TODO: evento_inicial"
  end_condition: "TODO: condicao_final"

  actors:
    - "TODO: ator"

  steps:
    - step: 1
      actor: "TODO: ator"
      activity: "TODO: atividade"
      system: "TODO: sistema"
      average_time: "TODO: tempo"
      wait_time: "TODO: espera"
      error_rate: "TODO: taxa"
      manual: true
      pain_points:
        - "TODO: dor"

  exceptions:
    - "TODO: excecao"

  baseline_metrics:
    - "TODO: metrica"
```

Registrar:

* atividades manuais;
* handoffs;
* filas;
* retrabalho;
* sistemas utilizados;
* controles paralelos;
* aprovações;
* exceções;
* tempos de execução;
* tempos de espera;
* erros;
* custos;
* riscos.

---

## 14. Linha de base

Nenhum benefício deverá ser estimado sem uma linha de base ou uma premissa explícita.

```yaml
baseline:
  metric_id: "METRIC-001"
  name: "TODO: nome_da_metrica"
  current_value: "TODO: valor"
  unit: "TODO: unidade"
  measurement_period: "TODO: periodo"
  population: "TODO: populacao"
  source_id: "TODO: fonte"
  data_quality: "high | medium | low"
  confidence: "high | medium | low"
```

Na ausência de baseline:

```yaml
baseline_gap:
  metric_id: "METRIC-001"
  status: "unknown"
  collection_method: "TODO: como_coletar"
  responsible: "TODO: responsavel"
  deadline: "TODO: data"
  temporary_assumption: "TODO: premissa_provisoria"
```

---

## 15. Stakeholders

Distinguir:

* patrocinador;
* comprador;
* decisor;
* usuário;
* beneficiário;
* operador;
* administrador;
* influenciador;
* regulador;
* parceiro;
* equipe de suporte;
* equipe impactada;
* pessoa contrária ou resistente.

Arquivo obrigatório:

```text
business/stakeholder-map.yaml
```

Exemplo:

```yaml
stakeholders:
  - stakeholder_id: "STK-001"
    name_or_group: "Analistas de atendimento"
    role: "primary-user"
    interest: "Reduzir trabalho manual"
    influence: "medium"
    impact: "high"
    current_attitude: "supportive | neutral | resistant | unknown"
    needs:
      - "TODO: necessidade"
    concerns:
      - "TODO: preocupacao"
    success_definition:
      - "TODO: criterio"
    engagement_strategy: "TODO: estrategia"
```

---

## 16. Segmentos de clientes e usuários

O business case deverá distinguir segmentos por necessidades e comportamentos relevantes, e não apenas por dados demográficos.

```yaml
customer_segment:
  id: "SEG-001"
  name: "TODO: segmento"
  description: "TODO: descricao"
  segment_type: >
    customer | user | payer | beneficiary |
    partner | internal_user
  size_estimate: "TODO: tamanho"
  priority: "primary | secondary | future | excluded"
  distinguishing_characteristics:
    - "TODO: caracteristica"
  needs:
    - "TODO: necessidade"
  willingness_to_pay_or_adopt: "TODO: evidencia_ou_hipotese"
  evidence_ids:
    - "TODO: fonte"
```

Segmentos com necessidades substancialmente diferentes deverão possuir propostas de valor e jornadas próprias.

---

## 17. Personas de negócio

Personas deverão representar padrões comprovados ou hipóteses explicitamente rotuladas.

```yaml
persona:
  id: "PERSONA-001"
  name: "TODO: nome_ficticio"
  segment_id: "SEG-001"
  role: "TODO: papel"
  context: "TODO: contexto"
  objectives:
    - "TODO: objetivo"
  responsibilities:
    - "TODO: responsabilidade"
  frustrations:
    - "TODO: frustracao"
  constraints:
    - "TODO: restricao"
  decision_authority: "TODO: nivel"
  digital_proficiency: "high | medium | low"
  frequency_of_use: "TODO: frequencia"
  accessibility_needs:
    - "TODO: necessidade"
  evidence_level: "validated | partially_validated | hypothetical"
```

---

## 18. Value Proposition Canvas por segmento

Cada segmento prioritário deverá possuir um perfil de valor próprio.

### 18.1 Trabalhos do cliente

Classificar:

* funcionais;
* sociais;
* emocionais;
* de suporte;
* de decisão;
* de conformidade.

```yaml
customer_job:
  id: "JOB-001"
  segment_id: "SEG-001"
  description: "TODO: trabalho_a_realizar"
  type: "functional | social | emotional | supporting"
  context: "TODO: contexto"
  frequency: "TODO: frequencia"
  importance: 1
  satisfaction_with_current_alternative: 1
  evidence_ids:
    - "TODO: fonte"
```

### 18.2 Dores

```yaml
pain:
  id: "PAIN-001"
  job_id: "JOB-001"
  description: "TODO: dor"
  severity: 1
  frequency: 1
  current_workaround: "TODO: solucao_atual"
  measurable_impact: "TODO: impacto"
  evidence_ids:
    - "TODO: fonte"
```

### 18.3 Ganhos

```yaml
gain:
  id: "GAIN-001"
  job_id: "JOB-001"
  description: "TODO: resultado_desejado"
  type: "required | expected | desired | unexpected"
  relevance: 1
  measurable_outcome: "TODO: metrica"
```

### 18.4 Produtos e serviços

```yaml
product_or_service:
  id: "OFFER-001"
  description: "TODO: componente_da_oferta"
  related_jobs:
    - "JOB-001"
```

### 18.5 Aliviadores de dores

```yaml
pain_reliever:
  id: "RELIEVER-001"
  description: "TODO: como_reduz_a_dor"
  related_pains:
    - "PAIN-001"
  expected_effect: "TODO: efeito"
```

### 18.6 Criadores de ganhos

```yaml
gain_creator:
  id: "CREATOR-001"
  description: "TODO: como_cria_o_ganho"
  related_gains:
    - "GAIN-001"
  expected_effect: "TODO: efeito"
```

---

## 19. Proposta de valor

A proposta de valor deverá ser específica por segmento.

Modelo:

```text
Para [segmento], que precisa [trabalho relevante] e enfrenta [dor principal],
a solução [categoria da solução] permite [resultado mensurável],
diferentemente de [alternativa], porque [diferencial comprovável].
```

Estrutura:

```yaml
value_proposition:
  id: "VP-001"
  segment_id: "SEG-001"
  statement: "TODO: proposta_de_valor"
  primary_job_ids:
    - "JOB-001"
  addressed_pain_ids:
    - "PAIN-001"
  enabled_gain_ids:
    - "GAIN-001"
  differentiators:
    - "TODO: diferencial"
  evidence_level: "hypothetical | emerging | validated"
  validation_metrics:
    - "TODO: metrica"
```

A proposta não deverá utilizar expressões genéricas como:

* melhor experiência;
* maior eficiência;
* solução inteligente;
* plataforma inovadora;
* transformação digital;

sem explicar o mecanismo e o resultado mensurável.

---

## 20. Business Model Canvas

Arquivo obrigatório:

```text
business/business-model-canvas.yaml
```

### 20.1 Segmentos de clientes

```yaml
customer_segments:
  - segment_id: "SEG-001"
    priority: "primary"
    reason_selected: "TODO: justificativa"
```

### 20.2 Propostas de valor

```yaml
value_propositions:
  - value_proposition_id: "VP-001"
    segment_ids:
      - "SEG-001"
```

### 20.3 Canais

Descrever canais de:

* descoberta;
* aquisição;
* avaliação;
* onboarding;
* entrega;
* suporte;
* renovação;
* relacionamento.

```yaml
channel:
  id: "CHANNEL-001"
  phase: >
    awareness | evaluation | purchase | onboarding |
    delivery | support | retention
  type: "owned | partner | paid | direct | indirect"
  description: "TODO: canal"
  segment_ids:
    - "SEG-001"
  cost: "TODO: custo"
  effectiveness_metric: "TODO: metrica"
```

### 20.4 Relacionamento com clientes

```yaml
customer_relationship:
  id: "RELATIONSHIP-001"
  segment_id: "SEG-001"
  model: >
    self_service | automated | assisted |
    dedicated | community | co_creation
  acquisition_role: "TODO: papel"
  retention_role: "TODO: papel"
  support_model: "TODO: modelo"
  service_level: "TODO: SLA"
```

### 20.5 Fontes de receita ou captura de valor

Para soluções internas, captura de valor poderá representar economia, mitigação de risco ou aumento de capacidade.

```yaml
value_capture:
  id: "REVENUE-001"
  type: >
    subscription | transaction | license | usage |
    commission | service | cost_avoidance |
    productivity | risk_reduction | capacity_gain
  payer_or_beneficiary: "TODO: responsavel"
  pricing_or_calculation_logic: "TODO: logica"
  amount_or_rate: "TODO: valor"
  frequency: "TODO: frequencia"
  confidence: "high | medium | low"
```

### 20.6 Recursos-chave

```yaml
key_resource:
  id: "RESOURCE-001"
  category: "people | technology | data | intellectual | financial | physical"
  description: "TODO: recurso"
  existing: true
  gap: "TODO: lacuna"
  owner: "TODO: responsavel"
```

### 20.7 Atividades-chave

```yaml
key_activity:
  id: "ACTIVITY-001"
  description: "TODO: atividade"
  capability_id: "TODO: capacidade"
  responsible: "TODO: responsavel"
  criticality: "high | medium | low"
```

### 20.8 Parcerias-chave

```yaml
key_partner:
  id: "PARTNER-001"
  name_or_type: "TODO: parceiro"
  contribution: "TODO: contribuicao"
  dependency: "high | medium | low"
  contractual_requirement: "TODO: requisito"
  substitution_option: "TODO: alternativa"
  risk: "TODO: risco"
```

### 20.9 Estrutura de custos

```yaml
cost_item:
  id: "COST-001"
  category: >
    people | software | cloud | infrastructure |
    integration | data | security | compliance |
    training | support | operations | vendor
  description: "TODO: custo"
  type: "one_time | recurring | variable"
  amount: "TODO: valor"
  currency: "TODO: moeda"
  frequency: "TODO: frequencia"
  calculation_basis: "TODO: premissa"
  confidence: "high | medium | low"
```

---

## 21. Avaliação do modelo de negócio

O modelo deverá ser avaliado em quatro perspectivas.

### 21.1 Desejabilidade

* existe problema relevante;
* o segmento reconhece a dor;
* a solução atende trabalhos prioritários;
* os ganhos são valorizados;
* existe intenção de adoção;
* os canais são acessíveis;
* a experiência é aceitável.

### 21.2 Viabilidade econômica

* o valor gerado supera o custo;
* existe orçamento;
* a captura de valor é sustentável;
* custos recorrentes são suportáveis;
* escala melhora ou preserva a economia;
* dependências comerciais são aceitáveis.

### 21.3 Exequibilidade

* existem competências;
* existem dados;
* a tecnologia é viável;
* integrações são possíveis;
* o modelo operacional é implementável;
* requisitos regulatórios podem ser atendidos;
* prazo e capacidade são realistas.

### 21.4 Adaptabilidade

* o modelo suporta evolução;
* dependências críticas possuem alternativas;
* a solução suporta variações de volume;
* mudanças regulatórias podem ser absorvidas;
* novas necessidades não exigem reconstrução integral;
* riscos de obsolescência estão controlados.

---

## 22. Alternativas consideradas

O business case deverá avaliar no mínimo:

1. não fazer nada;
2. melhorar o processo atual;
3. adquirir solução existente;
4. construir internamente;
5. contratar serviço gerenciado;
6. combinar soluções;
7. executar apenas um piloto.

```yaml
alternative:
  id: "ALT-001"
  name: "TODO: alternativa"
  description: "TODO: descricao"
  expected_benefits:
    - "TODO: beneficio"
  expected_costs:
    - "TODO: custo"
  advantages:
    - "TODO: vantagem"
  disadvantages:
    - "TODO: desvantagem"
  risks:
    - "TODO: risco"
  time_to_value: "TODO: tempo"
  strategic_fit: 1
  desirability: 1
  feasibility: 1
  viability: 1
  recommendation: "TODO: avaliacao"
```

A alternativa recomendada deverá possuir justificativa comparativa.

---

## 23. Solução recomendada

Descrever a solução em termos de capacidades, e não apenas de telas ou tecnologias.

```yaml
recommended_solution:
  description: "TODO: descricao"
  solution_principles:
    - "TODO: principio"

  business_capabilities:
    - capability_id: "CAP-001"
      name: "TODO: capacidade"
      purpose: "TODO: finalidade"
      related_problems:
        - "PROBLEM-001"
      related_value_propositions:
        - "VP-001"
      priority: "must | should | could | future"
```

Exemplos de capacidades:

* identificar usuário;
* receber solicitação;
* avaliar elegibilidade;
* recomendar ação;
* aprovar decisão;
* acompanhar execução;
* notificar partes;
* auditar alterações;
* medir resultados.

---

## 24. Mapa de capacidades

Arquivo obrigatório:

```text
artifacts/business/business-capability-map.yaml
```

```yaml
capabilities:
  - capability_id: "CAP-001"
    name: "Customer request management"
    level: 1
    parent_capability_id: null
    description: "TODO: descricao"
    maturity_current: 1
    maturity_target: 4
    business_value: "high"
    implementation_priority: "must"
    enabling_capabilities:
      - "TODO: capacidade"
    data_needs:
      - "TODO: dado"
    integration_needs:
      - "TODO: integracao"
```

---

## 25. Processo futuro — To Be

O processo futuro deverá mostrar como as capacidades alteram o processo atual.

```yaml
future_process:
  process_id: "PROC-TOBE-001"
  name: "TODO: processo"
  trigger: "TODO: evento"
  end_condition: "TODO: resultado"

  steps:
    - step: 1
      actor: "TODO: ator"
      capability_id: "CAP-001"
      activity: "TODO: atividade"
      automation_level: "manual | assisted | automated"
      system_behavior: "TODO: comportamento"
      expected_time: "TODO: tempo"
      business_rule_ids:
        - "BR-001"
      exception_paths:
        - "TODO: excecao"
```

Para cada mudança:

```yaml
process_change:
  from: "TODO: situacao_atual"
  to: "TODO: situacao_futura"
  rationale: "TODO: justificativa"
  expected_benefit: "TODO: beneficio"
  affected_roles:
    - "TODO: papel"
```

---

## 26. Jornadas de negócio

Cada jornada deverá possuir:

```yaml
business_journey:
  id: "JRN-001"
  name: "TODO: nome"
  actor_ids:
    - "PERSONA-001"
  trigger: "TODO: gatilho"
  desired_outcome: "TODO: resultado"
  business_value: "TODO: valor"
  frequency: "TODO: frequencia"
  priority: "critical | high | medium | low"

  stages:
    - stage_id: "STAGE-001"
      name: "TODO: etapa"
      actor_goal: "TODO: objetivo"
      activity: "TODO: atividade"
      required_capabilities:
        - "CAP-001"
      required_information:
        - "TODO: informacao"
      business_rules:
        - "BR-001"
      pain_points:
        - "PAIN-001"
      expected_outcome: "TODO: resultado"

  success_metrics:
    - "METRIC-001"

  exception_scenarios:
    - "TODO: excecao"
```

---

## 27. Implicações para `ui-navigation.md`

O business case deverá fornecer requisitos de navegação suficientes para o agente de UX, sem prescrever prematuramente o layout.

Arquivo obrigatório:

```text
artifacts/business/business-to-ux-requirements.json
```

Exemplo:

```json
{
  "uxRequirements": [
    {
      "uxRequirementId": "UX-BIZ-001",
      "businessRequirementIds": [
        "BRQ-001"
      ],
      "journeyId": "JRN-001",
      "personaIds": [
        "PERSONA-001"
      ],
      "capabilityId": "CAP-001",
      "userGoal": "Localizar solicitações que exigem atenção",
      "requiredInformation": [
        "request.id",
        "request.priority",
        "request.deadline",
        "request.status"
      ],
      "requiredActions": [
        "search",
        "filter",
        "prioritize",
        "open-detail"
      ],
      "businessRules": [
        "BR-012"
      ],
      "requiredStates": [
        "loading",
        "empty",
        "populated",
        "permission-denied",
        "integration-error"
      ],
      "exceptionScenarios": [
        "Solicitação vencida",
        "Solicitação sem responsável"
      ],
      "successMetricIds": [
        "METRIC-004"
      ],
      "suggestedNavigationImplications": [
        "Disponibilizar acesso direto às solicitações críticas.",
        "Preservar filtros ao retornar do detalhe."
      ],
      "confidence": "high"
    }
  ]
}
```

### 27.1 Informações obrigatórias para UX

Para cada jornada, informar:

* ator;
* objetivo;
* gatilho;
* frequência;
* criticidade;
* informações necessárias;
* ações permitidas;
* decisões;
* regras;
* permissões;
* etapas;
* exceções;
* tempo esperado;
* resultado;
* métrica de sucesso.

### 27.2 O business case não deverá definir

Salvo quando houver decisão previamente aprovada, o business case não deverá determinar:

* posição exata de componentes;
* cores;
* tipografia;
* estrutura visual detalhada;
* tecnologia frontend;
* componentes específicos;
* microinterações;
* padrões de implementação.

Essas decisões pertencem ao `ui-navigation.md` e ao Claude Design.

---

## 28. Retorno do `ui-navigation.md` ao business case

A análise de UX poderá identificar necessidades de negócio ainda não documentadas.

Exemplos:

* ator não identificado;
* etapa sem responsável;
* decisão sem regra;
* exceção sem tratamento;
* dado sem origem;
* permissão indefinida;
* ação irreversível;
* canal de suporte ausente;
* necessidade de recuperação;
* conflito entre personas;
* processo sem estado final.

Esses itens deverão ser registrados em:

```text
artifacts/business/ux-discovered-business-gaps.yaml
```

```yaml
business_gap:
  id: "BIZ-GAP-001"
  discovered_by: "ui-navigation"
  screen_or_journey_id: "TODO: identificador"
  description: "TODO: lacuna"
  impact: "TODO: impacto"
  classification: "unknown | assumption | conflict | missing_rule"
  owner: "TODO: responsavel"
  resolution_status: "open | resolved | accepted_risk"
```

O agente de UX não deverá resolver silenciosamente lacunas de negócio críticas.

---

## 29. Requisitos de negócio

Cada requisito deverá expressar uma necessidade verificável.

```yaml
business_requirement:
  id: "BRQ-001"
  title: "TODO: titulo"
  description: "TODO: necessidade"
  rationale: "TODO: por_que"
  source_ids:
    - "SOURCE-001"
  problem_ids:
    - "PROBLEM-001"
  stakeholder_ids:
    - "STK-001"
  capability_ids:
    - "CAP-001"
  priority: "must | should | could | wont"
  acceptance_measure: "TODO: medida"
  evidence_level: "confirmed | inferred | hypothetical"
```

Evitar requisitos como:

```text
O sistema deverá possuir um dashboard moderno.
```

Preferir:

```text
Gestores deverão identificar solicitações com risco de violação do SLA
em tempo suficiente para realizar uma intervenção.
```

---

## 30. Regras de negócio

Arquivo obrigatório:

```text
business/business-rules.yaml
```

```yaml
business_rule:
  id: "BR-001"
  name: "TODO: nome"
  description: "TODO: regra"
  rule_type: >
    eligibility | calculation | validation | authorization |
    classification | timing | routing | retention | compliance
  condition: "TODO: condicao"
  outcome: "TODO: resultado"
  exceptions:
    - "TODO: excecao"
  source_id: "TODO: fonte"
  owner: "TODO: responsavel"
  effective_from: "TODO: data"
  effective_until: "TODO: data_ou_null"
  configurable: true
  audit_required: true
  related_journeys:
    - "JRN-001"
  related_capabilities:
    - "CAP-001"
```

As regras deverão possuir linguagem suficientemente precisa para serem transformadas em:

* validações;
* decisões;
* permissões;
* cálculos;
* estados;
* rotas;
* testes.

---

## 31. Escopo

### 31.1 Dentro do escopo

```yaml
in_scope:
  capabilities:
    - "CAP-001"
  processes:
    - "PROC-TOBE-001"
  segments:
    - "SEG-001"
  geographies:
    - "TODO: localidade"
  channels:
    - "TODO: canal"
  integrations:
    - "TODO: integracao"
```

### 31.2 Fora do escopo

```yaml
out_of_scope:
  - item: "TODO: item"
    rationale: "TODO: justificativa"
    possible_future_phase: "TODO: fase"
```

### 31.3 Fronteiras

Definir:

* início e fim do processo;
* atores atendidos;
* unidades;
* localidades;
* produtos;
* canais;
* dados;
* períodos;
* sistemas;
* integrações;
* decisões automatizadas;
* atividades humanas.

### 31.4 Não objetivos

```yaml
non_goal:
  id: "NON-GOAL-001"
  description: "TODO: o_que_nao_se_pretende_resolver"
  rationale: "TODO: justificativa"
```

---

## 32. Priorização

Utilizar uma técnica explícita.

```yaml
priority:
  method: "MoSCoW | RICE | WSJF | value_vs_effort"
  item_id: "TODO: identificador"
  business_value: "TODO: pontuacao"
  urgency: "TODO: pontuacao"
  risk_reduction: "TODO: pontuacao"
  reach: "TODO: pontuacao"
  effort: "TODO: pontuacao"
  final_score: "TODO: resultado"
  classification: "must | should | could | wont"
```

Capacidades críticas deverão ser priorizadas antes de funcionalidades cosméticas.

---

## 33. Objetivos e resultados esperados

Separar:

* output: o que será entregue;
* outcome: mudança de comportamento ou desempenho;
* impacto: contribuição estratégica.

Exemplo:

| Nível   | Exemplo                               |
| ------- | ------------------------------------- |
| Output  | Painel de priorização implementado    |
| Outcome | Gestores intervêm antes do vencimento |
| Impacto | Redução de violações do SLA           |

```yaml
business_outcome:
  id: "OUTCOME-001"
  description: "TODO: resultado"
  beneficiary: "TODO: beneficiario"
  related_problem_ids:
    - "PROBLEM-001"
  enabling_capabilities:
    - "CAP-001"
  metric_ids:
    - "METRIC-001"
  target_date: "TODO: data"
```

---

## 34. Árvore de métricas

Arquivo obrigatório:

```text
artifacts/business/outcome-kpi-tree.yaml
```

```yaml
metric_tree:
  strategic_objective:
    id: "OBJ-001"
    name: "TODO: objetivo"

  outcomes:
    - outcome_id: "OUTCOME-001"
      leading_indicators:
        - "METRIC-LEAD-001"
      lagging_indicators:
        - "METRIC-LAG-001"
      guardrail_metrics:
        - "METRIC-GUARD-001"
```

### 34.1 Definição de KPI

```yaml
metric:
  id: "METRIC-001"
  name: "TODO: nome"
  description: "TODO: definicao"
  type: "leading | lagging | guardrail | operational | financial"
  formula: "TODO: formula"
  unit: "TODO: unidade"
  direction: "increase | decrease | maintain"
  baseline: "TODO: valor_atual"
  target: "TODO: valor_alvo"
  threshold:
    minimum_acceptable: "TODO: valor"
    expected: "TODO: valor"
    exceptional: "TODO: valor"
  measurement_frequency: "TODO: frequencia"
  source: "TODO: fonte"
  owner: "TODO: responsavel"
  target_date: "TODO: data"
  segmentation:
    - "TODO: segmentacao"
```

### 34.2 Métricas de proteção

Todo benefício deverá considerar métricas que previnam otimizações nocivas.

Exemplos:

* reduzir tempo sem aumentar erros;
* reduzir custo sem reduzir satisfação;
* automatizar sem aumentar risco;
* elevar conversão sem elevar fraude;
* aumentar produtividade sem elevar turnover.

---

## 35. Benefícios

Classificar benefícios como:

* financeiros diretos;
* financeiros indiretos;
* produtividade;
* capacidade;
* receita;
* redução de custo;
* redução de risco;
* compliance;
* experiência;
* qualidade;
* velocidade;
* informação;
* sustentabilidade;
* valor estratégico.

```yaml
benefit:
  id: "BENEFIT-001"
  name: "TODO: beneficio"
  category: "TODO: categoria"
  description: "TODO: descricao"
  beneficiary: "TODO: beneficiario"
  metric_id: "METRIC-001"
  baseline: "TODO: baseline"
  target: "TODO: target"
  calculation: "TODO: formula"
  annual_value: "TODO: valor"
  currency: "TODO: moeda"
  realization_start: "TODO: data"
  ramp_up: "TODO: curva_de_realizacao"
  confidence: "high | medium | low"
  owner: "TODO: responsavel"
  double_counting_checked: true
```

Benefícios não financeiros deverão continuar mensuráveis por indicadores adequados.

---

## 36. Plano de realização de benefícios

O valor não deverá ser presumido apenas porque a solução foi entregue.

```yaml
benefit_realization:
  benefit_id: "BENEFIT-001"
  required_business_changes:
    - "TODO: mudanca"
  required_adoption:
    - "TODO: comportamento"
  dependencies:
    - "TODO: dependencia"
  owner: "TODO: responsavel"
  measurement_start: "TODO: data"
  review_frequency: "TODO: frequencia"
  corrective_action: "TODO: acao_quando_fora_da_meta"
```

---

## 37. Custos

Considerar o custo total de propriedade.

### 37.1 Custos de implementação

* descoberta;
* design;
* desenvolvimento;
* arquitetura;
* dados;
* integrações;
* licenças;
* infraestrutura;
* segurança;
* testes;
* migração;
* implantação;
* treinamento;
* gestão da mudança;
* contingência.

### 37.2 Custos recorrentes

* pessoas;
* suporte;
* nuvem;
* modelos de IA;
* armazenamento;
* observabilidade;
* licenças;
* fornecedores;
* manutenção;
* atendimento;
* segurança;
* compliance;
* evolução;
* atualização de dados;
* reprocessamento.

```yaml
cost:
  id: "COST-001"
  category: "TODO: categoria"
  description: "TODO: descricao"
  type: "one_time | recurring | variable"
  amount: "TODO: valor"
  currency: "TODO: moeda"
  period: "TODO: periodo"
  quantity_driver: "TODO: direcionador"
  calculation: "TODO: formula"
  source_id: "TODO: fonte"
  confidence: "high | medium | low"
```

---

## 38. Análise financeira

Quando aplicável, calcular:

* investimento inicial;
* custo recorrente;
* benefício bruto;
* benefício líquido;
* fluxo de caixa;
* ROI;
* payback;
* valor presente líquido;
* taxa interna de retorno;
* custo total de propriedade;
* ponto de equilíbrio.

### 38.1 Fórmulas

```text
Benefício líquido = benefícios totais − custos totais

ROI = benefício líquido acumulado ÷ investimento total

Payback = período necessário para o benefício acumulado
          igualar o investimento acumulado

VPL = soma dos fluxos de caixa descontados − investimento inicial
```

### 38.2 Premissas financeiras

```yaml
financial_assumptions:
  analysis_horizon_months: "TODO: meses"
  discount_rate: "TODO: taxa"
  inflation_rate: "TODO: taxa"
  tax_rate: "TODO: taxa"
  currency: "TODO: moeda"
  benefit_ramp_up: "TODO: curva"
  contingency_rate: "TODO: taxa"
```

### 38.3 Cenários

```yaml
financial_scenario:
  id: "SCENARIO-BASE"
  name: "Base"
  probability: "TODO: probabilidade"
  assumptions:
    adoption_rate: "TODO: taxa"
    benefit_realization: "TODO: percentual"
    implementation_cost: "TODO: valor"
    recurring_cost: "TODO: valor"
  results:
    roi: "TODO: valor"
    payback_months: "TODO: meses"
    npv: "TODO: valor"
```

Criar, no mínimo:

* conservador;
* base;
* otimista.

---

## 39. Viabilidade operacional

Avaliar:

* processo futuro;
* capacidade das equipes;
* novos papéis;
* suporte;
* treinamento;
* mudança organizacional;
* volume;
* horário de operação;
* contingência;
* procedimentos manuais;
* dependência de terceiros;
* impacto sobre processos adjacentes.

```yaml
operational_feasibility:
  required_roles:
    - "TODO: papel"
  required_process_changes:
    - "TODO: mudanca"
  training_required:
    - "TODO: treinamento"
  support_model: "TODO: modelo"
  operating_hours: "TODO: horario"
  manual_fallback: "TODO: contingencia"
  readiness_score: "TODO: pontuacao"
```

---

## 40. Viabilidade tecnológica

A avaliação deverá ser conduzida em nível suficiente para a decisão de negócio.

Considerar:

* sistemas existentes;
* integrações;
* disponibilidade de dados;
* desempenho;
* escalabilidade;
* segurança;
* privacidade;
* ambientes;
* licenças;
* fornecedores;
* maturidade tecnológica;
* lock-in;
* suporte;
* competências;
* obsolescência.

```yaml
technical_feasibility:
  capability_id: "CAP-001"
  assessment: "feasible | feasible_with_constraints | uncertain | infeasible"
  dependencies:
    - "TODO: dependencia"
  constraints:
    - "TODO: restricao"
  proof_required: true
  proof_type: "prototype | spike | benchmark | integration-test"
```

---

## 41. Dados e informação

Para cada jornada, identificar informações necessárias.

```yaml
business_information_requirement:
  id: "BIR-001"
  journey_id: "JRN-001"
  capability_id: "CAP-001"
  information: "TODO: informacao"
  purpose: "TODO: finalidade"
  required_by_actor: "TODO: ator"
  timing: "TODO: momento"
  freshness: "TODO: atualidade"
  sensitivity: "TODO: classificacao"
  source_status: "existing | partial | missing | unknown"
  source_candidate: "TODO: fonte"
```

Essas necessidades deverão alimentar o `data-spec.md`.

---

## 42. Necessidades de integração e API

O business case deverá identificar capacidades de integração sem definir prematuramente os endpoints.

```yaml
business_integration_requirement:
  id: "BINT-001"
  capability_id: "CAP-001"
  purpose: "TODO: finalidade"
  external_or_internal_party: "TODO: sistema_ou_parte"
  information_exchanged:
    - "TODO: informacao"
  direction: "inbound | outbound | bidirectional"
  timing: "real_time | near_real_time | batch | on_demand"
  business_criticality: "critical | high | medium | low"
  failure_impact: "TODO: impacto"
```

Esses requisitos deverão alimentar o `api-contract.md` e a arquitetura de integração.

---

## 43. Restrições

Classificar:

```yaml
constraint:
  id: "CONSTRAINT-001"
  category: >
    legal | regulatory | contractual | financial |
    schedule | technology | data | security |
    privacy | operational | organizational | accessibility
  description: "TODO: restricao"
  source_id: "TODO: fonte"
  mandatory: true
  impact: "TODO: impacto"
  related_capabilities:
    - "CAP-001"
```

Restrições não deverão ser registradas como riscos. Uma restrição já existe; um risco poderá ou não ocorrer.

---

## 44. Dependências

```yaml
dependency:
  id: "DEPENDENCY-001"
  description: "TODO: dependencia"
  type: "internal | external | technical | regulatory | commercial"
  owner: "TODO: responsavel"
  required_by: "TODO: data"
  current_status: "available | planned | at_risk | unavailable"
  impact_if_unavailable: "TODO: impacto"
  alternative: "TODO: alternativa"
```

---

## 45. Hipóteses e premissas

Arquivo obrigatório:

```text
business/assumption-register.yaml
```

```yaml
assumption:
  id: "ASM-001"
  description: "TODO: premissa"
  category: >
    desirability | viability | feasibility |
    adaptability | adoption | financial | operational
  importance: "high | medium | low"
  evidence_strength: "strong | moderate | weak | none"
  risk_score: "TODO: pontuacao"
  owner: "TODO: responsavel"
  validation_required: true
  validation_method: "TODO: metodo"
  decision_if_invalidated: "TODO: acao"
```

Premissas de alto impacto e baixa evidência deverão ser priorizadas para teste.

---

## 46. Plano de experimentação

Arquivo obrigatório:

```text
business/experiment-backlog.yaml
```

```yaml
experiment:
  id: "EXP-001"
  assumption_id: "ASM-001"
  hypothesis: "TODO: hipotese_testavel"
  test_method: >
    interview | survey | prototype | landing_page |
    concierge | wizard_of_oz | technical_spike |
    data_analysis | pilot | a_b_test
  target_participants: "TODO: publico"
  sample_size: "TODO: quantidade"
  metric: "TODO: metrica"
  success_threshold: "TODO: limiar"
  failure_threshold: "TODO: limiar"
  duration: "TODO: duracao"
  cost_limit: "TODO: limite"
  owner: "TODO: responsavel"
  status: "planned | running | passed | failed | inconclusive"
  resulting_decision: "TODO: decisao"
```

Uma demonstração de interesse não deverá ser tratada automaticamente como evidência de disposição para pagar, adotar ou mudar comportamento.

---

## 47. Riscos

Arquivo obrigatório:

```text
business/risk-register.yaml
```

```yaml
risk:
  id: "RISK-001"
  description: "TODO: evento_de_risco"
  cause: "TODO: causa"
  consequence: "TODO: consequencia"
  category: >
    strategic | market | adoption | financial |
    operational | technology | data | security |
    privacy | legal | regulatory | vendor | delivery
  probability: 1
  impact: 1
  exposure: "TODO: probabilidade_x_impacto"
  proximity: "immediate | near_term | medium_term | long_term"
  owner: "TODO: responsavel"
  response: "avoid | mitigate | transfer | accept"
  mitigation_actions:
    - "TODO: acao"
  contingency:
    - "TODO: contingencia"
  trigger:
    - "TODO: indicador"
  residual_probability: 1
  residual_impact: 1
  status: "open | monitored | mitigated | occurred | closed"
```

O risco deverá ser escrito como:

```text
Devido a [causa], poderá ocorrer [evento], provocando [impacto].
```

---

## 48. Compliance, segurança e ética

Avaliar:

* privacidade;
* proteção de dados;
* segurança da informação;
* propriedade intelectual;
* acessibilidade;
* transparência;
* explicabilidade;
* viés;
* discriminação;
* uso aceitável;
* supervisão humana;
* retenção;
* auditoria;
* transferência internacional;
* direitos dos titulares;
* impacto sobre emprego e funções.

```yaml
compliance_requirement:
  id: "COMP-001"
  source: "TODO: lei_politica_ou_norma"
  requirement: "TODO: requisito"
  affected_capabilities:
    - "CAP-001"
  required_controls:
    - "TODO: controle"
  evidence_required:
    - "TODO: evidencia"
  owner: "TODO: responsavel"
```

---

## 49. Adoção e gestão da mudança

A solução somente gerará valor se os comportamentos necessários forem adotados.

```yaml
change_impact:
  stakeholder_id: "STK-001"
  current_behavior: "TODO: comportamento_atual"
  required_behavior: "TODO: comportamento_futuro"
  change_magnitude: "high | medium | low"
  resistance_risk: "high | medium | low"
  enablement:
    - "TODO: acao"
  adoption_metric:
    - "TODO: metrica"
```

Avaliar:

* consciência;
* desejo;
* conhecimento;
* capacidade;
* reforço;
* comunicação;
* treinamento;
* suporte;
* incentivos;
* liderança;
* revisão de metas;
* mudanças de processo.

---

## 50. Roadmap

O roadmap deverá ser orientado por redução de risco e geração progressiva de valor.

```yaml
roadmap:
  phases:
    - phase_id: "PHASE-0"
      name: "Discovery and validation"
      objective: "TODO: objetivo"
      capabilities:
        - "TODO: capacidade"
      hypotheses_tested:
        - "ASM-001"
      exit_criteria:
        - "TODO: criterio"

    - phase_id: "PHASE-1"
      name: "Minimum viable product"
      objective: "TODO: objetivo"
      capabilities:
        - "CAP-001"
      target_segments:
        - "SEG-001"
      exit_criteria:
        - "TODO: criterio"

    - phase_id: "PHASE-2"
      name: "Scale"
      objective: "TODO: objetivo"
      exit_criteria:
        - "TODO: criterio"
```

Cada fase deverá possuir:

* objetivo;
* valor esperado;
* escopo;
* hipóteses;
* dependências;
* custos;
* riscos;
* métricas;
* critérios de entrada;
* critérios de saída;
* decisão de continuidade.

---

## 51. MVP

O MVP deverá ser o menor conjunto capaz de testar hipóteses críticas e gerar um resultado observável.

```yaml
mvp:
  objective: "TODO: objetivo_de_aprendizado_e_valor"
  target_segment_ids:
    - "SEG-001"
  included_capabilities:
    - "CAP-001"
  excluded_capabilities:
    - "CAP-009"
  assumptions_tested:
    - "ASM-001"
  success_metrics:
    - "METRIC-001"
  maximum_duration: "TODO: duracao"
  maximum_budget: "TODO: orcamento"
  go_forward_criteria:
    - "TODO: criterio"
  stop_criteria:
    - "TODO: criterio"
```

O MVP não deverá ser simplesmente uma versão de baixa qualidade da solução final.

---

## 52. Modelo operacional

Definir:

```yaml
operating_model:
  process_owner: "TODO: responsavel"
  product_owner: "TODO: responsavel"
  service_owner: "TODO: responsavel"
  support_tiers:
    - "TODO: nivel"
  service_hours: "TODO: horario"
  service_levels:
    - "TODO: SLA"
  incident_management: "TODO: processo"
  change_management: "TODO: processo"
  release_governance: "TODO: governanca"
  continuous_improvement: "TODO: processo"
```

---

## 53. Decisão solicitada

O business case deverá terminar com uma decisão explícita.

```yaml
decision_request:
  decision: >
    approve_discovery | approve_experiment |
    approve_pilot | approve_mvp |
    approve_full_investment | revise | pause | reject
  requested_from: "TODO: forum_ou_responsavel"
  amount_requested: "TODO: valor"
  resources_requested:
    - "TODO: recurso"
  decision_deadline: "TODO: data"
  consequences_of_approval:
    - "TODO: consequencia"
  consequences_of_rejection:
    - "TODO: consequencia"
```

---

## 54. Critérios de decisão

```yaml
decision_criteria:
  strategic_alignment:
    weight: 10
    score: "TODO: 0_a_10"

  problem_clarity:
    weight: 10
    score: "TODO: 0_a_10"

  customer_desirability:
    weight: 15
    score: "TODO: 0_a_10"

  value_proposition_strength:
    weight: 10
    score: "TODO: 0_a_10"

  quantified_benefits:
    weight: 10
    score: "TODO: 0_a_10"

  financial_attractiveness:
    weight: 10
    score: "TODO: 0_a_10"

  operational_feasibility:
    weight: 10
    score: "TODO: 0_a_10"

  technical_and_data_feasibility:
    weight: 10
    score: "TODO: 0_a_10"

  risk_and_compliance:
    weight: 10
    score: "TODO: 0_a_10"

  evidence_quality:
    weight: 5
    score: "TODO: 0_a_10"
```

Cálculo:

```text
pontuação ponderada =
Σ (peso do critério × pontuação do critério) ÷ 10
```

Interpretação sugerida:

| Pontuação | Classificação | Orientação                                            |
| --------: | ------------- | ----------------------------------------------------- |
|    85–100 | Muito forte   | Aprovar, sujeito às condições registradas             |
|     70–84 | Forte         | Aprovar validação, piloto ou implementação controlada |
|     55–69 | Parcial       | Corrigir lacunas antes de ampliar investimento        |
|     40–54 | Fraco         | Reestruturar e testar hipóteses críticas              |
|      0–39 | Insuficiente  | Não aprovar no formato atual                          |

Uma pontuação alta não deverá substituir a análise de riscos críticos ou requisitos mandatórios.

---

## 55. Evidências

Arquivo obrigatório:

```text
business/evidence-register.yaml
```

```yaml
evidence:
  id: "EVIDENCE-001"
  description: "TODO: evidencia"
  type: >
    quantitative_data | qualitative_research |
    observation | experiment | benchmark |
    contract | regulation | system_record
  source_id: "SOURCE-001"
  collected_at: "TODO: data"
  population_or_sample: "TODO: amostra"
  reliability: "high | medium | low"
  supports:
    - "PROBLEM-001"
    - "ASM-001"
  limitations:
    - "TODO: limitacao"
```

---

## 56. Matriz de rastreabilidade

Arquivo obrigatório:

```text
artifacts/business/business-traceability-matrix.json
```

A matriz deverá conectar:

```text
objetivo estratégico
→ problema
→ segmento
→ trabalho
→ dor ou ganho
→ proposta de valor
→ benefício
→ capacidade
→ jornada
→ requisito
→ regra
→ necessidade de UX
→ necessidade de dados
→ integração
→ KPI
→ teste
```

Exemplo:

```json
{
  "traceability": [
    {
      "strategicObjectiveId": "OBJ-001",
      "problemId": "PROBLEM-001",
      "segmentId": "SEG-001",
      "jobIds": ["JOB-001"],
      "painIds": ["PAIN-001"],
      "valuePropositionId": "VP-001",
      "benefitIds": ["BENEFIT-001"],
      "capabilityId": "CAP-001",
      "journeyId": "JRN-001",
      "businessRequirementIds": ["BRQ-001"],
      "businessRuleIds": ["BR-001"],
      "uxRequirementIds": ["UX-BIZ-001"],
      "informationRequirementIds": ["BIR-001"],
      "integrationRequirementIds": ["BINT-001"],
      "metricIds": ["METRIC-001"]
    }
  ]
}
```

---

## 57. Artefatos obrigatórios

```text
business/
├── business-case.md
├── business-model-canvas.yaml
├── value-proposition-canvases.yaml
├── stakeholder-map.yaml
├── business-rules.yaml
├── source-register.yaml
├── evidence-register.yaml
├── assumption-register.yaml
├── experiment-backlog.yaml
├── risk-register.yaml
├── business-decisions.md
└── benefits-realization-plan.yaml

artifacts/business/
├── input-context-analysis.json
├── problem-tree.md
├── business-capability-map.yaml
├── outcome-kpi-tree.yaml
├── alternatives-assessment.yaml
├── business-to-ux-requirements.json
├── ux-discovered-business-gaps.yaml
├── business-traceability-matrix.json
├── business-case-scorecard.yaml
└── executive-summary.md
```

---

## 58. Responsabilidades dos agentes

### Agente de Estratégia e Negócios

Responsável por:

* analisar o contexto;
* estruturar o problema;
* identificar stakeholders;
* construir o Business Model Canvas;
* construir o Value Proposition Canvas;
* definir proposta de valor;
* levantar capacidades;
* comparar alternativas;
* quantificar benefícios;
* avaliar custos;
* registrar hipóteses;
* propor experimentos;
* analisar riscos;
* manter rastreabilidade.

### Agente 03 — UX/UI Designer

Deverá:

* consumir personas, jornadas, capacidades e regras;
* transformar necessidades em experiência;
* identificar lacunas de negócio;
* não inventar regras críticas;
* registrar implicações descobertas durante o design;
* manter rastreabilidade com os requisitos de negócio.

### Arquiteto de Dados

Deverá:

* consumir necessidades de informação;
* identificar fontes;
* mapear dados ausentes;
* criar modelos de dados;
* definir qualidade e governança;
* devolver ao negócio eventuais inviabilidades ou lacunas.

### Agente de Design de API

Deverá:

* consumir capacidades e requisitos de integração;
* transformar necessidades em operações;
* preservar semântica de negócio;
* evitar modelagem baseada apenas nas telas.

### Agente de Arquitetura de Soluções

Deverá:

* avaliar viabilidade;
* identificar restrições;
* propor alternativas;
* estimar implicações técnicas;
* validar dependências;
* evitar decisões tecnológicas sem necessidade de negócio.

### Agente de Produto

Deverá:

* decompor capacidades em requisitos;
* priorizar backlog;
* definir critérios de aceite;
* manter ligação com outcomes e métricas.

### Agente de QA

Deverá:

* validar regras;
* testar jornadas;
* verificar critérios de sucesso;
* garantir que outputs técnicos apoiem outcomes de negócio.

### Agente de Segurança e Compliance

Deverá:

* validar obrigações;
* mapear controles;
* avaliar riscos;
* revisar dados, decisões automatizadas e supervisão humana.

---

## 59. Critérios de aceite

O business case somente poderá receber status `approved` quando:

* [ ] o contexto estratégico estiver documentado;
* [ ] o problema estiver separado da solução;
* [ ] causas e consequências estiverem identificadas;
* [ ] a linha de base estiver disponível ou possuir plano de coleta;
* [ ] stakeholders estiverem mapeados;
* [ ] clientes, usuários, pagadores e beneficiários estiverem diferenciados;
* [ ] segmentos prioritários estiverem definidos;
* [ ] personas possuírem evidência ou classificação como hipótese;
* [ ] trabalhos, dores e ganhos estiverem mapeados;
* [ ] a proposta de valor estiver vinculada aos segmentos;
* [ ] os nove blocos do modelo de negócio estiverem preenchidos;
* [ ] canais e relacionamentos estiverem definidos;
* [ ] captura de valor estiver definida;
* [ ] recursos, atividades e parceiros estiverem identificados;
* [ ] custos de implementação e operação estiverem considerados;
* [ ] alternativas, incluindo não fazer nada, tiverem sido comparadas;
* [ ] capacidades de negócio estiverem identificadas;
* [ ] processo atual e futuro estiverem documentados;
* [ ] jornadas de negócio estiverem definidas;
* [ ] regras de negócio estiverem explícitas;
* [ ] escopo e não objetivos estiverem claros;
* [ ] outputs, outcomes e impactos estiverem diferenciados;
* [ ] KPIs possuírem fórmula, baseline e meta;
* [ ] benefícios estiverem quantificados ou possuírem plano de quantificação;
* [ ] custos e premissas financeiras estiverem documentados;
* [ ] cenários financeiros tiverem sido avaliados;
* [ ] viabilidade operacional estiver avaliada;
* [ ] viabilidade tecnológica e de dados estiver avaliada;
* [ ] hipóteses críticas estiverem registradas;
* [ ] experimentos estiverem definidos para hipóteses prioritárias;
* [ ] riscos possuírem owner e resposta;
* [ ] restrições estiverem separadas dos riscos;
* [ ] dependências estiverem identificadas;
* [ ] impactos de mudança e adoção estiverem documentados;
* [ ] requisitos de UX estiverem derivados das jornadas;
* [ ] necessidades de dados estiverem identificadas;
* [ ] necessidades de integração estiverem identificadas;
* [ ] materiais anexados tiverem sido incorporados ao contexto;
* [ ] fatos e inferências estiverem diferenciados;
* [ ] a matriz de rastreabilidade estiver completa;
* [ ] a decisão solicitada estiver explícita;
* [ ] a recomendação estiver sustentada por evidências.

---

## 60. Definition of Done

O business case será considerado concluído quando existir correspondência explícita entre:

```text
contexto estratégico
→ problema comprovado
→ segmento afetado
→ trabalho, dor ou ganho
→ proposta de valor
→ resultado esperado
→ benefício
→ capacidade
→ processo futuro
→ jornada
→ requisito
→ regra
→ experiência
→ dado
→ integração
→ métrica
→ evidência de realização
```

Quando qualquer elo essencial estiver ausente, o documento deverá permanecer como:

```text
under_review
```

---

## 61. Restrições de elaboração

Os agentes não deverão:

* inventar números para tornar o business case atraente;
* tratar opinião executiva como evidência conclusiva;
* criar funcionalidades antes de compreender o problema;
* confundir usuário com comprador;
* criar uma proposta de valor única para segmentos incompatíveis;
* utilizar apenas médias quando a distribuição for relevante;
* quantificar benefícios sem fórmula;
* contabilizar o mesmo benefício mais de uma vez;
* ignorar custos recorrentes;
* omitir curva de adoção;
* presumir que implantação técnica significa realização de valor;
* criar telas sem jornada;
* criar jornadas sem resultado;
* criar métricas sem fonte;
* criar regras sem owner;
* criar hipóteses sem plano de validação;
* resolver lacunas críticas por inferência silenciosa;
* incorporar dados anexados sem registrar proveniência;
* reproduzir dados pessoais desnecessariamente;
* declarar o caso aprovado apenas com base em pontuação.

---

## 62. Resultado esperado

Ao final, o projeto deverá possuir:

1. um problema claramente definido e sustentado por evidências;
2. contexto estratégico e urgência documentados;
3. stakeholders, segmentos e personas mapeados;
4. Value Proposition Canvas por segmento prioritário;
5. Business Model Canvas completo;
6. alternativas de solução comparadas;
7. proposta de valor específica e mensurável;
8. mapa de capacidades de negócio;
9. processos atual e futuro;
10. jornadas de negócio completas;
11. regras, restrições e dependências explícitas;
12. escopo, não objetivos e prioridades;
13. KPIs ligados a outcomes;
14. benefícios e custos quantificados;
15. análise financeira por cenários;
16. análise de viabilidade operacional, técnica e de dados;
17. hipóteses e experimentos priorizados;
18. riscos e mitigadores;
19. requisitos de negócio para o `ui-navigation.md`;
20. necessidades de informação para o `data-spec.md`;
21. necessidades de integração para o `api-contract.md`;
22. incorporação rastreável dos materiais fornecidos pelo usuário;
23. decisão executiva clara;
24. rastreabilidade ponta a ponta entre estratégia, experiência e valor realizado.

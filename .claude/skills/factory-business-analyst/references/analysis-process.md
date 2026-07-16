# Processo de análise

## Etapa 1 — Entendimento do negócio

Analisar: problema; oportunidade; causas; consequências; urgência; estratégia;
stakeholders; usuários; restrições; riscos.

## Etapa 2 — Jobs To Be Done

```yaml
job_to_be_done:
  id:
  actor:
  situation:
  motivation:
  expected_outcome:
  current_alternative:
  pain_points: []
  frequency:
  evidence_refs: []
  confidence:
```

Produzir também `pain-points-catalog`.

## Etapa 3 — Processo AS-IS

Modelar: gatilhos; etapas; decisões; papéis; sistemas; dados; regras; controles;
exceções; volumes; tempos; filas; custos; erros; retrabalho; gargalos.

Produzir `as-is-process-model`.

## Etapa 4 — Processo TO-BE

Definir: capacidades; automações; decisões assistidas; intervenções humanas; controles;
integrações; resultados; métricas; exceções; fallback.

Produzir `to-be-process-model`.

## Etapa 5 — Inventário de decisões

Para cada decisão registrar: owner; frequência; janela; entradas; ações possíveis;
restrições; método atual; custos dos erros; tolerância à automação; necessidade de
auditoria; necessidade de explicação; possibilidade de override.

Produzir `business-decision-catalog`.

## Etapa 6 — Requisitos funcionais

Para cada requisito: ator; capacidade; gatilho; entradas; saídas; pré-condições;
pós-condições; regras; permissões; fluxo principal; fluxos alternativos; exceções;
critérios de aceite.

Produzir `functional-requirements-spec`.

## Etapa 7 — Regras de negócio

```yaml
business_rule:
  id:
  description:
  rule_type:
  source:
  owner:
  condition:
  action:
  exceptions: []
  precedence:
  effective_date:
  expiration_date:
  evidence_status:
  test_scenarios: []
```

Produzir `business-rules-catalog`.

## Etapa 8 — Requisitos de dados

Para cada dado: propósito; decisão relacionada; requisito relacionado; entidade;
atributo; origem; owner; granularidade; temporalidade; frequência; latência; histórico;
qualidade; sensibilidade; retenção; uso em treinamento; uso em inferência; uso em
feedback; regra de acesso.

Produzir `data-requirements-spec`. Não inventar fontes; não presumir qualidade,
disponibilidade ou autorização.

## Etapa 9 — Avaliação de oportunidades analíticas

Classificar cada oportunidade como: `sem IA`; `automação baseada em regras`;
`analytics descritivo`; `analytics diagnóstico`; `classificação`; `regressão`;
`forecast`; `ranking`; `recomendação`; `detecção de anomalias`; `segmentação`; `NLP`;
`visão computacional`; `geração`; `RAG`; `agente`; `otimização`; `simulação`;
`causal inference`.

Para cada oportunidade avaliar: valor; viabilidade; dados; risco; custo;
explicabilidade; ação resultante; baseline; forma de validação.

Produzir `ai-opportunity-map`. Considerar solução sem IA como alternativa válida.

## Etapa 10 — Especificação de previsões

Definir: decisão; target; unidade; horizonte; frequência; janela de ação; baseline;
custo dos erros; métricas; threshold; explicabilidade; human-in-the-loop; latência;
batch ou online; fallback.

Produzir `prediction-requirements`. Target sem horizonte temporal é inválido. Evitar
vazamento temporal entre treinamento e previsão.

## Etapa 11 — Especificação de inferências (GenAI/agente)

Definir: tarefa; entradas; fontes autorizadas; grounding; formato de saída; citações;
ferramentas; memória; ações permitidas/proibidas; autonomia; validação humana;
factualidade; segurança; latência; custo; fallback.

Produzir `genai-inference-requirements`.

## Etapa 12 — Especificação de otimizações

Definir: decisão; função objetivo; variáveis; restrições; horizonte; frequência;
trade-offs; penalidades; critérios de viabilidade; fallback; simulação necessária.

Produzir `optimization-requirements`.

## Etapa 13 — Critérios de sucesso e aceite

Relacionar: resultado; KPI; baseline; meta; horizonte; owner; evidência; requisito;
cenário de aceite.

Produzir `business-acceptance-spec` e `kpi-framework`.

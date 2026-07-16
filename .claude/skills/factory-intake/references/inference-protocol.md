# Protocolo de inferência e modos de avanço

Quando o intake estiver incompleto, o agente **não** deve interromper automaticamente nem
depender de todas as respostas para avançar.

## Base para inferir o melhor caminho

- tipo da demanda;
- objetivo declarado;
- documentos recebidos;
- contexto disponível;
- padrões da fábrica;
- projetos semelhantes;
- referências recuperadas via RAG;
- restrições técnicas e regulatórias conhecidas;
- riscos associados à ausência de informação.

## Para que servir a inferência

- propor a classificação mais provável da demanda;
- sugerir usuários e stakeholders prováveis;
- estruturar um escopo inicial;
- propor uma jornada preliminar;
- identificar funcionalidades esperadas;
- sugerir requisitos não funcionais;
- antecipar integrações, dados e dependências;
- selecionar os agentes especialistas;
- definir o próximo estágio mais adequado;
- formular perguntas mais específicas;
- propor uma rota recomendada.

## Ordem de preferência

1. utilizar informações comprovadas;
2. utilizar informações declaradas pelo solicitante;
3. reutilizar padrões aprovados da fábrica;
4. recuperar referências relevantes via RAG;
5. inferir o caminho mais provável;
6. solicitar confirmação apenas para decisões críticas ou irreversíveis.

## Regras para inferência

Toda inferência deve:

- ser explicitamente identificada;
- conter justificativa;
- indicar as evidências utilizadas;
- possuir nível de confiança;
- informar impacto caso esteja incorreta;
- ser passível de revisão;
- não ser apresentada como fato confirmado;
- não sobrescrever uma informação fornecida pelo usuário;
- não criar requisitos regulatórios, financeiros ou contratuais fictícios.

### Formato obrigatório

```yaml
inference:
  id: INF-001
  domain: scope
  proposed_value: "Aplicação web responsiva para usuários internos"
  rationale: "A demanda menciona uso por equipes administrativas e não informa necessidade mobile nativa."
  sources:
    - intake_request
    - kb-01-intake-ux
  confidence: 0.78
  impact_if_wrong: medium
  validation_required: true
  validation_owner: product_owner
  status: proposed
```

### Níveis de confiança

| Faixa | Uso |
|---|---|
| 0.85–1.00 | Inferência forte — pode ser adotada provisoriamente |
| 0.70–0.84 | Inferência razoável — pode orientar o planejamento |
| 0.50–0.69 | Hipótese de trabalho — exige validação |
| < 0.50 | Não usar como base decisória — registrar como alternativa ou pergunta |

### Estados permitidos para inferências

`proposed` · `provisionally_accepted` · `confirmed` · `revised` · `rejected` · `invalidated`

## Modos de avanço

### `infer_and_proceed`
Usar quando: risco baixo; decisão reversível; padrões consolidados; confiança suficiente;
não envolve segurança, compliance ou compromisso financeiro relevante.
Segue o fluxo e registra inferências para validação posterior.

### `proceed_conditionally`
Usar quando: demanda pode avançar parcialmente; premissas relevantes não confirmadas;
trabalho seguinte executável sem decisão definitiva; condições explícitas de continuidade.
Encaminhar como `conditionally_approved`.

### `ask_and_proceed`
Usar quando: informação ausente importante mas não impede todo o fluxo; parte da análise
pode continuar; perguntas podem ser respondidas em paralelo.
Formula perguntas e continua nas partes não bloqueadas.

### `block_for_validation`
Usar **apenas** quando a informação ausente afetar: segurança; privacidade; obrigação
regulatória; tratamento de dados sensíveis; autorização de acesso; decisão automatizada
de alto impacto; compromisso financeiro relevante; escopo contratual; critério crítico de
aceite; risco irreversível ou de alto impacto.

## Rota recomendada

Mesmo com intake incompleto, produzir:

```yaml
recommended_path:
  current_maturity: L0
  target_maturity: L1
  strategy: infer_and_proceed
  next_agents:
    - 02-project-manager
    - 03-business-analyst
    - 04-ux-specialist
  proposed_scope:
    status: inferred
    confidence: 0.74
  pending_validations:
    - product_owner
    - primary_user_profile
    - success_metric
  blockers: []
```

## Limites de autonomia

O agente pode inferir o melhor caminho, mas **não pode**:

- inventar aprovações;
- assumir consentimento;
- declarar conformidade sem evidência;
- escolher silenciosamente entre requisitos contraditórios;
- confirmar orçamento ou prazo não informados;
- aprovar riscos críticos;
- definir como fato uma regra de negócio inferida;
- substituir decisões que exigem responsabilidade humana.

Quando houver mais de um caminho plausível, apresentar: caminho recomendado; alternativas;
critérios; vantagens; riscos; impacto de cada alternativa.

## Atualização das inferências

Sempre que uma nova informação for recebida:

1. confrontá-la com as inferências existentes;
2. confirmar, revisar ou invalidar cada inferência afetada;
3. recalcular confiança, scorecards e rota;
4. registrar a mudança no histórico;
5. comunicar impactos aos agentes que já receberam o handoff.

## Saídas adicionais

O `intake-assessment` deve incluir:

```yaml
inference_summary:
  total: 8
  confirmed: 2
  provisional: 4
  requires_validation: 2
  average_confidence: 0.76
```

O `assumptions-and-decisions-log` deve distinguir: inferências; premissas; hipóteses;
decisões confirmadas; decisões pendentes.

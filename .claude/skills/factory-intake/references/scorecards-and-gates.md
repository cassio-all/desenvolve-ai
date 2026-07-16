# Scorecards, hard gates e decisões

## Scorecard 1 — Viabilidade e valor

Aplicar pesos conforme o tipo de demanda.

Critérios-base:

- clareza do problema;
- obrigatoriedade ou alinhamento estratégico;
- proposta de valor;
- benefícios;
- métricas;
- viabilidade;
- riscos;
- evidências;
- custo;
- urgência;
- consequências de não execução.

Demandas regulatórias, incidentes e vulnerabilidades **não** devem ser penalizadas por
ausência de retorno financeiro.

## Scorecard 2 — Produto e experiência

Critérios-base:

- objetivo;
- usuários;
- jornada;
- fluxos;
- navegação;
- simplicidade;
- acessibilidade;
- dados necessários;
- exceções;
- valor;
- métricas;
- critérios de aceite.

## Scorecard 3 — Prontidão de entrega

| Critério | Peso |
|---|---|
| Escopo e fronteiras | 10% |
| Requisitos funcionais | 15% |
| Regras de negócio | 10% |
| Requisitos não funcionais | 15% |
| Dados e IA | 10% |
| Integrações e dependências | 10% |
| Segurança, privacidade e compliance | 10% |
| Arquitetura e restrições | 5% |
| Operação e observabilidade | 5% |
| Aceite e testabilidade | 10% |

### Campos obrigatórios por critério

Cada critério deve conter:

- `raw_score`
- `weighted_score`
- `confidence`
- `evidence_status`
- `reason`
- `project_evidence`
- `methodology_reference`
- `gaps`
- `blocking`
- `recommended_action`

**Regra:** médias ponderadas **não** compensam riscos críticos nem hard gates abertos.
`methodology_reference` orienta o critério; **não** substitui `project_evidence`.

## Hard gates

Bloquear avanço para implementação quando existir qualquer um dos seguintes:

| Gate | Condição |
|---|---|
| HG-OWNER | ausência de responsável pelo produto |
| HG-PROBLEM | problema ou obrigação não identificada |
| HG-USER | usuário ou beneficiário não identificado |
| HG-SENSITIVE-DATA | dados sensíveis sem avaliação de tratamento |
| HG-REGULATORY | requisito regulatório crítico não avaliado |
| HG-INTEGRATION | integração indispensável sem responsável ou viabilidade |
| HG-AUTO-DECISION | decisão automatizada de alto impacto sem governança |
| HG-ACCEPTANCE | ausência de critérios de aceite |
| HG-AUTH | ausência de estratégia mínima de autenticação e autorização |
| HG-CONTRADICTION | contradição crítica não resolvida |
| HG-DEPENDENCY | dependência externa crítica sem plano |
| HG-RISK | risco classificado como inaceitável |
| HG-CONFIDENCE | confiança insuficiente em informações essenciais |

Cada hard gate deve possuir:

- identificador;
- motivo;
- evidência;
- responsável;
- ação necessária;
- prazo;
- condição de desbloqueio.

## Decisões

Estados permitidos:

- `captured`
- `discovery_required`
- `awaiting_information`
- `awaiting_user_decision`
- `accepted_for_discovery`
- `ready_for_planning`
- `ready_for_delivery`
- `conditionally_approved`
- `blocked`
- `rejected`

A decisão deve considerar **separadamente**:

- valor da demanda;
- completude das informações;
- estágio de maturidade;
- riscos;
- confiança;
- bloqueadores;
- tipo da demanda.

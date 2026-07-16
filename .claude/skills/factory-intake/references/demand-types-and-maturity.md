# Tipos de demanda e maturidade

## Tipos de demanda

Antes de aplicar os scorecards, classificar a demanda como uma ou mais categorias:

| Tipo | Uso típico |
|---|---|
| `new_product` | Produto novo |
| `new_feature` | Funcionalidade nova em produto existente |
| `enhancement` | Melhoria incremental |
| `bug_fix` | Correção de defeito |
| `incident` | Incidente operacional |
| `security_remediation` | Remediação de vulnerabilidade/segurança |
| `regulatory_requirement` | Obrigação regulatória |
| `technical_debt` | Dívida técnica |
| `migration` | Migração de sistema/dados/plataforma |
| `integration` | Integração entre sistemas |
| `data_product` | Produto de dados |
| `ai_solution` | Solução com IA/ML |
| `automation` | Automação de processo |
| `proof_of_concept` | PoC |
| `experiment` | Experimento |
| `architecture_change` | Mudança arquitetural |
| `infrastructure_change` | Mudança de infraestrutura |
| `decommissioning` | Desativação |
| `discovery_only` | Apenas descoberta |

A classificação determina:

- scorecards aplicáveis;
- pesos;
- hard gates;
- perguntas;
- agentes de destino;
- artefatos obrigatórios.

**Nota:** demandas regulatórias, incidentes e vulnerabilidades **não** devem ser
penalizadas por ausência de retorno financeiro no Scorecard 1.

## Estágios de maturidade

### L0 — Captured
A demanda foi registrada, mas ainda não possui informações suficientes para avaliação.

### L1 — Discovery Ready
Existe problema ou obrigação suficientemente clara para consumir recursos de descoberta.

### L2 — Planning Ready
Existe informação suficiente para planejamento, análise funcional, UX e arquitetura.

### L3 — Delivery Ready
Existe baseline suficiente para implementação, testes e preparação operacional.

O agente deve determinar o **estágio atual** e o **próximo estágio necessário**.

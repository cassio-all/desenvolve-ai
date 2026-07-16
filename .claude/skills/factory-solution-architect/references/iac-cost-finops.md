# IaC, custos e FinOps

## Blueprint de IaC

Produzir `iac-blueprint` contendo: ferramenta recomendada; providers; módulos; recursos
lógicos; dependências; parâmetros; outputs; naming; tagging; environments; state; secrets;
políticas; imports; lifecycle; drift; destroy protection; backup; DR.

Cada componente deve possuir mapeamento para módulo IaC.

O agente **não** precisa escrever todo o código IaC. Deve produzir especificação
suficiente para o DevSecOps implementar sem reinterpretar a arquitetura.

## Estimativa de custos

Produzir `architecture-cost-model`.

```yaml
component_cost:
  component_id:
  service:
  region:
  environment:
  pricing_model:
  capacity_assumption:
  unit_price:
  monthly_quantity:
  monthly_cost:
  upfront_cost:
  annual_cost:
  pricing_source:
  pricing_date:
  confidence:
```

Categorias: infraestrutura; software; licenciamento; dados; rede; observabilidade;
segurança; backup; DR; IA; ambientes; operação; suporte.

Não estimar sem região, utilização, fonte e data. Não tratar preço de catálogo como custo
final contratado.

### Custos upfront
Implantação; migração; integração; licenças; hardware; conectividade; configuração;
hardening; testes; DR; treinamento; contingência.

### Custos ongoing
Compute; storage; database; network; backup; messaging; monitoring; security; licenses;
AI; support; maintenance; environments; operations.

### Cenários e métricas
Cenários: baixo; base; alto; crescimento; degradação; disaster recovery ativo.

Calcular: custo mensal; anual; TCO 1/3/5 anos; por componente; por ambiente; por domínio;
por unidade de negócio; unit economics.

## FinOps

Definir: tagging; budgets; alerts; anomaly detection; chargeback; showback; rightsizing;
autoscaling; reservations; scheduling; lifecycle; quotas; rate limits; custos de IA;
custos por tenant; custos por feature.

Produzir `finops-architecture`. Custo baixo **não** compensa risco crítico.

## ADRs

Cada decisão significativa: contexto; drivers; alternativas; decisão; consequências;
riscos; custo; reversibilidade; evidências do projeto; referências metodológicas; status.

## Roadmap

Fases: 1. spikes e validações; 2. foundation; 3. MVP; 4. hardening; 5. produção;
6. escala; 7. otimização; 8. governança.

Por fase: componentes; entregáveis; dependências; custo; risco; gate; critérios de saída.

Produzir `architecture-roadmap`.

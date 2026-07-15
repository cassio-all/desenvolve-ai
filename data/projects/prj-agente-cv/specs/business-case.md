# Business Case — Fábrica de Software com Agentes (agente_cv)

## Problema
Equipes que querem software sob medida gastam semanas em discovery, arquitetura, engenharia,
testes e deploy — com alto custo de coordenação humana e inconsistência entre artefatos.

## Público / usuários
- Product owners e gestores com ideia de produto
- Times de inovação / fábricas internas
- Desenvolvedores que consomem o resultado (código + docs + URL)

## Proposta de valor
Plataforma autônoma que recebe business case + esboços de interface + restrições e conduz
12 agentes especialistas (LangGraph) até entregar aplicação publicada, código-fonte e
documentação — com governança de custo/tokens e memória persistente por agente.

## Resultado esperado (métrica)
- Reduzir tempo ideação → MVP de semanas para horas
- Custo previsível por token (FinOps integrado)
- Taxa de aprovação no Intake ≥ 80% nos dois eixos (BC + navegabilidade)

## Escopo
- **Dentro:** portal de submissão, Intake com scorecards, pipeline 12 agentes, specs,
  app gerada, CI/CD local, consumo (URL + source + docs)
- **Fora:** hospedagem cloud gerenciada (MVP local/docker); integração EntraID corporativo;
  multi-tenant SaaS

## Restrições e regras
- Python 3.11, Pydantic v2, FastAPI
- Nenhum segredo no código (`.env`)
- Agentes nunca chamam LLM direto — sempre via `orchestration/router.py`
- Toda ação gera evento de auditoria
- LGPD: dados de submissão isolados por `project_id`

## Riscos
- Qualidade variável do output dos LLMs → mitigação: QA (10) + Reviewer (12)
- Custo de tokens em projetos grandes → mitigação: FinOps + políticas de roteamento/fallback
- Lacunas na submissão → mitigação: Intake bloqueia ou complementos do usuário

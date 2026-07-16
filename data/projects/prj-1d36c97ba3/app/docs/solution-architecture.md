# Arquitetura de Solução — Aplicação

> Gerado pelo agente **05 Solution Architect**, fundamentado na base de conhecimento
> de arquitetura (RAG) — Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST.

## 1. Contexto e metas (arc42 §1–3)
Problema, dor, impacto e urgencia no reembolso. Estrategia, OKR, crescimento, eficiencia, risco e vantagem competitiva. Valor, resolve, solucao, diferenciada, unica, cliente e negocio. Reducao de custo, produtividade, receita, qualidade, 30% e R$. ROI, payback, VPL, TIR, margem, CAPEX, OPEX, TCO e orcamento. Tecnologia, stack, dados, processo, equipe e dependencia. Risco, LGPD, seguranca, mitigacao, contingencia e adocao. Fase, milestone, roadmap, owner, governanca, KPI e criterio de sucesso. Dados, benchmark, piloto, PoC, entrevista, hipotese, premissa, transparente e fonte.

## 2. Estilo e componentes (C4 contêineres)
- **Estilo:** camadas (apresentação, aplicação, dados) + eventos assíncronos
- **Componentes:** Frontend SPA, API Gateway, Serviço de Aplicação, Banco de Dados, Observabilidade, Fila de Eventos

## 3. Visão de processo (jornada → telas)
Acesso e entrada, Meus reembolsos, Novo reembolso, Acompanhar reembolso

## 4. Stack tecnológica
- **frontend:** HTML + JS (SPA leve)
- **backend:** FastAPI (Python 3.11)
- **database:** PostgreSQL
- **integration:** REST/JSON
- **deploy:** Docker + CI/CD

## 5. Requisitos não-funcionais (quality attributes)
- segurança (auth, menor privilégio)
- escalabilidade horizontal
- observabilidade (logs, métricas, traces)
- custo controlado (FinOps)
- resiliência (retry, circuit breaker)

## 6. KPIs rastreados
Reducao de custo, produtividade, receita, qualidade, 30% e R$.

## 7. Decisões de arquitetura (ADRs)
### ADR-001 — Arquitetura em camadas com API FastAPI e Postgres para o MVP (aceito)
- **Contexto:** Solução local/híbrida, offline-first, equipe enxuta e time-to-market curto.
- **Decisão:** HTML + JS (SPA leve) + FastAPI (Python 3.11) + PostgreSQL, integração REST/JSON, deploy em Docker.
- **Consequências:** Simplicidade operacional e portabilidade; escala vertical primeiro, com caminho para eventos/serviços quando a volumetria exigir.

## 8. Frameworks aplicados
—

## 9. Referências (RAG — base de conhecimento de arquitetura)
- _(base vazia — rode `make seed-arch` para ingerir as referências)_

# Arquitetura de Solução — Aplicação

> Gerado pelo agente **05 Solution Architect**, fundamentado na base de conhecimento
> de arquitetura (RAG) — Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST.

## 1. Contexto e metas (arc42 §1–3)
Portal de Reembolsos corporativos. Problema: hoje os colaboradores gastam horas preenchendo planilhas de despesas e o financeiro sofre com retrabalho, atraso nas aprovações e falta de visibilidade — um gargalo com urgência e impacto no caixa. Proposta de valor: digitalizar a solicitação e a aprovação de reembolsos num fluxo único e rastreável, diferenciado das planilhas e do e-mail. Benefícios mensuráveis: reduzir o ciclo de aprovação de 10 para 2 dias, cortar 30% do custo operacional e elevar a satisfação do colaborador. Financeiro: ROI acima de 120%, payback em 6 meses, VPL positivo, TIR, ma

## 2. Estilo e componentes (C4 contêineres)
- **Estilo:** camadas (apresentação, aplicação, dados) + eventos assíncronos
- **Componentes:** Frontend SPA, API Gateway, Serviço de Aplicação, Banco de Dados, Observabilidade, Fila de Eventos

## 3. Visão de processo (jornada → telas)
Login e acesso, Solicitar e preencher reembolso, Aprovar despesa, Acompanhar status, Menu, botão, voltar e próximo entre telas e páginas com nave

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
reduzir o ciclo de aprovação de 10 para 2 dias, cortar 30% do custo operacional e elevar a, ROI acima de 120%, payback em 6 meses, VPL positivo, TIR, margem, CAPEX enxuto e OPEX prev

## 7. Decisões de arquitetura (ADRs)
### ADR-001 — Arquitetura em camadas com API FastAPI e Postgres para o MVP (aceito)
- **Contexto:** Solução local/híbrida, offline-first, equipe enxuta e time-to-market curto.
- **Decisão:** HTML + JS (SPA leve) + FastAPI (Python 3.11) + PostgreSQL, integração REST/JSON, deploy em Docker.
- **Consequências:** Simplicidade operacional e portabilidade; escala vertical primeiro, com caminho para eventos/serviços quando a volumetria exigir.

## 8. Frameworks aplicados
—

## 9. Referências (RAG — base de conhecimento de arquitetura)
- _(base vazia — rode `make seed-arch` para ingerir as referências)_

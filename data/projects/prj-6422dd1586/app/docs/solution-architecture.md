# Arquitetura de Solução — Aplicação

> Gerado pelo agente **05 Solution Architect**, fundamentado na base de conhecimento
> de arquitetura (RAG) — Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST.

## 1. Contexto e metas (arc42 §1–3)
Portal de Reembolsos corporativos. Problema: colaboradores gastam horas com planilhas de despesas e o financeiro sofre retrabalho, atraso nas aprovações e falta de visibilidade — gargalo com urgência e impacto no caixa. Proposta de valor: digitalizar a solicitação e aprovação de reembolsos num fluxo único e rastreável, diferenciado das planilhas. Benefícios: reduzir o ciclo de 10 para 2 dias, cortar 30% do custo e elevar a satisfação. Financeiro: ROI acima de 120%, payback em 6 meses, VPL positivo, TIR, margem, CAPEX, OPEX, TCO e orçamento controlados. Viabilidade: stack web, API REST e dados 

## 2. Estilo e componentes (C4 contêineres)
- **Estilo:** camadas (apresentação, aplicação, dados) + eventos assíncronos
- **Componentes:** Frontend SPA, API Gateway, Serviço de Aplicação, Banco de Dados, Observabilidade, Fila de Eventos

## 3. Visão de processo (jornada → telas)
Login e acesso, Solicitar reembolso, Aprovar despesa, Acompanhar status, Menu, botão, voltar e próximo entre telas e páginas com nave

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
reduzir o ciclo de 10 para 2 dias, cortar 30% do custo e elevar a satisfação., ROI acima de 120%, payback em 6 meses, VPL positivo, TIR, margem, CAPEX, OPEX, TCO e orçam

## 7. Decisões de arquitetura (ADRs)
### ADR-001 — Arquitetura em camadas com API FastAPI e Postgres para o MVP (aceito)
- **Contexto:** Solução local/híbrida, offline-first, equipe enxuta e time-to-market curto.
- **Decisão:** HTML + JS (SPA leve) + FastAPI (Python 3.11) + PostgreSQL, integração REST/JSON, deploy em Docker.
- **Consequências:** Simplicidade operacional e portabilidade; escala vertical primeiro, com caminho para eventos/serviços quando a volumetria exigir.

## 8. Frameworks aplicados
AWS WAF, Cloud Patterns, MLOps, NIST AI RMF, SRE

## 9. Referências (RAG — base de conhecimento de arquitetura)
- AWS Well-Architected Framework (Amazon Web Services) — AWS WAF, p. 1 · https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html
- Cloud Design Patterns (Microsoft patterns & practices) — Cloud Patterns, p. 1 · https://github.com/mspnp/cloud-design-patterns
- specs
- NIST AI Risk Management Framework (NIST) — NIST AI RMF, p. 1 · https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf
- NIST AI Risk Management Framework (AI RMF 1.0) (NIST (U.S. Dept. of Commerce)) — NIST AI RMF, p. 27–29 · https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf
- Google SRE — SLIs, SLOs e Error Budgets (Google) — SRE, p. 1 · https://sre.google/books/
- Practitioners Guide to MLOps (whitepaper) (Google Cloud) — MLOps, p. 27–28 · https://services.google.com/fh/files/misc/practitioners_guide_to_mlops_whitepaper.pdf
- Practitioners Guide to MLOps (whitepaper) (Google Cloud) — MLOps, p. 26–28 · https://services.google.com/fh/files/misc/practitioners_guide_to_mlops_whitepaper.pdf

# Arquitetura de Solução — Aplicação

> Gerado pelo agente **05 Solution Architect**, fundamentado na base de conhecimento
> de arquitetura (RAG) — Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST.

## 1. Contexto e metas (arc42 §1–3)
Portal de Reembolsos. Problema: colaboradores perdem horas com planilhas, gerando retrabalho, impacto e urgência. Estratégia: alinhado a OKR de eficiência e crescimento, reduzindo risco e melhorando a experiência do cliente com vantagem competitiva. Proposta de valor: resolve a dor do cliente com solução diferenciada e única para o negócio. Benefícios: redução de custo, produtividade, receita e qualidade estimados em 30% e em R$. Financeiro: ROI e payback de 6 meses, VPL/NPV positivo, TIR, margem, CAPEX, OPEX, TCO e orçamento. Viabilidade: tecnologia, stack, API e dados disponíveis, com proces

## 2. Estilo e componentes (C4 contêineres)
- **Estilo:** camadas (apresentação, aplicação, dados) + eventos assíncronos
- **Componentes:** Frontend SPA, API Gateway, Serviço de Aplicação, Banco de Dados, Observabilidade, Fila de Eventos

## 3. Visão de processo (jornada → telas)
Login e acesso, Escolher, selecionar e preencher formulário, Confirmar e acompanhar status, Menu, botão, voltar e próximo entre telas e páginas com navegação. Produto/app/plataforma simples, com foco, MVP mínimo, intuitivo, claro e rápido. MVP viável na primeira versão com escopo; futuro em fase 2/backlog. Campos: nome, status, preço, documento, histórico. Trata erro, exceção, campo incompleto, sem acesso e recusado, com validação e feedback. Usuário: cliente, gestor, operador, admin (persona). Métrica: conversão, tempo economizado, satisfação e sucesso.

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
tempo de ciclo, taxa de conversão, custo por transação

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

# Arquitetura de Solução — Aplicação

> Gerado pelo agente **05 Solution Architect**, fundamentado na base de conhecimento
> de arquitetura (RAG) — Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST.

## 1. Contexto e metas (arc42 §1–3)
Problema, dor, impacto e urgência. Estratégia, OKR, crescimento, eficiência, risco e vantagem competitiva. Valor, resolve, solução, diferenciada, única, cliente e negócio. Redução de custo, produtividade, receita, qualidade, 30% e R$. ROI, payback, VPL, TIR, margem, CAPEX, OPEX, TCO e orçamento. Tecnologia, stack, dados, processo, equipe e dependência. Risco, LGPD, segurança, mitigação, contingência e adoção. Fase, milestone, roadmap, owner, governança, KPI e critério de sucesso. Dados, benchmark, piloto, PoC, entrevista, hipótese, premissa, transparente e fonte.

## 2. Estilo e componentes (C4 contêineres)
- **Estilo:** camadas (apresentação, aplicação, dados) + eventos assíncronos
- **Componentes:** Frontend SPA, API Gateway, Serviço de Aplicação, Banco de Dados, Observabilidade, Fila de Eventos

## 3. Visão de processo (jornada → telas)
Login, Escolher, selecionar, preencher, Confirmar, acompanhar, status. Menu, botão, voltar, próximo, tela, página. Produto, app, plataforma, simples, foco, mvp, intuitivo, claro. MVP viável, primeira versão, escopo, futuro, fase 2. Campos: nome, status, preço, documento, preencher. Erro, exceção, inválido, sem acesso, validação, feedback. Usuário, cliente, gestor, admin, persona. Conversão, métrica, satisfação, sucesso.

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
AWS WAF, CSA CCM, Cloud Patterns, MLOps, NIST AI RMF, SRE

## 9. Referências (RAG — base de conhecimento de arquitetura)
- CSA Cloud Controls Matrix (Cloud Security Alliance) — CSA CCM, p. 1 · https://cloudsecurityalliance.org/research/cloud-controls-matrix
- AWS Well-Architected Framework (Amazon Web Services) — AWS WAF, p. 1 · https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html
- specs
- NIST AI Risk Management Framework (NIST) — NIST AI RMF, p. 1 · https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf
- Cloud Design Patterns (Microsoft patterns & practices) — Cloud Patterns, p. 1 · https://github.com/mspnp/cloud-design-patterns
- NIST AI Risk Management Framework (AI RMF 1.0) (NIST (U.S. Dept. of Commerce)) — NIST AI RMF, p. 27–29 · https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf
- Google SRE — SLIs, SLOs e Error Budgets (Google) — SRE, p. 1 · https://sre.google/books/
- Practitioners Guide to MLOps (whitepaper) (Google Cloud) — MLOps, p. 27–28 · https://services.google.com/fh/files/misc/practitioners_guide_to_mlops_whitepaper.pdf
- Practitioners Guide to MLOps (whitepaper) (Google Cloud) — MLOps, p. 26–28 · https://services.google.com/fh/files/misc/practitioners_guide_to_mlops_whitepaper.pdf

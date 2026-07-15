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
redução de custo, produtividade, receita e qualidade estimados em 30% e em R$., ROI e payback de 6 meses, VPL/NPV positivo, TIR, margem, CAPEX, OPEX, TCO e orçamento.

## 7. Decisões de arquitetura (ADRs)
### ADR-001 — Arquitetura em camadas com API FastAPI e Postgres para o MVP (aceito)
- **Contexto:** Solução local/híbrida, offline-first, equipe enxuta e time-to-market curto.
- **Decisão:** HTML + JS (SPA leve) + FastAPI (Python 3.11) + PostgreSQL, integração REST/JSON, deploy em Docker.
- **Consequências:** Simplicidade operacional e portabilidade; escala vertical primeiro, com caminho para eventos/serviços quando a volumetria exigir.

## 8. Frameworks aplicados
—

## 9. Referências (RAG — base de conhecimento de arquitetura)
- _(base vazia — rode `make seed-arch` para ingerir as referências)_

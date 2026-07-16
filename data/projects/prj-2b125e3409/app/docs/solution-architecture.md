# Arquitetura de Solução — Aplicação

> Gerado pelo agente **05 Solution Architect**, fundamentado na base de conhecimento
> de arquitetura (RAG) — Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST.

## 1. Contexto e metas (arc42 §1–3)
Agenda de Clínicas médicas. Problema: pacientes ligam para marcar consultas e a recepção não enxerga a agenda dos médicos, gerando filas, faltas e horários ociosos — ineficiência com urgência e impacto na receita. Proposta de valor: paciente agenda, remarca e confirma a consulta online, com agenda sincronizada, diferenciada do telefone. Benefícios: reduzir faltas em 30%, aumentar ocupação e melhorar satisfação. Financeiro: ROI acima de 120%, payback em 6 meses, VPL positivo, TIR, margem, CAPEX, OPEX, TCO e orçamento controlados. Viabilidade: stack web, API REST e dados de agenda e especialidad

## 2. Estilo e componentes (C4 contêineres)
- **Estilo:** camadas (apresentação, aplicação, dados) + eventos assíncronos
- **Componentes:** Frontend SPA, API Gateway, Serviço de Aplicação, Banco de Dados, Observabilidade, Fila de Eventos

## 3. Visão de processo (jornada → telas)
Entrar e acesso, Buscar especialidade, Escolher horário, Confirmar consulta, Menu, botão, voltar e próximo entre telas e páginas com nave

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
reduzir faltas em 30%, aumentar ocupação e melhorar satisfação., ROI acima de 120%, payback em 6 meses, VPL positivo, TIR, margem, CAPEX, OPEX, TCO e orçam

## 7. Decisões de arquitetura (ADRs)
### ADR-001 — Arquitetura em camadas com API FastAPI e Postgres para o MVP (aceito)
- **Contexto:** Solução local/híbrida, offline-first, equipe enxuta e time-to-market curto.
- **Decisão:** HTML + JS (SPA leve) + FastAPI (Python 3.11) + PostgreSQL, integração REST/JSON, deploy em Docker.
- **Consequências:** Simplicidade operacional e portabilidade; escala vertical primeiro, com caminho para eventos/serviços quando a volumetria exigir.

## 8. Frameworks aplicados
—

## 9. Referências (RAG — base de conhecimento de arquitetura)
- _(base vazia — rode `make seed-arch` para ingerir as referências)_

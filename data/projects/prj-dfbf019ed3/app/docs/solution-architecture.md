# Arquitetura de Solução — 

> Gerado pelo agente **05 Solution Architect**, fundamentado na base de conhecimento
> de arquitetura (RAG) — Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST.

## 1. Contexto e metas (arc42 §1–3)
CareerMatch AI
Plataforma de Inteligência Artificial para Maximizar Empregabilidade e Aprovação em ATS
Executive Summary
Problema
Mais de 7% da população mundial encontra-se desempregada, representando aproximadamente 230 milhões de pessoas. Paralelamente, milhões de profissionais qualificados deixam de participar de processos seletivos simplesmente porque seus currículos não são interpretados corretamente pelos sistemas ATS (Applicant Tracking Systems).
Hoje, a maior parte das grandes empresas utiliza IA para realizar o primeiro filtro.
O resultado é conhecido:
"Obrigado pelo interesse. Após 

## 2. Estilo e componentes (C4 contêineres)
- **Estilo:** camadas (apresentação, aplicação, dados) + eventos assíncronos
- **Componentes:** Frontend SPA, API Gateway, Serviço de Aplicação, Banco de Dados, Observabilidade, Fila de Eventos

## 3. Visão de processo (jornada → telas)
Tela 1: Login/Cadastro, Ações: entrar com Google, LinkedIn, Microsoft, e-mail., Próxima: Dashboard., Tela 2: Dashboard de Carreira, Mostra: score geral, vagas recomendadas, últimos currículos, Ações: analisar nova vaga, otimizar currículo, iniciar entre, Tela 3: Perfil Profissional, Campos: nome, cargo alvo, senioridade, localização, skills,, Tela 4: Upload/Importação de Currículo, Ações: upload PDF/DOCX, importar LinkedIn, revisar dados ext, Erros: arquivo inválido, currículo ilegível, campos obrigató, Tela 5: Cadastro/Importação de Vaga, Campos: URL da vaga ou descrição colada, empresa, cargo, sen, Ações: analisar vaga., Tela 6: ATS Match Score, Mostra: score de aderência, hard skills presentes, skills au, Ações: otimizar currículo, salvar análise., Tela 7: Otimizador de Currículo, Mostra: sugestões de reescrita sem inventar informações., Ações: gerar PDF, Word, versão LinkedIn., Tela 8: Simulador de Entrevista, Ações: iniciar entrevista técnica, comportamental ou executi, Mostra: nota, feedback, clareza, assertividade., Tela 9: Roadmap de Carreira, Mostra: plano de evolução, cursos recomendados, certificaçõe, Tela 10: Acompanhamento de Candidaturas, Mostra: vagas aplicadas, status, score, histórico e próximos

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
CareerMatch AI
Plataforma de Inteligência Artificial para Maximizar Empregabilidade e Apro, Score de aderência
Exemplo
83%
Mostrando:, "Você possui 72% de aderência comparado aos profissionais contratados."
Também responde:, melhor custo-benefício
maior aderência
tempo necessário
retorno esperado
Módulo 8
Simulado

## 7. Decisões de arquitetura (ADRs)
### ADR-001 — Arquitetura em camadas com API FastAPI e Postgres para o MVP (aceito)
- **Contexto:** Solução local/híbrida, offline-first, equipe enxuta e time-to-market curto.
- **Decisão:** HTML + JS (SPA leve) + FastAPI (Python 3.11) + PostgreSQL, integração REST/JSON, deploy em Docker.
- **Consequências:** Simplicidade operacional e portabilidade; escala vertical primeiro, com caminho para eventos/serviços quando a volumetria exigir.

## 8. Frameworks aplicados
AWS WAF, AWS WAF ML Lens, Cloud Patterns, MLOps, NIST AI RMF, SRE

## 9. Referências (RAG — base de conhecimento de arquitetura)
- AWS Well-Architected Machine Learning Lens (Amazon Web Services) — AWS WAF ML Lens, p. 1 · https://docs.aws.amazon.com/wellarchitected/latest/machine-learning-lens/machine-learning-lens.html
- Practitioners Guide to MLOps (whitepaper) (Google Cloud) — MLOps, p. 4 · https://services.google.com/fh/files/misc/practitioners_guide_to_mlops_whitepaper.pdf
- docs
- specs
- AWS Well-Architected Framework (Amazon Web Services) — AWS WAF, p. 1 · https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html
- NIST AI Risk Management Framework (NIST) — NIST AI RMF, p. 1 · https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf
- Cloud Design Patterns (Microsoft patterns & practices) — Cloud Patterns, p. 1 · https://github.com/mspnp/cloud-design-patterns
- NIST AI Risk Management Framework (AI RMF 1.0) (NIST (U.S. Dept. of Commerce)) — NIST AI RMF, p. 27–29 · https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf
- Google SRE — SLIs, SLOs e Error Budgets (Google) — SRE, p. 1 · https://sre.google/books/
- Practitioners Guide to MLOps (whitepaper) (Google Cloud) — MLOps, p. 27–28 · https://services.google.com/fh/files/misc/practitioners_guide_to_mlops_whitepaper.pdf
- Practitioners Guide to MLOps (whitepaper) (Google Cloud) — MLOps, p. 26–28 · https://services.google.com/fh/files/misc/practitioners_guide_to_mlops_whitepaper.pdf

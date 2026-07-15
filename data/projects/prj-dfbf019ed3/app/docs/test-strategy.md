# Estratégia de Teste — 

> Gerado pelo agente **10 QA/Tester**, fundamentado na base de conhecimento de QA (RAG)
> — ISTQB (CTFL/CTAL-TAE/CT-GenAI/STE), técnicas de teste, automação e teste de IA.

## 1. Abordagem baseada em risco
- **Modelo:** probabilidade × impacto
- **Alto risco primeiro:** autenticação, dados sensíveis, pagamento/mutação

## 2. Níveis de teste
- unidade/componente
- integração/contrato de API (vs OpenAPI do 07)
- sistema/E2E (jornada do 03)
- aceitação (regras do 04)

## 3. Testes não-funcionais
- acessibilidade (WCAG)
- performance (SLOs do 05)
- segurança (OWASP)
- qualidade de IA/LLM (groundedness, alucinação, viés)

## 4. Técnicas de design de teste
partição de equivalência, valor limite, tabela de decisão, transição de estados

## 5. Arquitetura de automação
- **Pirâmide:** unidade > integração/contrato > E2E
- **Anti-flakiness:** esperas explícitas, dados isolados, quarentena

## 6. Escopo
- **Endpoints:** /health, /v1/alunos, /v1/alunos/{alunoId}, /v1/cursos, /v1/cursos/{cursoId}, /v1/matriculas, /v1/matriculas/{matriculaId}, /v1/avaliacaos, /v1/avaliacaos/{avaliacaoId}
- **Telas:** Tela 1: Login/Cadastro, Ações: entrar com Google, LinkedIn, Microsoft, e-mail., Próxima: Dashboard., Tela 2: Dashboard de Carreira, Mostra: score geral, vagas recomendadas, últimos currículos, Ações: analisar nova vaga, otimizar currículo, iniciar entre, Tela 3: Perfil Profissional, Campos: nome, cargo alvo, senioridade, localização, skills,, Tela 4: Upload/Importação de Currículo, Ações: upload PDF/DOCX, importar LinkedIn, revisar dados ext, Erros: arquivo inválido, currículo ilegível, campos obrigató, Tela 5: Cadastro/Importação de Vaga, Campos: URL da vaga ou descrição colada, empresa, cargo, sen, Ações: analisar vaga., Tela 6: ATS Match Score, Mostra: score de aderência, hard skills presentes, skills au, Ações: otimizar currículo, salvar análise., Tela 7: Otimizador de Currículo, Mostra: sugestões de reescrita sem inventar informações., Ações: gerar PDF, Word, versão LinkedIn., Tela 8: Simulador de Entrevista, Ações: iniciar entrevista técnica, comportamental ou executi, Mostra: nota, feedback, clareza, assertividade., Tela 9: Roadmap de Carreira, Mostra: plano de evolução, cursos recomendados, certificaçõe, Tela 10: Acompanhamento de Candidaturas, Mostra: vagas aplicadas, status, score, histórico e próximos

## 7. Execução (veredito)
- Casos: 21/21 passaram (cobertura 100%) · **passed**

## 8. Critérios de saída (quality gate)
- contrato de API validado (executado)
- regras de negócio verificadas
- sem casos falhando
- risco residual explícito

## 9. Frameworks aplicados
A11y Testing, Contract Testing, ISTQB CT-AI, ISTQB CTAL-TAE, ISTQB CTFL, OpenAPI

## 10. Referências (RAG — QA + contrato do agente 07)
- ISTQB CTAL Test Automation Engineering (TAE) v2.0 (ISTQB) — ISTQB CTAL-TAE, p. 4–5 · https://istqb.org/wp-content/uploads/2024/11/ISTQB_CTAL-TAE_Syllabus_v2.0.pdf
- ISTQB Certified Tester Foundation Level (CTFL) v4.0.1 (ISTQB) — ISTQB CTFL, p. 39 · https://istqb.org/wp-content/uploads/2024/11/ISTQB_CTFL_Syllabus_v4.0.1.pdf
- specs
- docs
- Teste baseado em risco (ISTQB) — ISTQB CTFL, p. 1 · https://istqb.org/
- Princípios de teste (ISTQB) (ISTQB) — ISTQB CTFL, p. 1 · https://istqb.org/
- Arquitetura de automação (pirâmide/gTAA) (ISTQB CTAL-TAE) — ISTQB CTAL-TAE, p. 1 · https://istqb.org/
- Teste de acessibilidade (W3C/axe) — A11y Testing, p. 1 · https://www.w3.org/WAI/
- nota.md
- Teste de contrato de API (comunidade) — Contract Testing, p. 1 · https://istqb.org/
- Níveis de teste (ISTQB) — ISTQB CTFL, p. 1 · https://istqb.org/
- Teste de IA/LLM (CT-AI/GenAI + promptfoo) (ISTQB / promptfoo) — ISTQB CT-AI, p. 1 · https://github.com/promptfoo/promptfoo
- OpenAPI Specification (OpenAPI Initiative) — OpenAPI, p. 1 · https://spec.openapis.org/oas/v3.2.0.html

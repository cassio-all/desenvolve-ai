# Estratégia de Teste — Aplicação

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
- **Endpoints:** /health, /v1/colaboradors, /v1/colaboradors/{colaboradorId}, /v1/solicitacaos, /v1/solicitacaos/{solicitacaoId}, /v1/aprovacaos, /v1/aprovacaos/{aprovacaoId}, /v1/anexos, /v1/anexos/{anexoId}
- **Telas:** Login e acesso, Escolher, selecionar e preencher formulário, Confirmar e acompanhar status, Menu, botão, voltar e próximo entre telas e páginas com navegação. Produto/app/plataforma simples, com foco, MVP mínimo, intuitivo, claro e rápido. MVP viável na primeira versão com escopo; futuro em fase 2/backlog. Campos: nome, status, preço, documento, histórico. Trata erro, exceção, campo incompleto, sem acesso e recusado, com validação e feedback. Usuário: cliente, gestor, operador, admin (persona). Métrica: conversão, tempo economizado, satisfação e sucesso.

## 7. Execução (veredito)
- Casos: 11/11 passaram (cobertura 82%) · **passed**

## 8. Critérios de saída (quality gate)
- riscos altos cobertos
- sem defeitos críticos/altos abertos
- contrato de API validado
- a11y básica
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

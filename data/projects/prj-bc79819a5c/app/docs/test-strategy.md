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
- **Endpoints:** /health, /v1/usuarios, /v1/usuarios/{usuarioId}, /v1/transacaos, /v1/transacaos/{transacaoId}, /v1/produtos, /v1/produtos/{produtoId}
- **Telas:** Login, Escolher, selecionar, preencher, Confirmar, acompanhar, status. Menu, botão, voltar, próximo, tela, página. Produto, app, plataforma, simples, foco, mvp, intuitivo, claro. MVP viável, primeira versão, escopo, futuro, fase 2. Campos: nome, status, preço, documento, preencher. Erro, exceção, inválido, sem acesso, validação, feedback. Usuário, cliente, gestor, admin, persona. Conversão, métrica, satisfação, sucesso.

## 7. Execução (veredito)
- Casos: 9/9 passaram (cobertura 82%) · **passed**

## 8. Critérios de saída (quality gate)
- riscos altos cobertos
- sem defeitos críticos/altos abertos
- contrato de API validado
- a11y básica
- risco residual explícito

## 9. Frameworks aplicados
A11y Testing, Contract Testing, ISTQB CT-AI, ISTQB CT-GenAI, ISTQB CTAL-TAE, ISTQB CTFL, OpenAPI

## 10. Referências (RAG — QA + contrato do agente 07)
- ISTQB Certified Tester Foundation Level (CTFL) v4.0.1 (ISTQB) — ISTQB CTFL, p. 39 · https://istqb.org/wp-content/uploads/2024/11/ISTQB_CTFL_Syllabus_v4.0.1.pdf
- Processo e psicologia de teste (ISTQB) (ISTQB) — ISTQB CTFL, p. 1 · https://istqb.org/
- specs
- docs
- ISTQB Certified Tester GenAI Testing v1.0 (ISTQB) — ISTQB CT-GenAI, p. 25 · https://istqb.org/wp-content/uploads/sdm-uploads/CT-GenAI-Syllabus-v1.0.pdf
- ISTQB Certified Tester GenAI Testing v1.0 (ISTQB) — ISTQB CT-GenAI, p. 24–25 · https://istqb.org/wp-content/uploads/sdm-uploads/CT-GenAI-Syllabus-v1.0.pdf
- Arquitetura de automação (pirâmide/gTAA) (ISTQB CTAL-TAE) — ISTQB CTAL-TAE, p. 1 · https://istqb.org/
- Teste de acessibilidade (W3C/axe) — A11y Testing, p. 1 · https://www.w3.org/WAI/
- Teste de contrato de API (comunidade) — Contract Testing, p. 1 · https://istqb.org/
- Níveis de teste (ISTQB) — ISTQB CTFL, p. 1 · https://istqb.org/
- Teste de IA/LLM (CT-AI/GenAI + promptfoo) (ISTQB / promptfoo) — ISTQB CT-AI, p. 1 · https://github.com/promptfoo/promptfoo
- OpenAPI Specification (OpenAPI Initiative) — OpenAPI, p. 1 · https://spec.openapis.org/oas/v3.2.0.html

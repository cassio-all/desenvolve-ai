# Estratégia de Teste — Ideia vaga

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
- **Telas:** Objetivo do produto: permitir que o usuário resolva Fazer um app. de ponta a ponta, com uma ação principal clara — iniciar, concluir e acompanhar o fluxo sem depender de planilhas ou e-mail., Usuários-alvo (personas): solicitante/cliente interno, gestor aprovador, operador responsável pelo processamento e admin de políticas/configuração., Jornada principal: (1) Login/acesso; (2) Escolher e selecionar o tipo de solicitação; (3) Preencher formulário e anexos; (4) Confirmar envio; (5) Acompanhar status até a conclusão., Navegação: menu com Início, Nova solicitação, Minhas solicitações e Acompanhamento. Botões Próximo, Voltar, Enviar e Salvar rascunho; links de detalhe por item; rotas/páginas claras por etapa., Produto simples, com foco no MVP mínimo: poucas telas, fluxo intuitivo, claro e rápido, sem excesso de opções na primeira versão., MVP viável na primeira versão com escopo fechado; melhorias avançadas ficam em fase 2/backlog, de forma incremental., Campos e dados: nome, status, valor/preço, documento/anexo, histórico e identificadores do fluxo (formulário completo e rastreável)., Tratamento de erros: validação de campo incompleto, anexo inválido, usuário sem acesso, solicitação recusada e falha de integração — com feedback claro na tela., Métricas de sucesso: conversão de solicitações concluídas, tempo economizado, satisfação do usuário e taxa de sucesso do ciclo ponta a ponta.

## 7. Execução (veredito)
- Casos: 11/11 passaram (cobertura 82%) · **passed**

## 8. Critérios de saída (quality gate)
- riscos altos cobertos
- sem defeitos críticos/altos abertos
- contrato de API validado
- a11y básica
- risco residual explícito

## 9. Frameworks aplicados
A11y Testing, Contract Testing, ISTQB CT-AI, ISTQB CT-GenAI, ISTQB CTAL-TAE, ISTQB CTFL, OpenAPI

## 10. Referências (RAG — QA + contrato do agente 07)
- ISTQB CTAL Test Automation Engineering (TAE) v2.0 (ISTQB) — ISTQB CTAL-TAE, p. 4–5 · https://istqb.org/wp-content/uploads/2024/11/ISTQB_CTAL-TAE_Syllabus_v2.0.pdf
- ISTQB Certified Tester Foundation Level (CTFL) v4.0.1 (ISTQB) — ISTQB CTFL, p. 39 · https://istqb.org/wp-content/uploads/2024/11/ISTQB_CTFL_Syllabus_v4.0.1.pdf
- specs
- docs
- ISTQB Certified Tester GenAI Testing v1.0 (ISTQB) — ISTQB CT-GenAI, p. 25 · https://istqb.org/wp-content/uploads/sdm-uploads/CT-GenAI-Syllabus-v1.0.pdf
- ISTQB Certified Tester GenAI Testing v1.0 (ISTQB) — ISTQB CT-GenAI, p. 24–25 · https://istqb.org/wp-content/uploads/sdm-uploads/CT-GenAI-Syllabus-v1.0.pdf
- Arquitetura de automação (pirâmide/gTAA) (ISTQB CTAL-TAE) — ISTQB CTAL-TAE, p. 1 · https://istqb.org/
- Teste de acessibilidade (W3C/axe) — A11y Testing, p. 1 · https://www.w3.org/WAI/
- nota.md
- Teste de contrato de API (comunidade) — Contract Testing, p. 1 · https://istqb.org/
- Níveis de teste (ISTQB) — ISTQB CTFL, p. 1 · https://istqb.org/
- Teste de IA/LLM (CT-AI/GenAI + promptfoo) (ISTQB / promptfoo) — ISTQB CT-AI, p. 1 · https://github.com/promptfoo/promptfoo
- OpenAPI Specification (OpenAPI Initiative) — OpenAPI, p. 1 · https://spec.openapis.org/oas/v3.2.0.html

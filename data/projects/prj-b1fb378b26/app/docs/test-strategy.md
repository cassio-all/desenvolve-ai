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
- **Endpoints:** /health, /v1/consultas, /v1/consultas/{consultaId}, /v1/pacientes, /v1/pacientes/{pacienteId}, /v1/medicos, /v1/medicos/{medicoId}, /v1/horarios, /v1/horarios/{horarioId}, /v1/especialidades, /v1/especialidades/{especialidadeId}
- **Telas:** Entrar e acesso, Buscar especialidade, Escolher horário, Confirmar consulta, Menu, botão, voltar e próximo entre telas e páginas com nave

## 7. Execução (veredito)
- Casos: 26/26 passaram (cobertura 100%) · **passed**

## 8. Critérios de saída (quality gate)
- contrato de API validado (executado)
- regras de negócio verificadas
- sem casos falhando
- risco residual explícito

## 9. Frameworks aplicados
—

## 10. Referências (RAG — QA + contrato do agente 07)
- _(base vazia — rode `make seed-qa`)_

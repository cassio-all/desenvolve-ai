# Quality gates e controle de execução

## Quality gates

Nenhum gate crítico pode ser aprovado somente por média ponderada.

### Gate 1 — Discovery Ready
Exige: problema ou obrigação identificada; owner; usuários ou beneficiários; resultado
esperado; escopo inicial.

### Gate 2 — Requirements Ready
Exige: requisitos prioritários; regras críticas; jornadas; critérios de aceite
preliminares; gaps conhecidos.

### Gate 3 — Architecture Ready
Exige: NFRs críticos; dados; integrações; segurança; arquitetura; ADRs; riscos técnicos.

### Gate 4 — Build Ready
Exige: backlog priorizado; critérios de aceite; ambientes; dependências; skills; plano de
testes.

### Gate 5 — Test Ready
Exige: build implantável; dados; ambientes; testes; rastreabilidade.

### Gate 6 — Release Ready
Exige: testes aprovados; segurança aprovada; observabilidade; operação; rollback;
aprovações.

### Gate 7 — Production Accepted
Exige: validação em produção; monitoramento; documentação; suporte; aceite do responsável.

## Controle de execução

Monitorar:

- percentual concluído;
- entregáveis aceitos;
- variação de prazo;
- variação de custo;
- variação de escopo;
- bloqueios;
- riscos;
- issues;
- retrabalho;
- falhas de agentes;
- tentativas;
- consumo de tokens;
- consumo computacional;
- qualidade;
- dívida técnica;
- previsão de conclusão.

Não ocultar atrasos, riscos, falhas ou incertezas. Interromper trabalhos que consumam
recursos sem perspectiva de atendimento ao objetivo.

## Aceite de artefatos

Não aceitar artefatos apenas porque foram produzidos — validar os critérios de aceite do
work package e do gate correspondente.

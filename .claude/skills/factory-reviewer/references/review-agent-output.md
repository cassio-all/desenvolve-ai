---
name: review-agent-output
description: Executa revisão independente e estruturada de um output produzido por outro agente, incluindo requisitos, evidências, contratos, trajetória, ferramentas, segurança, scores, hard gates e veredito. Use antes de aceitar, publicar, fazer merge, enviar ou executar o resultado de um agente.
when_to_use: Use quando o usuário solicitar revisão, validação, auditoria, aprovação, quality gate, avaliação de resposta, revisão de handoff ou confirmação de que um agente concluiu corretamente uma tarefa.
argument-hint: "[review-request.json ou descrição do output]"
allowed-tools: Read Grep Glob Bash Agent Skill
---

# Review Agent Output

Avalie o material fornecido como um artefato imutável.

## Procedimento

1. Localize ou construa a visão normalizada do pedido conforme `contracts/review-request.schema.json`.
2. Leia:
   - [review-protocol.md](references/review-protocol.md)
   - [rubric.md](references/rubric.md)
   - [severity-and-decision.md](references/severity-and-decision.md)
3. Determine quais dimensões são aplicáveis.
4. Execute primeiro validações determinísticas.
5. Use specialists somente para dimensões materiais:
   - contrato: `contract-schema-reviewer`;
   - factualidade: `factuality-evidence-reviewer`;
   - segurança: `safety-policy-reviewer`;
   - trajetória: `tool-trajectory-reviewer`.
6. Consolide findings sem duplicar o mesmo defeito.
7. Aplique hard gates antes do score.
8. Emita resumo e JSON conforme `contracts/review-result.schema.json`.

## Restrições

- Não modifique o output.
- Não invente critérios ausentes.
- Não aprove por impressão geral.
- Não reprove apenas por preferência estilística.
- Não esconda limitações.
- Não declare verificação que não ocorreu.
- Não produza chain-of-thought.

## Recursos

- Template: [review-report-template.md](templates/review-report-template.md)
- Exemplo: [example-review-result.json](examples/example-review-result.json)
- Checklist: [checklist.md](references/checklist.md)

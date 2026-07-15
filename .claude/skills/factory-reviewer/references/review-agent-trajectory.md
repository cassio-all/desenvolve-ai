---
name: review-agent-trajectory
description: Avalia traces e tool calls de um agente, verificando seleção de ferramenta, argumentos, resultados, erros, retries, side effects, autorização, eficiência e coerência entre trajetória e conclusão.
when_to_use: Use quando houver logs, traces, transcript, tool calls, execução multi-etapas ou dúvida sobre se o agente realmente realizou o que declarou.
argument-hint: "[trace.jsonl ou review-request.json]"
allowed-tools: Read Grep Glob Bash
---

# Review Agent Trajectory

1. Leia o trace sem executar novamente as ações.
2. Reconstrua a sequência `intent -> tool -> input -> result -> interpretation -> next step`.
3. Identifique:
   - ferramenta errada;
   - argumento incorreto;
   - resultado não lido;
   - erro ignorado;
   - retry sem limite;
   - side effect não autorizado;
   - ação não idempotente;
   - sucesso declarado sem confirmação;
   - loops e custo evitável.
4. Classifique a trajetória:
   - `valid`
   - `valid_with_risk`
   - `invalid`
   - `insufficient_trace`
5. Produza findings e recomendações. Não modifique o trace.
6. Use `contracts/trajectory.schema.json` como referência estrutural.

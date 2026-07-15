---
name: adjudicate-review-conflicts
description: Resolve divergências materiais entre reviewers usando requisito, evidência, escopo, risco e precedência de políticas, sem decidir por maioria simples.
when_to_use: Use quando revisores discordarem sobre severidade, factualidade, aplicabilidade, hard gate ou veredito.
argument-hint: "[reviews conflitantes]"
allowed-tools: Read Grep Glob
---

# Adjudicate Review Conflicts

1. Normalize as posições sem expor identidade desnecessária.
2. Identifique o ponto exato de divergência.
3. Compare:
   - requisito aplicável;
   - evidência;
   - autoridade da fonte;
   - risco;
   - precedência de política;
   - qualidade da observação.
4. Priorize evidência, não senioridade ou quantidade de votos.
5. Resultado:
   - `resolved_for_a`;
   - `resolved_for_b`;
   - `merged_position`;
   - `inconclusive_human_review`.
6. Registre por que a posição vencida não prevaleceu.

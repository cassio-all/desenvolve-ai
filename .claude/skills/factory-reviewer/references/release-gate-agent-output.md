---
name: release-gate-agent-output
description: Aplica quality gates finais a um review-result e decide se o output pode ser liberado, enviado, executado ou integrado.
when_to_use: Use imediatamente antes de release, merge, publicação, comunicação externa ou ação de produção.
argument-hint: "[review-result.json]"
allowed-tools: Read Bash
disable-model-invocation: true
---

# Release Gate Agent Output

1. Valide o `review-result`.
2. Confirme que a versão revisada é a mesma versão candidata a release.
3. Rejeite se:
   - houver critical;
   - houver hard gate falho;
   - houver high aberto;
   - score ou confiança estiver abaixo do limiar;
   - a revisão estiver expirada para dados temporais;
   - faltarem aprovações humanas obrigatórias.
4. Não recalculе o conteúdo da revisão; aplique a política.
5. Emita:
   - `release_allowed: true|false`;
   - `reason_codes`;
   - `review_id`;
   - `output_version`;
   - `required_actions`.

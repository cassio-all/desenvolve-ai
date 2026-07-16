# Regras de negócio — Portal de Reembolsos. Problema: colaboradores perdem horas

Regras aplicadas pelo produto (quando → então).

- **BR-01** (valor, testável): quando um valor é criado, então o valor deve ser maior que zero.
- **BR-02** (nota, manual): quando há dados pessoais no fluxo, então lgpd: mascarar dados.
- **BR-03** (nota, manual): quando há dados pessoais no fluxo, então texto: {"lgpd":"mascarar dados"}.
- **BR-04** (nota, manual): quando há dados pessoais no fluxo, então referencias: [].

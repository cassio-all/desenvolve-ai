# Regras de negócio — Portal de Reembolsos. Problema: colaboradores perdem horas

Regras aplicadas pelo produto (quando → então).

- **BR-01** (reembolso, testável): quando o usuário envia o formulário de reembolso, então os campos obrigatórios (valor, data) devem estar preenchidos.
- **BR-02** (reembolso, testável): quando um reembolso é criado, então o valor deve ser maior que zero.
- **BR-03** (reembolso, manual): quando há dados pessoais no fluxo, então lgpd: mascarar CPF.

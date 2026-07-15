# Regras de negócio — Portal de Reembolsos. Problema: colaboradores perdem horas

Regras aplicadas pelo produto (quando → então).

- **BR-01** (nota, testável): quando o usuário envia o formulário de nota, então os campos obrigatórios (valor, data) devem estar preenchidos.
- **BR-02** (valor, testável): quando um valor é criado, então o valor deve ser maior que zero.
- **BR-03** (nota, manual): quando há dados pessoais no fluxo, então lgpd: mascarar dados.

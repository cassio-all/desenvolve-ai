# Regras de negócio — Portal de Reembolsos. Problema: colaboradores perdem horas

Regras aplicadas pelo produto (quando → então).

- **BR-01** (colaborador, testável): quando o usuário envia o formulário de colaborador, então os campos obrigatórios (nome, email) devem estar preenchidos.
- **BR-02** (reembolsos, testável): quando um reembolsos é criado, então o valor deve ser maior que zero.
- **BR-03** (colaborador, manual): quando há dados pessoais no fluxo, então lgpd: mascarar CPF.

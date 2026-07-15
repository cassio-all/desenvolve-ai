# Navegação e telas — CareerMatch AI

Fluxo do usuário e o que cada tela faz.

## 1. Tratamento de erros: validação de campo incompleto, anexo in  `/`
- **Objetivo:** Etapa 'Tratamento de erros: validação de campo incompleto, anexo in' do fluxo do usuário.
- **Ações:** tratamento
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/solicitantes`
- **Estado vazio:** Nenhum solicitante ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

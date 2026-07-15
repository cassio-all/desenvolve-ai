# Navegação e telas — Problema, dor, impacto e urgencia no reembolso

Fluxo do usuário e o que cada tela faz.

## 1. Login  `/`
- **Objetivo:** Autenticar o usuário para acessar o sistema.
- **Ações:** entrar
- **Campos do formulário:** —
- **Chamadas de API:** —
- **Estado vazio:** —
- **Erros:** credenciais inválidas, falha de rede — tentar de novo

## 2. Solicitar, preencher, escolher  `/solicitar-preencher-escolher`
- **Objetivo:** Registrar um novo reembolso com os dados necessários.
- **Ações:** solicitar,, salvar
- **Campos do formulário:** valor, status, data, solicitante
- **Chamadas de API:** `POST /v1/reembolsos`
- **Estado vazio:** —
- **Erros:** campo obrigatório vazio, valor inválido, falha de rede — tentar de novo

## 3. Confirmar, acompanhar status.  `/confirmar-acompanhar-status`
- **Objetivo:** Revisar e confirmar um reembolso.
- **Ações:** confirmar, voltar
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/reembolsos/{reembolsoId}`
- **Estado vazio:** —
- **Erros:** item não encontrado (404), falha de rede — tentar de novo

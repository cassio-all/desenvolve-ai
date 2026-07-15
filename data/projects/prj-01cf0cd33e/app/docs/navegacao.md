# Navegação e telas — Problema, dor, impacto, urgencia, estrategia, OKR, crescimen

Fluxo do usuário e o que cada tela faz.

## 1. Acesso e entrada  `/`
- **Objetivo:** Autenticar o usuário para acessar o sistema.
- **Ações:** entrar
- **Campos do formulário:** —
- **Chamadas de API:** —
- **Estado vazio:** —
- **Erros:** credenciais inválidas, falha de rede — tentar de novo

## 2. Meus reembolsos  `/meus-reembolsos`
- **Objetivo:** Listar e acompanhar os reembolsos do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/reembolsos`
- **Estado vazio:** Nenhum reembolso ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 3. Novo reembolso  `/novo-reembolso`
- **Objetivo:** Registrar um novo reembolso com os dados necessários.
- **Ações:** novo, salvar
- **Campos do formulário:** valor, status, data, solicitante
- **Chamadas de API:** `POST /v1/reembolsos`
- **Estado vazio:** —
- **Erros:** campo obrigatório vazio, valor inválido, falha de rede — tentar de novo

## 4. Acompanhar reembolso  `/acompanhar-reembolso`
- **Objetivo:** Listar e acompanhar os reembolsos do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/reembolsos`
- **Estado vazio:** Nenhum reembolso ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

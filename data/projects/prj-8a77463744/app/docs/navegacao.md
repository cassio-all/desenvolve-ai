# Navegação e telas — Problema, dor, impacto e urgência. Estratégia, OKR

Fluxo do usuário e o que cada tela faz.

## 1. Login  `/`
- **Objetivo:** Autenticar o usuário para acessar o sistema.
- **Ações:** entrar
- **Campos do formulário:** —
- **Chamadas de API:** —
- **Estado vazio:** —
- **Erros:** credenciais inválidas, falha de rede — tentar de novo

## 2. Escolher, selecionar, preencher  `/escolher-selecionar-preencher`
- **Objetivo:** Registrar um novo usuario com os dados necessários.
- **Ações:** escolher,, salvar
- **Campos do formulário:** nome, email, documento
- **Chamadas de API:** `POST /v1/usuarios`
- **Estado vazio:** —
- **Erros:** campo obrigatório vazio, valor inválido, falha de rede — tentar de novo

## 3. Confirmar, acompanhar, status.  `/confirmar-acompanhar-status`
- **Objetivo:** Revisar e confirmar um usuario.
- **Ações:** confirmar, voltar
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/usuarios/{usuarioId}`
- **Estado vazio:** —
- **Erros:** item não encontrado (404), falha de rede — tentar de novo

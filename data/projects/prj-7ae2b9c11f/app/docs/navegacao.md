# Navegação e telas — Portal de Reembolsos. Problema: colaboradores perdem horas

Fluxo do usuário e o que cada tela faz.

## 1. Login e acesso  `/`
- **Objetivo:** Autenticar o usuário para acessar o sistema.
- **Ações:** entrar
- **Campos do formulário:** —
- **Chamadas de API:** —
- **Estado vazio:** —
- **Erros:** credenciais inválidas, falha de rede — tentar de novo

## 2. Escolher, selecionar e preencher formulário  `/escolher-selecionar-e-preencher-formul-rio`
- **Objetivo:** Registrar um novo colaborador com os dados necessários.
- **Ações:** escolher,, salvar
- **Campos do formulário:** nome, email, documento
- **Chamadas de API:** `POST /v1/colaboradors`
- **Estado vazio:** —
- **Erros:** campo obrigatório vazio, valor inválido, falha de rede — tentar de novo

## 3. Confirmar e acompanhar status  `/confirmar-e-acompanhar-status`
- **Objetivo:** Revisar e confirmar um colaborador.
- **Ações:** confirmar, voltar
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/colaboradors/{colaboradorId}`
- **Estado vazio:** —
- **Erros:** item não encontrado (404), falha de rede — tentar de novo

## 4. Menu, botão, voltar e próximo entre telas e páginas com nave  `/menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave`
- **Objetivo:** Etapa 'Menu, botão, voltar e próximo entre telas e páginas com nave' do fluxo do usuário.
- **Ações:** menu,
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/colaboradors`
- **Estado vazio:** Nenhum colaborador ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

# Navegação e telas — Portal de Reembolsos. Problema: colaboradores perdem horas

Fluxo do usuário e o que cada tela faz.

## 1. Login e acesso  `/`
- **Objetivo:** Autenticar o usuário para acessar o sistema.
- **Ações:** entrar
- **Campos do formulário:** —
- **Chamadas de API:** —
- **Estado vazio:** —
- **Erros:** credenciais inválidas, falha de rede — tentar de novo

## 2. Solicitar e preencher reembolso  `/solicitar-e-preencher-reembolso`
- **Objetivo:** Registrar um novo colaborador com os dados necessários.
- **Ações:** solicitar, salvar
- **Campos do formulário:** nome, email, documento
- **Chamadas de API:** `POST /v1/colaboradors`
- **Estado vazio:** —
- **Erros:** campo obrigatório vazio, valor inválido, falha de rede — tentar de novo

## 3. Aprovar despesa  `/aprovar-despesa`
- **Objetivo:** Revisar e confirmar um colaborador.
- **Ações:** confirmar, voltar
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/colaboradors/{colaboradorId}`
- **Estado vazio:** —
- **Erros:** item não encontrado (404), falha de rede — tentar de novo

## 4. Acompanhar status  `/acompanhar-status`
- **Objetivo:** Listar e acompanhar os colaboradors do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/colaboradors`
- **Estado vazio:** Nenhum colaborador ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 5. Menu, botão, voltar e próximo entre telas e páginas com nave  `/menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave`
- **Objetivo:** Etapa 'Menu, botão, voltar e próximo entre telas e páginas com nave' do fluxo do usuário.
- **Ações:** menu,
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/colaboradors`
- **Estado vazio:** Nenhum colaborador ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

# Navegação e telas — Agenda de Clínicas médicas. Problema: pacientes ligam

Fluxo do usuário e o que cada tela faz.

## 1. Entrar e acesso  `/`
- **Objetivo:** Autenticar o usuário para acessar o sistema.
- **Ações:** entrar
- **Campos do formulário:** —
- **Chamadas de API:** —
- **Estado vazio:** —
- **Erros:** credenciais inválidas, falha de rede — tentar de novo

## 2. Buscar especialidade  `/buscar-especialidade`
- **Objetivo:** Listar e acompanhar os consultas do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/consultas`
- **Estado vazio:** Nenhum consulta ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 3. Escolher horário  `/escolher-hor-rio`
- **Objetivo:** Listar e acompanhar os consultas do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/consultas`
- **Estado vazio:** Nenhum consulta ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 4. Confirmar consulta  `/confirmar-consulta`
- **Objetivo:** Revisar e confirmar um consulta.
- **Ações:** confirmar, voltar
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/consultas/{consultaId}`
- **Estado vazio:** —
- **Erros:** item não encontrado (404), falha de rede — tentar de novo

## 5. Menu, botão, voltar e próximo entre telas e páginas com nave  `/menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave`
- **Objetivo:** Etapa 'Menu, botão, voltar e próximo entre telas e páginas com nave' do fluxo do usuário.
- **Ações:** menu,
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/consultas`
- **Estado vazio:** Nenhum consulta ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

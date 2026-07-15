# Navegação e telas — quero criar um avaliador de competitividade de

Fluxo do usuário e o que cada tela faz.

## 1. Acesso e entrada  `/`
- **Objetivo:** Autenticar o usuário para acessar o sistema.
- **Ações:** entrar
- **Campos do formulário:** —
- **Chamadas de API:** —
- **Estado vazio:** —
- **Erros:** credenciais inválidas, falha de rede — tentar de novo

## 2. Meus alunos  `/meus-alunos`
- **Objetivo:** Listar e acompanhar os alunos do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 3. Novo aluno  `/novo-aluno`
- **Objetivo:** Registrar um novo aluno com os dados necessários.
- **Ações:** novo, salvar
- **Campos do formulário:** nome, status, data
- **Chamadas de API:** `POST /v1/alunos`
- **Estado vazio:** —
- **Erros:** campo obrigatório vazio, valor inválido, falha de rede — tentar de novo

## 4. Acompanhar aluno  `/acompanhar-aluno`
- **Objetivo:** Listar e acompanhar os alunos do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

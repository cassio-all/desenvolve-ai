# Navegação — quero criar um avaliador de competitividade de

- **Modo:** `designed` — desenhada pelo Design (agente 03), a partir do business case
- **Tela inicial:** `acesso-e-entrada`
- **Caminho feliz:** acesso-e-entrada → meus-alunos → novo-aluno → acompanhar-aluno

## Telas

- **Acesso e entrada** (`acesso-e-entrada`, tipo `auth`) — Autenticar o usuário para acessar o sistema.
- **Meus alunos** (`meus-alunos`, tipo `list`) — Listar e acompanhar os alunos do usuário.
- **Novo aluno** (`novo-aluno`, tipo `create`) — Registrar um novo aluno com os dados necessários.
- **Acompanhar aluno** (`acompanhar-aluno`, tipo `list`) — Listar e acompanhar os alunos do usuário.

## Transições

- `acesso-e-entrada` → `meus-alunos` (avançar)
- `meus-alunos` → `novo-aluno` (avançar)
- `novo-aluno` → `acompanhar-aluno` (avançar)
- `novo-aluno` → `novo-aluno` (erro de validação)

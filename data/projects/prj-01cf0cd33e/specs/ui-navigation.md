# Navegação — Problema, dor, impacto, urgencia, estrategia, OKR, crescimen

- **Modo:** `designed` — desenhada pelo Design (agente 03), a partir do business case
- **Tela inicial:** `acesso-e-entrada`
- **Caminho feliz:** acesso-e-entrada → meus-reembolsos → novo-reembolso → acompanhar-reembolso

## Telas

- **Acesso e entrada** (`acesso-e-entrada`, tipo `auth`) — Autenticar o usuário para acessar o sistema.
- **Meus reembolsos** (`meus-reembolsos`, tipo `list`) — Listar e acompanhar os reembolsos do usuário.
- **Novo reembolso** (`novo-reembolso`, tipo `create`) — Registrar um novo reembolso com os dados necessários.
- **Acompanhar reembolso** (`acompanhar-reembolso`, tipo `list`) — Listar e acompanhar os reembolsos do usuário.

## Transições

- `acesso-e-entrada` → `meus-reembolsos` (avançar)
- `meus-reembolsos` → `novo-reembolso` (avançar)
- `novo-reembolso` → `acompanhar-reembolso` (avançar)
- `novo-reembolso` → `novo-reembolso` (erro de validação)

# Navegação — Portal de Reembolsos corporativos. Problema: colaboradores g

- **Modo:** `user_provided` — fornecida pelo usuário e normalizada pelo 03
- **Tela inicial:** `login-e-acesso`
- **Caminho feliz:** login-e-acesso → solicitar-reembolso → aprovar-despesa → acompanhar-status → menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave

## Telas

- **Login e acesso** (`login-e-acesso`, tipo `auth`) — Autenticar o usuário para acessar o sistema.
- **Solicitar reembolso** (`solicitar-reembolso`, tipo `create`) — Registrar um novo reembolso com os dados necessários.
- **Aprovar despesa** (`aprovar-despesa`, tipo `detail`) — Revisar e confirmar um reembolso.
- **Acompanhar status** (`acompanhar-status`, tipo `list`) — Listar e acompanhar os reembolsos do usuário.
- **Menu, botão, voltar e próximo entre telas e páginas com nave** (`menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave`, tipo `generic`) — Etapa 'Menu, botão, voltar e próximo entre telas e páginas com nave' do fluxo do usuário.

## Transições

- `login-e-acesso` → `solicitar-reembolso` (avançar)
- `solicitar-reembolso` → `aprovar-despesa` (avançar)
- `aprovar-despesa` → `acompanhar-status` (avançar)
- `acompanhar-status` → `menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave` (avançar)
- `solicitar-reembolso` → `solicitar-reembolso` (erro de validação)

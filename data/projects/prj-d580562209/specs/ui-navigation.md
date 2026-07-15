# Navegação — Portal de Reembolsos. Problema: colaboradores perdem horas

- **Modo:** `user_provided` — fornecida pelo usuário e normalizada pelo 03
- **Tela inicial:** `login-e-acesso`
- **Caminho feliz:** login-e-acesso → escolher-selecionar-e-preencher-formul-rio → confirmar-e-acompanhar-status → menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave

## Telas

- **Login e acesso** (`login-e-acesso`, tipo `auth`) — Autenticar o usuário para acessar o sistema.
- **Escolher, selecionar e preencher formulário** (`escolher-selecionar-e-preencher-formul-rio`, tipo `create`) — Registrar um novo nota com os dados necessários.
- **Confirmar e acompanhar status** (`confirmar-e-acompanhar-status`, tipo `detail`) — Revisar e confirmar um nota.
- **Menu, botão, voltar e próximo entre telas e páginas com nave** (`menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave`, tipo `generic`) — Etapa 'Menu, botão, voltar e próximo entre telas e páginas com nave' do fluxo do usuário.

## Transições

- `login-e-acesso` → `escolher-selecionar-e-preencher-formul-rio` (avançar)
- `escolher-selecionar-e-preencher-formul-rio` → `confirmar-e-acompanhar-status` (avançar)
- `confirmar-e-acompanhar-status` → `menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave` (avançar)
- `escolher-selecionar-e-preencher-formul-rio` → `escolher-selecionar-e-preencher-formul-rio` (erro de validação)

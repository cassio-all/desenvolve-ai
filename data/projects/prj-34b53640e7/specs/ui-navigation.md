# Navegação — Agenda de Clínicas médicas. Problema: pacientes ligam

- **Modo:** `user_provided` — fornecida pelo usuário e normalizada pelo 03
- **Tela inicial:** `entrar-e-acesso`
- **Caminho feliz:** entrar-e-acesso → buscar-especialidade → escolher-hor-rio → confirmar-consulta → menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave

## Telas

- **Entrar e acesso** (`entrar-e-acesso`, tipo `auth`) — Autenticar o usuário para acessar o sistema.
- **Buscar especialidade** (`buscar-especialidade`, tipo `list`) — Listar e acompanhar os consultas do usuário.
- **Escolher horário** (`escolher-hor-rio`, tipo `list`) — Listar e acompanhar os consultas do usuário.
- **Confirmar consulta** (`confirmar-consulta`, tipo `detail`) — Revisar e confirmar um consulta.
- **Menu, botão, voltar e próximo entre telas e páginas com nave** (`menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave`, tipo `generic`) — Etapa 'Menu, botão, voltar e próximo entre telas e páginas com nave' do fluxo do usuário.

## Transições

- `entrar-e-acesso` → `buscar-especialidade` (avançar)
- `buscar-especialidade` → `escolher-hor-rio` (avançar)
- `escolher-hor-rio` → `confirmar-consulta` (avançar)
- `confirmar-consulta` → `menu-bot-o-voltar-e-pr-ximo-entre-telas-e-p-ginas-com-nave` (avançar)

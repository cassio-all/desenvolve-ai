# Navegação — Problema, dor, impacto e urgencia no reembolso

- **Modo:** `user_provided` — fornecida pelo usuário e normalizada pelo 03
- **Tela inicial:** `login`
- **Caminho feliz:** login → solicitar-preencher-escolher → confirmar-acompanhar-status

## Telas

- **Login** (`login`, tipo `auth`) — Autenticar o usuário para acessar o sistema.
- **Solicitar, preencher, escolher** (`solicitar-preencher-escolher`, tipo `create`) — Registrar um novo reembolso com os dados necessários.
- **Confirmar, acompanhar status.** (`confirmar-acompanhar-status`, tipo `detail`) — Revisar e confirmar um reembolso.

## Transições

- `login` → `solicitar-preencher-escolher` (avançar)
- `solicitar-preencher-escolher` → `confirmar-acompanhar-status` (avançar)
- `solicitar-preencher-escolher` → `solicitar-preencher-escolher` (erro de validação)

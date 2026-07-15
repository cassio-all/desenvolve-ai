# Navegação — Problema, dor, impacto e urgência. Estratégia, OKR

- **Modo:** `user_provided` — fornecida pelo usuário e normalizada pelo 03
- **Tela inicial:** `login`
- **Caminho feliz:** login → escolher-selecionar-preencher → confirmar-acompanhar-status

## Telas

- **Login** (`login`, tipo `auth`) — Autenticar o usuário para acessar o sistema.
- **Escolher, selecionar, preencher** (`escolher-selecionar-preencher`, tipo `create`) — Registrar um novo nome com os dados necessários.
- **Confirmar, acompanhar, status.** (`confirmar-acompanhar-status`, tipo `detail`) — Revisar e confirmar um nome.

## Transições

- `login` → `escolher-selecionar-preencher` (avançar)
- `escolher-selecionar-preencher` → `confirmar-acompanhar-status` (avançar)
- `escolher-selecionar-preencher` → `escolher-selecionar-preencher` (erro de validação)

# ADR-004 — Autenticação e identidade do portal: local, sessão por token opaco

- **Status:** aceito
- **Data:** 2026-07-17
- **Escopo:** Portal da fábrica (`src/factory/api/`, `frontend/`). NÃO cobre a auth das apps
  geradas (nível B), tratada em ADR futuro (revogação de "app gerada é pública").

## Decisão

O portal passa a ter **identidade de usuário real**: tabela `users` (Postgres), senha com
**hash Argon2id**, e **sessão por token opaco** persistido em tabela `sessions` e transportado
por **cookie httpOnly** (`factory_session`). As telas de **Registro**, **Login** e **Cadastro
de usuário** (gestão) são adicionadas ao portal. O **login passa a ser obrigatório** para todo
o portal, incluindo a vitrine/catálogo. Autorização por **papéis** (`admin`/`user`) acompanha o
registro self-service — não há registro sem RBAC.

O header `X-API-Key` permanece válido como **credencial de máquina** (integrações/testes),
comparado à `factory_api_key`; o cookie deixa de carregar essa chave e passa a carregar o
**token de sessão por usuário**.

## Contexto

Estado anterior (verificado no código): não havia autenticação. `GET /api/bootstrap`
(`api/main.py`) entregava a `factory_api_key` global (default `"troque-esta-chave"`) por cookie
a **qualquer visitante**, sem credencial; `require_api_key` (`api/deps.py`) aceitava esse cookie
**ou** o header, ambos comparados à mesma chave única. Não existiam tabela de usuário, hash de
senha nem sessão por identidade. `projects.submitted_by` era texto livre gravado como `"portal"`.

`docs/architecture.md` e `CLAUDE.md` mapeiam Identidade → EntraID/Key Vault como destino Azure.
A decisão aqui é a **implementação local/open-source** desse destino (o projeto roda offline por
padrão), com EntraID/OIDC como adapter externo futuro atrás de flag.

## Alternativas

1. **EntraID/OIDC externo já.** Rejeitada por ora: exige rede/IdP e **quebra `make up` offline**,
   que é a identidade do projeto.
2. **JWT Bearer (como o Template-Projeto de referência).** Rejeitada: adiciona dependência de
   JWT e a **revogação é complexa** (blocklist). O transporte por cookie httpOnly já existe.
3. **Local + token opaco em tabela + cookie httpOnly (escolhida).** Revogação trivial
   (`DELETE FROM sessions`), sem nova dependência de JWT, menor superfície.

## Critérios

Rodar 100% offline; menor superfície de segurança; revogação simples; aderência às regras do
repo (`backend-security.md`, `api-security-guardrails.md`, `devsecops-python-security.md`);
compatibilidade aditiva com integrações que já usam `X-API-Key`.

## Consequências

- **Muda o produto:** o acesso deixa de ser anônimo em zero cliques. Aceito e desejado.
- **RBAC é pré-requisito, não follow-up:** os ~31 endpoints hoje têm privilégio uniforme
  (`routes.py`, `dependencies=[Depends(require_api_key)]`). Sem papéis, um usuário recém-criado
  poderia apagar as bases RAG dos 12 agentes. O RBAC entra junto (Onda 2).
- **Dependência nova:** `argon2-cffi==23.1.0` (pinada). Componente compilado — o build offline
  precisa do wheel; documentado em `.env.example`/runbook.
- **`X-API-Key` continua válido** para máquina/testes (aditivo): os 7 arquivos de teste que usam
  a chave global não quebram.
- **Auditoria:** register/login/logout emitem eventos em `audit_log` **sem** payload sensível
  (nunca senha/token/PII no `detail`).

## Riscos e mitigação

- **Credencial em store volátil (offline sem Postgres).** `get_store()` cai para `MemoryBackend`
  em silêncio se o Postgres falhar. Mitigação **aceita e explícita** (em vez de fail-closed que
  mataria o offline): usuários/sessões são implementados **também** no `MemoryBackend`, a senha é
  **sempre** hashada com Argon2 mesmo em memória, e um **admin de bootstrap** (de
  `FACTORY_BOOTSTRAP_ADMIN_EMAIL`/`_PASSWORD`) é semeado no boot **apenas se não houver usuários**,
  com log explícito de que o modo memória é efêmero. Assim o login nunca é aceito contra um store
  vazio/indefinido, e o portal permanece usável offline. Em produção, `postgres_dsn` acessível é
  requisito operacional.
- **Cookie sem `secure` em HTTP local.** `secure=True` fica atrás da flag `factory_cookie_secure`
  (default `false` p/ localhost; `true` em deploy TLS).
- **Brute-force de senha.** Rate limit dedicado em `/api/auth/login` e `/register` além do global.
- **CSRF.** Cookie `SameSite=Lax` + CORS sem `allow_credentials` mitigam; mutações continuam
  protegidas. Reavaliar se surgir front cross-site.

## Revisar em

Ao iniciar o nível B (auth nas apps geradas) ou ao introduzir EntraID/OIDC externo.

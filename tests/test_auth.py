"""Testes de identidade do portal (ADR-004): registro, login, sessão, logout, RBAC.

Cobre caminhos de negação (senha errada, e-mail duplicado, rota protegida sem sessão) —
exigido por `.claude/rules/backend-testing.md` ("Cover authorization denial").
O Store é o MemoryBackend isolado pela fixture autouse de conftest.
"""

from fastapi.testclient import TestClient

from factory.api.main import app
from factory.config import get_settings
from factory.memory.store import get_store

_PW = "Senha1234"


def _machine() -> dict:
    return {"X-API-Key": get_settings().factory_api_key}


def _client() -> TestClient:
    # Cliente sem cookies compartilhados entre testes (isolamento de sessão).
    return TestClient(app)


def _register(c: TestClient, email: str, password: str = _PW, name: str = "Fulano") -> dict:
    return c.post("/api/auth/register",
                  json={"email": email, "password": password, "display_name": name})


def test_registro_abre_sessao_e_me_responde():
    c = _client()
    r = _register(c, "ana@exemplo.com")
    assert r.status_code == 201, r.text
    body = r.json()
    assert body["email"] == "ana@exemplo.com"
    assert body["role"] == "user"
    assert "password_hash" not in body  # nunca expor hash
    # A sessão foi aberta (cookie) — /me responde o usuário logado.
    me = c.get("/api/auth/me")
    assert me.status_code == 200
    assert me.json()["email"] == "ana@exemplo.com"


def test_email_normalizado_e_duplicado_da_409():
    c = _client()
    assert _register(c, "Maria@Exemplo.com").status_code == 201
    # Mesmo e-mail em outro caixa -> conflito (normalização para minúsculas).
    r = _register(_client(), "maria@exemplo.com")
    assert r.status_code == 409


def test_senha_fraca_rejeitada():
    c = _client()
    r = _register(c, "bob@exemplo.com", password="curta")
    assert r.status_code == 422


def test_login_ok_e_senha_errada_401_generico():
    _register(_client(), "carla@exemplo.com")
    c = _client()
    ok = c.post("/api/auth/login", json={"email": "carla@exemplo.com", "password": _PW})
    assert ok.status_code == 200
    assert c.get("/api/auth/me").status_code == 200

    bad = _client().post("/api/auth/login",
                         json={"email": "carla@exemplo.com", "password": "outra1234"})
    assert bad.status_code == 401
    # E-mail inexistente devolve a MESMA resposta (não vaza existência).
    missing = _client().post("/api/auth/login",
                             json={"email": "naoexiste@exemplo.com", "password": _PW})
    assert missing.status_code == 401
    assert missing.json()["detail"] == bad.json()["detail"]


def test_logout_revoga_sessao():
    c = _client()
    _register(c, "dora@exemplo.com")
    assert c.get("/api/auth/me").status_code == 200
    assert c.post("/api/auth/logout").status_code == 204
    assert c.get("/api/auth/me").status_code == 401


def test_rota_protegida_exige_sessao_ou_chave():
    # Sem credencial: 401.
    assert _client().get("/api/projects").status_code == 401
    # Com sessão de usuário: 200.
    c = _client()
    _register(c, "eva@exemplo.com")
    assert c.get("/api/projects").status_code == 200
    # Com X-API-Key de máquina: 200 (aditivo, back-compat).
    m = _client().get("/api/projects", headers={"X-API-Key": get_settings().factory_api_key})
    assert m.status_code == 200


def test_me_sem_sessao_401():
    assert _client().get("/api/auth/me").status_code == 401


def test_rbac_usuario_comum_negado_admin_maquina_permitido():
    """Usuário comum recém-registrado NÃO pode tocar as bases RAG (evita escalonamento);
    a chave de máquina (admin) pode. Fecha o risco de privilégio uniforme (ADR-004)."""
    admin_ep = "/api/admin/rag/collections"
    # Usuário comum (papel user) → 403.
    c = _client()
    _register(c, "comum@exemplo.com")
    assert c.get(admin_ep).status_code == 403
    # DELETE destrutivo também negado ao comum.
    assert c.delete("/api/admin/rag/collections/kb-shared/documents/x").status_code == 403
    # Máquina (X-API-Key) → acesso total.
    m = _client().get(admin_ep, headers=_machine())
    assert m.status_code == 200


def test_ownership_usuario_ve_e_acessa_apenas_os_seus_projetos():
    """Usuário comum vê/acessa só os projetos que submeteu; admin/máquina veem todos.
    Fecha a exposição cruzada entre usuários autenticados (ADR-004)."""
    store = get_store()  # MemoryBackend isolado (conftest) — compartilhado com o app
    ca = _client()
    ua = _register(ca, "dono-a@exemplo.com").json()
    cb = _client()
    _register(cb, "dono-b@exemplo.com")
    # Projeto pertencente a A (criado direto no store, com owner_id de A).
    store.create_project({"id": "prj-aaa", "name": "Projeto A", "status": "submitted",
                          "owner_id": ua["id"]})
    # A vê na listagem; B não.
    assert any(p["id"] == "prj-aaa" for p in ca.get("/api/projects").json())
    assert all(p["id"] != "prj-aaa" for p in cb.get("/api/projects").json())
    # Acesso direto: B recebe 404 (não vaza existência); A recebe 200.
    assert cb.get("/api/projects/prj-aaa").status_code == 404
    assert ca.get("/api/projects/prj-aaa").status_code == 200
    # Máquina (admin) vê tudo.
    assert any(p["id"] == "prj-aaa"
               for p in _client().get("/api/projects", headers=_machine()).json())


def test_gestao_usuarios_admin():
    """CRUD de usuários é admin-only: máquina gerencia, usuário comum recebe 403."""
    h = _machine()
    c = _client()
    r = c.post("/api/admin/users", headers=h,
               json={"email": "gerido@exemplo.com", "password": "Gerido123", "role": "user"})
    assert r.status_code == 201, r.text
    uid = r.json()["id"]
    assert r.json()["role"] == "user" and "password_hash" not in r.json()
    # Lista inclui o novo.
    assert any(u["id"] == uid for u in c.get("/api/admin/users", headers=h).json())
    # Promove a admin.
    up = c.patch(f"/api/admin/users/{uid}", headers=h, json={"role": "admin"})
    assert up.status_code == 200 and up.json()["role"] == "admin"
    # Usuário comum NÃO acessa a gestão.
    cu = _client()
    _register(cu, "comum2@exemplo.com")
    assert cu.get("/api/admin/users").status_code == 403
    assert cu.post("/api/admin/users", json={"email": "x@y.com", "password": "Xyz12345"}
                   ).status_code == 403
    # Remove.
    assert c.delete(f"/api/admin/users/{uid}", headers=h).status_code == 204
    assert all(u["id"] != uid for u in c.get("/api/admin/users", headers=h).json())

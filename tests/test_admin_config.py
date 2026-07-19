"""Testes da Configuração da fábrica (admin) — GET/PUT /api/admin/config.

Cobre autorização (admin vs usuário comum), validação (campo desconhecido, valor fora do
intervalo, enum inválido), efeito no singleton de Settings e persistência dos overrides.
Exigido por `.claude/rules/backend-testing.md` ("Cover authorization denial, validation
failure"). O Store é o MemoryBackend isolado pela fixture autouse de conftest.
"""

import pytest
from fastapi.testclient import TestClient

from factory.api import runtime_config
from factory.api.main import app
from factory.config import get_settings

_PW = "Senha1234"


def _machine() -> dict:
    return {"X-API-Key": get_settings().factory_api_key}


def _client() -> TestClient:
    return TestClient(app)


def _register(c: TestClient, email: str) -> None:
    r = c.post("/api/auth/register",
               json={"email": email, "password": _PW, "display_name": "Fulano"})
    assert r.status_code == 201, r.text


@pytest.fixture(autouse=True)
def _iso_config(tmp_path, monkeypatch):
    """Isola o arquivo de overrides e restaura as Settings mutadas após cada teste."""
    monkeypatch.setattr(runtime_config, "_overrides_path",
                        lambda: tmp_path / "runtime_config.json")
    s = get_settings()
    snap = {f["key"]: getattr(s, f["key"]) for f in runtime_config.FIELDS}
    yield
    for k, v in snap.items():
        setattr(s, k, v)


def test_get_config_admin_retorna_schema_e_valores_sem_segredos():
    r = _client().get("/api/admin/config", headers=_machine())
    assert r.status_code == 200, r.text
    body = r.json()
    assert body["fields"] and "values" in body
    keys = {f["key"] for f in body["fields"]}
    assert "finops_daily_budget_usd" in keys
    # Whitelist: nunca expõe segredos/DSNs/chaves.
    for secret in ("anthropic_api_key", "openai_api_key", "postgres_dsn",
                   "factory_api_key", "github_token"):
        assert secret not in keys
        assert secret not in body["values"]


def test_get_config_usuario_comum_403():
    c = _client()
    _register(c, "ana@exemplo.com")   # nasce role=user; abre sessão (cookie)
    assert c.get("/api/admin/config").status_code == 403


def test_put_config_altera_settings_e_persiste():
    c = _client()
    r = c.put("/api/admin/config", headers=_machine(),
              json={"finops_daily_budget_usd": 42.5})
    assert r.status_code == 200, r.text
    assert r.json()["values"]["finops_daily_budget_usd"] == 42.5
    # Efeito imediato no singleton lido pelos consumidores (ex.: FinOps).
    assert get_settings().finops_daily_budget_usd == 42.5
    # Persistido no arquivo de overrides.
    assert runtime_config.load_overrides()["finops_daily_budget_usd"] == 42.5


def test_put_campo_desconhecido_422():
    r = _client().put("/api/admin/config", headers=_machine(),
                      json={"postgres_dsn": "postgres://x"})
    assert r.status_code == 422
    assert "desconhecido" in r.json()["detail"].lower()


def test_put_valor_fora_do_intervalo_422_e_nao_altera():
    antes = get_settings().finops_daily_budget_usd
    r = _client().put("/api/admin/config", headers=_machine(),
                      json={"finops_daily_budget_usd": -5})
    assert r.status_code == 422
    assert get_settings().finops_daily_budget_usd == antes


def test_put_enum_invalido_422():
    r = _client().put("/api/admin/config", headers=_machine(),
                      json={"factory_orch_mode": "turbo"})
    assert r.status_code == 422


def test_put_config_usuario_comum_403():
    c = _client()
    _register(c, "bob@exemplo.com")
    r = c.put("/api/admin/config", json={"finops_daily_budget_usd": 10})
    assert r.status_code == 403


def test_apply_overrides_no_boot_reaplica_arquivo():
    # Simula override persistido (ex.: editado numa sessão anterior) e o boot reaplicando-o.
    runtime_config.update_config({"factory_max_agents_concurrent": 7})
    get_settings().factory_max_agents_concurrent = 4   # "reinício": valor volta ao default
    runtime_config.apply_overrides()                   # lifespan chama isto no startup
    assert get_settings().factory_max_agents_concurrent == 7

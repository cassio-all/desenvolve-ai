"""Testes do domain-model (06), do OpenAPI alinhado às telas (07) e do gate G2."""

from __future__ import annotations

from factory.data.synthetic import build_seed_bundle, infer_entities
from factory.orchestration.agents.registry import (
    _api_gate,
    _build_domain_model,
    _build_openapi,
    _openapi_operations,
    _uiux_builder,
)

REEMBOLSO = {
    "business_case": "Portal de Reembolsos. Problema: planilhas manuais geram retrabalho.",
    "navigation_spec": "- Login\n- Solicitar reembolso\n- Aprovar despesa\n- Acompanhar status",
    "data_spec": "reembolso, despesa, colaborador",
    "constraints": {"lgpd": "mascarar CPF"},
}


def _state(sub: dict, artifacts: list[dict] | None = None) -> dict:
    return {"project_id": "prj-test", "submission": sub, "artifacts": artifacts or []}


def test_domain_model_from_seed_has_typed_fields():
    seed = build_seed_bundle("prj-x", REEMBOLSO, records_per_entity=3)
    dm = _build_domain_model(seed, REEMBOLSO)
    assert dm["entities"]
    for e in dm["entities"]:
        assert e["name"] and e["label"] and e["fields"]
        for f in e["fields"]:
            assert {"name", "type", "required"} <= set(f)
            assert f["type"] in ("string", "integer", "number", "boolean")


def test_openapi_has_typed_schemas_and_is_public():
    dm = {"entities": [{"name": "reembolso", "fields": [
        {"name": "id", "type": "integer", "required": False},
        {"name": "valor", "type": "number", "required": True},
        {"name": "nome", "type": "string", "required": True},
        {"name": "data", "type": "date", "required": False}]}]}
    oa = _build_openapi(_state(REEMBOLSO), ["reembolso"], dm)
    schemas = oa["components"]["schemas"]
    assert {"ReembolsoCreate", "Reembolso", "ReembolsoList", "Problem"} <= set(schemas)
    # request/response tipados
    assert schemas["ReembolsoCreate"]["required"] == ["valor", "nome"]
    assert schemas["ReembolsoCreate"]["properties"]["valor"] == {"type": "number"}
    assert schemas["ReembolsoCreate"]["properties"]["data"]["format"] == "date"
    post = oa["paths"]["/v1/reembolsos"]["post"]
    assert "requestBody" in post
    assert post["responses"]["201"]["content"]["application/json"]["schema"]["$ref"].endswith("Reembolso")
    lst = oa["paths"]["/v1/reembolsos"]["get"]["responses"]["200"]
    assert lst["content"]["application/json"]["schema"]["$ref"].endswith("ReembolsoList")
    # todos os $ref resolvem
    refs = set()

    def walk(o):
        if isinstance(o, dict):
            for k, v in o.items():
                refs.add(v.split("/")[-1]) if k == "$ref" else walk(v)
        elif isinstance(o, list):
            for x in o:
                walk(x)
    walk(oa)
    assert all(r in schemas for r in refs)
    # app pública: sem exigência de Bearer (para o front não quebrar com 401)
    assert "security" not in oa
    assert "securitySchemes" not in oa["components"]


def test_openapi_operation_ids_match_journey_api_calls():
    entities = infer_entities(REEMBOLSO)
    state = _state(REEMBOLSO)
    openapi = _build_openapi(state, entities)
    opids = {o["operationId"] for o in _openapi_operations(openapi) if o["operationId"]}
    # Toda operação referenciada pelas telas existe no OpenAPI (por operationId).
    ux = _uiux_builder(state)[1]
    referenced = {c["operationId"] for sc in ux["screens"] for c in sc["api_calls"]}
    assert referenced
    assert referenced <= opids


def test_g2_gate_passes_when_aligned():
    entities = infer_entities(REEMBOLSO)
    state = _state(REEMBOLSO)
    ux_content = _uiux_builder(state)[1]
    content = {"operations": _openapi_operations(_build_openapi(state, entities))}
    st = _state(REEMBOLSO, [{"kind": "ux-design", "content": ux_content}])
    blocked, reason = _api_gate(st, content)
    assert blocked is False, reason


def test_g2_gate_blocks_when_screen_maps_to_missing_operation():
    entities = infer_entities(REEMBOLSO)
    state = _state(REEMBOLSO)
    ux_content = _uiux_builder(state)[1]
    # Injeta uma tela que aponta para uma operação inexistente no OpenAPI.
    bad = {"screens": [*ux_content["screens"], {
        "id": "fantasma", "kind": "list",
        "api_calls": [{"operationId": "listGhosts", "method": "GET", "path": "/v1/ghosts"}]}]}
    content = {"operations": _openapi_operations(_build_openapi(state, entities))}
    st = _state(REEMBOLSO, [{"kind": "ux-design", "content": bad}])
    blocked, reason = _api_gate(st, content)
    assert blocked is True
    assert "fantasma" in reason
    assert content["blocked_status"] == "needs_input"

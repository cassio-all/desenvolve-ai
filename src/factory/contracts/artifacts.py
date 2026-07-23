"""Contratos de dados por artefato (inter-agent data contracts).

Fecha as lacunas do protocolo: cada `kind` trocado no blackboard tem um contrato explícito
do que DEVE conter (campos obrigatórios presentes + campos críticos não-vazios), validado
nos DOIS lados — na emissão (produtor) e na leitura (consumidor, fail-fast). Assim o
produtor sabe o que fornecer e o consumidor sabe o que exigir, em vez de assumir defaults
vazios silenciosos.

Os campos exigidos são os que consumidores a jusante realmente usam (e que o Reviewer já
exige para o Go-Live), portanto runs que entregam sempre satisfazem o contrato — a
validação só acusa artefatos genuinamente incompletos.

Módulo puro (stdlib), validável isolado da orquestração.
"""

from __future__ import annotations

from typing import Any

# kind → agente produtor (pipeline fixo). Usado para rotear a falha ao dono na leitura.
PRODUCER_OF: dict[str, str] = {
    "intake-assessment": "01-intake",
    "skills-plan": "02-project-manager",
    "ux-design": "03-uiux",
    "business-analysis": "04-business-analyst",
    "solution-architecture": "05-solution-architect",
    "data-architecture": "06-data-architect",
    "api-contract": "07-api-designer",
    "frontend-app": "08-frontend-dev",
    "backend-app": "09-backend-dev",
    "test-report": "10-qa-tester",
    "deploy": "11-devsecops",
    "review-report": "12-reviewer",
}

# Contrato por kind: `required` = chaves que devem existir; `non_empty` = chaves que devem
# ser truthy. `desc` documenta o porquê (consumidores). Ver testes para a fidelidade.
ARTIFACT_CONTRACTS: dict[str, dict[str, Any]] = {
    "intake-assessment": {
        "required": ["decision", "suggested_name", "business_case_evaluation"],
        "non_empty": ["decision"],
        "desc": "02 usa a decisão e o nome; downstream usa o veredito."},
    "skills-plan": {
        "required": ["required_skills", "pipeline_plan", "navigation_mode"],
        "non_empty": ["required_skills"],
        "desc": "coordena as ondas; 03/04 dependem do plano do PM."},
    "ux-design": {
        "required": ["screens", "user_journey", "navigation_graph", "personas", "paths"],
        "non_empty": ["screens", "user_journey", "personas"],
        "desc": "04 lê screens; 05 lê user_journey/personas; 07/08 leem grafo/telas/paths "
                "(ADR-005: jornada fiel com personas e caminhos tipados)."},
    "business-analysis": {
        "required": ["actors", "kpis", "business_rules", "jobs_to_be_done", "pain_points"],
        "non_empty": ["actors", "business_rules"],
        "desc": "05 lê kpis; docs leem atores/regras."},
    "solution-architecture": {
        "required": ["architecture_style", "components"],
        "non_empty": ["components"],
        "desc": "06/09 dependem dos componentes/estilo da arquitetura."},
    "data-architecture": {
        "required": ["entities"],
        "non_empty": ["entities"],
        "desc": "07 lê entities para o contrato de API; Reviewer exige entidades."},
    "api-contract": {
        "required": ["operations"],
        "non_empty": ["operations"],
        "desc": "09 implementa as operations; Reviewer exige o contrato."},
    "frontend-app": {
        "required": ["screens"],
        "non_empty": ["screens"],
        "desc": "Reviewer exige as telas implementadas."},
    "backend-app": {
        "required": ["operations"],
        "non_empty": ["operations"],
        "desc": "Reviewer exige as operações do contrato implementadas."},
    "test-report": {
        "required": ["verdict"],
        "non_empty": ["verdict"],
        "desc": "11/12 dependem do veredito de QA."},
    "deploy": {
        "required": ["app_url"],
        "non_empty": ["app_url"],
        "desc": "12 exige a aplicação publicada (URL)."},
    "review-report": {
        "required": ["go_live", "findings"],
        "non_empty": [],
        "desc": "decisão de Go-Live + findings tipados p/ a remediação."},
}


def validate_artifact(kind: str, content: Any) -> list[str]:
    """Erros do artefato contra o contrato do seu kind (vazio = válido).

    Kinds sem contrato (ex.: handoff-contract) retornam [] — não são artefatos de blackboard
    entre especialistas."""
    contract = ARTIFACT_CONTRACTS.get(kind)
    if contract is None:
        return []
    if not isinstance(content, dict) or not content:
        return [f"{kind}: conteúdo ausente ou vazio"]
    errs: list[str] = []
    for key in contract["required"]:
        if key not in content:
            errs.append(f"{kind}: campo obrigatório ausente: {key}")
    for key in contract.get("non_empty", []):
        if not content.get(key):
            errs.append(f"{kind}: campo obrigatório vazio: {key}")
    return errs


def check_inputs(inputs: dict[str, dict[str, Any]], reads: list[str]) -> dict[str, Any]:
    """Valida as entradas de um agente (kinds em `reads`) contra os contratos.

    Retorna {missing: [kinds ausentes], invalid: {kind: [erros]}}. `missing` é falha dura
    (dependência não satisfeita → o agente não pode iniciar); `invalid` é qualidade (o
    artefato veio, mas incompleto)."""
    missing = [k for k in reads if k not in inputs]
    invalid: dict[str, list[str]] = {}
    for k in reads:
        if k in inputs:
            errs = validate_artifact(k, inputs[k])
            if errs:
                invalid[k] = errs
    return {"missing": missing, "invalid": invalid}

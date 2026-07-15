"""Gerador de documentação **do produto** (por projeto).

A partir dos artefatos reais (business case, jornada 03, modelo de dados 06, contrato 07,
regras de negócio 04), produz docs no vocabulário do **domínio** — sem descrever a fábrica
como se fosse o produto e sem boilerplate idêntico entre projetos.

  app/docs/
    README.md              índice
    overview.md            visão do produto (domínio)
    navegacao.md           guia por tela / fluxo
    modelo-de-dados.md     entidades, campos e regras
    api.md                 referência da API (paths reais + exemplo)
    regras-de-negocio.md   regras de negócio testáveis
    como-rodar.md          como executar a app

Também expõe `hub_html`/`markdown_to_html` usados pela rota `/api/projects/{id}/docs`.
"""

from __future__ import annotations

import html
import json
import re
from typing import Any

# Títulos amigáveis dos documentos do produto (ordem de apresentação no hub).
DOC_TITLES: dict[str, str] = {
    "overview.md": "Visão geral",
    "navegacao.md": "Navegação e telas",
    "modelo-de-dados.md": "Modelo de dados",
    "api.md": "Referência da API",
    "regras-de-negocio.md": "Regras de negócio",
    "como-rodar.md": "Como rodar",
}


def _slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", (text or "").lower()).strip("-")[:48] or "app"


def _bullets(items: list[Any]) -> str:
    return "\n".join(f"- {x}" for x in items) if items else "_A definir._"


def _sample_value(field_type: str) -> Any:
    return {"number": 199.9, "integer": 3, "date": "2026-01-15",
            "email": "pessoa@exemplo.com", "boolean": True}.get(field_type, "exemplo")


# --------------------------------------------------------------------------- #
# Documentos do produto
# --------------------------------------------------------------------------- #
def _doc_overview(name: str, bc: str, jobs: list, kpis: list, actors: list,
                  pains: list, entities: list, screens: list[dict]) -> str:
    kpi_lines = [f"{k['name']} (meta: {k['target']})" if isinstance(k, dict) else str(k)
                 for k in kpis]
    lines = [
        f"# {name}\n",
        (bc[:700] if bc else f"Aplicação para gerir {', '.join(entities)}.") + "\n",
        "## O que o produto faz", _bullets(jobs), "",
        "## Para quem é", _bullets(actors or ["usuário"]), "",
        "## Problemas que resolve", _bullets(pains), "",
        "## Indicadores de sucesso", _bullets(kpi_lines), "",
        "## Telas", _bullets([s.get("name") for s in screens] or ["—"]), "",
        "## Entidades do domínio", _bullets(entities), "",
        "## Documentação",
        "- [Navegação e telas](navegacao.md)",
        "- [Modelo de dados](modelo-de-dados.md)",
        "- [Referência da API](api.md)",
        "- [Regras de negócio](regras-de-negocio.md)",
        "- [Como rodar](como-rodar.md)",
    ]
    return "\n".join(lines).rstrip() + "\n"


def _doc_navigation(name: str, screens: list[dict]) -> str:
    lines = [f"# Navegação e telas — {name}\n",
             "Fluxo do usuário e o que cada tela faz.\n"]
    for i, s in enumerate(screens, 1):
        calls = ", ".join(f"`{c.get('method')} {c.get('path')}`" for c in s.get("api_calls", [])) \
            or "—"
        forms = s.get("forms") or []
        fields = ", ".join(f.get("name") for f in (forms[0].get("fields", []) if forms else [])) \
            or "—"
        lines += [
            f"## {i}. {s.get('name')}  `{s.get('route', '/')}`",
            f"- **Objetivo:** {s.get('purpose', '')}",
            f"- **Ações:** {', '.join(s.get('primary_actions', [])) or '—'}",
            f"- **Campos do formulário:** {fields}",
            f"- **Chamadas de API:** {calls}",
            f"- **Estado vazio:** {s.get('empty_state') or '—'}",
            f"- **Erros:** {', '.join(s.get('error_states', [])) or '—'}",
            "",
        ]
    if not screens:
        lines.append("_Sem telas mapeadas._")
    return "\n".join(lines).rstrip() + "\n"


def _doc_data_model(name: str, domain_model: dict, entities: list) -> str:
    lines = [f"# Modelo de dados — {name}\n",
             "Entidades do domínio, campos e regras.\n"]
    ents = domain_model.get("entities") or [{"name": e, "fields": []} for e in entities]
    for ent in ents:
        lines.append(f"## {ent.get('label') or ent.get('name')}")
        lines.append("| Campo | Tipo | Obrigatório |")
        lines.append("|---|---|---|")
        for f in ent.get("fields", []):
            lines.append(f"| {f['name']} | {f.get('type', 'string')} | "
                         f"{'sim' if f.get('required') else 'não'} |")
        if ent.get("rules"):
            lines.append("")
            lines.append("**Regras:** " + "; ".join(ent["rules"]))
        lines.append("")
    return "\n".join(lines).rstrip() + "\n"


def _doc_api(name: str, operations: list[dict], entities: list) -> str:
    lines = [f"# Referência da API — {name}\n",
             "Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).\n",
             "## Operações", "", "| Método | Rota | operationId |", "|---|---|---|"]
    for op in operations:
        lines.append(f"| {op.get('method')} | `{op.get('path')}` | {op.get('operationId', '')} |")
    if not operations:
        lines.append("| GET | `/health` | health |")
    primary = entities[0] if entities else "recurso"
    lines += [
        "", f"## Exemplo — criar {primary}", "",
        "Requisição:", "```http", f"POST /v1/{_slug(primary)}s", "Content-Type: application/json",
        "", json.dumps({"nome": "Exemplo", "valor": _sample_value("number")},
                       ensure_ascii=False, indent=2), "```", "",
        "Resposta:", "```http", "HTTP/1.1 201 Created",
        f"Location: /v1/{_slug(primary)}s/1", "```", "",
        "Erros seguem `application/problem+json` (RFC 9457).",
    ]
    return "\n".join(lines).rstrip() + "\n"


def _doc_rules(name: str, rules: list[dict]) -> str:
    lines = [f"# Regras de negócio — {name}\n",
             "Regras aplicadas pelo produto (quando → então).\n"]
    for r in rules:
        testable = "testável" if r.get("testable") else "manual"
        lines.append(f"- **{r.get('id')}** ({r.get('entity')}, {testable}): "
                     f"quando {r.get('when')}, então {r.get('then')}.")
    if not rules:
        lines.append("_Sem regras específicas registradas._")
    return "\n".join(lines).rstrip() + "\n"


def _doc_run(name: str) -> str:
    return (
        f"# Como rodar — {name}\n\n"
        "## Backend + frontend juntos\n\n"
        "```bash\n"
        "cd app\n"
        "pip install -r backend/requirements.txt\n"
        "uvicorn serve:app --host 127.0.0.1 --port 8000\n"
        "# abra http://127.0.0.1:8000\n"
        "```\n\n"
        "`serve.py` sobe o backend em `/api` e serve o frontend em `/`.\n\n"
        "## Só a API\n\n"
        "```bash\n"
        "cd app/backend\n"
        "pip install -r requirements.txt\n"
        "uvicorn main:app --port 8100\n"
        "```\n"
    )


def _doc_hub(name: str, bc: str, docs: dict[str, str]) -> str:
    body = [f"# {name} — Documentação\n", (bc[:300] if bc else ""), ""]
    for fname, title in DOC_TITLES.items():
        if f"app/docs/{fname}" in docs:
            body.append(f"- [{title}]({fname})")
    return "\n".join(body).rstrip() + "\n"


def build_docs(project_name: str, submission: dict[str, Any],
               artifacts: dict[str, dict[str, Any]]) -> dict[str, str]:
    """Árvore `app/docs/` do produto (domínio-específica), a partir dos artefatos reais."""
    name = project_name or "Aplicação"
    ux = artifacts.get("ux-design", {})
    ba = artifacts.get("business-analysis", {})
    da = artifacts.get("data-architecture", {})
    api = artifacts.get("api-contract", {})
    screens = ux.get("screens") or []
    domain_model = da.get("domain_model") or {"entities": []}
    entities = da.get("entities") or [e["name"] for e in domain_model.get("entities", [])] \
        or ["registro"]
    operations = api.get("operations") or []
    rules = ba.get("business_rules") or []
    bc = (submission.get("business_case") or "").strip()
    jobs = ba.get("jobs_to_be_done") or []
    kpis = ba.get("kpis") or []
    actors = ba.get("actors") or []
    pains = ba.get("pain_points") or []

    docs: dict[str, str] = {
        "app/docs/overview.md": _doc_overview(name, bc, jobs, kpis, actors, pains,
                                              entities, screens),
        "app/docs/navegacao.md": _doc_navigation(name, screens),
        "app/docs/modelo-de-dados.md": _doc_data_model(name, domain_model, entities),
        "app/docs/api.md": _doc_api(name, operations, entities),
        "app/docs/regras-de-negocio.md": _doc_rules(name, rules),
        "app/docs/como-rodar.md": _doc_run(name),
    }
    docs["app/docs/README.md"] = _doc_hub(name, bc, docs)
    return docs


def docs_cite_domain(docs: dict[str, str], screens: list[dict],
                     operations: list[dict], min_screens: int = 2,
                     min_ops: int = 2) -> dict[str, Any]:
    """Verifica que as docs citam telas e endpoints reais do projeto (gate do Reviewer)."""
    nav = docs.get("app/docs/navegacao.md", "")
    apidoc = docs.get("app/docs/api.md", "")
    n_screens = sum(1 for s in screens if s.get("name") and s["name"] in nav)
    op_paths = {o.get("path") for o in operations if o.get("path")}
    n_ops = sum(1 for p in op_paths if p and p in apidoc)
    ok = n_screens >= min(min_screens, len(screens) or min_screens) and \
        n_ops >= min(min_ops, len(op_paths) or min_ops)
    return {"ok": ok, "screens_cited": n_screens, "ops_cited": n_ops}


# --------------------------------------------------------------------------- #
# Apresentação (hub HTML + markdown → HTML) — usados pela rota /docs
# --------------------------------------------------------------------------- #
def markdown_to_html(md: str) -> str:
    """Conversor mínimo e seguro de Markdown → HTML (escapa tudo antes de formatar)."""
    out: list[str] = []
    in_list = False
    for raw in md.splitlines():
        line = html.escape(raw)
        m = re.match(r"^(#{1,6})\s+(.*)$", line)
        if m:
            if in_list:
                out.append("</ul>")
                in_list = False
            level = len(m.group(1))
            out.append(f"<h{level}>{_inline(m.group(2))}</h{level}>")
            continue
        if re.match(r"^\s*[-*]\s+", line):
            if not in_list:
                out.append("<ul>")
                in_list = True
            item = re.sub(r"^\s*[-*]\s+", "", line)
            out.append(f"<li>{_inline(item)}</li>")
            continue
        if in_list:
            out.append("</ul>")
            in_list = False
        if line.strip():
            out.append(f"<p>{_inline(line)}</p>")
    if in_list:
        out.append("</ul>")
    return "\n".join(out)


def _inline(text: str) -> str:
    text = re.sub(r"`([^`]+)`", r"<code>\1</code>", text)
    text = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", text)
    text = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", r"<a href='\2'>\1</a>", text)
    return text


def _doc_title(rel: str) -> str:
    return DOC_TITLES.get(rel, rel.rsplit("/", 1)[-1].replace("-", " ").replace(".md", "").capitalize())


def hub_html(project_name: str, project_id: str, docs: list[str]) -> str:
    """Hub navegável (HTML self-contained) listando os documentos do produto."""
    if docs:
        items = "<ul>" + "".join(
            f"<li><a href='/api/projects/{html.escape(project_id)}/docs/{html.escape(d)}'>"
            f"{html.escape(_doc_title(d))}</a></li>" for d in docs) + "</ul>"
    else:
        items = "<p class='empty'>Documentação ainda não gerada.</p>"
    style = (
        "body{margin:0;font-family:system-ui,-apple-system,Segoe UI,Roboto,sans-serif;"
        "background:#0b0e14;color:#eef1f8;padding:40px 24px;line-height:1.6}"
        "main{max-width:820px;margin:0 auto}h1{letter-spacing:-.5px}"
        "a{color:#7c86ff;text-decoration:none}a:hover{text-decoration:underline}"
        "ul{padding-left:20px}li{margin:8px 0}.empty{color:#6b769a}")
    return (
        f"<!doctype html><html lang='pt-br'><head><meta charset='utf-8'>"
        f"<meta name='viewport' content='width=device-width, initial-scale=1'>"
        f"<title>{html.escape(project_name)} — Documentação</title><style>{style}</style></head>"
        f"<body><main><h1>{html.escape(project_name)} — Documentação</h1>"
        f"<p>Documentação do produto.</p>{items}</main></body></html>")

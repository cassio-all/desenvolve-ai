"""Geração de dados sintéticos para apps produzidas pela fábrica.

Quando a submissão não traz fontes/dados reais suficientes, a fábrica gera um
dataset determinístico (por project_id) para que a aplicação suba funcional:
schema + seed SQL + seed JSON + catálogo de entidades.
"""

from __future__ import annotations

import hashlib
import json
import re
import unicodedata
from typing import Any

# Entidades padrão quando nada for inferível do domínio.
_DEFAULT_ENTITIES = ("usuario", "item", "transacao")

# Sinais de domínio → entidades candidatas (ordem estável).
_DOMAIN_HINTS: tuple[tuple[tuple[str, ...], tuple[str, ...]], ...] = (
    (("reembolso", "despesa", "nota fiscal", "financeiro"),
     ("colaborador", "solicitacao", "aprovacao", "anexo")),
    (("pedido", "order", "ecommerce", "carrinho"),
     ("cliente", "produto", "pedido", "item_pedido")),
    (("agendamento", "consulta", "paciente", "clínica", "clinica"),
     ("paciente", "profissional", "agendamento", "sala")),
    (("ticket", "chamado", "suporte", "helpdesk"),
     ("solicitante", "ticket", "comentario", "sla")),
    (("curso", "aluno", "turma", "educação", "educacao"),
     ("aluno", "curso", "matricula", "avaliacao")),
    (("estoque", "inventory", "warehouse", "almoxarifado"),
     ("produto", "deposito", "movimento", "fornecedor")),
)

_REAL_SOURCE_KEYS = (
    "csv", "xlsx", "parquet", "dump", "snapshot", "produção", "producao",
    "erp", "crm", "database", "banco real", "fonte real", "dataset",
)


def has_real_data_sources(submission: dict[str, Any],
                         data_architecture: dict[str, Any] | None = None) -> bool:
    """True se a submissão/arquitetura indica fontes de dados reais utilizáveis."""
    data_architecture = data_architecture or {}
    blob = " ".join([
        str(submission.get("data_spec") or ""),
        str(submission.get("constraints") or ""),
        json.dumps(data_architecture.get("sources") or {}, ensure_ascii=False),
        " ".join(str(p) for p in (submission.get("constraint_files") or [])),
    ]).lower()
    if any(k in blob for k in _REAL_SOURCE_KEYS) and any(
        t in blob for t in ("path=", "s3://", "postgres://", "mysql://", "arquivo", "upload")
    ):
        return True
    # Flag explícita na arquitetura ou submissão.
    if data_architecture.get("has_real_sources") is True:
        return True
    if submission.get("has_real_data") is True:
        return True
    return False


# Palavras que não são entidades por si (conectivos/qualificadores comuns no data_spec).
_DATA_SPEC_STOP = {"e", "de", "do", "da", "dos", "das", "com", "sem", "por", "para", "custo",
                   "fiscais", "fiscal", "real", "reais", "internas", "externas", "dados"}


def _singular_pt(word: str) -> str:
    """Singular aproximado (pt-BR) para nomear a entidade a partir do data_spec."""
    if word.endswith("ções"):
        return word[:-4] + "ção"
    if word.endswith(("res", "zes", "ses", "les")):
        return word[:-2]
    if word.endswith("ns"):
        return word[:-2] + "m"
    if word.endswith("s") and len(word) > 3:
        return word[:-1]
    return word


def _entities_from_data_spec(data_spec: str) -> list[str]:
    """Entidades explícitas do `data_spec` (ex.: 'Consultas, pacientes, médicos' → consulta,
    paciente, medico). Preferidas sobre os hints fuzzy — refletem o domínio declarado."""
    out: list[str] = []
    for chunk in re.split(r"[,;\n.]+", data_spec or ""):
        words = [w for w in re.findall(r"[^\W\d_]+", chunk.lower(), re.UNICODE)
                 if len(w) > 2 and w not in _DATA_SPEC_STOP]
        if not words:
            continue
        ent = _slug_entity(_singular_pt(words[0]))
        if ent and ent not in out:
            out.append(ent)
    return out[:6]


def infer_entities(submission: dict[str, Any],
                   data_architecture: dict[str, Any] | None = None) -> list[str]:
    """Infere entidades: entidades declaradas > data_spec explícito > hints de domínio > default."""
    data_architecture = data_architecture or {}
    declared = data_architecture.get("entities") or []
    if isinstance(declared, list) and declared:
        return [_slug_entity(str(e)) for e in declared if str(e).strip()]

    # 1) data_spec explícito é a fonte mais confiável do domínio (>= 2 entidades).
    from_spec = _entities_from_data_spec(str(submission.get("data_spec") or ""))
    if len(from_spec) >= 2:
        return from_spec

    # 2) hints de domínio (fuzzy) sobre o texto combinado.
    text = " ".join([
        str(submission.get("business_case") or ""),
        str(submission.get("data_spec") or ""),
        str(submission.get("navigation_spec") or ""),
        str(submission.get("name") or ""),
    ]).lower()
    for hints, entities in _DOMAIN_HINTS:
        if any(h in text for h in hints):
            return list(entities)
    return list(_DEFAULT_ENTITIES)


def _slug_entity(name: str) -> str:
    ascii_name = unicodedata.normalize("NFKD", name.lower().strip()) \
        .encode("ascii", "ignore").decode("ascii")
    s = re.sub(r"[^a-z0-9_]+", "_", ascii_name)
    return s.strip("_") or "item"


def _rng(project_id: str, entity: str, index: int) -> int:
    raw = f"{project_id}:{entity}:{index}".encode()
    return int(hashlib.sha256(raw).hexdigest()[:8], 16)


def _sample_names(n: int) -> list[str]:
    base = ("Ana", "Bruno", "Carla", "Diego", "Elena", "Fábio", "Gisele", "Hugo",
            "Iris", "João", "Karla", "Luis", "Marina", "Nuno", "Olívia", "Paulo")
    return [base[i % len(base)] for i in range(n)]


def generate_records(entity: str, *, count: int = 8, project_id: str = "prj") -> list[dict]:
    """Gera registros sintéticos determinísticos para uma entidade."""
    ent = _slug_entity(entity)
    names = _sample_names(count)
    records: list[dict] = []
    for i in range(count):
        r = _rng(project_id, ent, i)
        status = ("ativo", "pendente", "concluido", "cancelado")[r % 4]
        rec: dict[str, Any] = {
            "id": i + 1,
            "codigo": f"{ent[:3].upper()}-{1000 + (r % 9000)}",
            "nome": f"{names[i]} {ent.replace('_', ' ').title()}",
            "status": status,
            "valor": round((r % 50000) / 100 + 10.0, 2),
            "descricao": f"Registro sintético de {ent} #{i + 1} (fábrica)",
            "origem": "synthetic",
            "projeto_id": project_id,
        }
        # Campos extras por tipo de entidade.
        if ent in {"usuario", "colaborador", "cliente", "paciente", "aluno", "solicitante"}:
            rec["email"] = f"{names[i].lower()}.{ent}{i + 1}@exemplo.local"
            rec["papel"] = ("admin", "operador", "gestor", "usuario")[r % 4]
        if ent in {"pedido", "solicitacao", "ticket", "agendamento", "transacao"}:
            rec["referencia"] = f"REF-{r % 100000:05d}"
            rec["prioridade"] = ("baixa", "media", "alta")[r % 3]
        records.append(rec)
    return records


def records_to_sql(entity: str, records: list[dict]) -> str:
    """Converte registros em INSERTs SQL (tipos simples)."""
    table = _slug_entity(entity)
    lines = [f"-- seed sintético: {table}"]
    for rec in records:
        cols = ", ".join(rec.keys())
        vals = ", ".join(_sql_literal(v) for v in rec.values())
        lines.append(f"INSERT INTO {table} ({cols}) VALUES ({vals});")
    return "\n".join(lines) + "\n"


def _sql_literal(value: Any) -> str:
    if value is None:
        return "NULL"
    if isinstance(value, bool):
        return "TRUE" if value else "FALSE"
    if isinstance(value, (int, float)):
        return str(value)
    escaped = str(value).replace("'", "''")
    return f"'{escaped}'"


def build_seed_bundle(
    project_id: str,
    submission: dict[str, Any],
    data_architecture: dict[str, Any] | None = None,
    *,
    records_per_entity: int = 8,
) -> dict[str, Any]:
    """Monta o pacote de seed da aplicação (arquivos + metadados).

    Retorna:
      {
        "synthetic": bool,
        "entities": [...],
        "records": {entity: [dicts]},
        "files": {rel_path: content},
        "summary": str,
      }
    """
    data_architecture = dict(data_architecture or {})
    entities = infer_entities(submission, data_architecture)
    synthetic = not has_real_data_sources(submission, data_architecture)

    records: dict[str, list[dict]] = {
        e: generate_records(e, count=records_per_entity, project_id=project_id)
        for e in entities
    }

    # DDL alinhada ao seed (colunas usadas pelos registros).
    ddl_parts: list[str] = [
        "-- schema gerado/ampliado para comportar seed da fábrica",
        "-- origem: synthetic" if synthetic else "-- origem: fontes declaradas (+ seed de bootstrap)",
    ]
    for e, rows in records.items():
        cols = rows[0].keys() if rows else ["id", "nome", "status"]
        col_defs = []
        for c in cols:
            if c == "id":
                col_defs.append("  id BIGSERIAL PRIMARY KEY")
            elif c == "valor":
                col_defs.append(f"  {c} NUMERIC(12,2)")
            else:
                col_defs.append(f"  {c} TEXT")
        if "id" not in cols:
            col_defs.insert(0, "  id BIGSERIAL PRIMARY KEY")
        ddl_parts.append(f"CREATE TABLE IF NOT EXISTS {e} (\n" + ",\n".join(col_defs) + "\n);")
        ddl_parts.append("")

    sql_seed = ["-- seed de dados da aplicação gerada pela fábrica",
                f"-- project_id={project_id}",
                f"-- synthetic={str(synthetic).lower()}", ""]
    for e, rows in records.items():
        sql_seed.append(records_to_sql(e, rows))

    catalog = {
        "project_id": project_id,
        "synthetic": synthetic,
        "reason": ("fontes reais não informadas — seed sintético gerado para bootstrap"
                   if synthetic else "fontes reais detectadas — seed de bootstrap complementar"),
        "entities": entities,
        "records_per_entity": records_per_entity,
        "total_records": sum(len(v) for v in records.values()),
    }

    files = {
        "app/backend/schema.sql": "\n".join(ddl_parts).rstrip() + "\n",
        "app/backend/seed.sql": "\n".join(sql_seed).rstrip() + "\n",
        "app/backend/seed.json": json.dumps(
            {"catalog": catalog, "data": records}, ensure_ascii=False, indent=2) + "\n",
        "app/backend/data_catalog.json": json.dumps(catalog, ensure_ascii=False, indent=2) + "\n",
        "app/docs/data-seed.md": _render_seed_doc(catalog, entities),
    }

    return {
        "synthetic": synthetic,
        "entities": entities,
        "records": records,
        "catalog": catalog,
        "files": files,
        "summary": (
            f"{'sintético' if synthetic else 'bootstrap'} · "
            f"{len(entities)} entidades · {catalog['total_records']} registros"
        ),
    }


def _render_seed_doc(catalog: dict[str, Any], entities: list[str]) -> str:
    kind = "sintéticos" if catalog["synthetic"] else "de bootstrap (fontes reais detectadas)"
    lines = [
        "# Seed de dados da aplicação\n",
        f"> Dados {kind} gerados pela fábrica para garantir que a app suba funcional.\n",
        f"- **Projeto:** `{catalog['project_id']}`",
        f"- **Synthetic:** `{catalog['synthetic']}`",
        f"- **Motivo:** {catalog['reason']}",
        f"- **Entidades:** {', '.join(entities)}",
        f"- **Total de registros:** {catalog['total_records']}",
        "",
        "## Arquivos",
        "- `app/backend/schema.sql` — DDL das tabelas",
        "- `app/backend/seed.sql` — INSERTs",
        "- `app/backend/seed.json` — dataset consumível pela API",
        "- `app/backend/data_catalog.json` — metadados do seed",
        "",
        "## Uso",
        "1. Aplicar `schema.sql` no banco da app.",
        "2. Carregar `seed.sql` **ou** deixar o backend carregar `seed.json` no startup.",
        "3. Endpoints de coleção leem o dataset em memória/arquivo quando o DB ainda estiver vazio.",
        "",
    ]
    return "\n".join(lines)

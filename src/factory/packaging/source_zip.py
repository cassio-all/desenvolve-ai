"""Empacotamento do código-fonte da aplicação gerada (Consumo → ZIP).

Inclui apenas artefatos do **produto** (app + specs). Exclui:
  - `artifacts/` e qualquer saída interna dos agentes da fábrica
  - `input/` (submissão bruta / possíveis dados sensíveis)
  - segredos óbvios (.env, chaves, credentials, etc.)
"""

from __future__ import annotations

import io
import re
import zipfile
from pathlib import Path

# Diretórios do workspace permitidos no ZIP do produto.
ZIP_ALLOW_DIRS: tuple[str, ...] = ("app", "specs")

# Nomes/padrões de arquivo que nunca entram no pacote (segredos / chave privada).
_SECRET_NAME_RES: tuple[re.Pattern[str], ...] = (
    re.compile(r"^\.env($|\.)", re.I),
    re.compile(r".*\.pem$", re.I),
    re.compile(r".*\.p12$", re.I),
    re.compile(r".*\.pfx$", re.I),
    re.compile(r"(^|/)\.?id_rsa", re.I),
    re.compile(r"(^|/)(secret|secrets|credentials|credential)s?($|/|\.)", re.I),
    re.compile(r".*api[_-]?key.*", re.I),
    re.compile(r".*access[_-]?token.*", re.I),
    re.compile(r"(^|/)\.git($|/)", re.I),
)

_FORBIDDEN_ROOTS: tuple[str, ...] = ("artifacts", "input")


def is_secret_path(rel: str | Path) -> bool:
    """True se o caminho relativo parece segredo/credencial."""
    text = str(rel).replace("\\", "/")
    name = Path(text).name
    if any(rx.search(name) or rx.search(text) for rx in _SECRET_NAME_RES):
        return True
    if name.lower().endswith(".key"):
        return True
    return False


def is_allowed_source_file(ws: Path, path: Path) -> bool:
    """Decide se um arquivo do workspace pode entrar no ZIP do produto."""
    try:
        rel = path.resolve().relative_to(ws.resolve())
    except ValueError:
        return False
    parts = rel.parts
    if not parts:
        return False
    root = parts[0]
    if root in _FORBIDDEN_ROOTS:
        return False
    if root not in ZIP_ALLOW_DIRS:
        return False
    # Artefatos de build (bytecode/caches) não entram no pacote do produto.
    if "__pycache__" in parts or path.suffix in (".pyc", ".pyo"):
        return False
    if path.is_symlink() or not path.is_file():
        return False
    if is_secret_path(rel):
        return False
    return True


def iter_source_files(project_ws: str | Path) -> list[Path]:
    """Lista arquivos elegíveis para o ZIP (ordem estável)."""
    ws = Path(project_ws).resolve()
    out: list[Path] = []
    for sub in ZIP_ALLOW_DIRS:
        base = ws / sub
        if not base.is_dir():
            continue
        for path in sorted(base.rglob("*")):
            if is_allowed_source_file(ws, path):
                out.append(path)
    return out


def zip_readme(name: str, project_id: str) -> str:
    """README do pacote — só orienta a aplicação do produto, sem agentes da fábrica."""
    return (
        f"# {name}\n\n"
        "Pacote da **aplicação** gerada. Contém apenas o código e as specs do produto "
        "(sem código da fábrica, sem artefatos internos e sem segredos).\n\n"
        "## Rodar localmente (backend + frontend juntos)\n\n"
        "```bash\n"
        "cd app\n"
        "pip install -r backend/requirements.txt\n"
        "uvicorn serve:app --host 127.0.0.1 --port 8000\n"
        "# abra http://127.0.0.1:8000\n"
        "```\n\n"
        "`serve.py` sobe o backend em `/api` e serve o frontend em `/` (mesma origem).\n\n"
        "## Só a API (backend)\n\n"
        "```bash\n"
        "cd app/backend\n"
        "pip install -r requirements.txt\n"
        "uvicorn main:app --host 127.0.0.1 --port 8100\n"
        "# ex.: GET /health · GET /v1/<entidade>s · POST /v1/<entidade>s\n"
        "```\n\n"
        "## Estrutura\n"
        "- `app/frontend/` — interface (SPA self-contained, consome a API real)\n"
        "- `app/backend/` — API FastAPI (CRUD do domínio) + seed (`seed.json`)\n"
        "- `app/serve.py` — sobe front+back juntos\n"
        "- `app/docs/` — documentação do produto\n"
        "- `app/tests/` — testes da aplicação\n"
        "- `specs/` — especificações do produto (business case, UX, dados, API)\n\n"
        f"Identificador do projeto: `{project_id}`\n"
    )


def build_source_zip(project_ws: str | Path, slug: str, name: str, project_id: str) -> bytes:
    """Monta o ZIP do produto: README + `app/**` + `specs/**` (sem código da fábrica)."""
    ws = Path(project_ws).resolve()
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w", zipfile.ZIP_DEFLATED) as zf:
        zf.writestr(f"{slug}/README.md", zip_readme(name, project_id))
        for path in iter_source_files(ws):
            zf.write(path, f"{slug}/{path.relative_to(ws)}")
    return buf.getvalue()

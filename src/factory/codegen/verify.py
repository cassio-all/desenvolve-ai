"""Verificadores da app gerada: isolamento (sem vazar a UI da fábrica) e dissimilaridade
entre projetos (dois projetos gerados devem ser produtos distintos).

Usado por testes e, adiante, pelo Reviewer (agente 12) como evidência dos gates de
"front distinto da fábrica" e "projeto A ≠ projeto B".
"""

from __future__ import annotations

import difflib
import re
from typing import Any

# Marcadores que só existem no portal da fábrica (`frontend/`) — não podem vazar para a app.
PORTAL_MARKERS: tuple[str, ...] = (
    "Fábrica de Software",
    "gerado pela fábrica",
    "gerado pela Fábrica",
    "Aplicação gerada automaticamente",
    "Magic UI",
    "shadcn",
    "Portal da Fábrica",          # comentário do frontend/app.js
    'id="submitForm"',            # form de submissão do portal
    "#modeTag",                   # elementos exclusivos do portal
    "refreshTokenMeter",          # função do portal
)

_SCAN_SUFFIXES = (".html", ".js", ".css", ".py")

# Entidades de INFRAESTRUTURA de autenticação (presentes em TODA app gerada: login, gestão
# de usuários) — não diferenciam um produto do outro, então são excluídas da comparação de
# dissimilaridade entre projetos.
_INFRA_ENTITIES: frozenset[str] = frozenset({"user", "auth", "session"})


def check_isolation(files: dict[str, str]) -> dict[str, Any]:
    """Garante que os arquivos da app não contêm branding/JS/CSS do portal da fábrica."""
    findings: list[str] = []
    for path, text in files.items():
        if not path.endswith(_SCAN_SUFFIXES):
            continue
        for marker in PORTAL_MARKERS:
            if marker in (text or ""):
                findings.append(f"{path}: contém marcador do portal da fábrica ({marker!r})")
    return {"ok": not findings, "findings": findings}


def file_ratio(a: str, b: str) -> float:
    """Similaridade bruta 0..1 entre dois arquivos (SequenceMatcher)."""
    return round(difflib.SequenceMatcher(None, a or "", b or "").ratio(), 3)


def entities_in(text: str) -> set[str]:
    """Entidades referenciadas via rotas /v1/<entidade>s (front e back)."""
    return {m.rstrip("s") for m in re.findall(r"/v1/([a-z0-9_-]+?)s\b", text or "")}


def screens_in(html: str) -> set[str]:
    """Nomes de tela embutidos no SCREENS do front."""
    return {n.strip().lower() for n in re.findall(r'"name":\s*"([^"]+)"', html or "")}


def accent_in(html: str) -> str:
    m = re.search(r"--accent:\s*(hsl\([^)]+\))", html or "")
    return m.group(1) if m else ""


def title_in(html: str) -> str:
    m = re.search(r"<title>(.*?)</title>", html or "", re.S)
    return m.group(1).strip().lower() if m else ""


def _jaccard(a: set[str], b: set[str]) -> float:
    if not a and not b:
        return 1.0
    return round(len(a & b) / len(a | b), 3)


def divergence(front_a: str, front_b: str, back_a: str = "", back_b: str = "") -> dict[str, Any]:
    """Compara dois projetos gerados e resume a divergência (produtos distintos?)."""
    scr_a, scr_b = screens_in(front_a), screens_in(front_b)
    # Compara só entidades de DOMÍNIO (a infraestrutura de auth é comum a todas as apps).
    ent_a = (entities_in(front_a) | entities_in(back_a)) - _INFRA_ENTITIES
    ent_b = (entities_in(front_b) | entities_in(back_b)) - _INFRA_ENTITIES
    screen_jaccard = _jaccard(scr_a, scr_b)
    entity_jaccard = _jaccard(ent_a, ent_b)
    distinct = (
        accent_in(front_a) != accent_in(front_b)
        and title_in(front_a) != title_in(front_b)
        and screen_jaccard < 0.5
        and entity_jaccard < 0.5
    )
    return {
        "distinct": distinct,
        "frontend_file_ratio": file_ratio(front_a, front_b),
        "backend_file_ratio": file_ratio(back_a, back_b) if back_a and back_b else None,
        "screen_jaccard": screen_jaccard,
        "entity_jaccard": entity_jaccard,
        "accent_differs": accent_in(front_a) != accent_in(front_b),
        "shared_screens": sorted(scr_a & scr_b),
        "shared_entities": sorted(ent_a & ent_b),
    }

"""Primitivas de extração de vocabulário do domínio a partir do texto da submissão.

Fonte **única** usada pelo gerador de specs e pelos builders de UX (03) e BA (04):
deriva conteúdo específico do projeto — sentenças, KPIs, atores, campos de entidade,
classificação de tela — do business case e da navegação, evitando genéricos hardcoded.
"""

from __future__ import annotations

import re

# --------------------------------------------------------------------------- #
# Texto
# --------------------------------------------------------------------------- #
def sentences(text: str) -> list[str]:
    """Quebra o texto em sentenças limpas (para casar por palavra-chave)."""
    raw = re.split(r"(?<=[.!?;:\n])\s+", (text or "").strip())
    out: list[str] = []
    for s in raw:
        s = s.strip().lstrip("#*-•> ").strip()
        if len(s) >= 8:
            out.append(s)
    return out


def pick(sents: list[str], keywords: tuple[str, ...]) -> str:
    """Primeira sentença que mencione qualquer palavra-chave (case-insensitive)."""
    for s in sents:
        low = s.lower()
        if any(k in low for k in keywords):
            return s
    return ""


def pick_all(sents: list[str], keywords: tuple[str, ...], limit: int = 4) -> list[str]:
    """Todas as sentenças (até `limit`) que mencionem alguma palavra-chave."""
    out: list[str] = []
    for s in sents:
        low = s.lower()
        if any(k in low for k in keywords):
            out.append(s)
        if len(out) >= limit:
            break
    return out


def first_meaningful_line(text: str, max_len: int = 300) -> str:
    for raw in (text or "").splitlines():
        line = raw.strip().lstrip("#*-•> ").strip()
        if len(line) >= 12 and not line.lower().startswith(("http", "olá", "prezado")):
            return line[:max_len]
    return ""


def kpi_lines(sents: list[str]) -> list[str]:
    """Sentenças que parecem KPI/meta: têm número + vocabulário de métrica."""
    out: list[str] = []
    for s in sents:
        low = s.lower()
        if re.search(r"\d", s) and any(
            k in low for k in ("kpi", "métrica", "metrica", "%", "r$", "redu", "meta",
                                "tempo", "custo", "taxa", "roi", "payback", "satisf",
                                "convers", "sla")):
            out.append(s[:180])
    return out[:4]


# --------------------------------------------------------------------------- #
# Atores / personas
# --------------------------------------------------------------------------- #
_ROLES: dict[str, str] = {
    "cliente": "cliente", "gestor": "gestor", "gerente": "gestor",
    "operador": "operador", "admin": "administrador", "administrador": "administrador",
    "colaborador": "colaborador", "solicitante": "solicitante", "aprovador": "aprovador",
    "paciente": "paciente", "médico": "médico", "medico": "médico",
    "analista": "analista", "atendente": "atendente", "recepção": "recepcionista",
    "recepcao": "recepcionista", "recepcionista": "recepcionista",
    "usuário": "usuário", "usuario": "usuário", "supervisor": "supervisor",
    "coordenador": "coordenador", "vendedor": "vendedor", "fornecedor": "fornecedor",
    "financeiro": "financeiro", "secretári": "secretário",
}


def actors_from_text(text: str) -> list[str]:
    """Personas/atores citados no texto (rótulos canônicos, sem duplicar)."""
    low = (text or "").lower()
    out: list[str] = []
    for key, label in _ROLES.items():
        if key in low and label not in out:
            out.append(label)
    return out


# --------------------------------------------------------------------------- #
# Entidades
# --------------------------------------------------------------------------- #
def entity_fields(entity: str) -> list[str]:
    """Atributos plausíveis de uma entidade (heurística leve, específica do domínio)."""
    e = (entity or "").lower()
    if any(k in e for k in ("reembolso", "despesa", "pagamento", "fatura", "nota")):
        return ["valor", "status", "data", "solicitante"]
    if any(k in e for k in ("agend", "consulta", "reserva", "sessao", "sessão")):
        return ["data", "horario", "status", "responsavel"]
    if any(k in e for k in ("cliente", "usuario", "usuário", "colaborador", "paciente")):
        return ["nome", "email", "documento"]
    return ["nome", "status", "data"]


# --------------------------------------------------------------------------- #
# Telas (classificação p/ mapear ação → operação de API)
# --------------------------------------------------------------------------- #
# Ordem importa: a primeira família cujo hint casar define o tipo da tela.
_SCREEN_HINTS: tuple[tuple[str, tuple[str, ...]], ...] = (
    ("auth", ("login", "entrar", "acesso", "autentic", "sign in", "entrada")),
    ("create", ("solicit", "criar", "cadastr", "nova ", "novo ", "preench", "agend",
                "registr", "abrir", "enviar", "submeter", "adicionar", "marcar")),
    ("detail", ("detalh", "confirm", "aprovar", "aprovação", "aprovacao", "revisar",
                "reprovar", "aprovaç")),
    ("list", ("acompanh", "listar", "minhas", "meus", "buscar", "consult", "status",
              "painel", "dashboard", "histórico", "historico", "visualizar", "ver ",
              "escolher", "selecionar")),
)


def screen_kind(name: str) -> str:
    """Classifica uma tela em auth | create | detail | list | generic pelo nome."""
    low = (name or "").lower()
    for kind, hints in _SCREEN_HINTS:
        if any(h in low for h in hints):
            return kind
    return "generic"

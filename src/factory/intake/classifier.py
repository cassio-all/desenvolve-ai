"""Classificador de natureza da submissão do Intake (ADR-005, contrato C1).

Distingue um **business case de produto** (buildável) de **artigos/PR** e **cases
acadêmicos** — para o Intake não transformar um texto que não é produto numa aplicação
falsa (ex.: o golden CEIBS/POOK). Também sinaliza submissões **vagas** (`ambiguous`), que
não devem ser reescritas como produto.

Determinístico, offline-first, PT/EN. **Não** chama modelo (o estágio B agêntico da Fase 6
usa o mesmo vocabulário de sinais atrás dos gates determinísticos).
"""

from __future__ import annotations

import re
from typing import Any

# --- Classes de natureza ---------------------------------------------------- #
CLASS_PRODUCT = "product_bc"
CLASS_ACADEMIC = "academic_case"
CLASS_NEWS = "news_pr"
CLASS_AMBIGUOUS = "ambiguous"
CLASSES: tuple[str, ...] = (CLASS_PRODUCT, CLASS_ACADEMIC, CLASS_NEWS, CLASS_AMBIGUOUS)
NON_PRODUCT_CLASSES: frozenset[str] = frozenset({CLASS_ACADEMIC, CLASS_NEWS})

# --- Sinais canônicos de produto (nomes estáveis — ADR-005 C1) -------------- #
SIGNAL_PERSONAS = "personas"
SIGNAL_AS_IS = "as_is"
SIGNAL_ESCOPO = "escopo"
SIGNAL_ENTREGAVEIS = "entregaveis_software"
SIGNAL_ACEITE = "aceite"
SIGNAL_ENTIDADES = "entidades"
SIGNAL_VERBOS_FLUXO = "verbos_fluxo"
CANONICAL_SIGNALS: tuple[str, ...] = (
    SIGNAL_PERSONAS, SIGNAL_AS_IS, SIGNAL_ESCOPO, SIGNAL_ENTREGAVEIS,
    SIGNAL_ACEITE, SIGNAL_ENTIDADES, SIGNAL_VERBOS_FLUXO,
)

# Palavras-chave por sinal (substring, minúsculas, PT/EN).
_PERSONA_KW: tuple[str, ...] = (
    "persona", "usuário-alvo", "usuario-alvo", "público-alvo", "publico-alvo", "ator ",
    "atores", "stakeholder", "cliente", "customer", "usuário", "usuario", "gestor",
    "manager", "operador", "administrador", "admin", "analista", "atendente",
    "recepcionista", "paciente", "aluno", "colaborador", "vendedor", "comprador",
    "solicitante", "aprovador", "médico", "medico", "profissional",
)
_ASIS_KW: tuple[str, ...] = (
    "hoje", "atualmente", "processo atual", "situação atual", "situacao atual", "as-is",
    "as is", "dor operacional", "retrabalho", "planilha", "por e-mail", "por telefone",
    "gargalo", "manual", "no-show",
)
_ESCOPO_KW: tuple[str, ...] = (
    "mvp", "escopo", "fora de escopo", "fase 1", "fase 2", "roadmap", "milestone",
    "primeira versão", "primeira versao", "backlog", "incremental",
)
_ENTREGAVEIS_KW: tuple[str, ...] = (
    "aplicação web", "aplicacao web", "aplicação", "aplicacao", "aplicativo", " app", "app ",
    "portal", "tela", "telas", "página", "pagina", "rota", "endpoint", "api rest", " api",
    "api ", "sistema", "system", "web app", "dashboard", "painel", "frontend", "backend",
)
_ACEITE_KW: tuple[str, ...] = (
    "critério de aceite", "criterio de aceite", "critérios de aceite", "criterios de aceite",
    "critério de aceitação", "criterio de aceitacao", "aceitação", "aceitacao",
    "definition of done", "acceptance criteria", "given/when/then",
)
_ENTIDADES_KW: tuple[str, ...] = (
    "entidade", "entidades", "cadastro", "formulário", "formulario", "campos", "campo:",
    "tabela", "registro", "modelo de dados", "data_spec", "atributo",
)
# Verbos que caracterizam uma jornada de usuário (passo a passo).
_FLOW_VERBS: tuple[str, ...] = (
    "login", "entrar", "acessar", "autenticar", "escolher", "escolhe", "selecionar",
    "seleciona", "preencher", "preenche", "confirmar", "confirma", "enviar", "envia",
    "submeter", "acompanhar", "acompanha", "aprovar", "aprova", "recusar", "cadastrar",
    "cadastra", "agendar", "agenda", "buscar", "busca", "revisar", "concluir", "conclui",
    "finalizar", "pagar", "anexar", "anexa", "visualizar", "filtrar", "remarcar",
)

# --- Marcadores de gênero não-produto --------------------------------------- #
_NEWS_KW: tuple[str, ...] = (
    "announced", "announces", "award", "awards", "winner", "winners", " won ", "competition",
    "press release", "recognized", "recognised", "honored", "honoured", "ceremony",
    "the case centre", "the case center", "category", "celebrates", "accolade", "prize",
    "first-ever", "spotlight",
)
_QUOTE_KW: tuple[str, ...] = (
    '," said', '" said', "said.", "said,", "noted:", '," noted', "commented", "stated",
    "remarked", "according to", "praised",
)
_ACADEMIC_KW: tuple[str, ...] = (
    "case study", "case studies", "case method", "teaching note", "classroom", "students",
    "professor", "faculty", "curriculum", "research centre", "research center",
    "business school", "case writer", "case researcher", "pedagog", "scholar",
    "management education", "teaching", "academic",
)


def _corpus(submission: dict[str, Any]) -> str:
    parts = [
        submission.get("business_case", ""),
        submission.get("navigation_spec", ""),
        submission.get("data_spec", ""),
        submission.get("name", ""),
    ]
    return " ".join(str(p) for p in parts if p).lower()


def _count(text: str, kws: tuple[str, ...]) -> int:
    return sum(1 for kw in kws if kw in text)


def flow_step_count(text: str) -> int:
    """Nº de passos de fluxo detectáveis: itens numerados ou verbos de jornada distintos."""
    text_l = text.lower()
    numbered = len(re.findall(r"(?m)^\s*\d+[\.\)]\s+\S", text))
    verbs = len({v for v in _FLOW_VERBS if v in text_l})
    return max(numbered, verbs)


def _detect_signals(text: str) -> tuple[set[str], int]:
    found: set[str] = set()
    if _count(text, _PERSONA_KW):
        found.add(SIGNAL_PERSONAS)
    if _count(text, _ASIS_KW):
        found.add(SIGNAL_AS_IS)
    if _count(text, _ESCOPO_KW):
        found.add(SIGNAL_ESCOPO)
    if _count(text, _ENTREGAVEIS_KW):
        found.add(SIGNAL_ENTREGAVEIS)
    if _count(text, _ACEITE_KW):
        found.add(SIGNAL_ACEITE)
    if _count(text, _ENTIDADES_KW):
        found.add(SIGNAL_ENTIDADES)
    steps = flow_step_count(text)
    if steps >= 2:
        found.add(SIGNAL_VERBOS_FLUXO)
    return found, steps


def journey_evidence(submission: dict[str, Any]) -> dict[str, Any]:
    """Evidência de que uma jornada é derivável do material (soft-gate do Intake, ADR-005 D2).

    Derivável quando há (persona/ator/job **e** ≥3 passos de fluxo) **ou** navegação fornecida
    **ou** entidades de domínio (data_spec/entidades) das quais o 03 pode desenhar o fluxo —
    alinhado ao NAV-OPT-001 (o Design gera o fluxo a partir do domínio).
    """
    text = _corpus(submission)
    found, steps = _detect_signals(text)
    has_persona = SIGNAL_PERSONAS in found
    nav_provided = bool(str(submission.get("navigation_spec", "")).strip())
    has_domain_entities = SIGNAL_ENTIDADES in found or bool(
        str(submission.get("data_spec", "")).strip())
    derivable = (has_persona and steps >= 3) or nav_provided or has_domain_entities
    return {
        "has_persona": has_persona,
        "flow_steps": steps,
        "nav_provided": nav_provided,
        "has_domain_entities": has_domain_entities,
        "derivable": derivable,
    }


def classify_submission(submission: dict[str, Any]) -> dict[str, Any]:
    """Classifica a natureza da submissão (ADR-005 C1).

    Retorna `{classification, confidence, signals_found, signals_missing}`.
    """
    text = _corpus(submission)
    found, _steps = _detect_signals(text)
    missing = [s for s in CANONICAL_SIGNALS if s not in found]

    news = _count(text, _NEWS_KW) + _count(text, _QUOTE_KW)
    academic = _count(text, _ACADEMIC_KW)
    non_product = news + academic

    product_core = int(SIGNAL_PERSONAS in found) + int(SIGNAL_VERBOS_FLUXO in found)
    product_support = sum(
        1 for s in (SIGNAL_AS_IS, SIGNAL_ESCOPO, SIGNAL_ENTREGAVEIS,
                    SIGNAL_ACEITE, SIGNAL_ENTIDADES) if s in found)

    # 1) Gênero não-produto domina (artigo/PR ou case acadêmico) quando os marcadores
    #    superam a evidência de produto — sinais incidentais de produto não salvam.
    if non_product >= 3 and non_product >= (product_core * 2 + product_support):
        classification = CLASS_NEWS if news >= academic else CLASS_ACADEMIC
        strength = non_product
    # 2) Produto: núcleo (persona + fluxo) com suporte, ou um núcleo forte com muito suporte.
    elif (product_core == 2 and product_support >= 1) or (
            product_core >= 1 and product_support >= 3):
        classification = CLASS_PRODUCT
        strength = product_core * 2 + product_support
    # 3) Nem produto claro, nem gênero não-produto → vago/ambíguo.
    else:
        classification = CLASS_AMBIGUOUS
        strength = 1 + product_core + product_support

    confidence = round(min(1.0, 0.5 + 0.1 * float(strength)), 3)

    return {
        "classification": classification,
        "confidence": confidence,
        "signals_found": sorted(found),
        "signals_missing": missing,
        "genre_signals": {"news": news, "academic": academic},
    }

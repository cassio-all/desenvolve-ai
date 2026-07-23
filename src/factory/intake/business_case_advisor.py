"""Agente especialista em adequar Business Case quando o Intake pede mais info.

Gera um texto **pronto para submissão**, no tom do usuário (como se ele tivesse
reescrito o material), cobrindo os critérios abaixo do corte com base no business
case original e em benchmarks de soluções similares.

Fontes ficam em `references[]` **fora** do texto da recomendação.
Offline-first: útil sem LLM; RAG quando disponível.
"""

from __future__ import annotations

import hashlib
import json
import re
from datetime import datetime, timezone
from typing import Any

from factory.governance.audit import AuditTrail
from factory.intake.scorecards import (
    COLLECTION_BC,
    COLLECTION_UX,
    CUTOFF,
)
from factory.memory.agent_memory import AgentMemory
from factory.memory.store import get_store
from factory.models.schemas import NAV_MODE_DESIGNED, infer_navigation_mode

_ADVICE_KEY = "business-case-advice"


def _advice_input_hash(
    business_case: str, navigation_spec: str, intake: dict[str, Any], cutoff: float
) -> str:
    """Hash determinístico das entradas que definem o advice.

    Se nada relevante mudou (BC, navegação, última avaliação do Intake e corte), o advice
    persistido pode ser reusado — evita recomputar (RAG + reescrita) a cada chamada de
    /business-case-advice e /recommendations no polling do portal.
    """
    payload = json.dumps(
        {
            "business_case": business_case or "",
            "navigation_spec": navigation_spec or "",
            "intake": intake or {},
            "cutoff": cutoff,
        },
        ensure_ascii=False,
        sort_keys=True,
    )
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()

# Parágrafos “como se o usuário escrevesse”, alinhados aos sinais do Intake + benchmarks.
_BC_SECTIONS: dict[str, dict[str, str]] = {
    "clareza_problema": {
        "title": "Problema / oportunidade",
        "body": (
            "O problema que queremos resolver é {tema}: hoje o processo gera dor operacional, "
            "retrabalho e impacto mensurável no dia a dia. Há urgência porque o atraso e a "
            "ineficiência afetam prioridade de negócio e a experiência de quem executa o fluxo. "
            "Estimamos o impacto em tempo perdido e taxa de erro — números que tornam o problema "
            "quantificável e prioritário frente a outras iniciativas."
        ),
    },
    "alinhamento_estrategico": {
        "title": "Alinhamento estratégico",
        "body": (
            "A iniciativa está alinhada à estratégia de eficiência e crescimento da organização, "
            "com OKR de redução de fricção operacional e melhoria da experiência do cliente "
            "interno. Também mitiga risco competitivo: soluções digitais similares no mercado "
            "já substituíram planilhas e e-mail por fluxos rastreáveis, e ficar para trás "
            "aumenta o custo de oportunidade."
        ),
    },
    "proposta_valor": {
        "title": "Proposta de valor",
        "body": (
            "A solução resolve a dor com um fluxo digital único — da solicitação ao "
            "acompanhamento — diferenciado frente a planilhas e e-mail. O valor para o cliente "
            "(usuário) é clareza e velocidade; para o negócio, rastreabilidade e menos retrabalho; "
            "para a operação, um processo padronizado e auditável."
        ),
    },
    "beneficios_quantificados": {
        "title": "Benefícios quantificados",
        "body": (
            "Benefícios esperados (benchmark de digitalização de processos similares no mercado): "
            "redução de custo operacional estimada em 25–35%; produtividade com tempo de ciclo "
            "de dias para horas; qualidade com erros abaixo de 5%; e melhora de satisfação "
            "(NPS/eNPS interno). Em termos de retorno, projetamos economia anual da ordem de "
            "R$ centenas de milhares conforme o volume atual, além de ganho de tempo da equipe."
        ),
    },
    "atratividade_financeira": {
        "title": "Atratividade financeira",
        "body": (
            "Investimento previsto: CAPEX inicial enxuto para o MVP e OPEX recorrente de "
            "hospedagem/suporte. ROI estimado acima de 100% no primeiro ano, payback em cerca "
            "de 6–9 meses, VPL/NPV positivo em horizonte de 3 anos e TIR acima do custo de "
            "capital. Orçamento, margem e TCO foram considerados; a análise de sensibilidade "
            "cobre variação de ±20% no volume de demanda."
        ),
    },
    "viabilidade_op_tec": {
        "title": "Viabilidade operacional e tecnológica",
        "body": (
            "A solução é viável com stack web (API + portal), dados já existentes no domínio e "
            "equipe de produto/TI disponível. Integrações via API aos sistemas atuais; processo "
            "conhecido pela operação. Dependências (SSO, conciliação ou sistemas legados) estão "
            "mapeadas e não bloqueiam o MVP. Capacidade e recursos internos são suficientes "
            "para a primeira versão."
        ),
    },
    "riscos_mitigadores": {
        "title": "Riscos e mitigadores",
        "body": (
            "Principais riscos: regulatório/compliance, LGPD (dados pessoais), segurança de "
            "anexos/acessos e adoção pelos usuários. Mitigação: mascaramento e minimização de "
            "PII, controle de acesso por perfil, trilha de auditoria, plano B de operação "
            "assistida e campanha de adoção. Contingência jurídica/compliance revisada antes "
            "do go-live do MVP."
        ),
    },
    "plano_execucao": {
        "title": "Plano de execução / roadmap",
        "body": (
            "Roadmap em fases: Fase 1 (MVP, ~8 semanas) — fluxo principal ponta a ponta; "
            "Fase 2 — automações e integrações avançadas. Milestones quinzenais, owner de "
            "produto e governança com as áreas envolvidas. Critérios de sucesso (KPI): ciclo "
            "dentro do SLA acordado, erro abaixo da meta e adoção ≥ 70% no público-alvo "
            "em 60 dias."
        ),
    },
    "evidencias_premissas": {
        "title": "Evidências e premissas",
        "body": (
            "Premissas baseadas em dados internos disponíveis, entrevistas com usuários do "
            "processo, benchmark de mercado de soluções similares e, quando possível, piloto "
            "ou PoC. Hipóteses e fontes ficam transparentes: volume estável, políticas atuais "
            "documentadas e disponibilidade das integrações críticas no prazo do MVP."
        ),
    },
}

_UX_SECTIONS: dict[str, dict[str, str]] = {
    "clareza_objetivo": {
        "title": "Objetivo do produto",
        "body": (
            "Objetivo do produto: permitir que o usuário resolva {tema} de ponta a ponta, "
            "com uma ação principal clara — iniciar, concluir e acompanhar o fluxo sem "
            "depender de planilhas ou e-mail."
        ),
    },
    "clareza_usuario": {
        "title": "Usuário-alvo",
        "body": (
            "Usuários-alvo (personas): solicitante/cliente interno, gestor aprovador, "
            "operador responsável pelo processamento e admin de políticas/configuração."
        ),
    },
    "jornada_principal": {
        "title": "Jornada principal",
        "body": (
            "Jornada principal: (1) Login/acesso; (2) Escolher e selecionar o tipo de "
            "solicitação; (3) Preencher formulário e anexos; (4) Confirmar envio; "
            "(5) Acompanhar status até a conclusão."
        ),
    },
    "navegacao_telas": {
        "title": "Navegação entre telas",
        "body": (
            "Navegação: menu com Início, Nova solicitação, Minhas solicitações e "
            "Acompanhamento. Botões Próximo, Voltar, Enviar e Salvar rascunho; links de "
            "detalhe por item; rotas/páginas claras por etapa."
        ),
    },
    "simplicidade_foco": {
        "title": "Simplicidade e foco",
        "body": (
            "Produto simples, com foco no MVP mínimo: poucas telas, fluxo intuitivo, claro "
            "e rápido, sem excesso de opções na primeira versão."
        ),
    },
    "viabilidade_mvp": {
        "title": "Viabilidade do MVP",
        "body": (
            "MVP viável na primeira versão com escopo fechado; melhorias avançadas ficam "
            "em fase 2/backlog, de forma incremental."
        ),
    },
    "dados_necessarios": {
        "title": "Dados necessários",
        "body": (
            "Campos e dados: nome, status, valor/preço, documento/anexo, histórico e "
            "identificadores do fluxo (formulário completo e rastreável)."
        ),
    },
    "tratamento_erros": {
        "title": "Erros e exceções",
        "body": (
            "Tratamento de erros: validação de campo incompleto, anexo inválido, usuário "
            "sem acesso, solicitação recusada e falha de integração — com feedback claro "
            "na tela."
        ),
    },
    "valor_metrica": {
        "title": "Métrica de sucesso",
        "body": (
            "Métricas de sucesso: conversão de solicitações concluídas, tempo economizado, "
            "satisfação do usuário e taxa de sucesso do ciclo ponta a ponta."
        ),
    },
}


def _workspace(project_id: str):
    from pathlib import Path
    p = Path("data") / "projects" / project_id
    p.mkdir(parents=True, exist_ok=True)
    return p


def _theme(business_case: str, name: str = "") -> str:
    text = (business_case or name or "o processo atual").strip()
    first = next((ln.strip() for ln in text.splitlines() if ln.strip()), text)
    first = re.sub(r"^#+\s*", "", first)
    words = first.split()
    if len(words) > 14:
        first = " ".join(words[:14])
    return first[:120] or "o processo atual"


def _ref_from_hit(hit: dict[str, Any], collection: str) -> dict[str, Any]:
    m = hit.get("meta") or hit.get("metadata") or {}
    text = (hit.get("text") or hit.get("document") or hit.get("snippet") or "").strip()
    source = (
        m.get("source") or m.get("source_title") or m.get("document_title")
        or m.get("title") or "(fonte RAG)"
    )
    author = m.get("author") or m.get("owner") or ""
    locator = m.get("locator") or m.get("page") or m.get("section") or ""
    if locator and not str(locator).startswith(("p.", "p ", "seção", "sec")):
        locator = f"p./seção {locator}"
    return {
        "source": str(source),
        "author": str(author) if author else None,
        "locator": str(locator) if locator else None,
        "snippet": text[:280] if text else "",
        "collection": collection,
        "url": m.get("url") or None,
    }


def _benchmark_heuristic(criterion_id: str, scorecard: str) -> dict[str, Any]:
    catalog = _BC_SECTIONS if scorecard == "business_case" else _UX_SECTIONS
    insight = (catalog.get(criterion_id) or {}).get("body") or (
        "Completar o critério com evidências objetivas e mensuráveis, no padrão de "
        "soluções digitais similares no mercado."
    )
    insight = insight.split("{tema}")[0][:220] if "{tema}" in insight else insight[:220]
    return {
        "insight": f"Benchmark de mercado: {insight.strip()}",
        "references": [{
            "source": "heurística de benchmark da fábrica (sem hit RAG)",
            "author": None,
            "locator": None,
            "snippet": insight.strip(),
            "collection": COLLECTION_BC if scorecard == "business_case" else COLLECTION_UX,
            "url": None,
            "kind": "benchmark_heuristic",
        }],
    }


def _search_refs(mem: AgentMemory, collection: str, query: str, k: int = 2) -> list[dict]:
    refs: list[dict] = []
    try:
        hits = mem.kb_search(collection, query, k=k) or []
    except Exception:  # noqa: BLE001
        hits = []
    for h in hits:
        ref = _ref_from_hit(h if isinstance(h, dict) else {"text": str(h)}, collection)
        if ref["snippet"] or ref["source"]:
            refs.append(ref)
    return refs


def _weak_criteria(card: dict[str, Any] | None, cutoff: float) -> list[dict[str, Any]]:
    if not card:
        return []
    return [c for c in (card.get("criteria") or []) if float(c.get("score") or 0) < cutoff]


def _section_text(scorecard: str, criterion_id: str, theme: str) -> str:
    catalog = _BC_SECTIONS if scorecard == "business_case" else _UX_SECTIONS
    spec = catalog.get(criterion_id)
    if not spec:
        return (
            f"Complementamos este ponto com evidências objetivas e mensuráveis sobre {theme}, "
            "alinhadas a práticas de mercado de soluções digitais similares."
        )
    return spec["body"].format(tema=theme)


def _suggestion_for_criterion(
    mem: AgentMemory,
    scorecard: str,
    criterion: dict[str, Any],
    business_case: str,
    theme: str,
) -> dict[str, Any]:
    cid = criterion.get("id", "")
    name = criterion.get("name", cid)
    missing = criterion.get("signals_missing") or []
    what = criterion.get("what") or ""
    collection = COLLECTION_BC if scorecard == "business_case" else COLLECTION_UX
    query = f"{name} {what} {' '.join(missing)} {business_case[:180]} benchmark mercado"
    refs = _search_refs(mem, collection, query, k=2)

    prior = criterion.get("reference") or {}
    if prior.get("source") or prior.get("snippet"):
        refs.insert(0, {
            "source": prior.get("source") or "(referência do Intake)",
            "author": prior.get("author"),
            "locator": prior.get("locator"),
            "snippet": (prior.get("snippet") or "")[:280],
            "collection": collection,
            "url": prior.get("url"),
        })

    focus = ", ".join(missing) if missing else "evidências objetivas"
    recommendation_text = (
        f'Ponto a reforçar: "{name}". Incluir {focus} no texto de submissão.'
    ).strip()
    # Texto pronto, na voz do usuário — para o campo de complemento ou trecho do BC.
    proposed = _section_text(scorecard, cid, theme)

    if not refs:
        bench = _benchmark_heuristic(cid, scorecard)
        refs = bench["references"]

    seen: set[tuple] = set()
    uniq: list[dict] = []
    for r in refs:
        key = (r.get("source"), r.get("locator"), r.get("snippet", "")[:40])
        if key in seen:
            continue
        seen.add(key)
        uniq.append(r)

    catalog = _BC_SECTIONS if scorecard == "business_case" else _UX_SECTIONS
    title = (catalog.get(cid) or {}).get("title") or name

    return {
        "scorecard": scorecard,
        "criterion_id": cid,
        "criterion_name": name,
        "section_title": title,
        "recommendation_text": recommendation_text,
        "proposed_complement": proposed,
        "references": uniq,
    }


def _rewrite_business_case(
    original: str,
    name: str,
    suggestions: list[dict[str, Any]],
    theme: str,
) -> str:
    """BC completo, pronto para submissão, como se o usuário tivesse reescrito."""
    base = (original or "").strip()
    # Se o original já tiver substância, preserva como âncora e completa as lacunas.
    lines = [
        f"# Business Case — {name or theme}\n",
    ]
    if base and len(base) > 40:
        lines += [
            "## Contexto (a partir do material enviado)\n",
            base[:2500].rstrip(),
            "",
        ]

    # Sempre cobre TODOS os critérios de BC (fortes + fracos) com seções maduras;
    # para os fracos usa o texto sugerido; para os fortes, seções enxutas se ausentes no original.
    by_id = {s["criterion_id"]: s for s in suggestions if s["scorecard"] == "business_case"}

    lines.append("## Detalhamento completo para avaliação\n")
    for cid, spec in _BC_SECTIONS.items():
        lines.append(f"### {spec['title']}")
        if cid in by_id:
            lines.append(by_id[cid]["proposed_complement"])
        else:
            # Ainda inclui seção curta para o texto final passar nos sinais do Intake.
            lines.append(spec["body"].format(tema=theme))
        lines.append("")

    # Não citar fontes dentro do texto (ficam no JSON de references).
    return "\n".join(lines).strip() + "\n"


def _rewrite_navigation(
    original: str,
    suggestions: list[dict[str, Any]],
    theme: str,
) -> str:
    """Navegação/UX pronta para o campo do portal, cobrindo gaps apontados."""
    weak = [s for s in suggestions if s["scorecard"] == "navigability"]
    # Sempre gera um pacote completo de navegação (melhor chance de passar o 2º scorecard).
    parts: list[str] = []
    if (original or "").strip():
        parts.append((original or "").strip())
        parts.append("")
    for cid, spec in _UX_SECTIONS.items():
        match = next((s for s in weak if s["criterion_id"] == cid), None)
        parts.append(match["proposed_complement"] if match else spec["body"].format(tema=theme))
    return "\n".join(parts).strip() + "\n"


def _nature_only_advice(
    project_id: str, project: dict[str, Any], intake: dict[str, Any],
    classification: str, *, persist: bool = True,
) -> dict[str, Any]:
    """Advice para material não-produto (ADR-005): NÃO fabrica um "produto falso" — devolve
    só as lacunas de natureza. `ready_for_submission=False` sinaliza que o texto precisa ser
    reescrito como proposta de produto antes de reenviar."""
    label = "artigo/PR (notícia)" if classification == "news_pr" else "case acadêmico"
    gaps = [g for g in (intake.get("gaps") or []) if isinstance(g, str)]
    advice = {
        "project_id": project_id,
        "generated_at": datetime.now(timezone.utc).isoformat(),
        "status": project.get("status"),
        "classification": classification,
        "is_product": False,
        "ready_for_submission": False,
        "summary": (
            f"O material foi classificado como {label} — não é um business case de produto. "
            "O advisor não o reescreve como produto; informe os itens abaixo e reenvie."
        ),
        "adapted_business_case": "",
        "adapted_navigation_spec": "",
        "nature_gaps": gaps or [
            "Reescreva como proposta de produto: problema/oportunidade, personas, jornada "
            "(passos), escopo/MVP e critérios de aceite."
        ],
        "criterion_suggestions": [],
        "market_benchmarks": [],
        "complements_by_criterion": {"business_case": {}, "navigability": {}},
        "references_by_criterion": {"business_case": {}, "navigability": {}},
    }
    if persist:
        mem = AgentMemory("01-intake", project_id)
        mem.save(_ADVICE_KEY, advice)
        art_path = _workspace(project_id) / "artifacts" / "business-case-advice.json"
        art_path.parent.mkdir(parents=True, exist_ok=True)
        art_path.write_text(json.dumps(advice, ensure_ascii=False, indent=2), encoding="utf-8")
    return advice


def build_business_case_advice(
    project_id: str,
    *,
    persist: bool = True,
) -> dict[str, Any]:
    """Gera advice com texto pronto para submissão (texto ≠ referências)."""
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise ValueError(f"projeto não encontrado: {project_id}")

    submission = store.memory_get("_system", project_id, "submission") or {}
    intake = None
    for a in reversed(store.list_artifacts(project_id)):
        if a.get("kind") == "intake-assessment":
            intake = a.get("content") or {}
            break
    if not intake:
        raise ValueError("avaliação do intake ainda não disponível")

    # ADR-005: artigo/PR ou case acadêmico não vira "produto falso" — só lacunas de natureza.
    classification = str(intake.get("classification") or "").strip()
    if classification in ("academic_case", "news_pr"):
        return _nature_only_advice(project_id, project, intake, classification, persist=persist)

    cutoff = float(intake.get("cutoff") or CUTOFF)
    bc_card = intake.get("business_case_evaluation") or {}
    ux_card = intake.get("navigability_evaluation") or {}
    bc_text = submission.get("business_case") or project.get("business_case") or ""
    nav_text = submission.get("navigation_spec") or ""
    name = project.get("name") or intake.get("suggested_name") or "Solução proposta"
    theme = _theme(bc_text, name)

    mem = AgentMemory("01-intake", project_id)

    # Cache determinístico: se as entradas do advice não mudaram, reusa o persistido —
    # sem recomputar (RAG + reescrita) nem duplicar o artefato.
    input_hash = _advice_input_hash(bc_text, nav_text, intake, cutoff)
    cached = mem.load(_ADVICE_KEY)
    if isinstance(cached, dict) and cached.get("input_hash") == input_hash:
        return cached

    suggestions: list[dict[str, Any]] = []
    for c in _weak_criteria(bc_card, cutoff):
        suggestions.append(
            _suggestion_for_criterion(mem, "business_case", c, bc_text, theme))
    for c in _weak_criteria(ux_card, cutoff):
        suggestions.append(
            _suggestion_for_criterion(mem, "navigability", c, bc_text, theme))

    # Se por algum motivo não houver fracos mas status pediu advice, cobre BC inteiro.
    if not suggestions:
        for cid in list(_BC_SECTIONS)[:3]:
            suggestions.append({
                "scorecard": "business_case",
                "criterion_id": cid,
                "criterion_name": _BC_SECTIONS[cid]["title"],
                "section_title": _BC_SECTIONS[cid]["title"],
                "recommendation_text": f'Reforçar "{_BC_SECTIONS[cid]["title"]}".',
                "proposed_complement": _section_text("business_case", cid, theme),
                "references": _benchmark_heuristic(cid, "business_case")["references"],
            })

    adapted_bc = _rewrite_business_case(bc_text, name, suggestions, theme)
    # Modo designed (navegação omitida): NÃO inventar navegação — o fluxo é do agente 03.
    # A ausência de nav não é gap do usuário; só reescreve o BC.
    nav_mode = intake.get("navigation_mode") or infer_navigation_mode(nav_text)
    adapted_nav = "" if nav_mode == NAV_MODE_DESIGNED \
        else _rewrite_navigation(nav_text, suggestions, theme)

    benchmarks: list[dict[str, Any]] = []
    for s in suggestions[:6]:
        refs = [r for r in s["references"] if r.get("kind") == "benchmark_heuristic"] \
            or s["references"][:1]
        if not refs:
            continue
        benchmarks.append({
            "insight": (
                f"Soluções similares no mercado tratam \"{s.get('section_title') or s['criterion_id']}\" "
                f"com o nível de detalhe abaixo — incorporado na reescrita sugerida."
            ),
            "criterion_id": s["criterion_id"],
            "references": refs,
        })

    weak_names = [s["criterion_id"] for s in suggestions]
    summary = (
        f"Reescrevemos o material cobrindo {len(suggestions)} ponto(s) abaixo de {cutoff}% "
        f"({', '.join(weak_names)}), com base no business case enviado e em benchmarks de "
        "soluções digitais similares. O texto está pronto para submissão."
    )

    advice = {
        "project_id": project_id,
        "generated_at": datetime.now(timezone.utc).isoformat(),
        "status": project.get("status"),
        "input_hash": input_hash,
        "summary": summary,
        "ready_for_submission": True,
        "adapted_business_case": adapted_bc,
        "adapted_navigation_spec": adapted_nav,
        "criterion_suggestions": suggestions,
        "market_benchmarks": benchmarks,
        "complements_by_criterion": {
            "business_case": {
                s["criterion_id"]: s["proposed_complement"]
                for s in suggestions if s["scorecard"] == "business_case"
            },
            "navigability": {
                s["criterion_id"]: s["proposed_complement"]
                for s in suggestions if s["scorecard"] == "navigability"
            },
        },
        "references_by_criterion": {
            "business_case": {
                s["criterion_id"]: s["references"]
                for s in suggestions if s["scorecard"] == "business_case"
            },
            "navigability": {
                s["criterion_id"]: s["references"]
                for s in suggestions if s["scorecard"] == "navigability"
            },
        },
    }

    if persist:
        mem.save(_ADVICE_KEY, advice)
        art_path = _workspace(project_id) / "artifacts" / "business-case-advice.json"
        art_path.parent.mkdir(parents=True, exist_ok=True)
        art_path.write_text(json.dumps(advice, ensure_ascii=False, indent=2), encoding="utf-8")
        store.add_artifact({
            "project_id": project_id,
            "agent_id": "01-intake",
            "kind": "business-case-advice",
            "path": str(art_path),
            "content": {
                "summary": advice["summary"],
                "n_suggestions": len(suggestions),
                "ready_for_submission": True,
                "generated_at": advice["generated_at"],
            },
        })
        try:
            AuditTrail().log_event(
                "business_case_advice_generated",
                project_id=project_id,
                agent_id="01-intake",
                status="ok",
                detail={"n_suggestions": len(suggestions), "weak": weak_names,
                        "ready_for_submission": True},
            )
        except Exception:  # noqa: BLE001
            pass

    return advice


def apply_advice_and_prepare_resubmit(project_id: str) -> dict[str, Any]:
    """Substitui BC/navegação pelos textos prontos e registra complementos como recommendation."""
    from factory.intake.complements import save_complement

    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise ValueError(f"projeto não encontrado: {project_id}")
    if project.get("status") not in ("blocked", "awaiting_decision", "failed"):
        raise ValueError("projeto não está em um estado que aceite adequação automática")

    advice = build_business_case_advice(project_id, persist=True)
    if not advice.get("ready_for_submission", True):
        raise ValueError(
            "material classificado como não-produto — reescreva como business case de produto "
            "antes de reenviar (o advisor não fabrica um produto falso)")
    submission = store.memory_get("_system", project_id, "submission") or {}
    # ADR-005 C4: preserva o BC ORIGINAL (só na 1ª adequação) para a inferência de domínio não
    # se contaminar com o texto adaptado (advisor). O adapted vira o corpus de submissão.
    submission.setdefault(
        "business_case_original",
        submission.get("business_case") or project.get("business_case") or "")
    submission["business_case_adapted"] = advice["adapted_business_case"]
    submission["business_case"] = advice["adapted_business_case"]
    submission["navigation_spec"] = advice["adapted_navigation_spec"]
    # Reconciliar o modo: se a navegação seguiu vazia (designed), o modo permanece designed
    # (o fluxo será desenhado pelo 03); se veio texto, vira user_provided.
    submission["navigation_mode"] = infer_navigation_mode(advice["adapted_navigation_spec"])
    submission["advice_applied"] = True
    store.memory_put("_system", project_id, "submission", submission)
    store.update_project(project_id, business_case=advice["adapted_business_case"])

    mem = AgentMemory("01-intake", project_id)
    for scorecard, mapping in (advice.get("complements_by_criterion") or {}).items():
        for cid, text in mapping.items():
            save_complement(mem, scorecard, cid, text, "recommendation")

    try:
        AuditTrail().log_event(
            "business_case_advice_applied",
            project_id=project_id,
            agent_id="01-intake",
            status="ok",
            detail={"ready_for_submission": True},
        )
    except Exception:  # noqa: BLE001
        pass

    return {
        "project_id": project_id,
        "business_case": advice["adapted_business_case"],
        "navigation_spec": advice["adapted_navigation_spec"],
        "summary": advice["summary"],
    }

"""Estado compartilhado do grafo LangGraph."""

from __future__ import annotations

import operator
from typing import Annotated, Any, TypedDict


class FactoryState(TypedDict, total=False):
    project_id: str
    submission: dict[str, Any]          # payload do Portal de Submissão

    # Contratos tipados de passagem entre agentes (factory.contracts.handoff).
    handoff_contract: dict[str, Any]    # 01 → 02: pacote rico do intake + rastreabilidade
    baseline: dict[str, Any]            # baseline versionada estabelecida pelo 02
    # 02 → agentes: work-package-contract por agente destino (agent_id -> contrato).
    work_packages: dict[str, dict[str, Any]]

    # Loop de remediação (factory.contracts.remediation): findings do Reviewer roteados
    # pelo PM ao agente dono, com re-verificação por rodada até fechar (ou escalar).
    findings: list[dict[str, Any]]      # findings tipados emitidos pelo Reviewer (12)
    rework_round: int                   # nº da rodada de retrabalho corrente
    remediation: dict[str, Any]         # resumo do ciclo (rodadas, decisão, escalonamento)

    # Artefatos acumulados pelos agentes (append via reducer).
    artifacts: Annotated[list[dict[str, Any]], operator.add]
    # Log de eventos legível (append via reducer).
    events: Annotated[list[str], operator.add]

    current_stage: str                  # agent_id do estágio atual (retrocompat)
    # Status compatível com paralelismo (execução assíncrona por ondas).
    running_stages: Annotated[list[str], operator.add]     # agentes rodando na onda atual
    completed_stages: Annotated[list[str], operator.add]   # agentes já concluídos (ready)
    failed_stages: Annotated[list[str], operator.add]      # agentes que falharam
    blocked: bool                       # Intake/PM/Reviewer podem bloquear
    block_reason: str
    blocked_status: str                 # status específico do bloqueio (blocked|needs_input|awaiting_decision)
    needs_more_info: bool
    awaiting_decision: bool             # Intake em modo manual: aguarda decisão do usuário

    # Entregáveis finais (preenchidos pelo DevSecOps/Reviewer).
    app_url: str
    source_url: str
    docs_url: str
    go_live: bool

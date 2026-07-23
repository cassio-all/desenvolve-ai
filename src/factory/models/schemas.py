"""Contratos internos (Pydantic v2) trafegados entre portal, API e agentes."""

from __future__ import annotations

from datetime import datetime
from enum import Enum
from typing import Any

from pydantic import BaseModel, Field


class ProjectStatus(str, Enum):
    SUBMITTED = "submitted"
    RUNNING = "running"
    BLOCKED = "blocked"      # Intake/Reviewer barrou; precisa de mais informação
    DELIVERED = "delivered"
    FAILED = "failed"


# Modo de navegação (NAV-OPT-001): a navegação é OPCIONAL na submissão.
NAV_MODE_USER = "user_provided"      # o usuário forneceu o fluxo/telas
NAV_MODE_DESIGNED = "designed"       # omitido → o Design (agente 03) desenha o fluxo
NAV_MODE_HYBRID = "hybrid"           # parcial → parte fornecida, parte desenhada/inferida (ADR-005 C6)

# Origem de cada elemento da navegação/jornada (ADR-005 C6 — usada no modo hybrid).
NAV_ORIGIN_USER = "user_provided"
NAV_ORIGIN_NORMALIZED = "normalized"
NAV_ORIGIN_INFERRED = "inferred"
NAV_ORIGIN_NEWLY_DESIGNED = "newly_designed"


def infer_navigation_mode(navigation_spec: str | None, *, detect_hybrid: bool = False) -> str:
    """Deriva o modo de navegação da submissão.

    Padrão (retrocompatível): preenchida → `user_provided`; vazia → `designed`.
    Com `detect_hybrid=True` (ADR-005 C6): navegação **parcial** (com intenção, porém esparsa
    demais para ser um fluxo completo — < 2 telas) → `hybrid` (o 03 completa e o usuário confirma).
    """
    text = (navigation_spec or "").strip()
    if not text:
        return NAV_MODE_DESIGNED
    if detect_hybrid:
        lines = [ln for ln in text.splitlines() if ln.strip()]
        if len(lines) < 2:
            return NAV_MODE_HYBRID
    return NAV_MODE_USER


class Submission(BaseModel):
    """Payload do Portal de Submissão.

    O `name` é opcional: quando vazio, o agente de Intake **sugere** um nome a partir do
    business case. As chaves de API nunca trafegam por aqui.
    """

    name: str = Field(default="", description="Opcional — Intake sugere a partir do BC")
    submitted_by: str = Field(default="anon")
    business_case: str = Field(default="", description="Texto do business case (extraído/typed)")
    ui_sketches: list[str] = Field(default_factory=list, description="Exemplos de interface")
    navigation_spec: str = Field(default="", description="Especificações de navegação/UX (opcional)")
    # user_provided | designed — inferido no submit a partir de navigation_spec (NAV-OPT-001).
    navigation_mode: str = Field(default=NAV_MODE_DESIGNED,
                                 description="user_provided (fornecida) | designed (Design desenha)")
    constraints: dict[str, Any] = Field(default_factory=dict, description="Regras/restrições")
    data_spec: str = Field(default="", description="Informações dos dados a coletar")
    references: list[str] = Field(default_factory=list,
                                  description="Links, vídeos, áudios e outras referências")
    # Checkbox do portal: True = nota de corte automática (agente decide e complementa);
    # False = a decisão de seguir é do usuário, após analisar os scorecards do Intake.
    auto_cutoff: bool = Field(default=True, description="Nota de corte automática (80%)")
    user_approved: bool = Field(default=False, description="Usuário aprovou manualmente")


class ModelCall(BaseModel):
    """Registro de uma chamada de modelo (para auditoria/FinOps)."""

    provider: str
    model: str
    tokens_in: int = 0
    tokens_out: int = 0
    cost_usd: float = 0.0
    latency_ms: int = 0
    status: str = "ok"          # ok|fallback|error|blocked
    fallback_from: str | None = None


class Artifact(BaseModel):
    """Artefato produzido por um agente."""

    agent_id: str
    kind: str
    path: str | None = None
    content: dict[str, Any] = Field(default_factory=dict)
    created_at: datetime = Field(default_factory=datetime.utcnow)


class AgentResult(BaseModel):
    """Saída padronizada de um nó/agente do grafo."""

    agent_id: str
    ok: bool = True
    summary: str = ""
    artifacts: list[Artifact] = Field(default_factory=list)
    handoff_to: list[str] = Field(default_factory=list)
    needs_more_info: bool = False       # Intake/Reviewer podem bloquear o fluxo
    model_calls: list[ModelCall] = Field(default_factory=list)


class Project(BaseModel):
    """Estado persistido de um projeto (Portal de Consumo lê daqui)."""

    id: str
    name: str
    status: ProjectStatus = ProjectStatus.SUBMITTED
    current_stage: str | None = None
    submitted_by: str = "anon"
    created_at: datetime = Field(default_factory=datetime.utcnow)
    updated_at: datetime = Field(default_factory=datetime.utcnow)
    # Entregáveis (Portal de Consumo)
    app_url: str | None = None
    source_url: str | None = None
    docs_url: str | None = None
    # Curadoria da vitrine (Portal de Consumo) — separada do ciclo de vida do pipeline.
    catalog_visible: bool = True
    catalog_featured: bool = False
    catalog_order: int = 0
    catalog_published_at: datetime | None = None
    # Métricas agregadas (FinOps)
    tokens_in: int = 0
    tokens_out: int = 0
    cost_usd: float = 0.0


class CatalogUpdate(BaseModel):
    """Curadoria da vitrine (PATCH). Todos opcionais — só os enviados são aplicados."""

    visible: bool | None = None
    featured: bool | None = None
    order: int | None = None


class DomainConfirmationRequest(BaseModel):
    """Confirmação humana de domínio (ADR-005 C6): entidades e happy path aprovados pelo usuário.

    As entidades confirmadas viram **canônicas** (proveniência `user_confirmed`) na inferência.
    """

    entities: list[str] = Field(default_factory=list, description="Entidades canônicas confirmadas")
    happy_path: list[str] = Field(default_factory=list, description="Passos do happy path aprovados")
    resume: bool = Field(default=True, description="Retomar o pipeline após confirmar")


# ---- Identidade / autenticação do portal (ADR-004) ----

class UserRole(str, Enum):
    ADMIN = "admin"
    USER = "user"


class RegisterRequest(BaseModel):
    """Registro self-service. Cria sempre papel `user` (admin é semeado/promovido)."""

    email: str = Field(description="E-mail (login). Normalizado para minúsculas.")
    password: str = Field(description="Senha em claro (validada e depois hashada, nunca gravada)")
    display_name: str = Field(default="", description="Nome de exibição")


class LoginRequest(BaseModel):
    email: str
    password: str


class UserResponse(BaseModel):
    """Representação pública de usuário — NUNCA inclui password_hash."""

    id: str
    email: str
    display_name: str = ""
    role: str = "user"
    disabled: bool = False


class AdminCreateUserRequest(BaseModel):
    """Cadastro de usuário pela gestão (admin) — pode definir papel."""

    email: str
    password: str
    display_name: str = ""
    role: str = Field(default="user")


class AdminUpdateUserRequest(BaseModel):
    """Atualização pela gestão. Só os campos enviados são aplicados."""

    display_name: str | None = None
    role: str | None = None
    password: str | None = None
    disabled: bool | None = None

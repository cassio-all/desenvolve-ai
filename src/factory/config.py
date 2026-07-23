"""Configuração central (carregada de variáveis de ambiente / .env)."""

from __future__ import annotations

from functools import lru_cache

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    model_config = SettingsConfigDict(
        env_file=".env", env_prefix="", extra="ignore", case_sensitive=False
    )

    # ---- API / Segurança ----
    factory_api_key: str = "troque-esta-chave"
    factory_host: str = "0.0.0.0"
    factory_port: int = 8000
    factory_rate_limit: str = "60/minute"
    factory_offline: bool = True

    # ---- Identidade / autenticação do portal (ADR-004) ----
    # Sessão por token opaco em tabela + cookie httpOnly. secure=True só em deploy TLS.
    factory_cookie_secure: bool = False
    factory_session_ttl_s: int = 7 * 24 * 3600     # 7 dias
    factory_auth_rate_limit: str = "10/minute"     # brute-force em /auth/login e /register
    # Admin de bootstrap: semeado no 1º boot APENAS se não houver usuários (ADR-004).
    # No modo memória (offline sem Postgres) é efêmero — some no restart, por design.
    factory_bootstrap_admin_email: str = "admin@fabrica.local"
    factory_bootstrap_admin_password: str = ""     # vazio = não semeia (força definir)

    # ---- Provedores de modelo ----
    anthropic_api_key: str = ""
    openai_api_key: str = ""
    azure_openai_api_key: str = ""
    azure_openai_endpoint: str = ""
    oss_model_base_url: str = "http://localhost:11434/v1"
    oss_model_api_key: str = "ollama"

    # ---- Memória ----
    postgres_dsn: str = "postgresql://factory:factory@localhost:5432/factory"
    redis_url: str = "redis://localhost:6379/0"
    # Streams de orquestração num DB dedicado (§15: não colidir com o cache short-term).
    redis_streams_url: str = "redis://localhost:6379/1"
    chroma_host: str = "localhost"
    chroma_port: int = 8001

    # ---- Orquestração (MSG-ORCH-001) ----
    # sync  = mantém run_project()/grafo linear inline (default, regressão zero).
    # async = API só enfileira; Orchestrator + workers executam via Redis Streams.
    factory_orch_mode: str = "sync"
    factory_max_parallel_projects: int = 3
    factory_max_rework_per_project: int = 2
    # Retenção do dedup de idempotência (§4.1): ≥ 7 dias.
    factory_processed_ttl_s: int = 7 * 24 * 3600

    # ---- Execução assíncrona por ondas (in-process; asyncio + to_thread) ----
    # Limites de concorrência: projetos simultâneos, agentes por onda e chamadas de modelo.
    factory_max_projects_concurrent: int = 4
    factory_max_agents_concurrent: int = 4
    factory_max_model_calls_concurrent: int = 4

    # ---- FinOps ----
    finops_daily_budget_usd: float = 25.0
    finops_monthly_budget_usd: float = 500.0
    finops_per_project_budget_usd: float = 10.0
    finops_alert_threshold: float = 0.8

    # ---- Integrações ----
    github_token: str = ""

    # ---- Runtime das aplicações geradas (aba Consumo → Abrir aplicação) ----
    # Cada app delivered sobe um backend próprio numa porta dedicada; a fábrica faz
    # proxy de /apps/<id>/api/* para essa porta (same-origin, sem CORS).
    factory_app_port_base: int = 8100
    factory_app_port_span: int = 200
    factory_app_start_timeout_s: float = 15.0

    # ---- Geração de código (FASE 2) ----
    # Quando true E houver provedor de modelo (online, com chave), o código da app é
    # escrito pelo modelo (agentic, fiel). Offline/sem chave usa o gerador determinístico
    # POR PROJETO (derivado dos artefatos 03/04/06/07) marcado como non_faithful_demo.
    factory_agentic_code: bool = True

    # Quando true E online (com provedor), o agente 03 PROPÕE a jornada via modelo (estágio B),
    # validada pelos MESMOS gates G-UX 1..6. Offline/sem chave usa o composer determinístico
    # (Fase 3). O modelo nunca escreve código FE/BE — só o documento de jornada. (ADR-005 D8)
    factory_agentic_ux: bool = True

    @property
    def data_dir(self) -> str:
        return "data"


@lru_cache
def get_settings() -> Settings:
    return Settings()

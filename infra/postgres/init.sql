-- ============================================================================
-- Esquema da Camada de Memória + Governança da fábrica.
-- Executado automaticamente na primeira subida do container postgres.
-- ============================================================================

-- ---- Projetos submetidos (Portal de Submissão) --------------------------
CREATE TABLE IF NOT EXISTS projects (
    id              TEXT PRIMARY KEY,
    name            TEXT NOT NULL,
    status          TEXT NOT NULL DEFAULT 'submitted',   -- submitted|running|blocked|delivered|failed
    current_stage   TEXT,                                -- id do agente ativo (ex: 05-solution-architect)
    submitted_by    TEXT,
    business_case   TEXT,                                -- caminho do arquivo do business case
    constraints     JSONB DEFAULT '{}'::jsonb,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    -- Entregáveis finais (Portal de Consumo)
    app_url         TEXT,
    source_url      TEXT,
    docs_url        TEXT,
    -- Curadoria da vitrine (Portal de Consumo) — independente do status do pipeline.
    catalog_visible      BOOLEAN NOT NULL DEFAULT TRUE,
    catalog_featured     BOOLEAN NOT NULL DEFAULT FALSE,
    catalog_order        INTEGER NOT NULL DEFAULT 0,
    catalog_published_at TIMESTAMPTZ NULL
);

-- Migração idempotente para bases já existentes (init.sql só roda no 1º boot do container).
ALTER TABLE projects ADD COLUMN IF NOT EXISTS catalog_visible      BOOLEAN NOT NULL DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS catalog_featured     BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS catalog_order        INTEGER NOT NULL DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS catalog_published_at TIMESTAMPTZ NULL;

-- Vitrine: só projetos delivered visíveis, na ordem de curadoria (destaque → ordem → recência).
CREATE INDEX IF NOT EXISTS idx_projects_catalog
    ON projects (catalog_visible, catalog_featured DESC, catalog_order, catalog_published_at DESC)
    WHERE status = 'delivered';

-- ---- Identidade / autenticação do portal (ADR-004) ----------------------
-- Usuários do portal. `password_hash` guarda SOMENTE hash Argon2id (nunca senha em claro).
-- `role` = admin|user (RBAC, Onda 2). `disabled_at` desativa sem apagar (soft disable).
CREATE TABLE IF NOT EXISTS users (
    id             TEXT PRIMARY KEY,
    email          TEXT NOT NULL,
    password_hash  TEXT NOT NULL,
    display_name   TEXT NOT NULL DEFAULT '',
    role           TEXT NOT NULL DEFAULT 'user',   -- admin|user
    created_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
    disabled_at    TIMESTAMPTZ NULL
);
-- E-mail único (case-insensitive): a aplicação normaliza para lower antes de gravar/consultar.
CREATE UNIQUE INDEX IF NOT EXISTS users_email_key ON users (email);

-- Sessões: token opaco (não é senha) com expiração. Revogação = DELETE da linha.
CREATE TABLE IF NOT EXISTS sessions (
    token       TEXT PRIMARY KEY,
    user_id     TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at  TIMESTAMPTZ NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_sessions_user ON sessions (user_id);
CREATE INDEX IF NOT EXISTS idx_sessions_expires ON sessions (expires_at);

-- Vínculo de posse dos projetos ao usuário (ownership, Onda 2). Nullable + sem FK rígida
-- para não quebrar linhas legadas com submitted_by textual ("portal"/"anon").
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id TEXT NULL;

-- ---- Artefatos gerados por agente ---------------------------------------
CREATE TABLE IF NOT EXISTS artifacts (
    id          BIGSERIAL PRIMARY KEY,
    project_id  TEXT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    agent_id    TEXT NOT NULL,          -- ex: 03-uiux
    kind        TEXT NOT NULL,          -- ex: user-journey, api-contract, code, test-report
    path        TEXT,                   -- caminho no data/projects/<id>/
    content     JSONB,                  -- resumo estruturado
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_artifacts_project ON artifacts(project_id);

-- ---- Memória long-term por agente (namespaced) --------------------------
CREATE TABLE IF NOT EXISTS agent_memory (
    id          BIGSERIAL PRIMARY KEY,
    agent_id    TEXT NOT NULL,          -- namespace do agente
    project_id  TEXT,
    key         TEXT NOT NULL,
    value       JSONB NOT NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (agent_id, project_id, key)
);
CREATE INDEX IF NOT EXISTS idx_memory_agent ON agent_memory(agent_id, project_id);

-- ---- Trilha de auditoria (Logs & Auditoria) -----------------------------
-- Append-only: inputs, documentos usados, respostas, modelo, tokens, custo, status.
CREATE TABLE IF NOT EXISTS audit_log (
    id            BIGSERIAL PRIMARY KEY,
    project_id    TEXT,
    agent_id      TEXT,
    event         TEXT NOT NULL,        -- ex: model_call, handoff, skill_created, deploy
    model         TEXT,
    provider      TEXT,
    tokens_in     INTEGER DEFAULT 0,
    tokens_out    INTEGER DEFAULT 0,
    cost_usd      NUMERIC(12,6) DEFAULT 0,
    latency_ms    INTEGER,
    status        TEXT,                 -- ok|fallback|error|blocked
    detail        JSONB DEFAULT '{}'::jsonb,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_audit_project ON audit_log(project_id);
CREATE INDEX IF NOT EXISTS idx_audit_created ON audit_log(created_at);

-- ---- FinOps: consumo agregado de tokens/custo ---------------------------
CREATE TABLE IF NOT EXISTS token_usage (
    id            BIGSERIAL PRIMARY KEY,
    project_id    TEXT,
    agent_id      TEXT,
    model         TEXT,
    tokens_in     INTEGER DEFAULT 0,
    tokens_out    INTEGER DEFAULT 0,
    cost_usd      NUMERIC(12,6) DEFAULT 0,
    day           DATE NOT NULL DEFAULT current_date,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_usage_day ON token_usage(day);
CREATE INDEX IF NOT EXISTS idx_usage_project ON token_usage(project_id);

-- View de consumo diário (usada pelo dashboard FinOps do portal).
CREATE OR REPLACE VIEW v_daily_cost AS
SELECT day,
       project_id,
       sum(tokens_in)  AS tokens_in,
       sum(tokens_out) AS tokens_out,
       sum(cost_usd)   AS cost_usd
FROM token_usage
GROUP BY day, project_id;

#!/usr/bin/env python3
"""Gera a configuração MCP individual de cada um dos 12 agentes em `.claude/mcps/`.

Cada agente recebe um conjunto de servidores MCP adequado ao seu papel:
  - filesystem      : lê/escreve artefatos do projeto
  - git / github    : versionamento e repositórios (agentes de engenharia/entrega)
  - postgres        : inspeção de schema/dados (arquiteto de dados / back-end)
  - factory-memory  : servidor local que expõe a memória do agente + RAG (ChromaDB)
                      e demais fontes de entrada, via protocolo MCP.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MCP_DIR = ROOT / ".claude" / "mcps"

# agent_id -> conjunto de servidores
#   arch-knowledge: base de conhecimento de arquitetura (Well-Architected, TOGAF, C4,
#   arc42, SRE, MLOps, NIST, clouds, mobile, segurança) — consumida via RAG (ChromaDB)
#   pelos agentes que raciocinam sobre arquitetura (05 solução, 06 dados, 12 reviewer/ARB).
AGENTS = {
    "01-intake": ["filesystem", "memory"],
    "02-project-manager": ["filesystem", "git", "memory"],
    "03-uiux": ["filesystem", "github", "memory"],
    "04-business-analyst": ["filesystem", "memory"],
    "05-solution-architect": ["filesystem", "git", "memory", "arch-knowledge"],
    "06-data-architect": ["filesystem", "postgres", "memory", "arch-knowledge", "data-knowledge"],
    "07-api-designer": ["filesystem", "git", "memory", "api-knowledge"],
    "08-frontend-dev": ["filesystem", "git", "github", "memory", "frontend-knowledge"],
    # O back-end implementa tudo: além da sua base, consulta as bases de solução (05),
    # dados (06), API (07) e front-end (08) via os respectivos servidores de conhecimento.
    "09-backend-dev": ["filesystem", "git", "github", "postgres", "memory",
                       "backend-knowledge", "arch-knowledge", "data-knowledge",
                       "api-knowledge", "frontend-knowledge"],
    "10-qa-tester": ["filesystem", "git", "memory", "qa-knowledge"],
    "11-devsecops": ["filesystem", "git", "github", "memory", "devsecops-knowledge"],
    # O Reviewer revisa todos: sua base (reviewer-knowledge) lê as coleções de 05..11.
    "12-reviewer": ["filesystem", "git", "memory", "reviewer-knowledge"],
}


def server(kind: str, agent_id: str) -> dict:
    if kind == "filesystem":
        return {"command": "npx",
                "args": ["-y", "@modelcontextprotocol/server-filesystem", str(ROOT / "data")]}
    if kind == "git":
        return {"command": "npx",
                "args": ["-y", "@modelcontextprotocol/server-git", "--repository", str(ROOT)]}
    if kind == "github":
        return {"command": "npx", "args": ["-y", "@modelcontextprotocol/server-github"],
                "env": {"GITHUB_PERSONAL_ACCESS_TOKEN": "${GITHUB_TOKEN}"}}
    if kind == "postgres":
        return {"command": "npx",
                "args": ["-y", "@modelcontextprotocol/server-postgres", "${POSTGRES_DSN}"]}
    if kind == "memory":
        # Servidor local: memória do agente (Postgres/Redis) + RAG (ChromaDB).
        return {"command": "python",
                "args": [str(ROOT / "scripts" / "mcp_memory_server.py"), "--agent", agent_id]}
    if kind == "arch-knowledge":
        # Servidor local: base de conhecimento de arquitetura (ChromaDB) — busca citável e
        # ingestão de PDFs/URLs de referência (Well-Architected, TOGAF, C4, arc42, NIST...).
        return {"command": "python",
                "args": [str(ROOT / "scripts" / "mcp_arch_knowledge_server.py"),
                         "--collection", "kb-05-solution-architect"]}
    if kind == "data-knowledge":
        # Servidor local: base de conhecimento de dados/IA (ChromaDB) — busca citável e
        # ingestão de PDFs/URLs (DDIA, DAMA, data mesh, lakehouse, RAG, vector DBs, NIST AI).
        return {"command": "python",
                "args": [str(ROOT / "scripts" / "mcp_data_knowledge_server.py"),
                         "--collection", "kb-06-data-architect"]}
    if kind == "api-knowledge":
        # Servidor local: base de conhecimento de design de API (ChromaDB) — busca citável e
        # ingestão de PDFs/URLs (REST guidelines, RFC 9110/9457, OpenAPI, OAuth, OWASP API).
        return {"command": "python",
                "args": [str(ROOT / "scripts" / "mcp_api_knowledge_server.py"),
                         "--collection", "kb-07-api-designer"]}
    if kind == "frontend-knowledge":
        # Servidor local: base de conhecimento de front-end (ChromaDB) — busca citável e
        # ingestão de PDFs/URLs (JS/TS, design systems, UX/a11y, performance, animação, 3D).
        return {"command": "python",
                "args": [str(ROOT / "scripts" / "mcp_frontend_knowledge_server.py"),
                         "--collection", "kb-08-frontend-dev"]}
    if kind == "backend-knowledge":
        # Servidor local: base de conhecimento de back-end (ChromaDB) — busca citável (com
        # leitura cruzada das bases 05/06/07/08) e ingestão de PDFs/URLs.
        return {"command": "python",
                "args": [str(ROOT / "scripts" / "mcp_backend_knowledge_server.py"),
                         "--collection", "kb-09-backend-dev"]}
    if kind == "qa-knowledge":
        # Servidor local: base de conhecimento de QA/testes (ChromaDB) — busca citável (com
        # leitura cruzada das bases 07/08/09) e ingestão de PDFs/URLs (ISTQB, automação, IA).
        return {"command": "python",
                "args": [str(ROOT / "scripts" / "mcp_qa_knowledge_server.py"),
                         "--collection", "kb-10-qa-tester"]}
    if kind == "devsecops-knowledge":
        # Servidor local: base de conhecimento de DevSecOps (ChromaDB) — busca citável (com
        # leitura cruzada de 05/09) e ingestão de PDFs/URLs (NIST SSDF, DoD/NSA, OWASP, SBOM).
        return {"command": "python",
                "args": [str(ROOT / "scripts" / "mcp_devsecops_knowledge_server.py"),
                         "--collection", "kb-11-devsecops"]}
    if kind == "reviewer-knowledge":
        # Servidor local: base de conhecimento de revisão/avaliação de agentes (ChromaDB) —
        # busca citável com leitura cruzada de TODAS as bases (05..11) e ingestão de PDFs/URLs
        # (LLM-as-judge, eval de agentes, NIST AI RMF, OWASP LLM/Agentic, benchmarks, red-team).
        return {"command": "python",
                "args": [str(ROOT / "scripts" / "mcp_reviewer_knowledge_server.py"),
                         "--collection", "kb-12-reviewer"]}
    raise ValueError(kind)


def main() -> None:
    MCP_DIR.mkdir(parents=True, exist_ok=True)
    for agent_id, kinds in AGENTS.items():
        cfg = {"mcpServers": {}}
        for kind in kinds:
            name = "factory-memory" if kind == "memory" else kind
            cfg["mcpServers"][name] = server(kind, agent_id)
        out = MCP_DIR / f"{agent_id}.json"
        out.write_text(json.dumps(cfg, indent=2), encoding="utf-8")
        print("wrote", out.relative_to(ROOT))


if __name__ == "__main__":
    main()

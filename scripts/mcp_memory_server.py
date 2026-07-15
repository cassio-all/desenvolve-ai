#!/usr/bin/env python3
"""Servidor MCP `factory-memory` — memória individual do agente + RAG (ChromaDB).

Expõe, via protocolo MCP (stdio), ferramentas para um agente:
  - memory_save / memory_load : memória long-term (Postgres) namespaced pelo agente
  - kb_learn / kb_search      : expansão/consulta da base de conhecimento (ChromaDB)

Assim, cada agente tem sua estrutura de memória de persistência e conexão com o ChromaDB
para expandir seu conteúdo, exatamente como exigido, através de um MCP individual.

Requer o pacote `mcp` (adicionado ao requirements). Sem ele, o servidor apenas explica
como instalá-lo — os agentes continuam funcionando via a camada `factory.memory`.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))


def build_server(agent_id: str):
    from mcp.server.fastmcp import FastMCP  # type: ignore

    from factory.memory.agent_memory import AgentMemory

    mcp = FastMCP(f"factory-memory[{agent_id}]")

    def _mem(project_id: str) -> AgentMemory:
        return AgentMemory(agent_id, project_id)

    @mcp.tool()
    def memory_save(project_id: str, key: str, value: str) -> str:
        """Salva um valor na memória long-term do agente."""
        _mem(project_id).save(key, value)
        return "ok"

    @mcp.tool()
    def memory_load(project_id: str, key: str) -> str:
        """Lê um valor da memória long-term do agente."""
        return str(_mem(project_id).load(key))

    @mcp.tool()
    def kb_learn(project_id: str, doc_id: str, text: str) -> str:
        """Adiciona um documento à base de conhecimento (ChromaDB) do agente."""
        _mem(project_id).learn(doc_id, text)
        return "ok"

    @mcp.tool()
    def kb_search(project_id: str, query: str, k: int = 4) -> list[dict]:
        """Busca semântica na base de conhecimento do agente + coleção compartilhada."""
        return _mem(project_id).retrieve(query, k)

    @mcp.tool()
    def kb_search_collection(project_id: str, collection: str, query: str,
                             k: int = 3) -> list[dict]:
        """Busca numa coleção de conhecimento nomeada (ex.: kb-01-intake-business-case,
        kb-01-intake-ux). Retorna texto + metadados (arquivo, autor, página) para citação."""
        return _mem(project_id).kb_search(collection, query, k)

    return mcp


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--agent", required=True)
    args = parser.parse_args()
    try:
        server = build_server(args.agent)
    except ModuleNotFoundError:
        print("Pacote 'mcp' não instalado. Rode: pip install mcp", file=sys.stderr)
        raise SystemExit(1)
    server.run()


if __name__ == "__main__":
    main()

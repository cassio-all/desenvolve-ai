#!/usr/bin/env python3
"""Smoke test da jornada principal contra um servidor VIVO (redesign §24/§34).

Diferente de tests/smoke/test_primary_journey.py (em processo, TestClient), este exercita
a fábrica pela rede — submissão HTTP real, polling do status e verificação de persistência
no Postgres — fechando a DoD executável §34 com infra Docker.

Uso:
    python scripts/smoke_live.py [--base-url http://localhost:8000] [--timeout 60]

Exit codes: 0 jornada concluída; 1 falha de etapa; 2 servidor inacessível.
"""
from __future__ import annotations

import argparse
import os
import sys
import time

import httpx

GOOD_BC = (
    "Portal de Reembolsos. Problema: colaboradores perdem horas com planilhas, gerando "
    "retrabalho, impacto e urgência. Estratégia: alinhado a OKR de eficiência e crescimento, "
    "reduzindo risco e melhorando a experiência do cliente com vantagem competitiva. "
    "Proposta de valor: resolve a dor do cliente com solução diferenciada e única para o "
    "negócio. Benefícios: redução de custo, produtividade, receita e qualidade estimados em "
    "30% e em R$. Financeiro: ROI e payback de 6 meses, VPL/NPV positivo, TIR, margem, CAPEX, "
    "OPEX, TCO e orçamento. Viabilidade: tecnologia, stack, API e dados disponíveis, com "
    "processo, equipe e recurso, sem dependência crítica. Riscos: risco regulatório, "
    "compliance, LGPD e segurança, com mitigação, contingência e plano b para adoção. Roadmap: "
    "fases, milestones e cronograma, com owner, governança e responsável, KPI e critério de "
    "sucesso. Evidências: baseado em dados, benchmark, piloto e PoC, entrevista, pesquisa e "
    "histórico, com premissa transparente e fonte."
)
GOOD_NAV = (
    "- Login e acesso\n- Escolher, selecionar e preencher formulário\n- Confirmar e "
    "acompanhar status\nMenu, botão, voltar e próximo entre telas e páginas com navegação. "
    "Produto/app/plataforma simples, com foco, MVP mínimo, intuitivo, claro e rápido. MVP "
    "viável na primeira versão com escopo; futuro em fase 2/backlog. Campos: nome, status, "
    "preço, documento, histórico. Trata erro, exceção, campo incompleto, sem acesso e "
    "recusado, com validação e feedback. Usuário: cliente, gestor, operador, admin (persona). "
    "Métrica: conversão, tempo economizado, satisfação e sucesso."
)


def _api_key() -> str:
    sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "src"))
    from factory.config import get_settings
    return get_settings().factory_api_key


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--base-url", default=os.environ.get("SMOKE_BASE_URL", "http://localhost:8000"))
    ap.add_argument("--timeout", type=float, default=60.0)
    args = ap.parse_args()
    base = args.base_url.rstrip("/")
    auth = {"X-API-Key": _api_key()}
    step = 0

    def ok(msg: str) -> None:
        nonlocal step
        step += 1
        print(f"  [OK] {step:>2}. {msg}")

    print(f"# smoke live → {base}")
    try:
        # 1. health
        r = httpx.get(f"{base}/healthz", timeout=10)
        assert r.status_code == 200 and r.json().get("status") == "ok", r.text
        ok("health check responde 200")

        # 2. OpenAPI da própria fábrica acessível
        r = httpx.get(f"{base}/openapi.json", timeout=10)
        assert r.status_code == 200 and r.json().get("openapi", "").startswith("3."), r.status_code
        ok("OpenAPI da API acessível e válido (3.x)")

        # 3. submissão (multipart form) → cria projeto e inicia pipeline
        r = httpx.post(
            f"{base}/api/submissions",
            headers=auth,
            data={"business_case_text": GOOD_BC, "navigation_spec": GOOD_NAV,
                  "data_spec": "Notas fiscais, colaborador, valores, centro de custo.",
                  "constraints_text": '{"lgpd":"mascarar dados"}', "auto_cutoff": "true"},
            timeout=30,
        )
        assert r.status_code == 200, r.text
        pid = r.json()["project_id"]
        ok(f"projeto submetido via HTTP: {pid}")

        # 4. polling do status até um estado terminal
        deadline = time.time() + args.timeout
        status = None
        body: dict = {}
        while time.time() < deadline:
            r = httpx.get(f"{base}/api/projects/{pid}", headers=auth, timeout=15)
            assert r.status_code == 200, r.text
            body = r.json()
            status = body.get("status")
            if status in ("delivered", "blocked", "failed", "needs_input", "awaiting_decision"):
                break
            time.sleep(1)
        ok(f"status evoluiu e persiste via API: {status}")
        assert status == "delivered", f"esperado delivered, veio {status}"
        ok("projeto entregue (delivered)")

        # 5. artefatos dos 12 agentes retornados pela API
        agent_ids = {a.get("agent_id") for a in body.get("artifacts", [])}
        assert len(agent_ids) >= 12, f"esperado >=12 agentes, veio {len(agent_ids)}"
        ok(f"{len(agent_ids)} agentes produziram artefato")

        # 6. entregáveis (app/source/docs) acessíveis
        for key, suffix in (("app_url", "/apps/"), ("source_url", "/source.zip"), ("docs_url", "/docs")):
            assert suffix in (body.get(key) or ""), f"{key} inválido: {body.get(key)}"
        ok("URLs de app, source e docs presentes")
        r = httpx.get(f"{base}{body['docs_url']}", headers=auth, timeout=15)
        assert r.status_code == 200, f"docs {r.status_code}"
        ok("docs da app entregue acessíveis (HTTP 200)")

        # 7. persistência real no Postgres (não só memória)
        try:
            import psycopg
            dsn = os.environ.get("POSTGRES_DSN",
                                 "postgresql://factory:factory@localhost:5432/factory")
            with psycopg.connect(dsn, connect_timeout=5) as conn, conn.cursor() as cur:
                cur.execute("SELECT status, app_url FROM projects WHERE id=%s", (pid,))
                row = cur.fetchone()
                cur.execute("SELECT count(*) FROM artifacts WHERE project_id=%s", (pid,))
                n_art = cur.fetchone()[0]
            assert row and row[0] == "delivered", f"linha do projeto no Postgres: {row}"
            ok(f"persistência Postgres: projects.status=delivered, artifacts={n_art}")
        except ImportError:
            print("  [--] 7. psycopg indisponível — persistência Postgres não verificada")

        print(f"\nRESULT: PASSED — jornada principal concluída no servidor vivo ({pid})")
        return 0
    except httpx.ConnectError as exc:
        print(f"RESULT: SERVER UNREACHABLE — {exc}", file=sys.stderr)
        return 2
    except AssertionError as exc:
        print(f"RESULT: FAILED — {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())

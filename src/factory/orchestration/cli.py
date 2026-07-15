"""CLI para rodar o pipeline pela linha de comando (`make demo`)."""

from __future__ import annotations

import argparse
import json

from factory.governance.finops import FinOps
from factory.observability.logging import configure_logging, get_logger
from factory.orchestration.service import create_project, run

log = get_logger("cli")

_DEMO = {
    "name": "Portal de Reembolsos",
    "submitted_by": "demo",
    "business_case": (
        "Colaboradores gastam horas lançando reembolsos em planilhas e perdem prazos. "
        "Queremos um portal onde o colaborador anexa a nota, o gestor aprova e o "
        "financeiro paga, com visibilidade de status em tempo real. Isso reduz o tempo "
        "de ciclo de 10 para 2 dias e elimina retrabalho, gerando economia e satisfação."
    ),
    "navigation_spec": "- Login\n- Novo reembolso\n- Upload da nota\n- Aprovação do gestor\n- Acompanhamento",
    "ui_sketches": ["input/sketch-home.png", "input/sketch-form.png"],
    "constraints": {"lgpd": "dados pessoais mascarados", "sla": "aprovação em 24h"},
    "data_spec": "Notas fiscais (PDF/imagem), dados do colaborador, valores, centro de custo.",
}


def main() -> None:
    configure_logging()
    parser = argparse.ArgumentParser(description="Fábrica de Software com Agentes")
    parser.add_argument("--demo", action="store_true", help="roda um projeto de exemplo")
    args = parser.parse_args()

    submission = _DEMO if args.demo else _DEMO
    project_id = create_project(submission)
    print(f"\n▶ Projeto criado: {project_id}\n")

    final = run(project_id)

    print("\n===== EVENTOS DO PIPELINE =====")
    for e in final.get("events", []):
        print(" •", e)

    print("\n===== ENTREGA =====")
    print(json.dumps({
        "go_live": final.get("go_live"),
        "app_url": final.get("app_url"),
        "source_url": final.get("source_url"),
        "docs_url": final.get("docs_url"),
        "blocked": final.get("blocked"),
        "block_reason": final.get("block_reason"),
    }, ensure_ascii=False, indent=2))

    print("\n===== FINOPS =====")
    print(json.dumps(FinOps().summary(), ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()

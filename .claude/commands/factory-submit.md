---
description: Submete um projeto à fábrica pela linha de comando e dispara o pipeline dos 12 agentes.
argument-hint: "<caminho-do-business-case.md> [nome do projeto]"
---

Submeta um novo projeto à fábrica de software.

1. Leia o business case do arquivo em `$1` (e o nome opcional em `$2`).
2. Monte a submissão (business case + navegação/dados/restrições que encontrar no arquivo).
3. Rode:

```bash
.venv/bin/python - <<'PY'
from factory.orchestration.service import create_project, run
sub = {"name": "$2" or "Projeto", "business_case": open("$1").read()}
pid = create_project(sub)
print("Projeto:", pid)
final = run(pid)
print("Go-live:", final.get("go_live"), "| app:", final.get("app_url"))
PY
```

4. Reporte o `project_id`, o status final e os entregáveis (app/código/docs).

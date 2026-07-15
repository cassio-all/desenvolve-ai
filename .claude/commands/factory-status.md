---
description: Mostra o status dos projetos da fábrica e o consumo de tokens/custo (FinOps).
argument-hint: "[project_id]"
---

Mostre o andamento da fábrica.

- Se `$1` for informado, detalhe o projeto (status, estágio, artefatos, trilha de auditoria).
- Caso contrário, liste todos os projetos e o resumo de FinOps.

```bash
.venv/bin/python - <<'PY'
import json
from factory.memory.store import get_store
from factory.governance.finops import FinOps
store = get_store()
pid = "$1".strip()
if pid:
    print(json.dumps(store.get_project(pid), ensure_ascii=False, indent=2, default=str))
    print("Auditoria:", len(store.list_audit(pid)), "eventos")
else:
    for p in store.list_projects():
        print(f"- {p['id']} | {p['name']} | {p['status']} | ${p.get('cost_usd',0):.4f}")
    print("FinOps:", json.dumps(FinOps().summary(), ensure_ascii=False))
PY
```

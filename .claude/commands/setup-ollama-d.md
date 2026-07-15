---
description: Configura Ollama (cenário D) para fallback OSS local da fábrica — Qwen2.5-Coder-32B + aliases do catálogo.
argument-hint: "[--dry-run | --skip-pull | --force]"
---

Configure o fallback OSS local da fábrica (cenário D — workstation 48–64 GB), **sem alterar** `policies.py`, `router.py` nem `.env`.

## O que este comando faz

1. Verifica/instancia o Ollama em `http://localhost:11434`
2. Baixa `qwen2.5-coder:32b` (~19 GB VRAM Q4) e `qwen2.5:7b-instruct`
3. Cria aliases compatíveis com o catálogo atual:
   - `llama-3.1-70b-instruct` ← Qwen2.5-Coder-32B (`oss-llama`)
   - `mistral-7b-instruct` ← Qwen2.5-7B (`oss-mistral`)
4. Smoke test via API OpenAI-compat (`/v1/chat/completions`)
5. Mostra o bloco `.env` necessário (cópia manual — o script **não** escreve no `.env`)

## Executar

Flags opcionais em `$1`: `--dry-run`, `--skip-pull`, `--force`, `--skip-smoke`

```bash
cd "$(git rev-parse --show-toplevel)"
chmod +x scripts/setup_ollama_scenario_d.sh
bash scripts/setup_ollama_scenario_d.sh ${1:+"$1"}
```

Ou via Make:

```bash
make setup-ollama-d
```

## Após o script

Confirme no `.env` (não versionado):

```env
FACTORY_OFFLINE=false
OSS_MODEL_BASE_URL=http://localhost:11434/v1
OSS_MODEL_API_KEY=ollama
ANTHROPIC_API_KEY=
OPENAI_API_KEY=
FACTORY_MAX_MODEL_CALLS_CONCURRENT=2
```

Suba a fábrica e valide:

```bash
make up-infra
make api
# em outro terminal:
make demo
```

## Critério de sucesso

- `ollama list` mostra `llama-3.1-70b-instruct` e `mistral-7b-instruct`
- `curl http://localhost:11434/v1/models` lista os aliases
- Pipeline roda com `FACTORY_OFFLINE=false` e chaves cloud vazias; agentes 01–04/10 podem cair no OSS

## Se falhar

- **Ollama ausente:** instale em https://ollama.com (`brew install ollama` no macOS)
- **VRAM insuficiente para 32B:** use `bash scripts/setup_ollama_scenario_d.sh --dry-run` e avalie cenário C (7B) em conversa separada
- **Alias já existe:** `bash scripts/setup_ollama_scenario_d.sh --force`

Reporte: modelos baixados, aliases criados, resultado dos smoke tests e lembrete do `.env`.

.DEFAULT_GOAL := help
VENV := .venv
PY := $(VENV)/bin/python
PIP := $(VENV)/bin/pip

# Porta do portal (API). Override: `FACTORY_PORT=8001 make api`. Exportada para o
# docker-compose (publish) e para o uvicorn local usarem o mesmo valor.
FACTORY_PORT ?= 8000
export FACTORY_PORT

# Libera listeners órfãos (uvicorn local / resíduos) na FACTORY_PORT.
FREE_PORT := FACTORY_PORT=$(FACTORY_PORT) bash scripts/free_factory_port.sh

.PHONY: help
help: ## Mostra esta ajuda
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

.PHONY: free-port
free-port: ## Libera a FACTORY_PORT (uvicorn órfão/resíduo na porta; não derruba a infra)
	@$(FREE_PORT)

$(VENV):
	python3.11 -m venv $(VENV)

.PHONY: install
install: $(VENV) ## Instala dependências Python
	$(PIP) install -U pip
	$(PIP) install -r requirements.txt

# --- Interface canônica do redesenho (§22/§34): setup/validate/migrate/smoke ---
.PHONY: setup
setup: ## Bootstrap do ambiente local (venv + deps + .env) — redesign §22
	bash scripts/bootstrap.sh

.PHONY: validate
validate: ## Validação estática: templates + lint (exit!=0 em erro) — redesign §22
	bash scripts/validate.sh

.PHONY: migrate
migrate: ## Aplica o schema do banco (idempotente; exige make up-infra) — redesign §15.1
	$(PY) scripts/migrate.py

.PHONY: smoke
smoke: ## Smoke test da jornada principal (offline, determinístico) — redesign §24
	bash scripts/smoke-test.sh

.PHONY: security
security: ## Scan de segurança/qualidade: segredos (§28) + placeholders (§30) + SAST/SCA
	$(PY) scripts/security_scan.py --evidence artifacts/redesign/evidence/security-scan.txt

.PHONY: up
up: ## Sobe TUDO (infra + frontend/backend); popula todas as bases RAG em background no 1º boot
	@$(FREE_PORT) --local
	docker compose -f infra/docker-compose.yml up -d --build
	@printf "\nPortal em http://localhost:%s  ·  RAG semeando em background (1º boot) · logs: make logs\n" "$(FACTORY_PORT)"

.PHONY: up-infra
up-infra: ## Sobe só a infra (postgres, redis, chroma) — API roda local via 'make api'
	docker compose -f infra/docker-compose.yml up -d postgres redis chroma

.PHONY: logs
logs: ## Acompanha os logs do backend (API)
	docker compose -f infra/docker-compose.yml logs -f api

.PHONY: down
down: ## Derruba infra + backend e libera FACTORY_PORT (inclui uvicorn local órfão)
	-docker compose -f infra/docker-compose.yml down --remove-orphans
	@$(FREE_PORT)

.PHONY: down-all
down-all: ## Desliga TUDO (compose + API local na porta) e deixa FACTORY_PORT livre
	-docker compose -f infra/docker-compose.yml down --remove-orphans
	@$(FREE_PORT)
	@echo "tudo desligado (API + infra + porta $(FACTORY_PORT)). Reinicie com: make up && make api"

.PHONY: stop
stop: down-all ## Alias de down-all (desliga tudo)

.PHONY: api
api: ## Sobe a API + portal local (dev, --reload; exige 'make up-infra'). Libera órfãos na porta.
	@if docker ps --filter name=factory-api --format '{{.Ports}}' 2>/dev/null | grep -q ":$(FACTORY_PORT)->"; then \
		echo "✔  A aplicação já está no ar em http://localhost:$(FACTORY_PORT) (container factory-api do 'make up')."; \
		echo "   'make api' é o modo dev local com --reload — encerre o container antes: make down"; \
	else \
		$(FREE_PORT) --local; \
		$(PY) -m uvicorn factory.api.main:app --reload --app-dir src --host 0.0.0.0 --port $(FACTORY_PORT); \
	fi

.PHONY: run
run: ## Sobe infra + API local + seed do RAG (background); Ctrl+C encerra tudo (inclui porta).
	@$(FREE_PORT) --local
	docker compose -f infra/docker-compose.yml up -d postgres redis chroma
	@echo "API em http://localhost:$(FACTORY_PORT)  ·  RAG semeando em background (1º boot) · Ctrl+C encerra tudo"
	@$(PY) scripts/bootstrap_knowledge.py & SEED_PID=$$!; \
		trap 'echo; echo "encerrando..."; kill $$SEED_PID 2>/dev/null; docker compose -f infra/docker-compose.yml down --remove-orphans; $(FREE_PORT)' EXIT; \
		$(PY) -m uvicorn factory.api.main:app --app-dir src --host 0.0.0.0 --port $(FACTORY_PORT)

.PHONY: demo
demo: ## Roda um projeto de exemplo pelos 12 agentes
	$(PY) -m factory.orchestration.cli --demo

.PHONY: test
test: ## Roda os testes
	$(PY) -m pytest -q

.PHONY: lint
lint: ## Lint com ruff
	$(VENV)/bin/ruff check src tests

.PHONY: seed-app-data
seed-app-data: ## Verifica capacidade de seed e gera demo (dados sintéticos da app)
	$(PY) scripts/apply_app_data_seeding.py --verify
	$(PY) scripts/apply_app_data_seeding.py --demo

.PHONY: seed-catalog
seed-catalog: ## Semeia a vitrine do Consumo (3 delivered: destaque/visível/oculto) p/ validar a UI
	$(PY) scripts/seed_catalog.py

.PHONY: seed
seed: ## Semeia a base de conhecimento (RAG) com os assets internos
	$(PY) scripts/seed_knowledge.py

.PHONY: seed-intake
seed-intake: ## Semeia as bases do Intake (Business Case + UX) no ChromaDB
	$(PY) scripts/seed_intake_knowledge.py

.PHONY: seed-arch
seed-arch: ## Semeia a base de arquitetura do agente 05 (baixa/ingere PDFs de referência)
	$(PY) scripts/seed_architecture_knowledge.py --rebuild

.PHONY: seed-arch-offline
seed-arch-offline: ## Semeia a base de arquitetura sem rede (corpus + cartões de citação)
	$(PY) scripts/seed_architecture_knowledge.py --rebuild --offline

.PHONY: seed-data
seed-data: ## Semeia a base de dados/IA do agente 06 (baixa/ingere PDFs de referência)
	$(PY) scripts/seed_data_knowledge.py --rebuild

.PHONY: seed-data-offline
seed-data-offline: ## Semeia a base de dados/IA sem rede (corpus + cartões de citação)
	$(PY) scripts/seed_data_knowledge.py --rebuild --offline

.PHONY: seed-api
seed-api: ## Semeia a base de design de API do agente 07 (baixa/ingere RFCs de referência)
	$(PY) scripts/seed_api_knowledge.py --rebuild

.PHONY: seed-api-offline
seed-api-offline: ## Semeia a base de design de API sem rede (corpus + cartões de citação)
	$(PY) scripts/seed_api_knowledge.py --rebuild --offline

.PHONY: seed-frontend
seed-frontend: ## Semeia a base de front-end do agente 08 (baixa/ingere PDFs de referência)
	$(PY) scripts/seed_frontend_knowledge.py --rebuild

.PHONY: seed-frontend-offline
seed-frontend-offline: ## Semeia a base de front-end sem rede (corpus + cartões de citação)
	$(PY) scripts/seed_frontend_knowledge.py --rebuild --offline

.PHONY: seed-backend
seed-backend: ## Semeia a base de back-end do agente 09 (ingere Raft/12-Factor; livros = citação)
	$(PY) scripts/seed_backend_knowledge.py --rebuild

.PHONY: seed-backend-offline
seed-backend-offline: ## Semeia a base de back-end sem rede (corpus + cartões de citação)
	$(PY) scripts/seed_backend_knowledge.py --rebuild --offline

.PHONY: seed-qa
seed-qa: ## Semeia a base de QA do agente 10 (baixa/ingere os syllabi ISTQB)
	$(PY) scripts/seed_qa_knowledge.py --rebuild

.PHONY: seed-qa-offline
seed-qa-offline: ## Semeia a base de QA sem rede (corpus + cartões de citação)
	$(PY) scripts/seed_qa_knowledge.py --rebuild --offline

.PHONY: seed-devsecops
seed-devsecops: ## Semeia a base de DevSecOps do agente 11 (ingere NIST/DoD/NSA/OWASP/CycloneDX)
	$(PY) scripts/seed_devsecops_knowledge.py --rebuild

.PHONY: seed-devsecops-offline
seed-devsecops-offline: ## Semeia a base de DevSecOps sem rede (corpus + cartões de citação)
	$(PY) scripts/seed_devsecops_knowledge.py --rebuild --offline

.PHONY: seed-reviewer
seed-reviewer: ## Semeia a base do Reviewer/avaliador de agentes (ingere arXiv/NIST/MITRE)
	$(PY) scripts/seed_reviewer_knowledge.py --rebuild

.PHONY: seed-reviewer-offline
seed-reviewer-offline: ## Semeia a base do Reviewer sem rede (corpus + cartões de citação)
	$(PY) scripts/seed_reviewer_knowledge.py --rebuild --offline

.PHONY: seed-all
seed-all: ## Semeia TODAS as bases de conhecimento dos agentes (05..12) + shared + intake
	$(PY) scripts/bootstrap_knowledge.py

.PHONY: gen-mcps
gen-mcps: ## Regenera os arquivos de configuração MCP por agente (.claude/mcps/)
	$(PY) scripts/gen_mcps.py

.PHONY: setup-ollama-d
setup-ollama-d: ## Ollama cenário D: Qwen2.5-Coder-32B + aliases OSS do catálogo (sem mudar código)
	bash scripts/setup_ollama_scenario_d.sh

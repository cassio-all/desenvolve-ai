#!/usr/bin/env python3
"""Gera o **corpus de conhecimento de back-end** do Back-end Dev (agente 09).

Emite dois arquivos em `data/knowledge/backend/`:

  1. `sources_manifest.jsonl` — catálogo de fontes (clean code/architecture, pragmatic
     programmer, code complete, refactoring, legacy code, DDD, DDIA, sistemas distribuídos,
     microservices, 12-factor), com metadados de governança e **política de ingestão**.

  2. `frameworks_corpus.jsonl` — resumos curados, **autorais e livres de cópia protegida**,
     de cada tema, com citação da fonte (conhecimento offline).

IMPORTANTE (governança de licença): os livros indicados nas URLs do usuário são obras com
**copyright** (cópias em repositórios de terceiros). Por isso entram como **cartão de
citação** (`reference_only`) — NÃO ingerimos o texto integral. A demonstração de ingestão de
PDF em texto integral usa uma fonte de distribuição livre (eBook de microservices da Microsoft)
e o texto aberto do 12-Factor App (web).
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "knowledge" / "backend"

MANIFEST: list[dict] = [
    # ---- Livros de craftsmanship / design (copyright → reference_only) ----
    {"id": "clean-code", "source_title": "Clean Code (Robert C. Martin)",
     "owner": "Robert C. Martin", "framework": "Clean Code", "domain": "craftsmanship",
     "url": "https://github.com/jnguyen095/clean-code/",
     "type": "ref", "ingestion": "reference_only", "license": "Prentice Hall (copyright)",
     "classification": "public", "topics": ["naming", "functions", "solid", "error-handling"]},
    {"id": "clean-architecture", "source_title": "Clean Architecture (Robert C. Martin)",
     "owner": "Robert C. Martin", "framework": "Clean Architecture", "domain": "architecture",
     "url": "https://github.com/GunterMueller/Books-3/",
     "type": "ref", "ingestion": "reference_only", "license": "Prentice Hall (copyright)",
     "classification": "public", "topics": ["dependency-rule", "boundaries", "use-cases",
      "ports-adapters"]},
    {"id": "pragmatic-programmer", "source_title": "The Pragmatic Programmer",
     "owner": "Hunt & Thomas", "framework": "Pragmatic Programmer", "domain": "craftsmanship",
     "url": "https://github.com/lighthousand/books/",
     "type": "ref", "ingestion": "reference_only", "license": "Addison-Wesley (copyright)",
     "classification": "public", "topics": ["dry", "orthogonality", "tracer-bullets",
      "broken-windows"]},
    {"id": "code-complete", "source_title": "Code Complete (2nd ed.)",
     "owner": "Steve McConnell", "framework": "Code Complete", "domain": "construction",
     "url": "https://github.com/ansbilalgit/Books/",
     "type": "ref", "ingestion": "reference_only", "license": "Microsoft Press (copyright)",
     "classification": "public", "topics": ["construction", "defensive-programming",
      "complexity", "reviews"]},
    {"id": "refactoring", "source_title": "Refactoring: Improving the Design of Existing Code",
     "owner": "Martin Fowler", "framework": "Refactoring", "domain": "craftsmanship",
     "url": "https://github.com/pratik0197/books/",
     "type": "ref", "ingestion": "reference_only", "license": "Addison-Wesley (copyright)",
     "classification": "public", "topics": ["code-smells", "small-steps", "tests",
      "catalog"]},
    {"id": "legacy-code", "source_title": "Working Effectively with Legacy Code",
     "owner": "Michael Feathers", "framework": "Legacy Code", "domain": "craftsmanship",
     "url": "https://github.com/sugarac/JS-Books/",
     "type": "ref", "ingestion": "reference_only", "license": "Prentice Hall (copyright)",
     "classification": "public", "topics": ["seams", "characterization-tests",
      "dependency-breaking"]},
    {"id": "ddia", "source_title": "Designing Data-Intensive Applications (DDIA)",
     "owner": "Martin Kleppmann", "framework": "DDIA", "domain": "data-systems",
     "url": "https://github.com/aasthas2022/SDE-Interview-and-Prep-Roadmap/",
     "type": "ref", "ingestion": "reference_only", "license": "O'Reilly (copyright)",
     "classification": "public", "topics": ["replication", "partitioning", "transactions",
      "consistency", "batch", "stream"]},
    {"id": "ddd", "source_title": "Domain-Driven Design (Eric Evans)",
     "owner": "Eric Evans", "framework": "DDD", "domain": "architecture",
     "url": "https://github.com/gmoral/Books/",
     "type": "ref", "ingestion": "reference_only", "license": "Addison-Wesley (copyright)",
     "classification": "public", "topics": ["ubiquitous-language", "bounded-context",
      "aggregates", "entities", "domain-events"]},
    {"id": "designing-distributed-systems",
     "source_title": "Designing Distributed Systems (Brendan Burns)",
     "owner": "Brendan Burns", "framework": "Distributed Systems", "domain": "distributed",
     "url": "https://github.com/nguyensyduc060299/Data-Engineer-Books/",
     "type": "ref", "ingestion": "reference_only", "license": "O'Reilly (copyright)",
     "classification": "public", "topics": ["sidecar", "ambassador", "adapter", "replicated",
      "sharded", "leader-election"]},

    # ---- PDF/web de distribuição livre (full_text — demonstra a ingestão) ----
    {"id": "raft-consensus",
     "source_title": "In Search of an Understandable Consensus Algorithm (Raft)",
     "owner": "Diego Ongaro & John Ousterhout (Stanford)", "framework": "Raft",
     "domain": "distributed",
     "url": "https://raft.github.io/raft.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "author-hosted (open access)",
     "classification": "public", "topics": ["consensus", "replicated-log", "leader-election",
      "safety", "membership-change"]},
    {"id": "ms-dotnet-microservices",
     "source_title": ".NET Microservices: Architecture for Containerized .NET Applications",
     "owner": "Microsoft", "framework": "Microservices", "domain": "distributed",
     "url": "https://dotnet.microsoft.com/download/e-book/microservices-architecture/pdf",
     "type": "web", "ingestion": "reference_only", "license": "Microsoft (freely distributed eBook)",
     "classification": "public", "topics": ["microservices", "ddd", "cqrs", "resilience",
      "api-gateway", "containers"]},
    {"id": "twelve-factor", "source_title": "The Twelve-Factor App",
     "owner": "Adam Wiggins / Heroku", "framework": "12-Factor", "domain": "cloud-native",
     "url": "https://12factor.net/",
     "type": "web", "ingestion": "full_text", "license": "MIT-style (open)",
     "classification": "public", "topics": ["config", "stateless", "disposability",
      "dev-prod-parity", "logs"]},
]


# --------------------------------------------------------------------------- #
# Corpus curado (resumos autorais — conhecimento offline)                     #
# --------------------------------------------------------------------------- #
def _c(cid, title, owner, url, framework, domain, section, text, topics):
    return {"id": f"corpus::{cid}", "source_title": title, "owner": owner, "url": url,
            "framework": framework, "domain": domain, "type": "corpus",
            "ingestion": "full_text", "classification": "public",
            "license": "resumo autoral (paráfrase), fonte citada",
            "metadata": {"section": section, "topics": topics}, "text": text}


CORPUS: list[dict] = [
    _c("clean-code", "Clean Code", "Robert C. Martin",
       "https://github.com/jnguyen095/clean-code/", "Clean Code", "craftsmanship", "Código limpo",
       "Clean Code prega código legível: nomes reveladores de intenção; funções pequenas que "
       "fazem uma coisa só, num único nível de abstração e com poucos argumentos; evitar efeitos "
       "colaterais; comentários apenas quando o código não se explica; tratar erros com exceções "
       "(não códigos de retorno) e não retornar/aceitar null. No back-end Python/FastAPI: "
       "funções e serviços coesos, validação nas bordas (Pydantic), e separação entre camada de "
       "rota, serviço e persistência.",
       ["naming", "functions", "error-handling", "cohesion"]),
    _c("clean-architecture", "Clean Architecture", "Robert C. Martin",
       "https://8thlight.com/", "Clean Architecture", "architecture", "Regra de dependência",
       "Clean Architecture organiza o sistema em camadas concêntricas (entidades → casos de uso "
       "→ adaptadores de interface → frameworks/drivers) sob a Regra de Dependência: o código "
       "de dentro não conhece o de fora; dependências apontam para dentro, para as regras de "
       "negócio. Detalhes (web, banco, frameworks) são plugins nas bordas (ports & adapters / "
       "arquitetura hexagonal). Isso mantém o domínio testável e independente de FastAPI/ORM, "
       "permitindo trocar infraestrutura sem tocar as regras.",
       ["dependency-rule", "use-cases", "ports-adapters", "hexagonal"]),
    _c("pragmatic-programmer", "The Pragmatic Programmer", "Hunt & Thomas",
       "https://pragprog.com/", "Pragmatic Programmer", "craftsmanship", "Princípios",
       "Princípios pragmáticos: DRY (Don't Repeat Yourself — cada conhecimento tem uma única "
       "representação autoritativa), ortogonalidade (componentes desacoplados, mudança local), "
       "tracer bullets (esqueleto ponta-a-ponta cedo), não deixar 'janelas quebradas' (corrigir "
       "problemas cedo), programar por contrato, e automação. Aplique com testes, revisões e "
       "refatoração contínua para manter o back-end evolutivo.",
       ["dry", "orthogonality", "tracer-bullets", "design-by-contract"]),
    _c("code-complete", "Code Complete", "Steve McConnell",
       "https://www.microsoftpressstore.com/", "Code Complete", "construction", "Construção",
       "Code Complete cobre a construção de software: gerenciar complexidade como meta central, "
       "programação defensiva (validar entradas, asserts, tratamento de erros), boas rotinas e "
       "variáveis, redução de acoplamento, e a importância de revisões e testes. Qualidade se "
       "constrói no código, não se testa depois. No back-end, isso vira validação rigorosa de "
       "entrada, limites explícitos e código de baixo acoplamento entre módulos.",
       ["complexity", "defensive-programming", "reviews", "construction"]),
    _c("refactoring", "Refactoring", "Martin Fowler",
       "https://refactoring.com/", "Refactoring", "craftsmanship", "Melhorar o design",
       "Refactoring é melhorar a estrutura interna do código sem mudar o comportamento externo, "
       "em passos pequenos e seguros, protegidos por testes. Identifique code smells (métodos "
       "longos, classes grandes, duplicação, feature envy, primitive obsession) e aplique o "
       "catálogo (extrair função/classe, mover método, introduzir parâmetro/objeto). Refatore "
       "antes de adicionar features difíceis e sempre com a suíte de testes verde.",
       ["code-smells", "small-steps", "tests", "extract"]),
    _c("legacy-code", "Working Effectively with Legacy Code", "Michael Feathers",
       "https://www.oreilly.com/", "Legacy Code", "craftsmanship", "Domar o legado",
       "Código legado é código sem testes. Para mudá-lo com segurança, encontre 'seams' (pontos "
       "onde é possível alterar comportamento sem editar no lugar), quebre dependências (injeção, "
       "extração de interface) e escreva 'characterization tests' que capturam o comportamento "
       "atual antes de refatorar. Evolua incrementalmente, criando ilhas testáveis em vez de "
       "reescritas arriscadas.",
       ["seams", "characterization-tests", "dependency-breaking"]),
    _c("ddd", "Domain-Driven Design", "Eric Evans",
       "https://domainlanguage.com/", "DDD", "architecture", "Modelagem do domínio",
       "DDD alinha o modelo de software ao domínio de negócio via linguagem ubíqua (mesmos termos "
       "no código e no negócio) e bounded contexts (fronteiras onde um modelo é consistente). "
       "Blocos táticos: entidades (identidade), value objects (imutáveis, sem identidade), "
       "agregados (fronteira de consistência transacional com uma raiz), repositórios (acesso a "
       "agregados), serviços de domínio e domain events. Útil para estruturar as regras de "
       "negócio do back-end sem vazar infraestrutura.",
       ["ubiquitous-language", "bounded-context", "aggregate", "value-object", "domain-events"]),
    _c("ddia", "Designing Data-Intensive Applications", "Martin Kleppmann",
       "https://dataintensive.net/", "DDIA", "data-systems", "Dados no back-end",
       "DDIA fundamenta o back-end orientado a dados: confiabilidade, escalabilidade (latência de "
       "cauda, throughput) e manutenibilidade. Cobre transações e níveis de isolamento (read "
       "committed, snapshot/repeatable read, serializable), concorrência e condições de corrida, "
       "replicação (líder/multi-líder/sem-líder) e particionamento, além de consistência "
       "(linearizabilidade vs eventual). Guia decisões de persistência, locking (otimista/"
       "pessimista) e integridade no serviço.",
       ["transactions", "isolation", "concurrency", "replication", "consistency"]),
    _c("distributed-systems", "Designing Distributed Systems", "Brendan Burns",
       "https://azure.microsoft.com/resources/designing-distributed-systems/",
       "Distributed Systems", "distributed", "Padrões distribuídos",
       "Padrões de sistemas distribuídos e microservices: sidecar e ambassador (agregar "
       "capacidades a um serviço), adapter, réplicas com balanceamento, sharding, e workers/"
       "fila para trabalho assíncrono. Para consistência entre serviços: transactional outbox "
       "(publicar evento e mudar estado atomicamente), consumidores idempotentes para entrega "
       "at-least-once, saga/process manager para fluxos longos com compensação, DLQ e "
       "reconciliação. Rejeite 'exactly-once' sem prova ponta-a-ponta.",
       ["sidecar", "outbox", "saga", "idempotency", "dlq", "sharding"]),
    _c("microservices", ".NET Microservices Architecture", "Microsoft",
       "https://dotnet.microsoft.com/download/e-book/microservices-architecture/pdf",
       "Microservices", "distributed", "Arquitetura de microservices",
       "Microservices decompõem o sistema em serviços pequenos, autônomos e deployáveis "
       "independentemente, cada um dono dos seus dados (database-per-service). Comunicação por "
       "APIs e eventos assíncronos; um API Gateway/BFF agrega para os clientes. Exige "
       "resiliência (retry com backoff, circuit breaker, timeouts, bulkhead), observabilidade e "
       "consistência eventual entre serviços (saga/outbox). Só adote quando a complexidade "
       "organizacional justifica — para o MVP, um monólito modular costuma ser melhor.",
       ["microservices", "api-gateway", "resilience", "database-per-service", "cqrs"]),
    _c("consensus", "Consenso e replicação (Raft)", "Ongaro & Ousterhout",
       "https://raft.github.io/raft.pdf", "Raft", "distributed", "Consenso",
       "Consenso mantém um log replicado consistente entre réplicas mesmo com falhas. O Raft "
       "elege um líder (com mandatos/terms e timeouts de eleição), que recebe as escritas e as "
       "replica; uma entrada é 'committed' quando está na maioria (quorum). Garante segurança "
       "(nunca dois líderes no mesmo term aplicam entradas divergentes) e trata mudança de "
       "membros com joint consensus. Relevante para bancos distribuídos e coordenação (ex.: "
       "etcd/ZooKeeper); no back-end típico, prefira delegar consenso à infraestrutura em vez "
       "de implementá-lo à mão.",
       ["consensus", "leader-election", "replicated-log", "quorum", "safety"]),
    _c("api-implementation", "Implementação de API (FastAPI/Python)", "FastAPI",
       "https://fastapi.tiangolo.com/", "FastAPI", "backend", "Camada de aplicação",
       "No FastAPI, implemente o contrato do agente 07 com: modelos Pydantic para validação de "
       "request/response (rejeitar campos desconhecidos quando aplicável), injeção de "
       "dependências (autenticação, sessão de banco, paginação), roteadores por recurso, e "
       "tratamento de erros retornando application/problem+json (RFC 9457) com correlationId. "
       "Separe camadas: rota (I/O) → serviço (regra de negócio) → repositório (persistência). "
       "Use async onde há I/O e mantenha handlers finos.",
       ["pydantic", "dependency-injection", "problem-json", "layering", "async"]),
    _c("persistence", "Acesso a dados e persistência", "comunidade",
       "https://www.postgresql.org/docs/", "Persistence", "backend", "Repositório e ORM",
       "Persistência disciplinada: padrão repositório para isolar o acesso a dados do domínio; "
       "ORM (SQLAlchemy) para produtividade, com SQL explícito onde a performance exige. Cuide de "
       "migrações versionadas (Alembic), pool de conexões, e evite o problema N+1 (eager loading "
       "/ joins). Use transações com o nível de isolamento adequado, locking otimista "
       "(version/ETag) para concorrência, e índices para consultas quentes. Modele conforme o "
       "schema do agente 06 (3FN transacional).",
       ["repository", "orm", "migrations", "n+1", "connection-pool", "locking"]),
    _c("concurrency", "Concorrência e assíncrono", "comunidade Python",
       "https://docs.python.org/3/library/asyncio.html", "Concurrency", "backend", "Paralelismo",
       "No back-end assíncrono, use async/await para I/O concorrente (rede, banco), evitando "
       "bloquear o event loop com trabalho CPU-bound (delegue a workers/threads/processos). "
       "Trate condições de corrida com locks/transações, aplique backpressure e limites de "
       "concorrência (semáforos, pool sizes), timeouts e cancelamento. Para trabalho pesado ou "
       "diferido, use uma fila (Redis/RQ/Celery) com consumidores idempotentes.",
       ["asyncio", "event-loop", "backpressure", "timeouts", "workers"]),
    _c("resilience", "Resiliência e confiabilidade", "comunidade",
       "https://learn.microsoft.com/azure/architecture/patterns/", "Resilience", "backend",
       "Falhar bem",
       "Serviços resilientes assumem que dependências falham: aplique retry com backoff+jitter "
       "(apenas em erros transitórios e idempotentes), circuit breaker para não martelar "
       "dependências caídas, timeouts em toda chamada externa, bulkhead para isolar recursos, e "
       "fallback/degradação graciosa. Torne mutações idempotentes (Idempotency-Key) para retries "
       "seguros. Defina SLOs e trate erros retornando problem+json sem vazar internos.",
       ["retry", "circuit-breaker", "timeout", "bulkhead", "idempotency"]),
    _c("observability", "Observabilidade e performance", "comunidade",
       "https://opentelemetry.io/", "Observability", "backend", "Operar e medir",
       "Instrumente o back-end com logs estruturados (com correlationId/traceId, sem PII/"
       "segredos), métricas (latência, throughput, erros, saturação — os 'four golden signals') "
       "e tracing distribuído (OpenTelemetry). Meça antes de otimizar: perfis, consultas lentas, "
       "e adicione caching (com invalidação intencional) e índices onde há evidência. Exponha "
       "health/readiness e defina SLOs e alertas acionáveis.",
       ["structured-logs", "metrics", "tracing", "caching", "slo", "golden-signals"]),
    _c("security-backend", "Segurança de back-end", "OWASP",
       "https://owasp.org/", "Security", "backend", "Defesa em profundidade",
       "Segurança do back-end: valide toda entrada (nunca confie no cliente), autorização por "
       "recurso (checar posse — evitar IDOR/BOLA), autenticação robusta (JWT validado por "
       "issuer/audience/exp), segredos fora do código (env/secret manager), TLS, menor "
       "privilégio no banco, rate limiting, e não vazar stack traces. Proteja contra injeção "
       "(consultas parametrizadas/ORM), e mascare dados sensíveis em logs. Siga OWASP (ASVS/API "
       "Top 10) como checklist.",
       ["input-validation", "authz", "secrets", "sql-injection", "least-privilege"]),
    _c("testing-backend", "Testes de back-end", "comunidade",
       "https://docs.pytest.org/", "Backend Testing", "backend", "Pirâmide de testes",
       "Teste em pirâmide: muitos testes de unidade (regras de negócio puras, rápidos), testes "
       "de integração (rota + banco real via testcontainers/SQLite), testes de contrato contra "
       "o OpenAPI do agente 07, e poucos E2E dos fluxos críticos. Prefira fakes a mocks quando "
       "possível, teste caminhos de erro e idempotência, e rode tudo no CI como gate. Cobertura "
       "é sinal, não meta — foque nos comportamentos de risco.",
       ["unit", "integration", "contract", "testcontainers", "pyramid"]),
    _c("twelve-factor", "The Twelve-Factor App", "Adam Wiggins / Heroku",
       "https://12factor.net/", "12-Factor", "cloud-native", "App cloud-native",
       "O 12-Factor descreve apps cloud-native: base de código única versionada; dependências "
       "declaradas explicitamente; configuração no ambiente (env), nunca no código; serviços de "
       "apoio (banco, fila) como recursos anexáveis; separar build/release/run; processos "
       "stateless e descartáveis (start/stop rápidos, graceful shutdown); paridade dev/prod; "
       "logs como fluxo de eventos (stdout); e tarefas administrativas como processos "
       "one-off. Guia a operabilidade e o deploy do back-end desta fábrica.",
       ["config-env", "stateless", "backing-services", "disposability", "logs", "parity"]),
]


def _write_jsonl(path: Path, rows: list[dict]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8") as fh:
        for row in rows:
            fh.write(json.dumps(row, ensure_ascii=False) + "\n")


def main() -> None:
    _write_jsonl(OUT / "sources_manifest.jsonl", MANIFEST)
    _write_jsonl(OUT / "frameworks_corpus.jsonl", CORPUS)
    print(f"manifesto:  {len(MANIFEST):>2} fontes  → {OUT / 'sources_manifest.jsonl'}")
    print(f"corpus:     {len(CORPUS):>2} resumos → {OUT / 'frameworks_corpus.jsonl'}")
    ft = [m for m in MANIFEST if m["ingestion"] == "full_text"]
    print(f"full_text (ingestão real): {', '.join(m['id'] for m in ft)}")
    print("Livros com copyright → reference_only (não ingerimos texto integral).")


if __name__ == "__main__":
    main()

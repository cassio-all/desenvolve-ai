#!/usr/bin/env python3
"""Gera o **corpus de conhecimento de arquitetura** do Solution Architect (agente 05).

Emite dois arquivos em `data/knowledge/architecture/`:

  1. `sources_manifest.jsonl` — catálogo de TODAS as fontes de referência (Well-Architected,
     TOGAF, C4, arc42, SRE, MLOps, NIST, clouds, mobile, segurança e repositórios), cada uma
     com metadados de governança e **política de ingestão** (`full_text` | `reference_only`).

  2. `frameworks_corpus.jsonl` — resumos curados, **autorais e livres de cópia protegida**,
     de cada framework/padrão, com citação da fonte. É o conhecimento offline que fundamenta
     as decisões do arquiteto mesmo sem rede.

Rode `scripts/seed_architecture_knowledge.py` em seguida para ingerir tudo no ChromaDB.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "knowledge" / "architecture"

# --------------------------------------------------------------------------- #
# Manifesto de fontes (as referências informadas + repositórios)              #
#   type: pdf | web | repo | ref | corpus                                     #
#   ingestion: full_text (chunk no Chroma) | reference_only (só citação)      #
# --------------------------------------------------------------------------- #
MANIFEST: list[dict] = [
    # ---- Frameworks e padrões fundacionais ----
    {"id": "aws-well-architected", "source_title": "AWS Well-Architected Framework",
     "owner": "Amazon Web Services", "framework": "AWS WAF", "domain": "cloud",
     "url": "https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html",
     "type": "web", "ingestion": "reference_only", "license": "AWS docs (proprietary)",
     "classification": "public", "topics": ["operational-excellence", "security",
      "reliability", "performance-efficiency", "cost-optimization", "sustainability"]},
    {"id": "aws-ml-lens", "source_title": "AWS Well-Architected — Machine Learning Lens",
     "owner": "Amazon Web Services", "framework": "AWS WAF ML Lens", "domain": "ai",
     "url": "https://docs.aws.amazon.com/wellarchitected/latest/machine-learning-lens/machine-learning-lens.html",
     "type": "web", "ingestion": "reference_only", "license": "AWS docs (proprietary)",
     "classification": "public", "topics": ["mlops", "ml-lifecycle", "responsible-ai"]},
    {"id": "aws-large-migration", "source_title": "AWS Prescriptive Guidance — Large Migration Playbook",
     "owner": "Amazon Web Services", "framework": "AWS Migration", "domain": "cloud",
     "url": "https://docs.aws.amazon.com/prescriptive-guidance/latest/large-migration-migration-playbook/welcome.html",
     "type": "web", "ingestion": "reference_only", "license": "AWS docs (proprietary)",
     "classification": "public", "topics": ["migration", "landing-zone", "7Rs"]},
    {"id": "azure-architecture-center", "source_title": "Azure Architecture Center",
     "owner": "Microsoft", "framework": "Azure", "domain": "cloud",
     "url": "https://learn.microsoft.com/en-us/azure/architecture",
     "type": "web", "ingestion": "reference_only", "license": "Microsoft docs (proprietary)",
     "classification": "public", "topics": ["reference-architectures", "patterns"]},
    {"id": "azure-caf", "source_title": "Microsoft Cloud Adoption Framework (CAF)",
     "owner": "Microsoft", "framework": "Azure CAF", "domain": "cloud",
     "url": "https://learn.microsoft.com/en-us/azure/cloud-adoption-framework",
     "type": "web", "ingestion": "reference_only", "license": "Microsoft docs (proprietary)",
     "classification": "public", "topics": ["strategy", "plan", "ready", "govern", "manage"]},
    {"id": "gcp-architecture", "source_title": "Google Cloud Architecture Center",
     "owner": "Google", "framework": "GCP", "domain": "cloud",
     "url": "https://docs.cloud.google.com/architecture",
     "type": "web", "ingestion": "reference_only", "license": "Google docs (proprietary)",
     "classification": "public", "topics": ["reference-architectures", "patterns"]},
    {"id": "gcp-architecture-framework", "source_title": "Google Cloud Architecture Framework",
     "owner": "Google", "framework": "GCP AF", "domain": "cloud",
     "url": "https://docs.cloud.google.com/architecture/framework",
     "type": "web", "ingestion": "reference_only", "license": "Google docs (proprietary)",
     "classification": "public", "topics": ["operational-excellence", "security",
      "reliability", "cost", "performance"]},
    {"id": "google-sre-books", "source_title": "Google SRE Books",
     "owner": "Google", "framework": "SRE", "domain": "operations",
     "url": "https://sre.google/books/",
     "type": "ref", "ingestion": "reference_only", "license": "O'Reilly/Google (free to read)",
     "classification": "public", "topics": ["sli", "slo", "error-budget", "toil", "on-call"]},
    {"id": "togaf-10", "source_title": "TOGAF Standard, 10th Edition",
     "owner": "The Open Group", "framework": "TOGAF", "domain": "enterprise-architecture",
     "url": "https://www.opengroup.org/togaf-standard-10th-edition-downloads",
     "type": "ref", "ingestion": "reference_only", "license": "The Open Group (registration)",
     "classification": "public", "topics": ["adm", "architecture-domains", "governance"]},
    {"id": "c4-model", "source_title": "C4 model for visualising software architecture",
     "owner": "Simon Brown", "framework": "C4", "domain": "modeling",
     "url": "https://c4model.com",
     "type": "web", "ingestion": "reference_only", "license": "CC BY 4.0",
     "classification": "public", "topics": ["context", "container", "component", "code"]},
    {"id": "arc42", "source_title": "arc42 architecture documentation template",
     "owner": "arc42 (Starke/Hruschka)", "framework": "arc42", "domain": "documentation",
     "url": "https://arc42.org/",
     "type": "web", "ingestion": "reference_only", "license": "CC BY-SA / MIT (template)",
     "classification": "public", "topics": ["documentation", "12-sections", "views"]},

    # ---- PDFs (ingestão full_text de fontes livres/públicas) ----
    {"id": "nist-ai-rmf", "source_title": "NIST AI Risk Management Framework (AI RMF 1.0)",
     "owner": "NIST (U.S. Dept. of Commerce)", "framework": "NIST AI RMF", "domain": "security",
     "url": "https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["govern", "map", "measure", "manage", "trustworthy-ai"]},
    {"id": "google-mlops-whitepaper",
     "source_title": "Practitioners Guide to MLOps (whitepaper)",
     "owner": "Google Cloud", "framework": "MLOps", "domain": "ai",
     "url": "https://services.google.com/fh/files/misc/practitioners_guide_to_mlops_whitepaper.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "Google (freely distributed whitepaper)",
     "classification": "public", "topics": ["ci-cd-ct", "feature-store", "model-registry",
      "continuous-training", "monitoring"]},

    # ---- Mobile ----
    {"id": "android-architecture", "source_title": "Android App Architecture Guide",
     "owner": "Google (Android)", "framework": "Android", "domain": "mobile",
     "url": "https://developer.android.com/topic/architecture",
     "type": "web", "ingestion": "reference_only", "license": "Android docs (proprietary)",
     "classification": "public", "topics": ["ui-layer", "domain-layer", "data-layer", "udf"]},
    {"id": "android-nowinandroid", "source_title": "Now in Android (reference app)",
     "owner": "Google (Android)", "framework": "Android", "domain": "mobile",
     "url": "https://github.com/android/nowinandroid",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["modularization", "compose", "offline-first"]},
    {"id": "flutter-architecture", "source_title": "Flutter App Architecture Guide",
     "owner": "Google (Flutter)", "framework": "Flutter", "domain": "mobile",
     "url": "https://docs.flutter.dev/app-architecture/guide",
     "type": "web", "ingestion": "reference_only", "license": "Flutter docs (proprietary)",
     "classification": "public", "topics": ["mvvm", "layers", "state-management"]},
    {"id": "apple-hig", "source_title": "Apple Human Interface Guidelines",
     "owner": "Apple", "framework": "iOS/HIG", "domain": "mobile",
     "url": "https://developer.apple.com/design/human-interface-guidelines",
     "type": "web", "ingestion": "reference_only", "license": "Apple (proprietary)",
     "classification": "public", "topics": ["design", "platforms", "accessibility"]},

    # ---- Repositórios que valem a pena conhecer ----
    {"id": "system-design-primer", "source_title": "System Design Primer",
     "owner": "Donne Martin", "framework": "System Design", "domain": "architecture",
     "url": "https://github.com/donnemartin/system-design-primer",
     "type": "repo", "ingestion": "reference_only", "license": "CC BY 4.0 / others",
     "classification": "public", "topics": ["scalability", "caching", "sharding", "queues"]},
    {"id": "awesome-scalability", "source_title": "Awesome Scalability",
     "owner": "Binh Nguyen", "framework": "Scalability", "domain": "architecture",
     "url": "https://github.com/binhnguyennus/awesome-scalability",
     "type": "repo", "ingestion": "reference_only", "license": "MIT (list)",
     "classification": "public", "topics": ["scalability", "availability", "performance"]},
    {"id": "awesome-software-architecture", "source_title": "Awesome Software Architecture",
     "owner": "Mehdi Hadeli", "framework": "Software Architecture", "domain": "architecture",
     "url": "https://github.com/mehdihadeli/awesome-software-architecture",
     "type": "repo", "ingestion": "reference_only", "license": "CC0/MIT (list)",
     "classification": "public", "topics": ["ddd", "cqrs", "microservices", "patterns"]},
    {"id": "adr-org", "source_title": "Architecture Decision Records (ADR) org",
     "owner": "ADR community", "framework": "ADR", "domain": "decisions",
     "url": "https://github.com/architecture-decision-record/architecture-decision-record",
     "type": "repo", "ingestion": "reference_only", "license": "various (templates)",
     "classification": "public", "topics": ["adr", "nygard", "madr", "decision-log"]},
    {"id": "arc42-template", "source_title": "arc42 template repository",
     "owner": "arc42", "framework": "arc42", "domain": "documentation",
     "url": "https://github.com/arc42/arc42-template",
     "type": "repo", "ingestion": "reference_only", "license": "CC BY-SA / MIT",
     "classification": "public", "topics": ["template", "asciidoc", "markdown"]},
    {"id": "mspnp-cloud-design-patterns", "source_title": "Cloud Design Patterns (MS patterns & practices)",
     "owner": "Microsoft", "framework": "Cloud Patterns", "domain": "cloud",
     "url": "https://github.com/mspnp/cloud-design-patterns",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["ambassador", "bulkhead", "cqrs", "saga",
      "circuit-breaker", "strangler-fig"]},
    {"id": "gcp-cloud-foundation-fabric", "source_title": "Cloud Foundation Fabric",
     "owner": "Google Cloud", "framework": "GCP IaC", "domain": "cloud",
     "url": "https://github.com/GoogleCloudPlatform/cloud-foundation-fabric",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["terraform", "landing-zone", "blueprints"]},
    {"id": "azure-agent-arch-review", "source_title": "Azure agent-architecture-review-sample",
     "owner": "Microsoft (Azure-Samples)", "framework": "Agentic", "domain": "ai",
     "url": "https://github.com/Azure-Samples/agent-architecture-review-sample",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["agents", "review", "reference-architecture"]},

    # ---- Segurança, Governança e Risco ----
    {"id": "owasp-asvs", "source_title": "OWASP Application Security Verification Standard (ASVS)",
     "owner": "OWASP", "framework": "OWASP ASVS", "domain": "security",
     "url": "https://github.com/OWASP/ASVS/",
     "type": "repo", "ingestion": "reference_only", "license": "CC BY-SA 4.0",
     "classification": "public", "topics": ["verification", "levels", "controls"]},
    {"id": "owasp-cheatsheets", "source_title": "OWASP Cheat Sheet Series",
     "owner": "OWASP", "framework": "OWASP", "domain": "security",
     "url": "https://github.com/OWASP/CheatSheetSeries/",
     "type": "repo", "ingestion": "reference_only", "license": "CC BY-SA 4.0",
     "classification": "public", "topics": ["authn", "authz", "input-validation", "secrets"]},
    {"id": "owasp-aisvs", "source_title": "OWASP AI Security & Verification Standard (AISVS)",
     "owner": "OWASP", "framework": "OWASP AISVS", "domain": "security",
     "url": "https://github.com/OWASP/AISVS/",
     "type": "repo", "ingestion": "reference_only", "license": "CC BY-SA 4.0",
     "classification": "public", "topics": ["ai-security", "prompt-injection", "model-supply-chain"]},
    {"id": "csa-ccm", "source_title": "CSA Cloud Controls Matrix (CCM)",
     "owner": "Cloud Security Alliance", "framework": "CSA CCM", "domain": "security",
     "url": "https://cloudsecurityalliance.org/research/cloud-controls-matrix",
     "type": "ref", "ingestion": "reference_only", "license": "CSA (registration)",
     "classification": "public", "topics": ["controls", "governance", "compliance-mapping"]},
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
    _c("aws-waf-pillars", "AWS Well-Architected Framework", "Amazon Web Services",
       "https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html",
       "AWS WAF", "cloud", "Seis pilares",
       "O AWS Well-Architected Framework organiza a avaliação de uma arquitetura em seis "
       "pilares: Excelência Operacional (operar e evoluir cargas com automação e melhoria "
       "contínua), Segurança (proteger dados, sistemas e ativos com defesa em profundidade e "
       "menor privilégio), Confiabilidade (recuperar-se de falhas, escalar horizontalmente e "
       "testar recuperação), Eficiência de Performance (usar os recursos certos e evoluir com "
       "a demanda), Otimização de Custos (evitar gastos desnecessários e medir custo por "
       "resultado) e Sustentabilidade (reduzir o impacto ambiental por unidade de trabalho). "
       "Cada pilar traz perguntas de revisão e boas práticas; use-os como checklist ao propor "
       "e revisar a arquitetura-alvo e para justificar trade-offs entre atributos de qualidade.",
       ["pilares", "trade-offs", "review"]),
    _c("aws-ml-lens", "AWS Well-Architected Machine Learning Lens", "Amazon Web Services",
       "https://docs.aws.amazon.com/wellarchitected/latest/machine-learning-lens/machine-learning-lens.html",
       "AWS WAF ML Lens", "ai", "Ciclo de vida de ML",
       "A ML Lens estende os pilares do Well-Architected ao ciclo de vida de machine learning: "
       "definição do problema de negócio, coleta e preparação de dados, engenharia de features, "
       "treino e tuning, avaliação, deploy e monitoramento. Enfatiza reprodutibilidade, "
       "versionamento de dados/modelos, detecção de drift, viés/fairness, segurança do pipeline "
       "e custo por inferência. Para soluções com RAG e agentes, trata a base vetorial e os "
       "prompts como artefatos versionados e monitorados, com avaliação contínua de qualidade.",
       ["mlops", "drift", "fairness", "inference-cost"]),
    _c("azure-waf", "Azure Well-Architected Framework", "Microsoft",
       "https://learn.microsoft.com/en-us/azure/architecture",
       "Azure WAF", "cloud", "Cinco pilares",
       "O Azure Well-Architected Framework avalia cargas em cinco pilares: Confiabilidade, "
       "Segurança, Otimização de Custos, Excelência Operacional e Eficiência de Performance. "
       "É complementado pelo Cloud Adoption Framework (CAF), que cobre a jornada organizacional "
       "— Estratégia, Plano, Preparação (landing zone), Adoção, Governança e Gerenciamento. "
       "Use o WAF para decisões de carga e o CAF para fundação, governança e operação em escala.",
       ["pilares", "caf", "landing-zone"]),
    _c("gcp-af", "Google Cloud Architecture Framework", "Google",
       "https://docs.cloud.google.com/architecture/framework",
       "GCP AF", "cloud", "Categorias",
       "O Google Cloud Architecture Framework organiza recomendações em categorias: Excelência "
       "Operacional, Segurança/Privacidade/Compliance, Confiabilidade, Otimização de Custos e "
       "Otimização de Performance. Prega desenho para falha, automação de operações, defesa em "
       "profundidade, medição de custo por unidade de negócio e uso de serviços gerenciados para "
       "reduzir toil. O Architecture Center traz arquiteturas de referência e padrões aplicáveis.",
       ["pilares", "reliability", "cost"]),
    _c("sre-slo", "Google SRE — SLIs, SLOs e Error Budgets", "Google",
       "https://sre.google/books/", "SRE", "operations", "Confiabilidade como produto",
       "SRE trata confiabilidade como uma feature governada por dados. Define SLIs (indicadores "
       "de nível de serviço: latência, disponibilidade, taxa de erro, throughput, frescor), SLOs "
       "(metas sobre esses indicadores) e o error budget (1 − SLO), que é o quanto de "
       "não-confiabilidade é aceitável num período. Quando o orçamento de erro esgota, prioriza-se "
       "confiabilidade sobre novas features. Princípios centrais: eliminar toil com automação, "
       "reduzir trabalho manual repetitivo, postmortems sem culpa, e alertar apenas em sintomas "
       "acionáveis ligados a SLO. Defina SLIs/SLOs explícitos para toda carga crítica.",
       ["sli", "slo", "error-budget", "toil", "postmortem"]),
    _c("mlops-guide", "Practitioners Guide to MLOps", "Google Cloud",
       "https://services.google.com/fh/files/misc/practitioners_guide_to_mlops_whitepaper.pdf",
       "MLOps", "ai", "Capacidades e maturidade",
       "MLOps aplica princípios de DevOps ao ciclo de ML, adicionando CT (Continuous Training) ao "
       "CI/CD. Capacidades-chave: versionamento de dados e modelos, feature store, model registry, "
       "pipelines de treino automatizados, avaliação e validação de modelos, deploy (online/batch), "
       "e monitoramento de skew/drift e qualidade em produção. A maturidade evolui de processos "
       "manuais (nível 0) para pipelines automatizados (nível 1) e automação de CI/CD de pipelines "
       "(nível 2). Para agentes/RAG, trate o índice vetorial, os prompts e as avaliações como "
       "artefatos de MLOps com pipelines de ingestão, avaliação e reprocessamento reproduzíveis.",
       ["ci-cd-ct", "feature-store", "model-registry", "monitoring"]),
    _c("nist-ai-rmf", "NIST AI Risk Management Framework", "NIST",
       "https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf",
       "NIST AI RMF", "security", "Quatro funções",
       "O NIST AI RMF organiza a gestão de risco de IA em quatro funções: GOVERN (cultura, papéis, "
       "políticas e responsabilização que permeiam as demais), MAP (contextualizar o sistema, seus "
       "usos e riscos), MEASURE (avaliar, analisar e monitorar riscos com métricas) e MANAGE "
       "(priorizar e tratar riscos, com resposta e recuperação). Caracteriza IA confiável como "
       "válida e confiável, segura, protegida e resiliente, transparente e explicável, com "
       "privacidade preservada e viés gerenciado. Aplicável a soluções com agentes e RAG.",
       ["govern", "map", "measure", "manage", "trustworthy-ai"]),
    _c("nist-csf", "NIST Cybersecurity Framework 2.0", "NIST",
       "https://www.nist.gov/cyberframework",
       "NIST CSF", "security", "Funções",
       "O NIST CSF 2.0 estrutura a segurança em funções: GOVERN, IDENTIFY, PROTECT, DETECT, "
       "RESPOND e RECOVER. Serve como espinha dorsal para desenhar controles de segurança "
       "transversais à arquitetura — identificação de ativos e dados sensíveis, proteção com IAM "
       "e criptografia, detecção via observabilidade e logs, resposta a incidentes e recuperação "
       "com backup/DR. Combine com OWASP (nível de aplicação) e CSA CCM (nível de nuvem).",
       ["govern", "identify", "protect", "detect", "respond", "recover"]),
    _c("togaf-adm", "TOGAF Architecture Development Method", "The Open Group",
       "https://www.opengroup.org/togaf-standard-10th-edition-downloads",
       "TOGAF", "enterprise-architecture", "ADM e domínios",
       "O TOGAF descreve arquitetura corporativa em quatro domínios — Negócio, Dados, Aplicação e "
       "Tecnologia — e um método iterativo, o ADM (Architecture Development Method): Visão da "
       "Arquitetura (A), Arquiteturas de Negócio (B), Sistemas de Informação/Dados e Aplicação "
       "(C), Tecnologia (D), Oportunidades e Soluções (E), Planejamento de Migração (F), "
       "Governança de Implementação (G) e Gestão de Mudança (H), em torno de Gestão de Requisitos. "
       "Use os domínios para garantir cobertura (processos, dados, apps, stack) e o ADM para "
       "sequenciar a evolução com rastreabilidade até os requisitos.",
       ["adm", "business", "data", "application", "technology"]),
    _c("c4-model", "C4 model", "Simon Brown", "https://c4model.com",
       "C4", "modeling", "Quatro níveis",
       "O modelo C4 documenta arquitetura de software em quatro níveis de zoom: Contexto (nível 1: "
       "o sistema, seus usuários e sistemas externos), Contêineres (nível 2: aplicações, serviços, "
       "bancos e como se comunicam), Componentes (nível 3: blocos internos de um contêiner e suas "
       "responsabilidades) e Código (nível 4: opcional, classes). Complementa com diagramas de "
       "sistema, dinâmica e deployment. Prefira notação simples e legível; comece por Contexto e "
       "Contêineres — os níveis mais úteis para comunicar a arquitetura-alvo a stakeholders.",
       ["context", "container", "component", "code"]),
    _c("arc42", "arc42 documentation template", "arc42 (Starke/Hruschka)",
       "https://arc42.org/", "arc42", "documentation", "12 seções",
       "O arc42 é um template de documentação de arquitetura com 12 seções: 1) Introdução e Metas, "
       "2) Restrições, 3) Contexto e Escopo, 4) Estratégia de Solução, 5) Visão de Blocos "
       "(building blocks), 6) Visão de Runtime, 7) Visão de Deployment, 8) Conceitos Transversais, "
       "9) Decisões de Arquitetura (ADRs), 10) Requisitos de Qualidade (cenários), 11) Riscos e "
       "Dívida Técnica e 12) Glossário. Combina bem com C4 (para as visões) e ADRs (seção 9). "
       "Use-o como esqueleto do Documento de Arquitetura de Solução.",
       ["12-sections", "views", "quality-scenarios"]),
    _c("adr", "Architecture Decision Records", "ADR community",
       "https://github.com/architecture-decision-record/architecture-decision-record",
       "ADR", "decisions", "Registro de decisões",
       "Um ADR (Architecture Decision Record) captura uma decisão arquitetural significativa e seu "
       "contexto. Formato clássico (Nygard): Título, Status (proposto/aceito/substituído), "
       "Contexto (forças em jogo), Decisão (o que foi escolhido) e Consequências (positivas e "
       "negativas, o que fica mais fácil/difícil). Mantenha ADRs versionados junto ao código, "
       "numerados e imutáveis — decisões que mudam viram novos ADRs que substituem os anteriores. "
       "Evita 'decisões invisíveis' e dá rastreabilidade ao porquê da arquitetura.",
       ["nygard", "madr", "status", "consequences"]),
    _c("cloud-patterns", "Cloud Design Patterns", "Microsoft patterns & practices",
       "https://github.com/mspnp/cloud-design-patterns",
       "Cloud Patterns", "cloud", "Padrões de resiliência e integração",
       "Catálogo de padrões de nuvem essenciais para resiliência e integração: Circuit Breaker "
       "(interromper chamadas a dependências falhas), Retry com backoff e jitter, Bulkhead "
       "(isolar recursos para conter falhas), Queue-Based Load Leveling (nivelar carga com fila), "
       "Competing Consumers, CQRS, Saga (transações distribuídas com compensação), Strangler Fig "
       "(migração incremental de legado), Ambassador/Sidecar, Cache-Aside e Gateway "
       "Aggregation/Offloading. Escolha padrões conforme os drivers de confiabilidade, "
       "escalabilidade e integração da solução.",
       ["circuit-breaker", "bulkhead", "saga", "strangler-fig", "cqrs"]),
    _c("system-design", "System Design Primer", "Donne Martin",
       "https://github.com/donnemartin/system-design-primer",
       "System Design", "architecture", "Escalabilidade",
       "Fundamentos de desenho de sistemas escaláveis: escala horizontal vs vertical, balanceamento "
       "de carga, replicação e sharding de banco, índices e desnormalização, camadas de cache "
       "(CDN, cache de aplicação, cache de banco), filas e processamento assíncrono, teorema CAP e "
       "consistência eventual, back-pressure e idempotência. Estime capacidade com números de "
       "referência (latências, throughput) e projete para o gargalo dominante. Use como base para "
       "dimensionar volumetria e justificar a topologia de dados e comunicação.",
       ["scalability", "caching", "sharding", "cap", "queues"]),
    _c("owasp-asvs", "OWASP ASVS", "OWASP", "https://github.com/OWASP/ASVS/",
       "OWASP ASVS", "security", "Verificação de segurança",
       "O ASVS (Application Security Verification Standard) define requisitos de segurança "
       "verificáveis em níveis (L1 básico, L2 padrão para apps que tratam dados sensíveis, L3 "
       "crítico). Cobre autenticação, gestão de sessão, controle de acesso, validação e "
       "codificação, criptografia, tratamento de erros/logs, proteção de dados, comunicação, "
       "configuração e APIs. Use como checklist de requisitos não-funcionais de segurança e como "
       "critério de aceite testável pelo QA e pelo DevSecOps.",
       ["levels", "authn", "access-control", "crypto"]),
    _c("owasp-aisvs", "OWASP AISVS", "OWASP", "https://github.com/OWASP/AISVS/",
       "OWASP AISVS", "security", "Segurança de IA",
       "O AISVS estende a lógica do ASVS para sistemas de IA/LLM: mitigação de prompt injection e "
       "jailbreak, governança de dados de treino/RAG, segurança da cadeia de suprimentos de "
       "modelos, controle de acesso a ferramentas de agentes (menor privilégio), isolamento de "
       "execução, limites de custo/uso, proteção contra vazamento de dados sensíveis via saída do "
       "modelo e avaliação contínua. Aplique ao desenhar agentes com ferramentas e memória, "
       "definindo escopo mínimo de permissões e validação de entradas/saídas.",
       ["prompt-injection", "tool-permissions", "data-governance", "supply-chain"]),
    _c("csa-ccm", "CSA Cloud Controls Matrix", "Cloud Security Alliance",
       "https://cloudsecurityalliance.org/research/cloud-controls-matrix",
       "CSA CCM", "security", "Controles de nuvem",
       "A CCM é uma matriz de controles de segurança para computação em nuvem, organizada em "
       "domínios (IAM, criptografia e gestão de chaves, segurança de aplicação e interface, "
       "gestão de logs e monitoramento, governança e risco, continuidade de negócio, cadeia de "
       "suprimentos, entre outros) e mapeada a normas como ISO 27001, NIST e SOC 2. Use-a para "
       "derivar controles de nuvem e responsabilidades compartilhadas, e para preparar auditoria "
       "e compliance da arquitetura.",
       ["iam", "encryption", "logging", "shared-responsibility"]),
    _c("android-arch", "Android App Architecture Guide", "Google (Android)",
       "https://developer.android.com/topic/architecture",
       "Android", "mobile", "Camadas e UDF",
       "A arquitetura recomendada de apps Android separa camadas: UI (com estado e "
       "unidirectional data flow — eventos sobem, estado desce), Domínio (casos de uso opcionais) "
       "e Dados (repositórios como fonte única da verdade, com fontes locais/remotas). Prega "
       "offline-first, single source of truth, exposição de estado observável e desacoplamento "
       "via injeção de dependência. Os apps de referência (Now in Android) demonstram "
       "modularização por feature e Compose.",
       ["ui-layer", "domain-layer", "data-layer", "offline-first", "udf"]),
    _c("flutter-arch", "Flutter App Architecture Guide", "Google (Flutter)",
       "https://docs.flutter.dev/app-architecture/guide",
       "Flutter", "mobile", "MVVM em camadas",
       "O guia de arquitetura do Flutter recomenda separar a app em camada de UI (Views + "
       "ViewModels, padrão MVVM) e camada de Dados (Repositories + Services). ViewModels expõem "
       "estado imutável para as Views; Repositories são a fonte da verdade e encapsulam Services "
       "(APIs, storage). Enfatiza fluxo de dados unidirecional, injeção de dependências, "
       "tratamento explícito de estados de carregamento/erro e testabilidade por camada.",
       ["mvvm", "repository", "unidirectional", "testability"]),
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
    pdfs = [m for m in MANIFEST if m["type"] == "pdf" and m["ingestion"] == "full_text"]
    print(f"PDFs full_text (ingestão real): {', '.join(m['id'] for m in pdfs)}")


if __name__ == "__main__":
    main()

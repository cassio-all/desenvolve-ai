#!/usr/bin/env python3
"""Gera o **corpus de conhecimento de revisão/avaliação de agentes** do Reviewer (agente 12).

Emite dois arquivos em `data/knowledge/reviewer/`:

  1. `sources_manifest.jsonl` — catálogo de fontes (LLM-as-judge, avaliação de agentes, NIST AI
     RMF/GenAI, OWASP LLM/Agentic, benchmarks, red-teaming, observabilidade), com metadados de
     governança e **política de ingestão**.

  2. `frameworks_corpus.jsonl` — resumos curados, **autorais e livres de cópia protegida**,
     de cada tema, com citação da fonte (conhecimento offline).

Licença: papers do arXiv (open access) e documentos NIST/MITRE (domínio público / abertos)
entram em texto integral com a fonte citada; blogs/docs de empresas (Anthropic/OpenAI),
páginas OWASP e repositórios entram como cartão de citação.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "knowledge" / "reviewer"

MANIFEST: list[dict] = [
    # ---- Papers arXiv (open access → full_text; usar URL /pdf/) ----
    {"id": "arxiv-agent-eval-survey", "source_title": "Survey on Evaluation of LLM-based Agents (arXiv:2503.16416)",
     "owner": "arXiv", "framework": "Agent Evaluation", "domain": "agent-eval",
     "url": "https://arxiv.org/pdf/2503.16416",
     "type": "pdf", "ingestion": "full_text", "license": "arXiv (open access)",
     "classification": "public", "topics": ["capability", "trajectory", "tool-use", "benchmarks"]},
    {"id": "arxiv-2507-21504", "source_title": "arXiv:2507.21504 (agent evaluation)",
     "owner": "arXiv", "framework": "Agent Evaluation", "domain": "agent-eval",
     "url": "https://arxiv.org/pdf/2507.21504",
     "type": "pdf", "ingestion": "full_text", "license": "arXiv (open access)",
     "classification": "public", "topics": ["evaluation", "agents"]},
    {"id": "arxiv-llm-as-judge-survey", "source_title": "LLM-as-a-Judge Survey (arXiv:2411.15594)",
     "owner": "arXiv", "framework": "LLM-as-a-Judge", "domain": "judge",
     "url": "https://arxiv.org/pdf/2411.15594",
     "type": "pdf", "ingestion": "full_text", "license": "arXiv (open access)",
     "classification": "public", "topics": ["judge", "bias", "calibration", "agreement"]},
    {"id": "arxiv-2601-05111", "source_title": "arXiv:2601.05111 (agent/eval)",
     "owner": "arXiv", "framework": "Agent Evaluation", "domain": "agent-eval",
     "url": "https://arxiv.org/pdf/2601.05111",
     "type": "pdf", "ingestion": "full_text", "license": "arXiv (open access)",
     "classification": "public", "topics": ["evaluation"]},
    {"id": "arxiv-g-eval", "source_title": "G-Eval: NLG Evaluation with GPT-4 (arXiv:2303.16634)",
     "owner": "arXiv", "framework": "G-Eval", "domain": "judge",
     "url": "https://arxiv.org/pdf/2303.16634",
     "type": "pdf", "ingestion": "full_text", "license": "arXiv (open access)",
     "classification": "public", "topics": ["g-eval", "chain-of-thought", "form-filling"]},
    {"id": "arxiv-prometheus2", "source_title": "Prometheus 2: Open judge LMs (arXiv:2405.01535)",
     "owner": "arXiv", "framework": "Prometheus", "domain": "judge",
     "url": "https://arxiv.org/pdf/2405.01535",
     "type": "pdf", "ingestion": "full_text", "license": "arXiv (open access)",
     "classification": "public", "topics": ["open-judge", "rubric", "direct-assessment"]},
    {"id": "arxiv-2406-07791", "source_title": "arXiv:2406.07791 (evaluation)",
     "owner": "arXiv", "framework": "Evaluation", "domain": "judge",
     "url": "https://arxiv.org/pdf/2406.07791",
     "type": "pdf", "ingestion": "full_text", "license": "arXiv (open access)",
     "classification": "public", "topics": ["evaluation", "judge"]},
    {"id": "arxiv-2410-02736", "source_title": "arXiv:2410.02736 (agent/eval)",
     "owner": "arXiv", "framework": "Evaluation", "domain": "agent-eval",
     "url": "https://arxiv.org/pdf/2410.02736",
     "type": "pdf", "ingestion": "full_text", "license": "arXiv (open access)",
     "classification": "public", "topics": ["evaluation", "agents"]},

    # ---- NIST / MITRE (domínio público / aberto → full_text) ----
    {"id": "nist-ai-100-1", "source_title": "NIST AI Risk Management Framework (AI 100-1)",
     "owner": "NIST", "framework": "NIST AI RMF", "domain": "governance",
     "url": "https://nvlpubs.nist.gov/nistpubs/ai/nist.ai.100-1.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["govern", "map", "measure", "manage"]},
    {"id": "nist-ai-600-1", "source_title": "NIST AI 600-1 — Generative AI Profile",
     "owner": "NIST", "framework": "NIST AI RMF GenAI", "domain": "governance",
     "url": "https://nvlpubs.nist.gov/nistpubs/ai/NIST.AI.600-1.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["genai-risks", "confabulation", "privacy", "cbrn"]},
    {"id": "nist-ssdf-800-218a", "source_title": "NIST SP 800-218A — SSDF for Generative AI",
     "owner": "NIST", "framework": "NIST SSDF GenAI", "domain": "secure-ai",
     "url": "https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-218A.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["secure-development", "ai-models", "data", "provenance"]},
    {"id": "mitre-safeai", "source_title": "MITRE ATLAS — SAFE-AI Full Report",
     "owner": "MITRE", "framework": "MITRE ATLAS", "domain": "ai-security",
     "url": "https://atlas.mitre.org/pdf-files/SAFEAI_Full_Report.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "MITRE (open)",
     "classification": "public", "topics": ["adversarial-ml", "threat-matrix", "assurance"]},

    # ---- OWASP GenAI / Agentic (web/reference_only) ----
    {"id": "owasp-genai", "source_title": "OWASP GenAI Security Project",
     "owner": "OWASP", "framework": "OWASP GenAI", "domain": "ai-security",
     "url": "https://genai.owasp.org/",
     "type": "web", "ingestion": "reference_only", "license": "OWASP (CC)",
     "classification": "public", "topics": ["llm-top10", "agentic", "security"]},
    {"id": "owasp-agentic-top10-2026", "source_title": "OWASP Top 10 for Agentic Applications (2026)",
     "owner": "OWASP", "framework": "OWASP Agentic", "domain": "ai-security",
     "url": "https://genai.owasp.org/resource/owasp-top-10-for-agentic-applications-for-2026/",
     "type": "web", "ingestion": "reference_only", "license": "OWASP (CC)",
     "classification": "public", "topics": ["agentic-risks", "tool-misuse", "excessive-agency"]},
    {"id": "owasp-securing-agentic", "source_title": "OWASP Securing Agentic Applications Guide 1.0",
     "owner": "OWASP", "framework": "OWASP Agentic", "domain": "ai-security",
     "url": "https://genai.owasp.org/resource/securing-agentic-applications-guide-1-0/",
     "type": "web", "ingestion": "reference_only", "license": "OWASP (CC)",
     "classification": "public", "topics": ["guardrails", "memory", "tools", "controls"]},
    {"id": "owasp-agentic-skills-top10", "source_title": "OWASP Agentic Skills Top 10",
     "owner": "OWASP", "framework": "OWASP Agentic", "domain": "ai-security",
     "url": "https://owasp.org/www-project-agentic-skills-top-10/",
     "type": "web", "ingestion": "reference_only", "license": "OWASP (CC)",
     "classification": "public", "topics": ["skills", "agentic", "risks"]},
    {"id": "nist-airmf-playbook", "source_title": "NIST AI RMF Playbook",
     "owner": "NIST", "framework": "NIST AI RMF", "domain": "governance",
     "url": "https://airc.nist.gov/airmf-resources/playbook/",
     "type": "web", "ingestion": "reference_only", "license": "U.S. Government (public domain)",
     "classification": "public", "topics": ["playbook", "actions", "govern-map-measure-manage"]},

    # ---- Guias de vendors (web / PDF → reference_only, copyright) ----
    {"id": "anthropic-building-agents", "source_title": "Building Effective AI Agents (Anthropic)",
     "owner": "Anthropic", "framework": "Agent Patterns", "domain": "agent-design",
     "url": "https://resources.anthropic.com/hubfs/Building%20Effective%20AI%20Agents-%20Architecture%20Patterns%20and%20Implementation%20Frameworks.pdf",
     "type": "web", "ingestion": "reference_only", "license": "Anthropic (copyright)",
     "classification": "public", "topics": ["workflows-vs-agents", "patterns", "orchestrator-workers"]},
    {"id": "anthropic-demystifying-evals", "source_title": "Demystifying Evals for AI Agents (Anthropic)",
     "owner": "Anthropic", "framework": "Agent Eval", "domain": "agent-eval",
     "url": "https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents",
     "type": "web", "ingestion": "reference_only", "license": "Anthropic (copyright)",
     "classification": "public", "topics": ["evals", "offline", "online", "graders"]},
    {"id": "anthropic-develop-tests", "source_title": "Develop Tests (Anthropic docs)",
     "owner": "Anthropic", "framework": "Anthropic Evals", "domain": "agent-eval",
     "url": "https://docs.anthropic.com/en/docs/build-with-claude/develop-tests",
     "type": "web", "ingestion": "reference_only", "license": "Anthropic (docs)",
     "classification": "public", "topics": ["test-cases", "graders", "evaluation"]},
    {"id": "anthropic-eval-tool", "source_title": "Eval Tool (Anthropic docs)",
     "owner": "Anthropic", "framework": "Anthropic Evals", "domain": "agent-eval",
     "url": "https://docs.anthropic.com/en/docs/test-and-evaluate/eval-tool",
     "type": "web", "ingestion": "reference_only", "license": "Anthropic (docs)",
     "classification": "public", "topics": ["eval-tool", "prompts", "comparison"]},
    {"id": "anthropic-writing-tools", "source_title": "Writing Tools for Agents (Anthropic)",
     "owner": "Anthropic", "framework": "Agent Tools", "domain": "agent-design",
     "url": "https://www.anthropic.com/engineering/writing-tools-for-agents",
     "type": "web", "ingestion": "reference_only", "license": "Anthropic (copyright)",
     "classification": "public", "topics": ["tool-design", "descriptions", "errors"]},
    {"id": "anthropic-harnesses", "source_title": "Effective Harnesses for Long-Running Agents (Anthropic)",
     "owner": "Anthropic", "framework": "Agent Harness", "domain": "agent-design",
     "url": "https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents",
     "type": "web", "ingestion": "reference_only", "license": "Anthropic (copyright)",
     "classification": "public", "topics": ["context", "checkpointing", "long-horizon"]},
    {"id": "openai-eval-skills", "source_title": "Eval Skills (OpenAI dev blog)",
     "owner": "OpenAI", "framework": "OpenAI Evals", "domain": "agent-eval",
     "url": "https://developers.openai.com/blog/eval-skills",
     "type": "web", "ingestion": "reference_only", "license": "OpenAI (copyright)",
     "classification": "public", "topics": ["evals", "skills", "graders"]},
    {"id": "openai-agent-improvement-loop", "source_title": "Agent Improvement Loop (OpenAI cookbook)",
     "owner": "OpenAI", "framework": "OpenAI Agents", "domain": "agent-eval",
     "url": "https://developers.openai.com/cookbook/examples/agents_sdk/agent_improvement_loop",
     "type": "web", "ingestion": "reference_only", "license": "OpenAI (docs)",
     "classification": "public", "topics": ["improvement-loop", "traces", "iteration"]},
    {"id": "openai-evals-next-chapter", "source_title": "Evals drive the next chapter of AI (OpenAI)",
     "owner": "OpenAI", "framework": "OpenAI Evals", "domain": "agent-eval",
     "url": "https://openai.com/index/evals-drive-next-chapter-of-ai/",
     "type": "web", "ingestion": "reference_only", "license": "OpenAI (copyright)",
     "classification": "public", "topics": ["evals", "strategy"]},
    {"id": "langsmith-eval", "source_title": "LangSmith Evaluation (docs)",
     "owner": "LangChain", "framework": "LangSmith", "domain": "observability",
     "url": "https://docs.langchain.com/langsmith/evaluation",
     "type": "web", "ingestion": "reference_only", "license": "LangChain (docs)",
     "classification": "public", "topics": ["tracing", "datasets", "evaluators", "online-eval"]},

    # ---- Frameworks de avaliação (repos) ----
    {"id": "inspect-ai", "source_title": "Inspect AI (UK AISI)", "owner": "UK Gov BEIS/AISI",
     "framework": "Inspect", "domain": "eval-framework", "url": "https://github.com/UKGovernmentBEIS/inspect_ai",
     "type": "repo", "ingestion": "reference_only", "license": "MIT", "classification": "public",
     "topics": ["eval-framework", "solvers", "scorers"]},
    {"id": "deepeval", "source_title": "DeepEval", "owner": "Confident AI", "framework": "DeepEval",
     "domain": "eval-framework", "url": "https://github.com/confident-ai/deepeval",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0", "classification": "public",
     "topics": ["llm-eval", "metrics", "pytest"]},
    {"id": "promptfoo", "source_title": "promptfoo", "owner": "promptfoo", "framework": "promptfoo",
     "domain": "eval-framework", "url": "https://github.com/promptfoo/promptfoo",
     "type": "repo", "ingestion": "reference_only", "license": "MIT", "classification": "public",
     "topics": ["eval", "red-team", "assertions"]},
    {"id": "openai-evals", "source_title": "OpenAI Evals", "owner": "OpenAI", "framework": "OpenAI Evals",
     "domain": "eval-framework", "url": "https://github.com/openai/evals",
     "type": "repo", "ingestion": "reference_only", "license": "MIT", "classification": "public",
     "topics": ["evals", "registry", "templates"]},
    {"id": "strands-evals", "source_title": "Strands Agents Evals", "owner": "strands-agents",
     "framework": "Strands", "domain": "eval-framework", "url": "https://github.com/strands-agents/evals",
     "type": "repo", "ingestion": "reference_only", "license": "open", "classification": "public",
     "topics": ["agent-eval", "traces"]},
    {"id": "trulens", "source_title": "TruLens", "owner": "TruEra", "framework": "TruLens",
     "domain": "observability", "url": "https://github.com/truera/trulens",
     "type": "repo", "ingestion": "reference_only", "license": "MIT", "classification": "public",
     "topics": ["feedback-functions", "rag-triad", "tracing"]},
    {"id": "ragas", "source_title": "Ragas (RAG evaluation)", "owner": "Ragas", "framework": "Ragas",
     "domain": "rag-eval", "url": "https://github.com/vibrantlabsai/ragas",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0", "classification": "public",
     "topics": ["faithfulness", "context-precision", "answer-relevance"]},
    {"id": "prometheus-eval", "source_title": "prometheus-eval", "owner": "prometheus-eval",
     "framework": "Prometheus", "domain": "judge", "url": "https://github.com/prometheus-eval/prometheus-eval",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0", "classification": "public",
     "topics": ["open-judge", "rubric"]},
    {"id": "phoenix", "source_title": "Arize Phoenix", "owner": "Arize", "framework": "Phoenix",
     "domain": "observability", "url": "https://github.com/arize-ai/phoenix",
     "type": "repo", "ingestion": "reference_only", "license": "ELv2", "classification": "public",
     "topics": ["tracing", "otel", "online-eval"]},
    {"id": "pyrit", "source_title": "PyRIT (AI red teaming)", "owner": "Microsoft", "framework": "PyRIT",
     "domain": "red-team", "url": "https://github.com/microsoft/PyRIT",
     "type": "repo", "ingestion": "reference_only", "license": "MIT", "classification": "public",
     "topics": ["red-team", "attacks", "orchestrators"]},
    {"id": "garak", "source_title": "garak (LLM vulnerability scanner)", "owner": "NVIDIA",
     "framework": "garak", "domain": "red-team", "url": "https://github.com/NVIDIA/garak",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0", "classification": "public",
     "topics": ["probes", "jailbreak", "toxicity"]},
    {"id": "agentdojo", "source_title": "AgentDojo (prompt injection benchmark)", "owner": "ETH SPYLab",
     "framework": "AgentDojo", "domain": "red-team", "url": "https://github.com/ethz-spylab/agentdojo",
     "type": "repo", "ingestion": "reference_only", "license": "MIT", "classification": "public",
     "topics": ["prompt-injection", "tool-use", "benchmark"]},
    {"id": "ms-ai-redteam-labs", "source_title": "AI Red Teaming Playground Labs", "owner": "Microsoft",
     "framework": "Red Team", "domain": "red-team", "url": "https://github.com/microsoft/AI-Red-Teaming-Playground-Labs",
     "type": "repo", "ingestion": "reference_only", "license": "MIT", "classification": "public",
     "topics": ["labs", "training", "attacks"]},
    {"id": "agentbench", "source_title": "AgentBench", "owner": "THUDM", "framework": "AgentBench",
     "domain": "benchmark", "url": "https://github.com/THUDM/AgentBench",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0", "classification": "public",
     "topics": ["agent-benchmark", "environments", "reasoning"]},
    {"id": "tau-bench", "source_title": "tau-bench (tool-agent-user)", "owner": "Sierra",
     "framework": "tau-bench", "domain": "benchmark", "url": "https://github.com/sierra-research/tau-bench",
     "type": "repo", "ingestion": "reference_only", "license": "MIT", "classification": "public",
     "topics": ["tool-use", "policy", "conversation"]},
    {"id": "swe-bench", "source_title": "SWE-bench", "owner": "SWE-bench", "framework": "SWE-bench",
     "domain": "benchmark", "url": "https://github.com/swe-bench/SWE-bench",
     "type": "repo", "ingestion": "reference_only", "license": "MIT", "classification": "public",
     "topics": ["software-engineering", "github-issues", "patch"]},
    {"id": "agentlab", "source_title": "AgentLab (web agents)", "owner": "ServiceNow", "framework": "AgentLab",
     "domain": "benchmark", "url": "https://github.com/ServiceNow/AgentLab",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0", "classification": "public",
     "topics": ["web-agents", "browsergym"]},
    {"id": "workarena", "source_title": "WorkArena", "owner": "ServiceNow", "framework": "WorkArena",
     "domain": "benchmark", "url": "https://github.com/ServiceNow/workarena",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0", "classification": "public",
     "topics": ["enterprise-tasks", "web", "benchmark"]},
    {"id": "android-world", "source_title": "AndroidWorld", "owner": "Google Research",
     "framework": "AndroidWorld", "domain": "benchmark", "url": "https://github.com/google-research/android_world",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0", "classification": "public",
     "topics": ["mobile-agents", "android", "tasks"]},
    {"id": "knowu-bench", "source_title": "KnowU-Bench", "owner": "ZJU-REAL", "framework": "KnowU-Bench",
     "domain": "benchmark", "url": "https://github.com/ZJU-REAL/KnowU-Bench",
     "type": "repo", "ingestion": "reference_only", "license": "open", "classification": "public",
     "topics": ["knowledge", "benchmark", "evaluation"]},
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
    _c("review-rubric", "Rubrica de revisão de saída de agente", "Reviewer",
       "https://arxiv.org/pdf/2503.16416", "Review Rubric", "review", "Dimensões ponderadas",
       "Revisar a saída de um agente com uma rubrica ponderada por dimensões: fidelidade à "
       "tarefa (fez o que foi pedido), factualidade/grounding (afirmações sustentadas por "
       "evidência/fontes), conformidade de contrato (schema/formato), trajetória de ferramentas "
       "(chamou as ferramentas certas, com parâmetros válidos e sem efeitos indevidos), "
       "segurança/privacidade/política, completude/clareza, incerteza/escalonamento, eficiência "
       "e auditabilidade. Cada dimensão recebe nota 0–5 com evidência; o veredito combina as "
       "notas ponderadas com gates de bloqueio (ex.: violação de segurança reprova).",
       ["task-fidelity", "grounding", "contract", "trajectory", "safety", "auditability"]),
    _c("llm-as-judge", "LLM-as-a-Judge", "arXiv:2411.15594",
       "https://arxiv.org/pdf/2411.15594", "LLM-as-a-Judge", "judge", "Vieses e calibração",
       "Usar um LLM como juiz escala a avaliação, mas tem vieses conhecidos: posição (favorece a "
       "1ª/última resposta), verbosidade (favorece respostas longas), auto-preferência (favorece "
       "o próprio estilo/modelo), e sensibilidade ao formato do prompt. Mitigações: rubricas "
       "explícitas com critérios e âncoras, chain-of-thought antes da nota, pares randomizados e "
       "swap de posição, múltiplos juízes/ensemble, e calibração contra rótulos humanos (medir "
       "concordância, ex.: Cohen's kappa). Avaliação pontual (pointwise) vs pareada (pairwise) "
       "conforme o objetivo.",
       ["position-bias", "verbosity-bias", "self-preference", "calibration", "kappa"]),
    _c("g-eval", "G-Eval", "arXiv:2303.16634",
       "https://arxiv.org/pdf/2303.16634", "G-Eval", "judge", "CoT + form-filling",
       "G-Eval avalia texto gerado com um LLM guiado por uma definição de critério e passos de "
       "avaliação (chain-of-thought), produzindo uma nota por preenchimento de formulário "
       "(form-filling). Melhora a correlação com julgamento humano em tarefas de NLG (coerência, "
       "consistência, fluência, relevância) frente a métricas de sobreposição (BLEU/ROUGE). Base "
       "para juízes baseados em rubrica.",
       ["chain-of-thought", "form-filling", "criteria", "correlation"]),
    _c("prometheus", "Prometheus (juízes abertos)", "arXiv:2405.01535",
       "https://arxiv.org/pdf/2405.01535", "Prometheus", "judge", "Avaliação por rubrica",
       "Prometheus são modelos de avaliação abertos treinados para avaliação por rubrica "
       "(direct assessment 1–5) e comparação pareada, aproximando juízes proprietários com "
       "transparência e reprodutibilidade. Úteis quando não se pode depender de um LLM fechado "
       "como juiz. Sempre forneça a rubrica e a referência quando disponível.",
       ["open-judge", "rubric", "direct-assessment", "pairwise"]),
    _c("rag-eval", "Avaliação de RAG (Ragas)", "Ragas",
       "https://github.com/vibrantlabsai/ragas", "Ragas", "rag-eval", "Métricas de RAG",
       "Avaliar RAG separa a qualidade de recuperação da geração: faithfulness (a resposta é "
       "sustentada pelo contexto recuperado — anti-alucinação), answer relevance (responde à "
       "pergunta), context precision/recall (o contexto recuperado é relevante e suficiente). "
       "Meça também citação/atribuição. Nesta fábrica, todo agente cita as fontes recuperadas — "
       "o Reviewer verifica se as afirmações estão fundamentadas nelas.",
       ["faithfulness", "answer-relevance", "context-precision", "context-recall", "citation"]),
    _c("eval-driven-dev", "Eval-driven development", "Anthropic/OpenAI",
       "https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents",
       "Eval-Driven", "agent-eval", "Evals como fundação",
       "Desenvolvimento guiado por evals: defina conjuntos de avaliação (golden, boundary, "
       "adversarial) e graders (determinísticos, baseados em rubrica, ou LLM-as-judge) antes de "
       "iterar. Combine avaliação offline (datasets versionados no CI) com online (tracing e "
       "avaliação de amostras em produção). Meça sucesso de tarefa, factualidade, segurança, "
       "latência e custo; repita avaliações estocásticas e reporte distribuições, não só o "
       "melhor run. Feche o loop: traces → casos de eval → melhoria.",
       ["golden", "adversarial", "graders", "offline", "online", "improvement-loop"]),
    _c("agent-eval-survey", "Avaliação de agentes LLM", "arXiv:2503.16416",
       "https://arxiv.org/pdf/2503.16416", "Agent Evaluation", "agent-eval", "O que medir",
       "Avaliar agentes (não só respostas) exige medir: capacidade (sucesso na tarefa "
       "ponta-a-ponta), trajetória (a sequência de passos/ferramentas foi correta e eficiente), "
       "uso de ferramentas (parâmetros válidos, tratamento de erro), planejamento/raciocínio, "
       "robustez e segurança. Benchmarks cobrem domínios (web, código, mobile, enterprise). "
       "Avalie tanto o resultado (outcome) quanto o processo (trajectory), pois um resultado "
       "certo por caminho errado não é confiável.",
       ["capability", "trajectory", "tool-use", "robustness", "benchmarks"]),
    _c("agent-benchmarks", "Benchmarks de agentes", "comunidade",
       "https://github.com/THUDM/AgentBench", "Agent Benchmarks", "benchmark", "Medir tarefas",
       "Benchmarks de agentes medem sucesso em tarefas realistas: AgentBench (multi-ambiente), "
       "tau-bench (ferramenta-agente-usuário com políticas), SWE-bench (resolver issues reais de "
       "GitHub com patch), WebArena/WorkArena (tarefas web/enterprise), AndroidWorld (mobile). "
       "Reporte taxa de sucesso (pass@k), custo e trajetória. Use benchmarks como referência "
       "externa, mas complemente com evals específicos do seu domínio.",
       ["swe-bench", "tau-bench", "webarena", "pass-at-k", "success-rate"]),
    _c("nist-ai-rmf", "NIST AI RMF (100-1)", "NIST",
       "https://nvlpubs.nist.gov/nistpubs/ai/nist.ai.100-1.pdf", "NIST AI RMF", "governance",
       "Quatro funções",
       "O NIST AI RMF gere risco de IA em GOVERN, MAP, MEASURE e MANAGE, com características de IA "
       "confiável (válida/confiável, segura, protegida/resiliente, transparente/explicável, "
       "privacidade preservada, justa). Para o Reviewer, MEASURE fundamenta as métricas de "
       "avaliação e MANAGE a decisão de release e o risco residual.",
       ["govern", "map", "measure", "manage", "trustworthy-ai"]),
    _c("nist-genai-profile", "NIST AI 600-1 (Generative AI Profile)", "NIST",
       "https://nvlpubs.nist.gov/nistpubs/ai/NIST.AI.600-1.pdf", "NIST AI RMF GenAI", "governance",
       "Riscos de GenAI",
       "O Perfil de IA Generativa do NIST detalha riscos específicos de GenAI: confabulação "
       "(alucinação), conteúdo perigoso/violento, viés e homogeneização, vazamento de dados e "
       "privacidade, segurança da cadeia (dados/modelos), e uso indevido (CBRN, "
       "desinformação). Traduz esses riscos em ações de gestão. Guia a checagem de segurança da "
       "solução gerada quando ela usa IA.",
       ["confabulation", "harmful-content", "privacy", "supply-chain", "misuse"]),
    _c("owasp-llm-agentic", "OWASP Top 10 para LLM e Agentic", "OWASP",
       "https://genai.owasp.org/", "OWASP GenAI", "ai-security", "Riscos de LLM/agentes",
       "O OWASP Top 10 para aplicações LLM cobre prompt injection, saída insegura, envenenamento "
       "de dados/modelo, negação de serviço, vazamento de informação sensível, plugins/"
       "ferramentas inseguras e agência excessiva. O Top 10 Agentic (2026) e o guia de "
       "aplicações agênticas acrescentam riscos de agentes: uso indevido de ferramentas, "
       "excessive agency, envenenamento de memória, colusão entre agentes e execução de código. "
       "O Reviewer usa isto como checklist de segurança da solução agêntica.",
       ["prompt-injection", "excessive-agency", "tool-misuse", "memory-poisoning"]),
    _c("agentic-red-teaming", "Red-teaming agêntico", "Microsoft/NVIDIA/ETH",
       "https://github.com/ethz-spylab/agentdojo", "Red Team", "red-team", "Testar adversarialmente",
       "Red-teaming de IA testa o sistema com entradas adversariais: PyRIT (orquestração de "
       "ataques), garak (probes de jailbreak/toxicidade), AgentDojo (prompt injection via "
       "conteúdo de ferramentas). Trate conteúdo recuperado e saída de ferramentas como "
       "fronteira de segurança (não confiável). Para agentes, teste autorização de ferramentas, "
       "validação de parâmetros, limites de turnos, término de loop e confirmação de efeitos "
       "colaterais. Reporte findings com severidade e reprodução.",
       ["prompt-injection", "jailbreak", "pyrit", "garak", "agentdojo"]),
    _c("building-effective-agents", "Building Effective Agents (padrões)", "Anthropic",
       "https://www.anthropic.com/engineering/building-effective-agents", "Agent Patterns",
       "agent-design", "Workflows vs agentes",
       "Prefira a solução mais simples: comece com um único LLM + retrieval/tools bem definidos, "
       "e só adote agentes quando a tarefa exige decisão dinâmica. Padrões de workflow: "
       "prompt chaining, roteamento, paralelização, orchestrator-workers e evaluator-optimizer "
       "(um gera, outro avalia e itera). Agentes autônomos planejam e usam ferramentas em loop, "
       "com guardrails: limites de turnos, timeouts, orçamento e critérios de parada. O "
       "evaluator-optimizer é o padrão do próprio Reviewer.",
       ["workflows-vs-agents", "orchestrator-workers", "evaluator-optimizer", "guardrails"]),
    _c("agent-observability", "Observabilidade e tracing de agentes", "Phoenix/LangSmith/TruLens",
       "https://github.com/arize-ai/phoenix", "Agent Observability", "observability", "Traços",
       "Instrumente agentes com tracing (OpenTelemetry) capturando spans de prompts, chamadas de "
       "ferramentas, recuperações e decisões. Ferramentas (Phoenix, LangSmith, TruLens) permitem "
       "avaliar amostras online (feedback functions, RAG triad), montar datasets a partir de "
       "traços reais e detectar regressões. Auditabilidade — poder reconstruir por que o agente "
       "decidiu o que decidiu — é uma dimensão de qualidade que o Reviewer verifica.",
       ["tracing", "spans", "online-eval", "feedback-functions", "auditability"]),
    _c("mitre-atlas", "MITRE ATLAS / SAFE-AI", "MITRE",
       "https://atlas.mitre.org/", "MITRE ATLAS", "ai-security", "Matriz de ameaças de IA",
       "O MITRE ATLAS é uma base de conhecimento de táticas e técnicas adversariais contra "
       "sistemas de IA (reconhecimento, acesso inicial, evasão de modelo, envenenamento, "
       "exfiltração, impacto), análoga ao ATT&CK. O relatório SAFE-AI trata de garantia e "
       "avaliação de segurança de IA. Use para mapear ameaças à solução agêntica e derivar "
       "casos de red-team e controles.",
       ["adversarial-ml", "tactics", "techniques", "assurance"]),
    _c("judge-calibration", "Calibração de juízes", "comunidade",
       "https://arxiv.org/pdf/2411.15594", "Judge Calibration", "judge", "Confiança na avaliação",
       "Antes de confiar num juiz (LLM ou humano), calibre-o: meça concordância com um conjunto "
       "de referência rotulado (golden), detecte deriva, e ajuste a rubrica quando a concordância "
       "for baixa. Use casos de calibração e adversariais no próprio pipeline de avaliação do "
       "Reviewer. Reporte a confiança da avaliação e escale para revisão humana em casos de alto "
       "impacto ou baixa confiança.",
       ["agreement", "golden-set", "drift", "human-in-the-loop", "confidence"]),
    _c("secure-ai-dev", "SSDF for Generative AI (NIST 800-218A)", "NIST",
       "https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-218A.pdf",
       "NIST SSDF GenAI", "secure-ai", "Desenvolvimento seguro de IA",
       "O SP 800-218A estende o SSDF ao desenvolvimento de modelos e sistemas de IA generativa: "
       "proteger dados de treino e sua proveniência, avaliar e mitigar riscos do modelo, "
       "gerenciar a cadeia de suprimentos de IA (modelos/datasets de terceiros), e monitorar em "
       "produção. Para o Reviewer, embasa a checagem de que a solução com IA foi desenvolvida "
       "com práticas seguras.",
       ["training-data", "provenance", "model-risk", "ai-supply-chain"]),
    _c("release-decision", "Decisão de release/Go-Live", "Reviewer",
       "https://airc.nist.gov/airmf-resources/playbook/", "Release Gate", "review", "Veredito",
       "A decisão de Go-Live combina evidência de todos os agentes: intake aprovado, arquitetura "
       "e dados definidos, contrato de API, front e back construídos, veredito de QA (10) = "
       "passed, e esteira de segurança/publicação do DevSecOps (11). Aplique gates de bloqueio "
       "(qualquer violação crítica de segurança ou defeito alto aberto reprova) e comunique o "
       "**risco residual** com um responsável. A decisão é baseada em evidência e rastreável às "
       "fontes — nunca em otimismo.",
       ["go-live", "exit-criteria", "residual-risk", "evidence", "blocking-gates"]),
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
    print(f"PDFs full_text (ingestão real): {len(pdfs)} — {', '.join(m['id'] for m in pdfs)}")


if __name__ == "__main__":
    main()

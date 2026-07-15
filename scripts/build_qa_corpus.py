#!/usr/bin/env python3
"""Gera o **corpus de conhecimento de QA/testes** do QA/Tester (agente 10).

Emite dois arquivos em `data/knowledge/qa/`:

  1. `sources_manifest.jsonl` — catálogo de fontes (syllabi ISTQB, automação de teste,
     teste de IA/LLM), com metadados de governança e **política de ingestão**.

  2. `frameworks_corpus.jsonl` — resumos curados, **autorais e livres de cópia protegida**,
     de cada tema, com citação da fonte (conhecimento offline).

Licença: os syllabi ISTQB são de download livre e a ISTQB permite reprodução com atribuição e
preservação do aviso de copyright — por isso os PDFs diretos entram em texto integral com a
fonte citada. Endpoints de download e páginas de certificação entram como cartão de citação.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "knowledge" / "qa"

MANIFEST: list[dict] = [
    # ---- Syllabi ISTQB em PDF direto (full_text) ----
    {"id": "istqb-ctfl", "source_title": "ISTQB Certified Tester Foundation Level (CTFL) v4.0.1",
     "owner": "ISTQB", "framework": "ISTQB CTFL", "domain": "fundamentals",
     "url": "https://istqb.org/wp-content/uploads/2024/11/ISTQB_CTFL_Syllabus_v4.0.1.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "ISTQB (download livre, atribuição)",
     "classification": "public", "topics": ["principles", "test-process", "test-levels",
      "test-types", "test-techniques", "test-management"]},
    {"id": "istqb-ctal-tae", "source_title": "ISTQB CTAL Test Automation Engineering (TAE) v2.0",
     "owner": "ISTQB", "framework": "ISTQB CTAL-TAE", "domain": "automation",
     "url": "https://istqb.org/wp-content/uploads/2024/11/ISTQB_CTAL-TAE_Syllabus_v2.0.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "ISTQB (download livre, atribuição)",
     "classification": "public", "topics": ["gtaa", "automation-architecture", "maintainability",
      "reporting", "deployment"]},
    {"id": "istqb-ct-genai", "source_title": "ISTQB Certified Tester GenAI Testing v1.0",
     "owner": "ISTQB", "framework": "ISTQB CT-GenAI", "domain": "ai-testing",
     "url": "https://istqb.org/wp-content/uploads/sdm-uploads/CT-GenAI-Syllabus-v1.0.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "ISTQB (download livre, atribuição)",
     "classification": "public", "topics": ["llm", "prompt", "evaluation", "hallucination",
      "bias", "non-determinism"]},
    {"id": "istqb-ste", "source_title": "ISTQB Software Test Engineer (STE) Syllabus v1.0",
     "owner": "ISTQB", "framework": "ISTQB STE", "domain": "engineering",
     "url": "https://istqb.org/wp-content/uploads/2025/02/ISTQB_STE_Syllabus_v1.0.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "ISTQB (download livre, atribuição)",
     "classification": "public", "topics": ["test-engineering", "automation", "ci-cd",
      "quality-engineering"]},

    # ---- Endpoints de download / páginas de certificação (reference_only) ----
    {"id": "istqb-dl-5745", "source_title": "ISTQB — download 5745 (syllabus/product)",
     "owner": "ISTQB", "framework": "ISTQB", "domain": "certification",
     "url": "https://istqb.org/?download_id=5745&sdm_process_download=1",
     "type": "ref", "ingestion": "reference_only", "license": "ISTQB",
     "classification": "public", "topics": ["syllabus", "download"]},
    {"id": "istqb-dl-3571", "source_title": "ISTQB — download 3571 (syllabus/product)",
     "owner": "ISTQB", "framework": "ISTQB", "domain": "certification",
     "url": "https://istqb.org/?download_id=3571&sdm_process_download=1",
     "type": "ref", "ingestion": "reference_only", "license": "ISTQB",
     "classification": "public", "topics": ["syllabus", "download"]},
    {"id": "istqb-ctal-tta", "source_title": "ISTQB CTAL Technical Test Analyst (CTAL-TTA)",
     "owner": "ISTQB", "framework": "ISTQB CTAL-TTA", "domain": "certification",
     "url": "https://istqb.org/certifications/certified-tester-advanced-level-technical-test-analyst-ctal-tta/",
     "type": "web", "ingestion": "reference_only", "license": "ISTQB",
     "classification": "public", "topics": ["white-box", "static-analysis", "technical-testing"]},
    {"id": "istqb-ct-mat", "source_title": "ISTQB Certified Tester Mobile Application Testing (CT-MAT)",
     "owner": "ISTQB", "framework": "ISTQB CT-MAT", "domain": "mobile-testing",
     "url": "https://istqb.org/certifications/certified-tester-mobile-application-testing-ct-mat/",
     "type": "web", "ingestion": "reference_only", "license": "ISTQB",
     "classification": "public", "topics": ["mobile", "devices", "network", "interruptions"]},
    {"id": "istqb-ct-ai", "source_title": "ISTQB Certified Tester AI Testing (CT-AI)",
     "owner": "ISTQB", "framework": "ISTQB CT-AI", "domain": "ai-testing",
     "url": "https://istqb.org/certifications/certified-tester-ai-testing-ct-ai/",
     "type": "web", "ingestion": "reference_only", "license": "ISTQB",
     "classification": "public", "topics": ["ml-testing", "bias", "explainability", "test-oracles"]},
    {"id": "istqb-ct-ai-v2", "source_title": "ISTQB releases CT-AI Syllabus v2.0 (news)",
     "owner": "ISTQB", "framework": "ISTQB CT-AI", "domain": "ai-testing",
     "url": "https://istqb.org/istqb-releases-certified-tester-ai-testing-ct-ai-syllabus-version-2-0/",
     "type": "web", "ingestion": "reference_only", "license": "ISTQB",
     "classification": "public", "topics": ["ct-ai", "v2", "release"]},

    # ---- Automação de teste / IA (repos) ----
    {"id": "promptfoo", "source_title": "promptfoo (LLM eval & testing)",
     "owner": "promptfoo", "framework": "promptfoo", "domain": "ai-testing",
     "url": "https://github.com/promptfoo/promptfoo",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["llm-eval", "assertions", "red-team",
      "prompt-testing", "ci"]},
    {"id": "awesome-test-automation", "source_title": "Awesome Test Automation",
     "owner": "atinfo", "framework": "Test Automation", "domain": "automation",
     "url": "https://github.com/atinfo/awesome-test-automation",
     "type": "repo", "ingestion": "reference_only", "license": "list",
     "classification": "public", "topics": ["frameworks", "tools", "landscape"]},
    {"id": "awesome-qa-automation", "source_title": "Awesome QA Automation",
     "owner": "qa-ashutosh", "framework": "QA Automation", "domain": "automation",
     "url": "https://github.com/qa-ashutosh/awesome-qa-automation",
     "type": "repo", "ingestion": "reference_only", "license": "list",
     "classification": "public", "topics": ["qa", "automation", "resources"]},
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
    _c("istqb-principles", "Princípios de teste (ISTQB)", "ISTQB",
       "https://istqb.org/", "ISTQB CTFL", "fundamentals", "Sete princípios",
       "Os sete princípios do ISTQB: (1) teste mostra a presença de defeitos, não sua ausência; "
       "(2) teste exaustivo é impossível — priorize por risco; (3) teste antecipado (shift-left) "
       "economiza; (4) defeitos se agrupam (clustering); (5) o paradoxo do pesticida — repetir os "
       "mesmos testes deixa de achar novos defeitos, então varie/renove; (6) teste depende do "
       "contexto; (7) a ausência de defeitos é uma ilusão — um sistema sem bugs ainda pode não "
       "atender à necessidade. Guiam a estratégia de qualidade de forma pragmática.",
       ["principles", "shift-left", "risk", "pesticide-paradox"]),
    _c("test-process", "Processo e psicologia de teste (ISTQB)", "ISTQB",
       "https://istqb.org/", "ISTQB CTFL", "fundamentals", "Atividades",
       "O processo de teste envolve planejamento, monitoramento e controle, análise, modelagem "
       "(design), implementação, execução e conclusão. Rastreabilidade liga a base de teste "
       "(requisitos/critérios de aceite) aos casos, condições, oráculos e evidências. "
       "Psicologia: independência de teste ajuda a achar defeitos; reporte-os de forma "
       "construtiva e factual. Distinga sempre planejado × implementado × executado × "
       "passou/falhou/bloqueado/inconclusivo — nunca infira execução da existência de código de "
       "teste ou de um pipeline verde histórico.",
       ["test-process", "traceability", "oracle", "evidence", "independence"]),
    _c("test-levels", "Níveis de teste", "ISTQB",
       "https://istqb.org/", "ISTQB CTFL", "levels", "Component → aceitação",
       "Níveis de teste: componente/unidade (menor unidade isolada), integração (interação entre "
       "componentes/serviços — inclui contrato de API), sistema (comportamento ponta-a-ponta do "
       "sistema) e aceitação (validação com o usuário/negócio: UAT, alfa/beta, contratual/"
       "regulatório, operacional). Cada nível tem sua base de teste, objetos e responsáveis. Na "
       "fábrica: unidade/serviço no back-end (09), contrato contra o OpenAPI (07), E2E cobrindo "
       "a jornada (03) e aceitação contra as regras de negócio (04).",
       ["component", "integration", "system", "acceptance", "uat"]),
    _c("test-types", "Tipos de teste", "ISTQB",
       "https://istqb.org/", "ISTQB CTFL", "types", "Funcional e não-funcional",
       "Tipos de teste: funcional (o que o sistema faz — regras, entradas/saídas), não-funcional "
       "(quão bem — performance, segurança, usabilidade, confiabilidade, portabilidade, "
       "compatibilidade — ver ISO 25010), estrutural/caixa-branca (cobertura de código) e "
       "relacionado a mudanças: confirmação (reteste do defeito corrigido) e regressão (garantir "
       "que a mudança não quebrou o que funcionava). Selecione tipos conforme os riscos e os "
       "requisitos não-funcionais definidos pelo arquiteto (05).",
       ["functional", "non-functional", "structural", "regression", "confirmation"]),
    _c("test-techniques", "Técnicas de design de teste", "ISTQB",
       "https://istqb.org/", "ISTQB CTFL", "techniques", "Caixa-preta/branca/experiência",
       "Técnicas de caixa-preta: partição de equivalência, análise de valor limite (boundary), "
       "tabela de decisão, transição de estados e teste por caso de uso. Caixa-branca: cobertura "
       "de comandos e de ramos/decisões. Baseadas em experiência: adivinhação de erro, teste "
       "exploratório e checklists. Use partição+boundary para entradas numéricas, tabela de "
       "decisão para regras combinatórias e transição de estados para fluxos com estado (ex.: "
       "status de pedido). Escolha a técnica que cobre o risco com o menor custo.",
       ["equivalence-partitioning", "boundary-value", "decision-table", "state-transition",
        "coverage"]),
    _c("static-testing", "Teste estático e revisões", "ISTQB",
       "https://istqb.org/", "ISTQB CTFL", "static", "Achar cedo",
       "Teste estático examina artefatos sem executá-los: revisões (informal, walkthrough, "
       "revisão técnica, inspeção) e análise estática (linters, SAST, complexidade). Encontra "
       "defeitos mais cedo e mais barato que o teste dinâmico, e pega problemas que o dinâmico "
       "não pega (código morto, violações de padrão, requisitos ambíguos). Integre linters e "
       "SAST no CI (agente 11) como gate.",
       ["reviews", "inspection", "static-analysis", "linters", "sast"]),
    _c("risk-based-testing", "Teste baseado em risco", "ISTQB",
       "https://istqb.org/", "ISTQB CTFL", "risk", "Priorização",
       "Teste baseado em risco prioriza o esforço onde o risco de produto é maior: risco = "
       "probabilidade de falha × impacto no negócio. Monte um registro de riscos (áreas, "
       "componentes, mudanças), atribua nível e derive a profundidade/cobertura de teste "
       "proporcional. Cubra primeiro caminhos críticos, dados sensíveis e integrações. "
       "Comunique o risco residual das áreas menos testadas na decisão de release.",
       ["product-risk", "likelihood", "impact", "prioritization", "residual-risk"]),
    _c("automation-architecture", "Arquitetura de automação (pirâmide/gTAA)", "ISTQB CTAL-TAE",
       "https://istqb.org/", "ISTQB CTAL-TAE", "automation", "Pirâmide de testes",
       "A pirâmide de testes recomenda muitos testes de unidade (rápidos, estáveis), menos de "
       "integração e poucos E2E (lentos, frágeis). A gTAA (generic Test Automation Architecture) "
       "separa camadas: geração de testes, definição (dados/casos), execução e adaptação ao SUT. "
       "Boas práticas: Page Object/Screenplay para desacoplar UI, seletores estáveis, dados "
       "isolados e idempotentes, e combate à flakiness (esperas explícitas, retries controlados, "
       "quarentena). Manutenibilidade e confiabilidade da suíte são requisitos, não acessórios.",
       ["pyramid", "gtaa", "page-object", "flakiness", "maintainability"]),
    _c("api-contract-testing", "Teste de contrato de API", "comunidade",
       "https://istqb.org/", "Contract Testing", "api-testing", "Contra o OpenAPI",
       "Teste de contrato valida que a API implementada (09) cumpre o contrato especificado (07): "
       "schemas de request/response (JSON Schema/OpenAPI), status codes, erros problem+json, "
       "paginação e autenticação. Contratos consumer-driven (ex.: Pact) garantem que mudanças no "
       "provedor não quebrem consumidores. Rode a validação de schema no CI como gate — é o teste "
       "mais barato para detectar divergência front↔back.",
       ["openapi", "schema-validation", "consumer-driven", "pact", "status-codes"]),
    _c("e2e-web", "Testes E2E de web", "Playwright/Selenium",
       "https://playwright.dev/", "E2E", "e2e", "Fluxos ponta-a-ponta",
       "Testes E2E exercitam a jornada real no navegador (front 08 → API → back 09). Ferramentas "
       "modernas (Playwright) trazem auto-wait, isolamento por contexto, tracing e testes cross-"
       "browser. Regras: teste os fluxos críticos (não tudo), use seletores estáveis por papel/"
       "rótulo (alinha com acessibilidade), dados de teste isolados, e trate flakiness na raiz. "
       "E2E é caro — deixe a maior parte da cobertura para unidade/contrato.",
       ["playwright", "auto-wait", "stable-selectors", "critical-flows", "cross-browser"]),
    _c("accessibility-testing", "Teste de acessibilidade", "W3C/axe",
       "https://www.w3.org/WAI/", "A11y Testing", "accessibility", "WCAG",
       "Teste de acessibilidade verifica conformidade com as WCAG: automatizado (axe-core, "
       "Lighthouse) pega ~30–50% dos problemas (contraste, alt, rótulos, landmarks); o restante "
       "exige teste manual — navegação só por teclado, leitor de tela, foco visível, ordem de "
       "leitura e mensagens de erro. Integre checagens automáticas no CI e mantenha um checklist "
       "manual para os fluxos principais.",
       ["wcag", "axe", "keyboard", "screen-reader", "contrast"]),
    _c("performance-testing", "Teste de performance", "comunidade",
       "https://k6.io/", "Performance Testing", "performance", "Carga e resiliência",
       "Teste de performance mede comportamento sob carga: load (carga esperada), stress (além do "
       "limite), soak (sustentado, detecta vazamentos) e spike. Ferramentas como k6/JMeter/Locust "
       "geram carga e medem latência (p95/p99), throughput e taxa de erro contra os SLOs do "
       "arquiteto (05). Teste também resiliência: timeouts, retries, circuit breaker e "
       "degradação. Ambiente e dados representativos são essenciais para resultados válidos.",
       ["load", "stress", "soak", "p95", "slo", "resilience"]),
    _c("mobile-testing", "Teste mobile (CT-MAT)", "ISTQB CT-MAT",
       "https://istqb.org/certifications/certified-tester-mobile-application-testing-ct-mat/",
       "ISTQB CT-MAT", "mobile-testing", "Especificidades mobile",
       "Teste mobile lida com fragmentação de dispositivos/OS, condições de rede variáveis "
       "(offline/2G/troca de rede), interrupções (chamadas, notificações), gestos e toque, "
       "consumo de bateria/dados, permissões e ciclo de vida do app (background/foreground). Use "
       "matriz de dispositivos por risco, testes em rede degradada e emuladores + dispositivos "
       "reais para os fluxos críticos.",
       ["device-fragmentation", "network", "interruptions", "gestures", "battery"]),
    _c("ai-llm-testing", "Teste de IA/LLM (CT-AI/GenAI + promptfoo)", "ISTQB / promptfoo",
       "https://github.com/promptfoo/promptfoo", "ISTQB CT-AI", "ai-testing", "Avaliar IA",
       "Testar sistemas de IA/LLM exige tratar o não-determinismo e a falta de oráculo exato: "
       "use conjuntos de avaliação com asserts (contém/regex/similaridade/juiz-LLM), meça "
       "groundedness/faithfulness (RAG), alucinação, viés, toxicidade e robustez a prompt "
       "injection/jailbreak. promptfoo roda esses evals de forma versionada no CI, comparando "
       "prompts/modelos. Defina limiares e amostragem estatística; para decisões de alto "
       "impacto, exija revisão humana. Versione prompts, modelos e datasets de avaliação.",
       ["llm-eval", "groundedness", "hallucination", "bias", "prompt-injection",
        "non-determinism"]),
    _c("exploratory-testing", "Teste exploratório", "comunidade",
       "https://istqb.org/", "Exploratory Testing", "exploratory", "Session-based",
       "Teste exploratório combina aprendizado, design e execução simultâneos, guiado por "
       "charters (missões) em sessões time-boxed (session-based test management). Complementa a "
       "automação achando problemas que casos roteirizados não preveem (usabilidade, estados "
       "inesperados). Registre notas, achados e cobertura por charter. Ótimo para features novas "
       "e áreas de alto risco/incerteza.",
       ["charter", "session-based", "heuristics", "learning"]),
    _c("defect-management", "Gestão de defeitos", "ISTQB",
       "https://istqb.org/", "ISTQB CTFL", "defects", "Ciclo de vida",
       "Um bom relatório de defeito é reproduzível e factual: passos, esperado × obtido, "
       "ambiente, evidência (log/print/trace), severidade (impacto técnico) e prioridade "
       "(urgência de negócio). Distinga defeito de produto, de teste, de ambiente, de dados e de "
       "especificação. Acompanhe o ciclo (novo → triado → corrigido → reteste → fechado) e "
       "reporte ao responsável (dev 08/09, arquiteto 05/06). Não enfraqueça testes para obter "
       "verde.",
       ["repro", "severity", "priority", "defect-classification", "lifecycle"]),
    _c("release-quality-gate", "Quality gate de release", "comunidade",
       "https://istqb.org/", "Release Gate", "release", "Decisão de Go-Live",
       "A decisão de release é baseada em evidência, não em otimismo: critérios de saída "
       "cobrindo risco (cobertura dos riscos altos, testes executados e passados, defeitos "
       "abertos por severidade, não-funcionais mínimos, acessibilidade e segurança), com o risco "
       "residual explícito e um responsável. Um pipeline verde não é suficiente — verifique se os "
       "testes certos rodaram. Alimenta o veredito do QA (10) e o Go-Live do Reviewer (12).",
       ["exit-criteria", "coverage", "residual-risk", "evidence", "go-live"]),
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

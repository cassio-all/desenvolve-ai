#!/usr/bin/env python3
"""Gera o **corpus de conhecimento de front-end** do Front-end Dev (agente 08).

Emite dois arquivos em `data/knowledge/frontend/`:

  1. `sources_manifest.jsonl` — catálogo de TODAS as fontes (fundamentos JS/TS, clean code,
     padrões de UI, design systems, UX/usabilidade, acessibilidade, performance, animação,
     3D web, testing e desktop), com metadados de governança e **política de ingestão**.

  2. `frameworks_corpus.jsonl` — resumos curados, **autorais e livres de cópia protegida**,
     de cada tema, com citação da fonte (conhecimento offline).

Rode `scripts/seed_frontend_knowledge.py` em seguida para ingerir tudo no ChromaDB.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "knowledge" / "frontend"

MANIFEST: list[dict] = [
    # ---- Fundamentos JS/TS e clean code ----
    {"id": "eloquent-js", "source_title": "Eloquent JavaScript (3rd ed.)",
     "owner": "Marijn Haverbeke", "framework": "JavaScript", "domain": "language",
     "url": "https://eloquentjavascript.net/Eloquent_JavaScript.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "CC BY-NC 3.0",
     "classification": "public", "topics": ["values", "functions", "closures", "async",
      "dom", "modules"]},
    {"id": "learning-patterns", "source_title": "Learning Patterns (patterns.dev)",
     "owner": "Lydia Hallie & Addy Osmani", "framework": "Patterns.dev", "domain": "patterns",
     "url": "https://archive.org/download/learning-patterns/learning-patterns-final-v1.1.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "free release (authors)",
     "classification": "public", "topics": ["design-patterns", "react-patterns",
      "performance-patterns", "rendering-patterns"]},
    {"id": "clean-code", "source_title": "Clean Code (Robert C. Martin)",
     "owner": "Robert C. Martin", "framework": "Clean Code", "domain": "craftsmanship",
     "url": "https://github.com/jnguyen095/clean-code/",
     "type": "ref", "ingestion": "reference_only", "license": "Prentice Hall (proprietary)",
     "classification": "public", "topics": ["naming", "functions", "comments", "solid"]},
    {"id": "you-dont-know-js", "source_title": "You Don't Know JS (Yet)",
     "owner": "Kyle Simpson", "framework": "YDKJS", "domain": "language",
     "url": "https://github.com/getify/you-dont-know-js/",
     "type": "repo", "ingestion": "reference_only", "license": "CC BY-NC-ND 4.0",
     "classification": "public", "topics": ["types", "scope", "closures", "this", "prototypes"]},
    {"id": "developer-roadmap", "source_title": "developer-roadmap (frontend)",
     "owner": "kamranahmedse", "framework": "Roadmap", "domain": "learning",
     "url": "https://github.com/kamranahmedse/developer-roadmap/",
     "type": "repo", "ingestion": "reference_only", "license": "open",
     "classification": "public", "topics": ["frontend-roadmap", "skills", "learning-path"]},

    # ---- UX / usabilidade / design ----
    {"id": "refactoring-ui", "source_title": "Refactoring UI",
     "owner": "Adam Wathan & Steve Schoger", "framework": "Refactoring UI", "domain": "visual-design",
     "url": "https://refactoringui.com/",
     "type": "web", "ingestion": "reference_only", "license": "proprietary (book)",
     "classification": "public", "topics": ["spacing", "hierarchy", "color", "typography"]},
    {"id": "dont-make-me-think", "source_title": "Don't Make Me Think (Steve Krug)",
     "owner": "Steve Krug", "framework": "Usability", "domain": "usability",
     "url": "https://sensible.com/dont-make-me-think/",
     "type": "web", "ingestion": "reference_only", "license": "proprietary (book)",
     "classification": "public", "topics": ["usability", "clarity", "conventions", "scannability"]},
    {"id": "atomic-design", "source_title": "Atomic Design (Brad Frost)",
     "owner": "Brad Frost", "framework": "Atomic Design", "domain": "design-systems",
     "url": "https://atomicdesign.bradfrost.com/",
     "type": "web", "ingestion": "reference_only", "license": "free to read online",
     "classification": "public", "topics": ["atoms", "molecules", "organisms", "templates",
      "pages"]},
    {"id": "resilient-web-design", "source_title": "Resilient Web Design (Jeremy Keith)",
     "owner": "Jeremy Keith", "framework": "Resilient Web Design", "domain": "web-foundations",
     "url": "https://resilientwebdesign.com/",
     "type": "web", "ingestion": "reference_only", "license": "free online",
     "classification": "public", "topics": ["progressive-enhancement", "resilience",
      "materials"]},
    {"id": "laws-of-ux", "source_title": "Laws of UX",
     "owner": "Jon Yablonski", "framework": "Laws of UX", "domain": "ux",
     "url": "https://lawsofux.com/",
     "type": "web", "ingestion": "reference_only", "license": "free",
     "classification": "public", "topics": ["hicks-law", "fitts-law", "jakobs-law",
      "aesthetic-usability"]},
    {"id": "goodui", "source_title": "GoodUI",
     "owner": "Jakub Linowski", "framework": "GoodUI", "domain": "ux",
     "url": "https://goodui.org/",
     "type": "web", "ingestion": "reference_only", "license": "free",
     "classification": "public", "topics": ["conversion", "patterns", "clarity"]},
    {"id": "mobbin", "source_title": "Mobbin (UI patterns library)",
     "owner": "Mobbin", "framework": "Mobbin", "domain": "inspiration",
     "url": "https://mobbin.com/",
     "type": "web", "ingestion": "reference_only", "license": "proprietary",
     "classification": "public", "topics": ["ui-patterns", "flows", "real-apps"]},
    {"id": "awwwards", "source_title": "Awwwards (website inspiration)",
     "owner": "Awwwards", "framework": "Awwwards", "domain": "inspiration",
     "url": "https://www.awwwards.com/websites/",
     "type": "web", "ingestion": "reference_only", "license": "proprietary",
     "classification": "public", "topics": ["inspiration", "visual", "interaction"]},
    {"id": "mdn", "source_title": "MDN Web Docs",
     "owner": "Mozilla", "framework": "MDN", "domain": "web-platform",
     "url": "https://developer.mozilla.org/en-US/",
     "type": "web", "ingestion": "reference_only", "license": "CC BY-SA 2.5",
     "classification": "public", "topics": ["html", "css", "javascript", "web-apis",
      "accessibility"]},

    # ---- Animação / 3D ----
    {"id": "motion-dev", "source_title": "Motion (Framer Motion / Motion One)",
     "owner": "Motion", "framework": "Motion", "domain": "animation",
     "url": "https://motion.dev/",
     "type": "web", "ingestion": "reference_only", "license": "MIT / docs",
     "classification": "public", "topics": ["animation", "gestures", "layout-animation",
      "spring"]},
    {"id": "gsap", "source_title": "GSAP (GreenSock)",
     "owner": "GreenSock", "framework": "GSAP", "domain": "animation",
     "url": "https://gsap.com/",
     "type": "web", "ingestion": "reference_only", "license": "GSAP (free tier)",
     "classification": "public", "topics": ["timeline", "tween", "scrolltrigger", "easing"]},
    {"id": "threejs", "source_title": "Three.js",
     "owner": "mrdoob", "framework": "Three.js", "domain": "3d",
     "url": "https://threejs.org/",
     "type": "web", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["webgl", "scene", "mesh", "camera", "lights"]},
    {"id": "react-three-fiber", "source_title": "React Three Fiber (docs)",
     "owner": "pmndrs", "framework": "R3F", "domain": "3d",
     "url": "https://r3f.docs.pmnd.rs/",
     "type": "web", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["react", "three", "declarative-3d", "hooks"]},

    # ---- Design systems / component libraries (repos) ----
    {"id": "shadcn-ui", "source_title": "shadcn/ui",
     "owner": "shadcn", "framework": "shadcn/ui", "domain": "design-systems",
     "url": "https://github.com/shadcn-ui/ui/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["components", "radix", "tailwind", "copy-paste"]},
    {"id": "radix-primitives", "source_title": "Radix UI Primitives",
     "owner": "WorkOS / Radix", "framework": "Radix", "domain": "design-systems",
     "url": "https://github.com/radix-ui/primitives/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["accessible-primitives", "unstyled", "aria"]},
    {"id": "tailwind", "source_title": "Tailwind CSS (tailwindlabs)",
     "owner": "Tailwind Labs", "framework": "Tailwind", "domain": "styling",
     "url": "https://github.com/tailwindlabs/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["utility-first", "tokens", "responsive", "theming"]},
    {"id": "carbon", "source_title": "Carbon Design System (IBM)",
     "owner": "IBM", "framework": "Carbon", "domain": "design-systems",
     "url": "https://github.com/carbon-design-system/carbon/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["design-tokens", "components", "guidelines",
      "accessibility"]},
    {"id": "govuk-frontend", "source_title": "GOV.UK Frontend / Design System",
     "owner": "GDS (alphagov)", "framework": "GOV.UK", "domain": "design-systems",
     "url": "https://github.com/alphagov/govuk-frontend/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["accessibility", "progressive-enhancement",
      "user-research"]},

    # ---- Testing ----
    {"id": "playwright", "source_title": "Playwright (E2E)",
     "owner": "Microsoft", "framework": "Playwright", "domain": "testing",
     "url": "https://github.com/microsoft/playwright/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["e2e", "cross-browser", "auto-wait", "trace"]},
    {"id": "react-testing-library", "source_title": "React Testing Library",
     "owner": "Testing Library", "framework": "Testing Library", "domain": "testing",
     "url": "https://github.com/testing-library/react-testing-library/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["user-centric", "queries", "roles",
      "accessibility"]},

    # ---- Desktop / 3D repos ----
    {"id": "tauri", "source_title": "Tauri (desktop apps)",
     "owner": "Tauri", "framework": "Tauri", "domain": "desktop",
     "url": "https://github.com/tauri-apps/tauri/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT / Apache-2.0",
     "classification": "public", "topics": ["webview", "rust", "ipc", "security", "bundle"]},
    {"id": "threejs-repo", "source_title": "three.js (repo)",
     "owner": "mrdoob", "framework": "Three.js", "domain": "3d",
     "url": "https://github.com/mrdoob/three.js/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["webgl", "examples", "renderers"]},
    {"id": "r3f-repo", "source_title": "react-three-fiber (repo)",
     "owner": "pmndrs", "framework": "R3F", "domain": "3d",
     "url": "https://github.com/pmndrs/react-three-fiber/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["react", "three", "reconciler"]},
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
       "https://github.com/jnguyen095/clean-code/", "Clean Code", "craftsmanship",
       "Código legível",
       "Clean Code prega código legível e de fácil manutenção: nomes reveladores de intenção; "
       "funções pequenas que fazem uma coisa só e num único nível de abstração; poucos "
       "argumentos; evitar efeitos colaterais; comentários só quando o código não consegue se "
       "explicar; tratar erros com exceções (não códigos); e princípios SOLID (responsabilidade "
       "única, aberto/fechado, substituição de Liskov, segregação de interface, inversão de "
       "dependência). No front-end: componentes pequenos e coesos, hooks com uma "
       "responsabilidade, e separação entre lógica e apresentação.",
       ["naming", "functions", "solid", "comments"]),
    _c("modern-js", "JavaScript moderno", "Marijn Haverbeke",
       "https://eloquentjavascript.net/", "JavaScript", "language", "Fundamentos",
       "JavaScript moderno (ES2015+) organiza código em módulos (import/export), usa const/let "
       "com escopo de bloco, funções de seta, desestruturação, spread/rest e template literals. "
       "Assíncrono com Promises e async/await evita callback hell. Conceitos-chave: closures "
       "(funções capturam o escopo), first-class functions, imutabilidade e programação "
       "funcional (map/filter/reduce). No DOM, prefira eventos delegados e atualização "
       "declarativa do estado. TypeScript adiciona tipagem estática, reduzindo bugs de contrato.",
       ["modules", "async-await", "closures", "typescript", "functional"]),
    _c("ui-patterns", "Padrões de UI e React", "Lydia Hallie & Addy Osmani",
       "https://www.patterns.dev/", "Patterns.dev", "patterns", "Design patterns",
       "Padrões de design aplicados ao front-end (patterns.dev / Learning Patterns): "
       "Module, Singleton, Observer, Provider (contexto), Prototype, Container/Presentational, "
       "Higher-Order Components e Render Props (composição de lógica), Hooks (React) e Compound "
       "Components. Padrões de renderização e performance: code-splitting, lazy loading, "
       "import dinâmico, tree-shaking, list virtualization, PRPL e SSR/SSG/ISR/CSR. Escolha o "
       "padrão pela necessidade de reuso de lógica, isolamento e custo de renderização.",
       ["module", "observer", "hoc", "render-props", "code-splitting", "rendering"]),
    _c("component-architecture", "Arquitetura de componentes", "comunidade React",
       "https://react.dev/", "React", "architecture", "Composição",
       "Front-ends escaláveis usam composição de componentes com fluxo de dados unidirecional: "
       "estado desce como props, eventos sobem via callbacks. Separe componentes de UI "
       "(apresentação, sem estado de negócio) de containers/features (lógica, data-fetching). "
       "Estrutura recomendada: components/ (ui, layout, domain, feedback), features/<feature>/ "
       "(components, hooks, services, types, schemas, tests). Estado: local para efêmero, store "
       "(Zustand/Redux) para global, e cache de servidor (React Query/SWR) para dados remotos. "
       "Trate sempre estados de loading, erro e vazio.",
       ["composition", "unidirectional", "container-presentational", "state-management"]),
    _c("atomic-design", "Atomic Design", "Brad Frost",
       "https://atomicdesign.bradfrost.com/", "Atomic Design", "design-systems", "Hierarquia",
       "Atomic Design organiza a interface em cinco níveis: átomos (elementos básicos: botões, "
       "inputs, labels), moléculas (grupos simples: campo de busca), organismos (seções "
       "complexas: header, card list), templates (layout com placeholders) e páginas "
       "(instâncias com conteúdo real). Ajuda a construir design systems consistentes e "
       "reutilizáveis, do token ao componente à página, mantendo coerência visual e de "
       "comportamento.",
       ["atoms", "molecules", "organisms", "templates", "pages"]),
    _c("design-systems", "Design systems e tokens", "shadcn / Radix / IBM Carbon / GOV.UK",
       "https://github.com/shadcn-ui/ui/", "Design Systems", "design-systems", "Tokens e componentes",
       "Um design system entrega tokens (cor, tipografia, espaçamento, raio, sombra, motion), "
       "componentes acessíveis e diretrizes de uso. Abordagens: primitivos acessíveis e "
       "sem estilo (Radix) estilizados com utilitários (Tailwind) — a base do shadcn/ui "
       "(copy-paste, você é dono do código); systems corporativos completos com tokens e "
       "guidelines (IBM Carbon); e systems focados em acessibilidade e progressive enhancement "
       "(GOV.UK). Prefira tokens semânticos (cor 'primary' em vez de 'blue-600') para temas "
       "claro/escuro e consistência.",
       ["tokens", "radix", "tailwind", "carbon", "theming"]),
    _c("accessibility", "Acessibilidade (WCAG/ARIA)", "Mozilla (MDN) / W3C",
       "https://developer.mozilla.org/en-US/docs/Web/Accessibility", "WCAG/ARIA", "accessibility",
       "Inclusão",
       "Acessibilidade (a11y) segue as WCAG (perceptível, operável, compreensível, robusto). "
       "Base: HTML semântico (nav, main, button, label) — a maioria da a11y vem de graça do "
       "elemento certo. Garanta navegação por teclado e foco visível, contraste mínimo "
       "(4.5:1 texto), alternativas textuais (alt), rótulos em formulários, e ARIA só quando o "
       "HTML nativo não basta (roles, aria-label, aria-live). Respeite prefers-reduced-motion. "
       "Teste com leitor de tela e com Testing Library (queries por role/label).",
       ["semantic-html", "keyboard", "contrast", "aria", "reduced-motion"]),
    _c("responsive-resilient", "Responsivo e resiliente", "Jeremy Keith / MDN",
       "https://resilientwebdesign.com/", "Responsive", "web-foundations", "Progressive enhancement",
       "Progressive enhancement: comece com HTML funcional, adicione CSS para apresentação e JS "
       "para melhorias — a experiência degrada com graça se algo falha. Layout responsivo "
       "mobile-first com unidades fluidas (%, rem, clamp), Flexbox/Grid e media/container "
       "queries. Imagens responsivas (srcset, loading=lazy), fontes com fallback e "
       "font-display. Resiliência: trate offline (service worker/PWA), erros de rede e estados "
       "vazios; nunca dependa só de JS para conteúdo essencial.",
       ["progressive-enhancement", "mobile-first", "grid", "pwa", "fluid"]),
    _c("laws-of-ux", "Laws of UX", "Jon Yablonski",
       "https://lawsofux.com/", "Laws of UX", "ux", "Heurísticas",
       "Heurísticas de UX úteis no design de telas: Lei de Hick (mais opções aumentam o tempo "
       "de decisão — reduza escolhas), Lei de Fitts (alvos maiores e mais próximos são mais "
       "rápidos de acionar), Lei de Jakob (usuários esperam que seu site funcione como os que "
       "já conhecem — use convenções), Lei de Miller (memória de trabalho limitada — agrupe "
       "informação), efeito Estético-Usabilidade (design bonito é percebido como mais usável) e "
       "Lei de Proximidade (agrupar itens relacionados). Aplique ao priorizar ações, agrupar "
       "campos e simplificar navegação.",
       ["hicks", "fitts", "jakobs", "miller", "aesthetic-usability"]),
    _c("usability", "Usabilidade (Don't Make Me Think)", "Steve Krug",
       "https://sensible.com/dont-make-me-think/", "Usability", "usability", "Clareza",
       "Princípio central: não faça o usuário pensar — a interface deve ser óbvia. Torne "
       "clicável o que parece clicável, use convenções conhecidas, hierarquia visual clara, "
       "rótulos diretos e feedback imediato. Pessoas escaneiam (não leem), então destaque o "
       "essencial, reduza ruído e elimine palavras desnecessárias. Teste de usabilidade "
       "informal e frequente com poucos usuários revela a maioria dos problemas.",
       ["clarity", "conventions", "scannability", "feedback"]),
    _c("refactoring-ui", "Refactoring UI (design visual)", "Adam Wathan & Steve Schoger",
       "https://refactoringui.com/", "Refactoring UI", "visual-design", "Estética prática",
       "Táticas visuais para quem não é designer: comece pela funcionalidade, não pela cor; use "
       "uma escala de espaçamento consistente e espaçamento generoso; crie hierarquia com "
       "peso/cor/tamanho em vez de só tamanho; limite a paleta e use tons (HSL) para estados; "
       "tipografia com poucos tamanhos e boa altura de linha; profundidade com sombras sutis; "
       "e capriche em estados vazios. Detalhes de espaçamento e contraste elevam a percepção de "
       "qualidade.",
       ["spacing", "hierarchy", "color", "typography", "depth"]),
    _c("performance", "Performance web (Core Web Vitals)", "web.dev / MDN",
       "https://web.dev/vitals/", "Web Performance", "performance", "Métricas",
       "Otimize os Core Web Vitals: LCP (maior conteúdo visível < 2,5s — otimize imagens/fontes "
       "e servidor), CLS (estabilidade visual — reserve espaço para mídia), INP (responsividade "
       "à interação — reduza trabalho na main thread). Técnicas: code-splitting e lazy loading, "
       "tree-shaking, imagens modernas (AVIF/WebP) com srcset, preconnect/preload de recursos "
       "críticos, defer de JS não-crítico, virtualização de listas longas e cache. Defina um "
       "orçamento de performance e meça (Lighthouse).",
       ["lcp", "cls", "inp", "code-splitting", "lazy-loading", "images"]),
    _c("animation", "Animação e microinterações", "Motion / GSAP",
       "https://motion.dev/", "Animation", "animation", "Movimento com propósito",
       "Anime com propósito: microinterações dão feedback e continuidade, não distração. Use "
       "durações curtas (150–300ms) e easing natural (ease-out para entrada); anime transform e "
       "opacity (baratos na GPU), evite animar layout. Motion (Framer Motion) para animação "
       "declarativa em React (gestos, layout animation, spring); GSAP para timelines complexas "
       "e ScrollTrigger. Sempre respeite prefers-reduced-motion e não bloqueie a interação. "
       "Efeitos 'wow' (blur-fade, shine, number-ticker) devem ser sutis e performáticos.",
       ["easing", "duration", "transform", "framer-motion", "gsap", "reduced-motion"]),
    _c("3d-web", "3D na web (Three.js / R3F)", "mrdoob / pmndrs",
       "https://threejs.org/", "Three.js", "3d", "WebGL declarativo",
       "Three.js abstrai WebGL em cena, câmera, luzes, geometrias e materiais/meshes, com loop "
       "de render. React Three Fiber (R3F) expõe isso de forma declarativa no React (o JSX vira "
       "a cena; hooks como useFrame animam), e o ecossistema drei traz helpers (controles, "
       "loaders, efeitos). Cuidados: orçamento de polígonos/draw calls, texturas comprimidas, "
       "dispose de recursos, e fallback/carregamento progressivo. Use 3D quando agrega ao "
       "produto, sem sacrificar performance e acessibilidade.",
       ["webgl", "scene", "r3f", "useframe", "drei", "performance"]),
    _c("testing", "Testes de front-end", "Testing Library / Playwright",
       "https://testing-library.com/", "Frontend Testing", "testing", "Pirâmide de testes",
       "Teste como o usuário usa: React Testing Library consulta por papel/rótulo/texto (não por "
       "detalhes de implementação), incentivando componentes acessíveis; cubra unidades e "
       "integração de componentes. Playwright faz E2E cross-browser com auto-wait, traces e "
       "testes de acessibilidade. Pirâmide: muitos testes de unidade/componente, alguns de "
       "integração, poucos E2E dos fluxos críticos. Inclua testes de acessibilidade e de "
       "regressão visual quando fizer sentido.",
       ["testing-library", "playwright", "e2e", "a11y-testing", "queries"]),
    _c("desktop-tauri", "Desktop com web (Tauri)", "Tauri",
       "https://tauri.app/", "Tauri", "desktop", "Web para desktop",
       "Tauri empacota um front-end web como app desktop leve usando a webview do SO e um "
       "backend em Rust, resultando em binários pequenos e seguros (vs Electron). Comunicação "
       "front↔back via comandos/IPC com allowlist de permissões; acesso a sistema de arquivos, "
       "notificações e janelas sob política explícita. Bom para entregar a mesma UI web como "
       "aplicação instalável, com segurança por padrão e menor consumo de memória.",
       ["webview", "rust", "ipc", "security", "bundle-size"]),
    _c("design-references", "Efeitos premium self-contained", "Magic UI / shadcn",
       "https://magicui.design/", "Magic UI", "visual-design", "Efeitos wow",
       "Para aplicações estáticas/self-contained (como as geradas pela fábrica), reproduza "
       "efeitos premium em CSS/JS puro, sem CDNs: border-beam (borda animada), shine/shimmer, "
       "blur-fade na entrada, dot-pattern de fundo, gradientes animados e number-ticker. "
       "Mantenha-os sutis e performáticos (transform/opacity, prefers-reduced-motion), "
       "ancorando a estética nos repositórios de referência (Magic UI, shadcn) sem depender "
       "deles em runtime.",
       ["border-beam", "blur-fade", "dot-pattern", "shimmer", "self-contained"]),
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

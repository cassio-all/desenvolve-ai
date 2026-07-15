# Design de Front-end — Portal de Reembolsos. Problema: colaboradores perdem horas

> Gerado pelo agente **08 Front-end Dev**, fundamentado na base de conhecimento de
> front-end (RAG) — JS/TS, design systems, Atomic Design, UX/a11y, performance, animação.

## 1. Telas (jornada)
Login e acesso, Escolher, selecionar e preencher formulário, Confirmar e acompanhar status, Menu, botão, voltar e próximo entre telas e páginas com nave

## 2. Stack e entrega
- SPA vanilla self-contained, gerada por projeto (sem branding da fábrica)
- Entrypoint: `app/frontend/index.html`

## 3. Taxonomia de componentes
ui (átomos), layout, domain (features), feedback

## 4. Acessibilidade
- HTML semântico
- navegação por teclado + foco visível
- contraste ≥ 4.5:1
- prefers-reduced-motion

## 5. Performance
- Core Web Vitals (LCP/CLS/INP)
- assets self-contained (sem CDN)
- fetch real da API do projeto

## 6. Animação/microinterações
- transições sutis
- tema derivado do projeto (cores/tipografia)

## 7. Integração com API
/health, /v1/notas, /v1/notas/{notaId}, /v1/colaboradors, /v1/colaboradors/{colaboradorId}, /v1/valors, /v1/valors/{valorId}, /v1/centros, /v1/centros/{centroId}

## 8. Referências de design (repos via MCP github)
- **premium_effects:** magicuidesign/magicui
- **landing_base:** ['leoMirandaa/shadcn-landing-page', 'launch-ui/launch-ui']
- **blocks:** PageAI-Pro/page-ui
- **product_reference:** dubinc/dub
- **platform_architecture:** vercel/platforms
- **engineering_base:** ['ixartz/Next-JS-Landing-Page-Starter-Template', 'steven-tey/precedent', 'shadcn-ui/taxonomy']

## 9. Decisões de arquitetura (ADRs)
### ADR-FE01 — SPA por projeto: telas do journey (03) com fetch real e tema próprio (aceito)
- **Contexto:** Cada app precisa ser distinta (UX/domínio próprios) e navegável, servida pelo portal e consumindo a API da própria app; sem reutilizar a UI da fábrica.
- **Decisão:** HTML/CSS/JS self-contained gerado a partir do 03-ux-journey.json (rotas, ações, formulários e api_calls); tema (cor/tipografia/raio) derivado do nome do projeto; consumo real via /apps/<id>/api.
- **Consequências:** Apps visualmente e funcionalmente distintas; no modo offline o código é determinístico (non_faithful_demo), sem Go-Live fiel.

## 10. Frameworks aplicados
Animation, Carbon, Design Systems, JavaScript, Laws of UX, Motion, Patterns.dev, Refactoring UI, WCAG/ARIA

## 11. Referências (RAG — base de conhecimento de front-end)
- Design systems e tokens (shadcn / Radix / IBM Carbon / GOV.UK) — Design Systems, p. 1 · https://github.com/shadcn-ui/ui/
- Carbon Design System (IBM) (IBM) — Carbon, Fonte recomendada (referência) · https://github.com/carbon-design-system/carbon/
- specs
- Acessibilidade (WCAG/ARIA) (Mozilla (MDN) / W3C) — WCAG/ARIA, p. 1 · https://developer.mozilla.org/en-US/docs/Web/Accessibility
- Eloquent JavaScript (3rd ed.) (Marijn Haverbeke) — JavaScript, p. 221 · https://eloquentjavascript.net/Eloquent_JavaScript.pdf
- Learning Patterns (patterns.dev) (Lydia Hallie & Addy Osmani) — Patterns.dev, p. 326–327 · https://archive.org/download/learning-patterns/learning-patterns-final-v1.1.pdf
- docs
- Animação e microinterações (Motion / GSAP) — Animation, p. 1 · https://motion.dev/
- Motion (Framer Motion / Motion One) (Motion) — Motion, Fonte recomendada (referência) · https://motion.dev/
- nota.md
- Laws of UX (Jon Yablonski) — Laws of UX, p. 1 · https://lawsofux.com/
- Refactoring UI (design visual) (Adam Wathan & Steve Schoger) — Refactoring UI, p. 1 · https://refactoringui.com/

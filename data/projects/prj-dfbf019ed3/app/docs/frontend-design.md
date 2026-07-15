# Design de Front-end — CareerMatch AI

> Gerado pelo agente **08 Front-end Dev**, fundamentado na base de conhecimento de
> front-end (RAG) — JS/TS, design systems, Atomic Design, UX/a11y, performance, animação.

## 1. Telas (jornada)
Tela 1: Login/Cadastro, Ações: entrar com Google, LinkedIn, Microsoft, e-mail., Próxima: Dashboard., Tela 2: Dashboard de Carreira, Mostra: score geral, vagas recomendadas, últimos currículos, Ações: analisar nova vaga, otimizar currículo, iniciar entre, Tela 3: Perfil Profissional, Campos: nome, cargo alvo, senioridade, localização, skills,, Tela 4: Upload/Importação de Currículo, Ações: upload PDF/DOCX, importar LinkedIn, revisar dados ext, Erros: arquivo inválido, currículo ilegível, campos obrigató, Tela 5: Cadastro/Importação de Vaga, Campos: URL da vaga ou descrição colada, empresa, cargo, sen, Ações: analisar vaga., Tela 6: ATS Match Score, Mostra: score de aderência, hard skills presentes, skills au, Ações: otimizar currículo, salvar análise., Tela 7: Otimizador de Currículo, Mostra: sugestões de reescrita sem inventar informações., Ações: gerar PDF, Word, versão LinkedIn., Tela 8: Simulador de Entrevista, Ações: iniciar entrevista técnica, comportamental ou executi, Mostra: nota, feedback, clareza, assertividade., Tela 9: Roadmap de Carreira, Mostra: plano de evolução, cursos recomendados, certificaçõe, Tela 10: Acompanhamento de Candidaturas, Mostra: vagas aplicadas, status, score, histórico e próximos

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
/health, /v1/alunos, /v1/alunos/{alunoId}, /v1/cursos, /v1/cursos/{cursoId}, /v1/matriculas, /v1/matriculas/{matriculaId}, /v1/avaliacaos, /v1/avaliacaos/{avaliacaoId}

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
Animation, Carbon, Design Systems, JavaScript, Laws of UX, Motion, Patterns.dev, Usability, WCAG/ARIA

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
- Usabilidade (Don't Make Me Think) (Steve Krug) — Usability, p. 1 · https://sensible.com/dont-make-me-think/

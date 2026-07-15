---
name: provision-cicd
description: Provisiona a esteira CI/CD (build, test, scan de segurança, deploy) e publica a aplicação gerada, disponibilizando o link local. Use na fase de entrega (agente 11).
---

# provision-cicd

Monta o **CI/CD** e **publica** a aplicação gerada.

## Quando usar
- Após QA (10) aprovar.

## Procedimento
1. Gerar `app/ci.yml` (build → test → scan → deploy staging→prod) e `app/Dockerfile`.
2. Executar scans de segurança (SAST, dependências, segredos).
3. Publicar no portal de Consumo:
   - `app_url` → `/apps/<id>/` (runtime sob demanda + proxy same-origin)
   - `source_url` → `/api/projects/<id>/source.zip` (`<Nome-do-Projeto>.zip`)
   - `docs_url` → `/api/projects/<id>/docs` (hub técnica + guias)
4. Registrar o artefato `deploy`.

## Saída
- Pipeline + app publicado e link disponibilizado ao Portal de Consumo.
- Detalhes do runtime: `docs/consumo-runtime.md`.

# Navegação & UX — Fábrica de Software com Agentes (agente_cv)

## Mapa de telas
1. **Submissão** — enviar business case, esboços, restrições
2. **Acompanhamento** — pipeline dos 12 agentes em tempo real
3. **Consumo** — app publicada, código-fonte, documentação
4. **FinOps** — tokens e custo por projeto

## Jornada do usuário
| # | Tela | Objetivo do usuário | Interações | Feedback |
|---|------|---------------------|------------|----------|
| 1 | Submissão | Enviar demanda | drag-drop arquivos, texto, checkbox corte automático | confirmação + `project_id` |
| 2 | Acompanhamento | Ver progresso | informar ID, polling de estágios | barra de progresso, scorecards, complementos |
| 3 | Consumo | Usar entrega | abrir app, baixar source, ver docs | links ativos quando `delivered` |
| 4 | FinOps | Controlar custo | visualizar tokens/$ por projeto | ticker animado no header |

## Fluxos
- **Feliz:** submissão → Intake aprova → pipeline completa → Consumo com URL
- **Erro:** Intake reprova → lacunas + complementos por critério → resubmissão ou decisão manual
- **Erro:** agente falha → estágio marcado com erro no Acompanhamento

## Princípios de usabilidade
- Feedback imediato (tokens, status, scorecards)
- Prevenção de erro (validação mínima na submissão)
- Consistência visual (tabs, cards, blur-fade)

## Referências de esboço
- `input/business-case/*`, `input/interface/*`, `input/constraints/*`

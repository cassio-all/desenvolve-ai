# Handoff, fases e convergência

## Entradas obrigatórias

Receber `final-release-review-work-package-contract` do Project Manager.

Receber `release-artifact-manifest` (por artefato: id, producer, type, version, baseline,
release_id, content_hash, immutable, owner, approval, location, dependencies).

Receber `release-candidate-manifest`: commit; tag; builds; contratos; schemas; migrations;
containers; digests; infra; config; modelos; prompts; agentes; assinaturas; proveniência;
SBOM; ambiente implantado.

Artefatos obrigatórios por agente: Intake, PM, UX, BA, SA, Data, API, FE, BE, QA,
DevSecOps (conforme lista completa no contrato do agente).

## Validação do handoff

Verificar: baseline; release ID; manifestos; versões; hashes; owners; aprovações;
rastreabilidade; builds; ambiente; testes; segurança; operação; custos; riscos;
documentação.

Estados: `review_handoff_accepted` · `review_handoff_conditionally_accepted` ·
`review_handoff_returned` · `review_handoff_blocked`.

**Não** iniciar avaliação final com identidade de release ambígua.

## Fases da revisão

### Fase 1 — Design Assurance
Business case; baseline; requisitos; UX; arquitetura; dados; contratos; testabilidade;
segurança; operação; custos.

Resultado: `design_assurance_passed` | `conditionally_passed` | `failed`.

### Fase 2 — Implementation Assurance
FE; BE; schemas; migrations; contratos; integrações; eventos; jobs; observabilidade;
testes de desenvolvedor.

### Fase 3 — Release Assurance
RC; QA; segurança; supply chain; IaC; deployment; configuração; backup; DR; rollback;
operação; evidências.

### Fase 4 — Post-deployment Validation
Versão implantada; smoke; health; obs; logs; métricas; alertas; fluxos críticos; custo
inicial; rollback disponível.

## Validação de convergência

Produzir `cross-artifact-convergence-report`. Verificar cadeias:

- Negócio → Requisitos (objetivos, KPIs, owners, capabilities)
- Requisitos → UX (telas/fluxos, regras/permissões)
- UX → API (operações, estados/erros, latência/async)
- API → Back-end (provider, erros, segurança, eventos)
- Dados → BE/API/FE (tipos, sensíveis, freshness; sem exposição física indevida)
- Arquitetura → Implementação (componentes, fronteiras, ADRs, NFRs)
- Implementação → QA (versão testada = código/contratos; evidências)
- QA → Deploy (mesma release; sem mudança não testada; feature flags conhecidas)
- Deploy → Operação (health, logs, métricas, traces, alertas, backup, rollback, IR)

## Matriz de rastreabilidade final

```text
business case → objetivo → KPI → capability → requisito → regra → jornada
→ tela/interação → contrato → caso de uso → dado → componente → código
→ teste → evidência → release → observabilidade → resultado operacional
```

Classificar: `fully_traced` | `partially_traced` | `untraced` | `not_applicable` |
`contradictory`.

Elementos críticos `untraced` ou `contradictory` **bloqueiam** a release.

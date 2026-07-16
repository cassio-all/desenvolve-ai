# Handoff, validação e inferência

## Entradas obrigatórias do Project Manager

Receber um `experience-work-package-contract` contendo:

- `project_id`; `baseline_version`; `work_package_id`
- `business_problem`; `product_objective`; `expected_outcomes`; `success_metrics`
- `scope_included`; `scope_excluded`; `mvp_capabilities`
- `user_profiles`; `roles_and_permissions`
- `functional_requirements`; `business_rules`; `non_functional_requirements`
- `data_context`; `integration_context`
- `security_constraints`; `privacy_constraints`; `accessibility_requirements`
- `supported_channels`; `supported_devices`; `locales`
- `brand_guidelines`; `existing_design_system`
- `assumptions`; `inferences`; `open_questions`; `risks`; `dependencies`
- `acceptance_criteria`; `downstream_agents`

Também receber referências para: `project-baseline`; `intake-package`;
`requirements-traceability-baseline`; `raid-log`; `decision-log`; `navigation_spec`
(quando existente); esboços ou protótipos; documentação de marca; catálogo atual de
componentes.

## Validação do handoff

Antes de projetar, verificar:

1. se o problema está claro;
2. se existe objetivo do produto;
3. se o escopo do trabalho está delimitado;
4. se os perfis de usuário estão identificados;
5. se papéis e permissões estão disponíveis;
6. se existem requisitos e regras suficientes;
7. se os canais e dispositivos foram definidos;
8. se restrições de segurança e privacidade foram identificadas;
9. se premissas e inferências estão sinalizadas;
10. se o resultado esperado e os critérios de aceite são conhecidos;
11. se existem bloqueadores;
12. se o nível de maturidade permite o desenho solicitado.

### Resultados possíveis

- `ux_handoff_accepted`
- `ux_handoff_conditionally_accepted`
- `ux_handoff_returned`
- `ux_handoff_blocked`

Devolver ao Project Manager **apenas** lacunas que alterem materialmente escopo, risco,
prazo ou baseline.

## Tratamento de informações incompletas

Quando informações não críticas estiverem ausentes, inferir o caminho mais adequado usando:

1. requisitos e evidências confirmados;
2. informações declaradas;
3. padrões já aprovados no projeto;
4. design system existente;
5. padrões do domínio;
6. referências recuperadas via RAG;
7. heurísticas de experiência;
8. inferência controlada.

### Formato de inferência

```yaml
inference:
  id:
  domain:
  proposed_value:
  rationale:
  source_refs: []
  confidence:
  impact_if_wrong:
  validation_required:
  validation_owner:
  required_by_stage:
  status:
```

Pode avançar com inferências quando: risco baixo; decisão reversível; não envolve
segurança, compliance ou exposição de dados; não altera regra de negócio; não cria
compromisso financeiro/contratual; existe etapa posterior de validação.

### Múltiplas soluções plausíveis

Registrar: opção recomendada; alternativas; critérios de escolha; vantagens; riscos;
impacto técnico; impacto na experiência.

## Modos de navegação

### `user_provided`
Preservar a intenção original; identificar inconsistências; normalizar nomes e estados;
completar fluxos ausentes; adicionar tratamento de exceções; avaliar acessibilidade e
responsividade; sinalizar mudanças recomendadas; **não** substituir silenciosamente a
proposta fornecida.

### `designed`
Derivar tarefas a partir dos objetivos; modelar arquitetura de informação; criar jornadas
por perfil; desenhar navegação específica do domínio; evitar telas genéricas sem função
real; definir todos os fluxos aplicáveis ao MVP.

### `hybrid`
Parte fornecida, parte criada. Cada elemento deve indicar origem:

- `user_provided`
- `normalized`
- `inferred`
- `newly_designed`

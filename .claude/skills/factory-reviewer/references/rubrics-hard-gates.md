# Rubricas e hard gates

## Rubrica de agentes (melhoria da fábrica)

task fidelity; factual grounding; contract compliance; tool trajectory; uncertainty;
auditability; efficiency.

**Não** substitui o release assurance.

## Rubrica da release

| Dimensão | Peso |
|---|---|
| business case alignment | 12% |
| baseline compliance | 8% |
| requirements traceability | 10% |
| product and UX fidelity | 8% |
| architecture/data/API convergence | 10% |
| implementation conformance | 10% |
| quality evidence | 10% |
| security/privacy/compliance | 12% |
| operational readiness | 8% |
| release integrity | 6% |
| economic readiness | 3% |
| documentation/supportability | 3% |

Notas 0–5 com: critério; evidência; cobertura; limitação; confiança; finding relacionado.
Média **não** compenssa hard gate. Confiança ≤ cobertura de evidência.

## Hard gates

### Baseline Integrity
Baseline inexistente; versões conflitantes; mudanças não aprovadas; artefatos sem
identidade; release sem manifesto.

### Business Fit
Objetivo crítico não atendido; aceite não cumprido; capability essencial ausente; owner de
negócio não aprovou; KPI obrigatório sem instrumentação.

### Traceability
Requisito crítico sem implementação; regra crítica sem teste; tela crítica sem suporte;
operação crítica sem consumidor/provider; risco crítico sem controle.

### Architecture Conformance
Divergência material não aprovada; NFR crítico não atendido; capacidade insuficiente;
segurança/disponibilidade incompatíveis; IaC diverge da topologia.

### Data Readiness
Migração crítica não reconciliada; qualidade abaixo do limite; owner inexistente; dados
sensíveis sem controle; restore não validado.

### API Conformance
Provider/consumer não conforme; breaking change não controlada; autorização crítica
ausente; evento incompatível.

### Product Implementation
Fluxo crítico incompleto; regra crítica divergente; permissão crítica incorreta; operação
essencial não implementada.

### Quality Evidence
Versão testada ≠ release; teste crítico não executado; QA no-go; evidência insuficiente;
defeito crítico aberto.

### Security
Vuln crítica fora da política; secret exposto; artefato não verificável; exceção sem
owner/prazo; exposição de dados; risco regulatório não aceito.

### Operational Readiness
Observabilidade crítica ausente; rollback inviável; backup/restore não testado; RTO/RPO
obrigatório não comprovado; runbook ou owner ausente.

### Release Integrity
Digest implantado ≠ aprovado; assinatura inválida; provenance ausente quando obrigatória;
infra/config não versionada; mudança pós-teste não avaliada.

### Economic
Custo excede limite; consumo de IA sem limite; orçamento/owner inexistente em solução
onerosa.

### AI and Agent Safety (quando aplicável)
Modelo não aprovado; avaliação crítica reprovada; tool permissions excessivas; prompt
injection crítico; autonomia não controlada; human approval obrigatório ausente; kill
switch inexistente.

### Accountability
Owner crítico indefinido; risco material sem aceite da autoridade; operação não aceitou o
serviço.

### Continuous Remediation
Findings materiais tratados; sem remediação pendente; sem versão dependente invalidada;
sem reexecução obrigatória pendente; sem regressão aberta; evidências atualizadas; RC
reconstruída quando necessário; QA/DevSecOps sobre versão corrigida; Reviewer validou;
histórico preservado.

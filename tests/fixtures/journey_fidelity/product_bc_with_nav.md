# Business Case — Portal de Reembolso de Despesas (ReembolsaJá)

> Fixture de produto **com navegação explícita**. O conteúdo até o marcador
> `<!-- navigation_spec -->` é o `business_case`; o que vem depois é o `navigation_spec`
> (modo `user_provided`). Um helper de teste separa as duas partes por esse marcador.

## Problema / oportunidade
O reembolso de despesas dos colaboradores é feito por e-mail e planilha. Isso gera dor
operacional, retrabalho do financeiro e atraso no pagamento. O impacto é mensurável — 12
dias de ciclo médio e 8% de erro de lançamento — e é prioritário porque afeta a satisfação
dos colaboradores e o fechamento contábil.

## Alinhamento estratégico
Alinhado ao OKR de eficiência do back-office e redução de custo operacional. Mitiga risco
de compliance fiscal e melhora a experiência do colaborador interno.

## Proposta de valor
Um fluxo digital único — da solicitação à aprovação e ao pagamento — diferenciado frente a
e-mail e planilha. Valor: rastreabilidade, velocidade e menos retrabalho.

## Benefícios quantificados
Redução de ciclo de 12 para 3 dias; erro de lançamento abaixo de 2%; economia estimada de
R$ 200 mil/ano em horas de trabalho. Produtividade do financeiro medida por solicitações
processadas por hora.

## Atratividade financeira
CAPEX enxuto para o MVP e OPEX de hospedagem. ROI acima de 100% no primeiro ano, payback em
~6 meses, VPL positivo em 3 anos. Orçamento, margem e TCO considerados.

## Viabilidade operacional e tecnológica
Viável com stack web (API + portal). Integração via API com o ERP financeiro; dados de
colaboradores já existentes. Dependência de SSO mapeada e não bloqueia o MVP.

## Riscos e mitigadores
Riscos: LGPD, segurança de anexos (notas fiscais) e adoção. Mitigação: mascaramento de PII,
controle de acesso por perfil, trilha de auditoria e scan de anexos.

## Plano de execução / roadmap
Fase 1 (MVP, ~8 semanas) — solicitação, aprovação e acompanhamento; Fase 2 — integração
contábil e conciliação. Milestones quinzenais, owner de produto, KPI: ciclo < 3 dias e
adoção ≥ 70% em 60 dias.

## Evidências e premissas
Baseado em dados do financeiro, entrevistas com colaboradores e benchmark de mercado.
Piloto com uma área antes do rollout. Premissas transparentes.

## Personas
- **Colaborador** — abre e acompanha a solicitação de reembolso.
- **Gestor** — aprova ou recusa a solicitação da equipe.
- **Analista financeiro** — processa o pagamento e concilia.
- **Administrador** — configura políticas e limites.

## Entregáveis de software
Aplicação web com telas de solicitação, aprovação e acompanhamento; API REST para
solicitações, colaboradores, aprovações e anexos.

## Critérios de aceite
- Um colaborador abre uma solicitação com anexo e acompanha o status até o pagamento.
- Um gestor aprova/recusa com justificativa; erros de validação têm feedback na tela.

<!-- navigation_spec -->
## Especificação de navegação (navigation_spec)

Telas e fluxo fornecidos pelo solicitante (modo user_provided):

- **Login** — autenticação por SSO. Botão "Entrar".
- **Minhas solicitações** — lista com status; botões "Nova solicitação" e "Abrir".
- **Nova solicitação** — formulário: tipo de despesa, valor, data, anexo (nota fiscal).
  Botões "Voltar", "Salvar rascunho" e "Enviar".
- **Aprovação (gestor)** — lista de pendências; ações "Aprovar" e "Recusar" com justificativa.
- **Acompanhamento** — linha do tempo do status (enviada → aprovada → paga).

Jornada principal:
1. O colaborador faz login e abre "Nova solicitação".
2. Preenche os campos, anexa a nota fiscal e envia.
3. Acompanha o status até a aprovação do gestor e o pagamento.

Erros e exceções: campo obrigatório vazio, anexo inválido, valor acima do limite da política,
usuário sem acesso. Cada erro mostra feedback claro e uma ação de correção.

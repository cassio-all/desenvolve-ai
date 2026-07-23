# Business Case — Plataforma de Agendamento de Consultas (AgendaClin)

## Problema / oportunidade
Hoje o agendamento de consultas da clínica é feito por telefone e planilhas. Isso gera
dor operacional: retrabalho da recepção, filas, faltas (no-show) e perda de horários. O
impacto é mensurável — cerca de 22% de no-show e 3 minutos por telefonema — e há urgência
porque a demanda cresceu e a recepção virou gargalo prioritário.

## Alinhamento estratégico
A iniciativa está alinhada ao OKR de eficiência operacional e crescimento da clínica, com
objetivo de reduzir fricção de atendimento e melhorar a experiência do paciente. Ficar em
planilhas aumenta o risco competitivo frente a clínicas que já digitalizaram o agendamento.

## Proposta de valor
A solução resolve a dor com um fluxo digital único — do agendamento ao acompanhamento —
diferenciado frente a telefone e planilha. Para o paciente: clareza e autonomia; para a
clínica: menos no-show e rastreabilidade; para a recepção: um processo padronizado.

## Benefícios quantificados
Benefícios esperados: redução de no-show de 22% para menos de 10%; produtividade da recepção
com tempo de agendamento de minutos para segundos; economia estimada de R$ 120 mil/ano em
horas de trabalho e horários ociosos recuperados. Qualidade com erro de marcação abaixo de 2%.

## Atratividade financeira
Investimento: CAPEX enxuto para o MVP e OPEX de hospedagem. ROI estimado acima de 120% no
primeiro ano, payback em torno de 7 meses e VPL positivo em 3 anos. Orçamento e TCO
considerados; análise de sensibilidade cobre variação de ±20% no volume de consultas.

## Viabilidade operacional e tecnológica
Viável com stack web (API REST + portal). Os dados de pacientes e profissionais já existem
no domínio; integração via API com o sistema atual. A recepção conhece o processo e a
dependência de SMS/e-mail de lembrete está mapeada e não bloqueia o MVP.

## Riscos e mitigadores
Riscos: LGPD (dados pessoais e de saúde), segurança de acesso e adoção pela recepção.
Mitigação: minimização e mascaramento de PII, controle de acesso por perfil, trilha de
auditoria e campanha de adoção. Contingência de operação assistida no piloto.

## Plano de execução / roadmap
Roadmap em fases: Fase 1 (MVP, ~8 semanas) — agendamento ponta a ponta; Fase 2 —
lembretes automáticos e telemedicina. Milestones quinzenais, owner de produto e KPI de
sucesso: no-show < 10% e adoção ≥ 70% da recepção em 60 dias.

## Evidências e premissas
Premissas baseadas em dados internos da agenda, entrevistas com recepção e pacientes e
benchmark de soluções similares. Piloto planejado com uma unidade antes do rollout. Fontes
e hipóteses transparentes: volume estável e disponibilidade do gateway de SMS no prazo.

## Personas (usuários-alvo)
- **Paciente** — agenda, remarca e acompanha a própria consulta.
- **Recepcionista** — confirma, reagenda e organiza a agenda do dia.
- **Profissional de saúde (médico)** — vê a própria agenda e o histórico do paciente.
- **Administrador da clínica** — configura salas, horários e políticas.

## Jornada principal (fluxo)
1. O paciente faz login e escolhe a especialidade e o profissional.
2. Seleciona um horário disponível na agenda e preenche o motivo da consulta.
3. Confirma o agendamento e recebe o comprovante.
4. Acompanha o status (confirmado, remarcado, concluído) até a consulta.
5. Após o atendimento, a recepção marca a consulta como concluída.

### Fluxo alternativo / exceção
- Se não houver horário na data desejada, o paciente entra em lista de espera.
- Se o pagamento/convênio for recusado, a recepção assume o agendamento manualmente.

### Recuperação de erro
- Se a confirmação por SMS falhar, o sistema reenvia e oferece confirmação por e-mail.

## Entregáveis de software
Aplicação web navegável com telas de login, busca de horários, agendamento, meus
agendamentos e acompanhamento; API REST para consultas, pacientes e agendamentos; painel
administrativo de salas e horários.

## Critérios de aceite
- Um paciente consegue agendar, remarcar e acompanhar uma consulta ponta a ponta.
- A recepção consegue confirmar e reagendar; erros de validação têm feedback claro na tela.
- Acessos são controlados por perfil e dados de saúde não vazam em logs.

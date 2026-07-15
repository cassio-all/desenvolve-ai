"""Rubricas de avaliação do agente de Intake (01).

Dois scorecards de 100 pontos, com pesos, exatamente como especificado:
  1. Relevância do Business Case  (9 critérios, corte 80%)
  2. Navegabilidade / Jornada     (9 critérios, corte 80%)

Cada critério declara `groups`: grupos de sinais (palavras-chave PT/EN). O evaluator
pontua pela fração de grupos presentes no material submetido e gera uma explicação do
motivo, ancorada por uma referência recuperada via RAG (ChromaDB) na coleção indicada.
"""

from __future__ import annotations

from dataclasses import dataclass

# Coleções ChromaDB semeadas a partir dos packs de ingestão (ver scripts/seed_intake_knowledge.py)
COLLECTION_BC = "kb-01-intake-business-case"     # Business Model Generation (Osterwalder)
COLLECTION_UX = "kb-01-intake-ux"                # UX / navegação / jornadas

CUTOFF = 80          # nota de corte (%) para aprovação automática de cada scorecard


@dataclass(frozen=True)
class Criterion:
    id: str
    name: str
    weight: int                       # peso (% do scorecard)
    what: str                         # o que avaliar
    query: str                        # consulta usada para recuperar a referência (RAG)
    groups: tuple[tuple[str, ...], ...]  # grupos de sinais (match por substring)


# --------------------------------------------------------------------------- #
# 1) Relevância do Business Case — 100 pontos                                  #
# --------------------------------------------------------------------------- #
BUSINESS_CASE_CRITERIA: tuple[Criterion, ...] = (
    Criterion(
        "clareza_problema", "Clareza do problema ou oportunidade", 10,
        "O problema é real, relevante, mensurável e prioritário? Há dor e urgência?",
        "definição de problema dor do cliente oportunidade de negócio",
        (("problema", "problem", "dor", "pain", "desafio"),
         ("impacto", "urgência", "urgent", "prioridade", "priority"),
         ("mensuráv", "quantif", "métric", "metric", "número"))),
    Criterion(
        "alinhamento_estrategico", "Alinhamento estratégico", 12,
        "Conectado a objetivos estratégicos, OKRs, crescimento, eficiência, risco?",
        "estratégia business model environment vantagem competitiva",
        (("estratégi", "strategy", "okr", "objetivo estratégic"),
         ("crescimento", "growth", "eficiência", "efficiency", "escala"),
         ("risco", "risk", "competitiv", "vantagem", "experiência do cliente"))),
    Criterion(
        "proposta_valor", "Proposta de valor", 12,
        "Resolve uma dor importante? Valor claro e diferenciado frente a alternativas?",
        "value proposition proposta de valor segmentos de clientes",
        (("valor", "value", "resolve", "soluç", "solution"),
         ("diferenc", "differenti", "único", "vantagem competitiva"),
         ("cliente", "customer", "negócio", "operaç", "sociedade"))),
    Criterion(
        "beneficios_quantificados", "Benefícios quantificados", 15,
        "Ganhos objetivos: receita, redução de custo, produtividade, NPS, tempo, qualidade.",
        "revenue streams cost structure benefícios quantificados",
        (("redução de custo", "cost", "produtividade", "productivity", "economia"),
         ("receita", "revenue", "nps", "qualidade", "tempo", "quality"),
         ("%", "r$", "$", "estimad", "estimate", "número"))),
    Criterion(
        "atratividade_financeira", "Atratividade financeira", 18,
        "ROI, NPV/VPL, IRR/TIR, payback, margem, cash flow, CAPEX, OPEX, TCO, sensibilidade.",
        "evaluating business models cost structure revenue streams retorno financeiro",
        (("roi", "payback", "retorno", "return"),
         ("npv", "vpl", "irr", "tir", "margem", "margin", "cash flow", "fluxo de caixa"),
         ("capex", "opex", "tco", "investimento", "orçamento", "budget"))),
    Criterion(
        "viabilidade_op_tec", "Viabilidade operacional e tecnológica", 10,
        "Implementável com recursos, tecnologia, dados, processos e capacidades disponíveis?",
        "key resources key activities viabilidade operacional tecnológica",
        (("tecnologia", "technology", "stack", "dados", "api", "infra"),
         ("processo", "process", "recurso", "resource", "capacidade", "equipe", "team"),
         ("dependênc", "depend", "integraç", "integration"))),
    Criterion(
        "riscos_mitigadores", "Riscos e mitigadores", 10,
        "Riscos financeiros, regulatórios, técnicos, segurança, dados, adoção — e mitigação?",
        "business model environment risco regulatório compliance adoção",
        (("risco", "risk", "regulat", "complianc", "lgpd", "segurança", "security"),
         ("mitig", "contingên", "plano b", "mitigation"),
         ("jurídic", "reputac", "adoção", "adoption", "privacidade"))),
    Criterion(
        "plano_execucao", "Plano de execução / roadmap", 8,
        "Fases, milestones, owners, governança, cronograma, orçamento, critérios de sucesso?",
        "business model design process roadmap fases milestones",
        (("fase", "phase", "milestone", "roadmap", "cronograma", "timeline"),
         ("owner", "governança", "responsável", "dono", "governance"),
         ("indicador", "kpi", "critério de sucesso", "success criteria"))),
    Criterion(
        "evidencias_premissas", "Evidências e qualidade das premissas", 5,
        "Baseado em dados, benchmarks, piloto, PoC, entrevistas? Premissas transparentes?",
        "customer insights prototyping evidências premissas hipóteses",
        (("dado", "data", "benchmark", "piloto", "pilot", "poc", "prova de conceito"),
         ("entrevista", "pesquisa", "research", "histórico", "hipótese", "assumption"),
         ("transparent", "fonte", "referência", "premissa"))),
)

# --------------------------------------------------------------------------- #
# 2) Navegabilidade / Jornada do usuário — 100 pontos                          #
# --------------------------------------------------------------------------- #
NAVIGABILITY_CRITERIA: tuple[Criterion, ...] = (
    Criterion(
        "clareza_objetivo", "Clareza do objetivo do produto", 15,
        "Dá para entender qual problema resolve e a ação principal do usuário?",
        "clareza do objetivo do produto ação principal do usuário",
        (("problema", "resolve", "objetivo", "ação principal", "main action"),
         ("produto", "aplicaç", "app", "plataforma", "platform"),
         ("tem_navegacao", "fluxo", "jornada", "flow", "journey"))),
    Criterion(
        "clareza_usuario", "Clareza do usuário-alvo", 10,
        "Está claro quem vai usar: cliente, operador, gestor, admin, paciente, aluno?",
        "usuário-alvo persona information architecture público",
        (("usuário", "user", "cliente", "customer", "persona"),
         ("operador", "gestor", "admin", "vendedor", "paciente", "aluno", "manager"),
         ("público", "perfil", "target", "role"))),
    Criterion(
        "jornada_principal", "Jornada principal do usuário", 20,
        "Começo, meio e fim: entrar → escolher → preencher → confirmar → acompanhar?",
        "user journey mapping jornada do usuário etapas touchpoints",
        (("tem_navegacao", "login", "entrar", "início", "start", "acesso"),
         ("escolh", "selecion", "preench", "fill", "choose", "select"),
         ("confirm", "acompanh", "conclu", "finish", "status", "checkout"))),
    Criterion(
        "navegacao_telas", "Navegação entre telas", 15,
        "Dá para entender como o usuário vai de uma tela a outra? Menus, botões, voltar?",
        "navegação entre telas menus botões information architecture",
        (("menu", "botão", "button", "voltar", "próximo", "next", "back"),
         ("tela", "screen", "página", "page", "rota", "route"),
         ("tem_navegacao", "navegaç", "navigation", "link"))),
    Criterion(
        "simplicidade_foco", "Simplicidade e foco", 10,
        "Evita excesso de telas e opções? O usuário entende rápido o que fazer?",
        "don't make me think simplicidade usabilidade foco",
        (("simples", "simple", "foco", "focus", "mínimo", "minimal"),
         ("rápid", "clear", "claro", "intuit", "óbvio"),
         ("poucas telas", "essencial", "reduz", "enxuto", "mvp"))),
    Criterion(
        "viabilidade_mvp", "Viabilidade técnica para MVP", 15,
        "Construível numa primeira versão sem complexidade excessiva? Separa MVP de futuro?",
        "mvp minimum viable product escopo primeira versão",
        (("mvp", "primeira versão", "first version", "viável", "feasible"),
         ("sem complexidade", "simples de construir", "escopo", "scope"),
         ("futur", "fase 2", "backlog", "incremental", "roadmap"))),
    Criterion(
        "dados_necessarios", "Informações e dados necessários", 5,
        "Está claro quais dados aparecem/são preenchidos? Nome, status, preço, documento?",
        "dados necessários campos formulário information architecture",
        (("tem_dados", "dado", "campo", "field", "formulário", "form"),
         ("nome", "status", "preço", "documento", "histórico", "anexo"),
         ("preench", "input", "cadastr", "registro"))),
    Criterion(
        "tratamento_erros", "Tratamento de erros e exceções", 5,
        "Considera erro, campo incompleto, usuário sem acesso, pagamento recusado?",
        "tratamento de erros exceções usabilidade estados de erro",
        (("erro", "error", "exceç", "inválid", "invalid", "falha", "fail"),
         ("campo incompleto", "sem acesso", "recusad", "denied", "permiss"),
         ("validaç", "validation", "feedback"))),
    Criterion(
        "valor_metrica", "Valor de negócio e métrica de sucesso", 5,
        "Está claro como saber se o produto funcionou? Conversão, tempo, satisfação?",
        "métrica de sucesso conversão valor de negócio kpi",
        (("conversão", "conversion", "métrica", "metric", "kpi"),
         ("tempo economizado", "redução de erro", "aumento de vendas", "satisfação", "nps"),
         ("sucesso", "success", "resultado", "outcome"))),
)


def classify_business_case(total: float) -> str:
    if total >= 90:
        return "Excelente"
    if total >= 80:
        return "Bom"
    if total >= 70:
        return "Promissor"
    if total >= 60:
        return "Frágil"
    return "Insuficiente"


def classify_navigability(total: float) -> str:
    if total >= 85:
        return "Ideia muito clara, pronta para virar especificação de MVP"
    if total >= 70:
        return "Boa ideia, precisa organizar melhor fluxo, telas ou prioridades"
    if total >= 50:
        return "Conceito promissor, mas ainda confuso para desenvolvimento"
    return "Ideia insuficiente; precisa redesenhar problema, usuário e jornada"

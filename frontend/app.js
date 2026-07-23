// Portal da Fábrica — cliente do backend. Sessão via cookie (nenhuma chave na interface).
const STAGES = [
  "01-intake", "02-project-manager", "03-uiux", "04-business-analyst",
  "05-solution-architect", "06-data-architect", "07-api-designer",
  "08-frontend-dev", "09-backend-dev", "10-qa-tester", "11-devsecops", "12-reviewer",
];
// Nomes amigáveis das 12 estações (linguagem de valor, não jargão) — usados no stepper,
// na home e no mapa de "Como funciona". Traduzidos via i18n (chave "agent.<id>").
const $ = (s) => document.querySelector(s);
const $$ = (s) => [...document.querySelectorAll(s)];

async function api(path, opts = {}) {
  let res;
  try {
    res = await fetch(path, { credentials: "same-origin", ...opts });
  } catch (err) {
    const msg = (err && err.message) || String(err);
    if (/failed to fetch/i.test(msg)) {
      throw new Error(
        "Não foi possível contactar a API. Abra http://localhost:8000 e confirme que a fábrica está no ar (make up ou make up-infra && make api)."
      );
    }
    throw err;
  }
  if (!res.ok) {
    const detail = (await res.json().catch(() => ({}))).detail || res.statusText;
    // Sessão expirada/ausente numa rota protegida → volta para a tela de login (ADR-004).
    // As próprias rotas /api/auth/* tratam o 401 localmente (não redirecionam).
    if (res.status === 401 && !path.startsWith("/api/auth/")) handleUnauthorized();
    const err = new Error(detail);
    err.status = res.status;
    throw err;
  }
  return res.headers.get("content-type")?.includes("json") ? res.json() : res.text();
}

// ---- Sessão do portal (ADR-004): login obrigatório, sessão por cookie httpOnly ----
let _authed = false;
let _mode = null;   // "offline" | "online" | "unavailable" — reaplicado na troca de idioma

async function bootstrap() {
  try {
    const info = await api("/api/bootstrap");
    _mode = info.offline ? "offline" : "online";
    $("#modeTag").textContent = t("mode." + _mode);
    if (info.authenticated && info.user) setAuthed(info.user);
    else setAnon();
    return info;
  } catch {
    _mode = "unavailable";
    $("#modeTag").textContent = t("mode." + _mode);
    setAnon();
    return null;
  }
}

/** Marca a sessão como autenticada: mostra o portal, o slot de usuário e inicia o polling. */
let _isAdmin = false;

function setAuthed(user) {
  _authed = true;
  _isAdmin = user.role === "admin";
  document.body.classList.remove("is-anon");
  document.body.classList.add("is-authed");
  document.body.classList.toggle("is-admin", _isAdmin);
  $("#userName").textContent = user.display_name || user.email;
  $("#userRole").textContent = _isAdmin ? "admin" : "";
  $("#userSlot").hidden = false;
  startPolling();
}

/** Marca a sessão como anônima: mostra a tela de login, esconde o portal e para o polling. */
function setAnon() {
  _authed = false;
  _isAdmin = false;
  document.body.classList.remove("is-authed", "is-admin");
  document.body.classList.add("is-anon");
  $("#userSlot").hidden = true;
  stopPolling();
}

/** Chamado quando uma rota protegida devolve 401 (sessão expirou). */
function handleUnauthorized() {
  if (!_authed) return;
  setAnon();
  showAuthError("loginError", t("auth.err.expired"));
}

function showAuthError(id, msg) {
  const el = $("#" + id);
  if (!el) return;
  el.textContent = msg;
  el.hidden = !msg;
}

// Respeita a preferência do usuário por menos movimento (desliga número animado + confete).
const prefersReducedMotion = () =>
  window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;

// ---- Number ticker (anima a contagem de tokens/custo) ----
function animateNumber(el, to, decimals = 0) {
  const from = parseFloat(el.dataset.v || "0");
  if (from === to) return;
  el.dataset.v = to;
  if (prefersReducedMotion()) {
    el.textContent = decimals ? to.toFixed(decimals) : Math.round(to).toLocaleString("pt-BR");
    return;
  }
  const start = performance.now(), dur = 600;
  const step = (t) => {
    const p = Math.min(1, (t - start) / dur);
    const eased = 1 - Math.pow(1 - p, 3);
    const val = from + (to - from) * eased;
    el.textContent = decimals ? val.toFixed(decimals) : Math.round(val).toLocaleString("pt-BR");
    if (p < 1) requestAnimationFrame(step);
  };
  requestAnimationFrame(step);
}

// ============================================================================
// Router por perfil: Usuário (#/app/*) e Administrador (#/admin/*).
// Cada rota mapeia para um painel existente (#submit/#track/#consume/#monitoring/#admin/
// #users/#help/#config). RBAC já é enforçado no backend; aqui há guard de navegação.
// ============================================================================
const ROUTES = {
  "app/projects":   { panel: "home",         admin: false, ctx: "projects" },
  "app/submit":     { panel: "submit",       admin: false, ctx: "submit" },
  "app/track":      { panel: "track",        admin: false, ctx: "track" },
  "app/pipeline":   { panel: "pipeline",     admin: false, ctx: "projects" },
  "app/consume":    { panel: "consume",      admin: false, ctx: "consume" },
  "app/inbox":      { panel: "track",        admin: false, ctx: "inbox", filter: "pending" },
  "app/help":       { panel: "help",         admin: false, ctx: null },
  "admin/ops":      { panel: "ops",          admin: true,  ctx: "ops" },
  "admin/projects": { panel: "adminProjects", admin: true, ctx: "adminprojects" },
  "admin/quality":  { panel: "quality",      admin: true,  ctx: null },
  "admin/finops":   { panel: "monitoring",   admin: true,  ctx: "finops" },
  "admin/showcase": { panel: "consume",      admin: true,  ctx: "consume", curate: true },
  "admin/rag":      { panel: "admin",        admin: true,  ctx: "rag" },
  "admin/audit":    { panel: "adminAudit",   admin: true,  ctx: null },
  "admin/users":    { panel: "users",        admin: true,  ctx: null },
  "admin/config":   { panel: "config",       admin: true,  ctx: null },
};
const DEFAULT_ROUTE = () => (_isAdmin ? "admin/ops" : "app/projects");
// Deep-links antigos → rotas novas.
const LEGACY = { submit: "app/submit", track: "app/track", consume: "app/consume",
  monitoring: "admin/finops", finops: "admin/finops", admin: "admin/rag", users: "admin/users" };

// "Nova submissão" NÃO fica no lateral — só no menu superior (topbar/ctx-tabs).
// Rótulos via i18n (key) — resolvidos em renderSidebar() a cada render/troca de idioma.
const USER_MENU = [
  { route: "app/projects", ico: "🏠", key: "menu.projects" },
  { route: "app/track",    ico: "📊", key: "menu.track" },
  { route: "app/consume",  ico: "📦", key: "menu.consume" },
  { route: "app/inbox",    ico: "🔔", key: "menu.inbox", badge: true },
  { route: "app/help",     ico: "❔", key: "menu.help" },
];
const ADMIN_MENU = [
  { groupKey: "menu.group.operation" },
  { route: "admin/ops",      ico: "🧭", key: "menu.ops", badge: true },
  { route: "admin/projects", ico: "🗂", key: "menu.adminProjects" },
  { route: "admin/quality",  ico: "✅", key: "menu.quality" },
  { groupKey: "menu.group.platform" },
  { route: "admin/finops",   ico: "📈", key: "menu.finops" },
  { route: "admin/showcase", ico: "🖼", key: "menu.showcase" },
  { route: "admin/rag",      ico: "🧠", key: "menu.rag" },
  { route: "admin/audit",    ico: "📜", key: "menu.audit" },
  { groupKey: "menu.group.management" },
  { route: "admin/users",    ico: "👥", key: "menu.users" },
  { route: "admin/config",   ico: "⚙️", key: "menu.config" },
];

let _route = null;         // rota ativa (ex.: "app/track")
let _routeFilter = null;    // filtro da rota (ex.: "pending")
let _inboxFilter = "all";   // sub-filtro de Pendências: all|awaiting_decision|needs_input
let _adminProjView = "user";// visão de Projetos (admin): user|status|cost
let _consumeView = "showcase"; // Consumo (usuário): showcase|downloads

function parseHash() {
  const h = location.hash.replace(/^#\/?/, "");
  if (!h) return null;
  if (LEGACY[h]) return LEGACY[h];                // #track etc.
  const key = h.split("/").slice(0, 2).join("/"); // #/app/track/:id → app/track
  return ROUTES[key] ? key : null;
}

// Aplica a rota atual: guard de perfil, mostra o painel, atualiza sidebar/abas, carrega dados.
function applyRoute() {
  if (!_authed) return;
  let route = parseHash() || DEFAULT_ROUTE();
  let cfg = ROUTES[route];
  // Guard: rota admin para não-admin → volta para a home do usuário com aviso.
  if (cfg.admin && !_isAdmin) {
    route = DEFAULT_ROUTE();
    cfg = ROUTES[route];
    _guardMsg = "Área restrita a administradores.";
  }
  _route = route;
  _routeFilter = cfg.filter || null;
  // Normaliza a URL para a rota canônica (deep-link antigo/guard/vazio → #/perfil/area).
  const wanted = "#/" + route;
  if (location.hash !== wanted) history.replaceState(null, "", wanted);
  $$(".panel").forEach((p) => p.classList.toggle("active", p.id === cfg.panel));
  document.body.classList.toggle("curate-on", !!cfg.curate);
  renderSidebar();
  renderCtxTabs();
  closeDrawer();
  refreshActive();
  if (_guardMsg) { _toast(_guardMsg); _guardMsg = ""; }
}
let _guardMsg = "";

let _toastTimer = null;
function _toast(msg) {
  let el = document.getElementById("toast");
  if (!el) { el = document.createElement("div"); el.id = "toast"; el.className = "toast";
    document.body.appendChild(el); }
  el.textContent = msg;
  el.classList.add("show");
  clearTimeout(_toastTimer);
  _toastTimer = setTimeout(() => el.classList.remove("show"), 3200);
}

function navigate(route) {
  const hash = "#/" + route;
  if (location.hash === hash) applyRoute();
  else location.hash = hash;   // dispara hashchange → applyRoute
}

function currentMenu() { return _isAdmin ? ADMIN_MENU : USER_MENU; }

function renderSidebar() {
  $("#sideNav").innerHTML = currentMenu().map((it) => {
    if (it.groupKey) return `<div class="nav-group">${_esc(t(it.groupKey))}</div>`;
    const active = it.route === _route ? " active" : "";
    const badge = it.badge
      ? `<span class="nav-badge" data-badge="${it.route}">0</span>` : "";
    return `<button class="nav-item${active}" data-route="${it.route}"${it.disabled ? " disabled" : ""}>`
      + `<span class="nav-ico">${it.ico}</span><span class="nav-label">${_esc(t(it.key))}</span>${badge}</button>`;
  }).join("");
  updatePendingBadge();
}

// Abas/opções contextuais da barra superior conforme a área ativa e o perfil.
function _ctxTab(label, attr, val, active) {
  return `<button class="ctx-tab${active ? " active" : ""}" role="tab" ${attr}="${val}"`
    + `${active ? ' aria-selected="true"' : ""}>${label}</button>`;
}
function renderCtxTabs() {
  const cfg = ROUTES[_route] || {};
  const parts = [];
  if (!_isAdmin) parts.push(`<button class="ctx-tab ctx-action" data-nav="app/submit">${t("ctx.newSubmission")}</button>`);
  const sep = () => parts.push(`<span class="ctx-sep"></span>`);
  const ctx = cfg.ctx;
  if (ctx === "finops") {
    sep();
    parts.push(_ctxTab(t("ctx.global"), "data-fin", "global"), _ctxTab(t("ctx.byProject"), "data-fin", "project"),
      _ctxTab(t("ctx.byAgent"), "data-fin", "agent"));
  } else if (ctx === "rag") {
    sep();
    parts.push(_ctxTab(t("ctx.collection"), "data-rag", "collection"), _ctxTab(t("ctx.search"), "data-rag", "search"),
      _ctxTab(t("ctx.ingest"), "data-rag", "ingest"));
  } else if (ctx === "adminprojects") {
    sep();
    parts.push(_ctxTab(t("ctx.byUser"), "data-projview", "user", _adminProjView === "user"),
      _ctxTab(t("ctx.byStatus"), "data-projview", "status", _adminProjView === "status"),
      _ctxTab(t("ctx.byCost"), "data-projview", "cost", _adminProjView === "cost"));
  } else if (ctx === "ops") {
    sep();
    parts.push(_ctxTab(t("ctx.cost"), "data-nav", "admin/finops"), _ctxTab(t("ctx.audit"), "data-nav", "admin/audit"),
      _ctxTab(t("ctx.quality"), "data-nav", "admin/quality"));
  } else if (ctx === "consume" && !_isAdmin) {
    sep();
    parts.push(_ctxTab(t("ctx.showcase"), "data-consume", "showcase", _consumeView === "showcase"),
      _ctxTab(t("ctx.myDownloads"), "data-consume", "downloads", _consumeView === "downloads"));
  } else if (ctx === "inbox") {
    sep();
    parts.push(_ctxTab(t("ctx.all"), "data-inbox", "all", _inboxFilter === "all"),
      _ctxTab(t("ctx.awaitingDecision"), "data-inbox", "awaiting_decision", _inboxFilter === "awaiting_decision"),
      _ctxTab(t("ctx.needsInput"), "data-inbox", "needs_input", _inboxFilter === "needs_input"));
  } else if (ctx === "projects" && !_isAdmin) {
    // Home / Pipeline: navegação entre visões do usuário.
    sep();
    parts.push(_ctxTab(t("ctx.overview"), "data-nav", "app/projects", _route === "app/projects"),
      _ctxTab(t("ctx.pipeline"), "data-nav", "app/pipeline", _route === "app/pipeline"),
      _ctxTab(t("ctx.history"), "data-nav", "app/track", _route === "app/track"));
  } else if (ctx === "track") {
    // Acompanhamento: rolar até a seção do detalhe (scroll-to-section).
    sep();
    parts.push(_ctxTab(t("ctx.overview"), "data-proj", "overview"), _ctxTab(t("ctx.pipeline"), "data-proj", "pipeline"),
      _ctxTab(t("ctx.artifacts"), "data-proj", "artifacts"), _ctxTab(t("ctx.decisions"), "data-proj", "decisions"),
      _ctxTab(t("ctx.cost"), "data-proj", "cost"));
  }
  $("#ctxTabs").innerHTML = parts.join("");
}

// Badge de pendências: nº de projetos em blocked/needs_input/awaiting_decision.
async function updatePendingBadge() {
  try {
    const projects = await api("/api/projects");
    const pend = (projects || []).filter((p) => {
      const s = (p.status || "").toLowerCase();
      return s === "blocked" || s === "needs_input" || s === "awaiting_decision";
    }).length;
    $$("[data-badge]").forEach((b) => {
      b.textContent = pend;
      b.classList.toggle("on", pend > 0);
      b.hidden = pend === 0;                 // badge some quando não há pendências
    });
  } catch { /* silencioso */ }
}

// Rola até a seção do detalhe do projeto cujo título casa com a palavra-chave (best-effort).
function _scrollToSection(kind) {
  const map = { pipeline: ["pipeline", "estágio", "agente"], overview: ["visão", "scorecard", "avaliação", "intake"],
    artifacts: ["artefato", "entregá", "código", "documenta"], decisions: ["decis", "complement", "ação"],
    cost: ["custo", "consumo", "finops", "token"], audit: ["auditoria", "trilha", "evento"] };
  const keys = map[kind] || [kind];
  const detail = $("#projectDetail");
  if (!detail) return;
  const els = [...detail.querySelectorAll("h2,h3,h4,.section-title,summary,b")];
  const hit = els.find((el) => keys.some((k) => (el.textContent || "").toLowerCase().includes(k)));
  (hit || detail).scrollIntoView({ behavior: "smooth", block: "start" });
}

// Delegação de cliques do shell (sidebar, abas contextuais, drawer).
document.addEventListener("click", (e) => {
  const item = e.target.closest("[data-route]");
  if (item && !item.disabled) { navigate(item.dataset.route); return; }
  const nav = e.target.closest("[data-nav]");
  if (nav) { navigate(nav.dataset.nav); return; }
  const openT = e.target.closest("[data-open-track]");
  if (openT) { selectedId = openT.dataset.openTrack; navigate("app/track"); return; }
  const fin = e.target.closest("[data-fin]");
  if (fin) {
    $$("[data-fin]").forEach((b) => b.classList.toggle("active", b === fin));
    if (fin.dataset.fin === "agent") { $("#monAgents")?.scrollIntoView({ behavior: "smooth", block: "start" }); return; }
    const sel = $("#monScope"); if (sel) { sel.value = fin.dataset.fin === "project" ? "project" : "global";
      sel.dispatchEvent(new Event("change")); }
    return;
  }
  const inbox = e.target.closest("[data-inbox]");
  if (inbox) { _inboxFilter = inbox.dataset.inbox; renderCtxTabs(); loadProjects(); return; }
  const pv = e.target.closest("[data-projview]");
  if (pv) { _adminProjView = pv.dataset.projview; renderCtxTabs(); loadAdminProjects(); return; }
  const cons = e.target.closest("[data-consume]");
  if (cons) { _consumeView = cons.dataset.consume; renderCtxTabs(); loadShowcase(); return; }
  const rag = e.target.closest("[data-rag]");
  if (rag) {
    if (rag.dataset.rag === "search") $("#admSearch")?.focus();
    else if (rag.dataset.rag === "ingest") $("#admFile")?.click();
    else $("#admCollection")?.focus();
    $$("[data-rag]").forEach((b) => b.classList.toggle("active", b === rag));
    return;
  }
  const proj = e.target.closest("[data-proj]");
  if (proj) { _scrollToSection(proj.dataset.proj);
    $$("[data-proj]").forEach((b) => b.classList.toggle("active", b === proj)); return; }
});

// Drawer (mobile)
function openDrawer() { document.body.classList.add("nav-open"); }
function closeDrawer() { document.body.classList.remove("nav-open"); }
$("#navToggle").addEventListener("click", () =>
  document.body.classList.toggle("nav-open"));
$("#sidebarBackdrop").addEventListener("click", closeDrawer);

// Acessibilidade: ativa por teclado (Enter/Espaço) os cards clicáveis não-nativos (role=button).
document.addEventListener("keydown", (e) => {
  if (e.key !== "Enter" && e.key !== " ") return;
  const t = e.target;
  if (t && t.getAttribute && t.getAttribute("role") === "button" && t.tagName !== "BUTTON") {
    e.preventDefault();
    t.click();
  }
});

// Compat: applyHashTab (chamado no boot/auth) redireciona para o router novo.
function applyHashTab() { applyRoute(); }

// ---- Dropzones (drag & drop + seleção) ----
const filesByCat = { business_case_files: [], interface_files: [], constraint_files: [] };
$$(".dropzone").forEach((dz) => {
  const cat = dz.dataset.cat;
  const input = dz.querySelector("input[type=file]");
  const addFiles = (list) => {
    for (const f of list) if (!filesByCat[cat].some((x) => x.name === f.name && x.size === f.size))
      filesByCat[cat].push(f);
    renderChips(dz, cat);
  };
  input.addEventListener("change", () => addFiles(input.files));
  dz.addEventListener("dragover", (e) => { e.preventDefault(); dz.classList.add("dragover"); });
  dz.addEventListener("dragleave", () => dz.classList.remove("dragover"));
  dz.addEventListener("drop", (e) => {
    e.preventDefault(); dz.classList.remove("dragover");
    addFiles(e.dataTransfer.files);
  });
});
function renderChips(dz, cat) {
  const ul = dz.querySelector(".dz-files");
  ul.innerHTML = "";
  filesByCat[cat].forEach((f, i) => {
    const li = document.createElement("li");
    li.innerHTML = `<b>${f.name}</b><span class="rm">✕</span>`;
    li.querySelector(".rm").onclick = (e) => {
      e.preventDefault(); e.stopPropagation();
      filesByCat[cat].splice(i, 1); renderChips(dz, cat);
    };
    ul.appendChild(li);
  });
}

// ---- Submissão (multipart) ----
$("#submitForm").addEventListener("submit", async (e) => {
  e.preventDefault();
  const f = e.target;
  const totalFiles = Object.values(filesByCat).reduce((n, l) => n + l.length, 0);
  if (!f.business_case_text.value.trim() && totalFiles === 0) {
    $("#submitResult").innerHTML =
      `<span class="error">${_esc(t("submit.err.empty"))}</span>`;
    return;
  }
  const fd = new FormData();
  fd.append("business_case_text", f.business_case_text.value);
  fd.append("navigation_spec", f.navigation_spec.value);
  fd.append("references", f.references.value);
  fd.append("auto_cutoff", f.auto_cutoff.checked ? "true" : "false");
  for (const [cat, list] of Object.entries(filesByCat))
    for (const file of list) fd.append(cat, file);

  const btn = f.querySelector(".btn-primary");
  btn.disabled = true; btn.style.opacity = ".7";
  try {
    const r = await api("/api/submissions", { method: "POST", body: fd });
    $("#submitResult").innerHTML =
      `<span class="ok">${t("submit.result.ok.html", { project: _esc(r.project_id) })}</span>`;
    _toast(t("submit.toast"));
    f.reset();
    Object.keys(filesByCat).forEach((c) => (filesByCat[c] = []));
    $$(".dropzone").forEach((dz) => (dz.querySelector(".dz-files").innerHTML = ""));
    setTimeout(() => { navigate("app/track"); }, 900);
  } catch (err) {
    $("#submitResult").innerHTML = `<span class="error">${_esc(t("submit.err.generic", { msg: err.message }))}</span>`;
  } finally {
    btn.disabled = false; btn.style.opacity = "1";
  }
});
// Compat: nomes antigos de aba → rotas do perfil ativo.
function switchTab(name) {
  if (name === "track") return navigate(_isAdmin ? "admin/projects" : "app/track");
  const map = { submit: "app/submit", consume: "app/consume", monitoring: "admin/finops",
    admin: "admin/rag", users: "admin/users" };
  navigate(map[name] || (_isAdmin ? "admin/ops" : "app/projects"));
}

// ---- Medidor de tokens (agregado da fábrica) ----
async function refreshTokenMeter(projects) {
  const list = projects || (await api("/api/projects").catch(() => []));
  let tin = 0, tout = 0, cost = 0, active = false;
  list.forEach((p) => {
    tin += p.tokens_in || 0; tout += p.tokens_out || 0; cost += p.cost_usd || 0;
    if (p.status === "running") active = true;
  });
  animateNumber($("#tmTokens"), tin + tout);
  animateNumber($("#tmCost"), cost, 2);
  $("#tmDot").classList.toggle("live", active);
}

// ---- Acompanhamento ----
let selectedId = null;
// Cache do advice por projeto: chave = updated_at + status. Enquanto o projeto não muda
// de estado, o polling reusa o advice sem rechamar /business-case-advice a cada ciclo.
const adviceCache = new Map();

function renderProjectList(projects) {
  const el = $("#projectList");
  if (!projects.length) { el.innerHTML = `<p class="empty-hint">${_esc(t("empty.noProjects"))}</p>`; return; }
  if (!selectedId) selectedId = projects[0].id;
  el.innerHTML = "";
  projects.forEach((p) => {
    const div = document.createElement("div");
    div.className = "item" + (p.id === selectedId ? " selected" : "");
    const tokens = (p.tokens_in || 0) + (p.tokens_out || 0);
    div.innerHTML =
      `<h3>${p.name}</h3>
       <div class="meta">${p.id} · ${tokens.toLocaleString("pt-BR")} tokens · $${(p.cost_usd || 0).toFixed(4)}</div>
       <div style="margin-top:8px">${statusBadge(p)}</div>`;
    div.onclick = () => { selectedId = p.id; showDetail(p.id); renderProjectList(projects); };
    el.appendChild(div);
  });
}

async function loadProjects() {
  let projects = await api("/api/projects").catch(() => []);
  refreshTokenMeter(projects);
  // Rota Pendências (#/app/inbox): aplica de fato o filtro (bug: antes era ignorado) +
  // sub-filtro das ctx-tabs (Todas / Aguardando decisão / Precisa de input).
  if (_routeFilter === "pending") {
    projects = projects.filter(isPending);
    if (_inboxFilter !== "all") projects = projects.filter((p) => p.status === _inboxFilter);
  }
  // Se o selecionado saiu do conjunto filtrado, reseta a seleção.
  if (selectedId && !projects.some((p) => p.id === selectedId)) selectedId = null;
  renderProjectList(projects);
  if (selectedId) showDetail(selectedId);
  else $("#projectDetail").innerHTML = _routeFilter === "pending"
    ? `<div class="empty">${_esc(t("track.empty.noPending"))}</div>`
    : `<div class="empty">${_esc(t("track.empty.select"))}</div>`;
}

// Projeto com ação pendente do usuário (interrompido pelos agentes).
function isPending(p) {
  const s = (p.status || "").toLowerCase();
  return s === "blocked" || s === "needs_input" || s === "awaiting_decision";
}

// Evita que o auto-refresh apague complementos digitados/carregados e ainda não salvos:
// enquanto o usuário está com foco numa textarea de complemento, ou já alterou seu
// conteúdo em relação ao que está persistido, o painel de detalhe não é re-renderizado.
function hasUnsavedComplementEdits() {
  const rows = document.querySelectorAll(".complement-row");
  for (const row of rows) {
    const ta = row.querySelector(".complement-text");
    if (!ta) continue;
    if (document.activeElement === ta) return true;
    if (ta.dataset.saved !== undefined && ta.value !== ta.dataset.saved) return true;
  }
  return false;
}
function statusLabel(s) {
  const key = "status." + s;
  const val = t(key);
  return val === key ? s : val;   // status desconhecido → mostra o próprio código
}

// Estado de entrega honesto (ADR-005 C5): campo estável exposto pela API.
function deliveryState(p) {
  return p.delivery_state || (p.review && p.review.delivery_state) || null;
}

// Badge do projeto: 'delivered' fiel ao domínio é verde; demonstração estrutural não-fiel
// (scaffold offline) é âmbar e diz "demo", nunca "Go-Live aprovado" como sucesso de produto.
function statusBadge(p) {
  if (p.status === "delivered" && deliveryState(p) === "delivered_demo") {
    return `<span class="badge demo" title="${_esc(t("delivery.demo.hint"))}">`
      + `${_esc(t("delivery.demo"))}</span>`;
  }
  return `<span class="badge ${p.status}">${statusLabel(p.status)}</span>`;
}

// Painel de confirmação humana de domínio (ADR-005 C6): aparece quando a confiança é baixa
// (entidades sem evidência forte ou navegação híbrida). O usuário confirma entidades e o
// happy path sugeridos; a confirmação promove as entidades a canônicas e retoma o pipeline.
function domainConfirmPanel(p) {
  const dc = p.domain_confirmation;
  if (!dc || dc.already_confirmed) return "";
  const ents = (dc.suggested_entities || []).map((e) => e.name).join(", ");
  const happy = (dc.suggested_happy_path || []).join(" → ") || "—";
  const reasons = (dc.reasons || []).map((r) => `<li>${_esc(r)}</li>`).join("");
  return `<div class="confirm-panel">
    <h4>🧩 ${_esc(t("confirm.title"))}</h4>
    <p class="kv">${_esc(t("confirm.hint"))}</p>
    ${reasons ? `<ul class="confirm-reasons">${reasons}</ul>` : ""}
    <label class="confirm-field">${_esc(t("confirm.entities"))}
      <input id="confirmEntities-${p.id}" class="confirm-input" value="${_esc(ents)}"
        placeholder="pedido, cliente, item"></label>
    <div class="kv">${_esc(t("confirm.happy"))}: <b>${_esc(happy)}</b></div>
    <button type="button" class="btn-primary" onclick="confirmDomain('${p.id}')">
      ${_esc(t("confirm.submit"))}</button>
  </div>`;
}

async function confirmDomain(id) {
  const input = document.getElementById(`confirmEntities-${id}`);
  const entities = (input?.value || "").split(",").map((s) => s.trim()).filter(Boolean);
  if (!entities.length) { alert(t("confirm.needEntities")); return; }
  const cur = await api(`/api/projects/${id}`).catch(() => null);
  const happy = (cur && cur.domain_confirmation && cur.domain_confirmation.suggested_happy_path) || [];
  try {
    await api(`/api/projects/${id}/confirm-domain`, {
      method: "POST", headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ entities, happy_path: happy }),
    });
    showDetail(id);
  } catch (err) { alert((err && err.message) || "erro"); }
}
window.confirmDomain = confirmDomain;

// Chip de curadoria (só delivered): indica se o projeto está na vitrine e atalha para a
// aba Consumo. catalog_visible ausente é tratado como visível (default do backend).
function catalogChip(p) {
  if (p.status !== "delivered") return "";
  const inVitrine = p.catalog_visible !== false;
  const chip = inVitrine
    ? '<span class="chip yes">✓ Na vitrine</span>'
    : '<span class="chip no">✕ Oculto</span>';
  return `<div class="kv catalog-kv">${chip}
    <a class="link-mini" href="#consume">Gerenciar na Consumo →</a></div>`;
}

// Assinatura do detalhe já renderizado — usada para NÃO re-renderizar a cada poll de 5s
// (o que fechava seções/scorecards expandidos). Só re-renderiza quando o projeto muda.
let _detailSig = null;
const _lastStatus = {};   // último status conhecido por projeto (detecção de Go-Live)
async function showDetail(id) {
  const el = $("#projectDetail");
  const p = await api(`/api/projects/${id}`).catch(() => null);
  if (!p) { el.innerHTML = '<div class="empty">Selecione um projeto.</div>'; _detailSig = null; return; }
  // Celebração: dispara o modal quando o projeto TRANSICIONA para delivered (não em recarga).
  if (_lastStatus[id] && _lastStatus[id] !== "delivered" && p.status === "delivered") {
    openGoLiveModal(p);
  }
  _lastStatus[id] = p.status;
  // Persistência: mesma id + mesma versão/estado/estágio → mantém o DOM (expansões abertas).
  const sig = `${id}:${p.updated_at || ""}:${p.status}:${p.current_stage || ""}`;
  if (sig === _detailSig && el.dataset.pid === id) return;
  const intake = p.intake;
  let verdict = "";
  if (intake) {
    verdict = intake.is_business_case
      ? `<span class="chip yes">✓ Business case válido</span>`
      : `<span class="chip no">⚠ Business case incompleto</span>`;
    // Origem da navegação: omitida = o Design (03) desenha; fornecida = fluxo do usuário.
    if (intake.navigation_mode === "designed") {
      verdict += ` <span class="chip nav">✎ Navegação desenhada pelo Design</span>`;
    } else if (intake.navigation_mode === "user_provided") {
      verdict += ` <span class="chip nav">→ Navegação fornecida pelo usuário</span>`;
    }
  }
  const ex = intake?.extracted || {};
  const audit = (p.audit || []).slice().reverse().slice(0, 14).map((a) =>
    `<li>${a.agent_id || "sistema"} · ${a.event}${a.model ? " · " + a.model : ""}
      ${a.status ? '· <small>' + a.status + "</small>" : ""}</li>`).join("");
  const tokens = (p.tokens_in || 0) + (p.tokens_out || 0);

  const bcEval = intake?.business_case_evaluation;
  const uxEval = intake?.navigability_evaluation;
  const needsHelp = p.status === "blocked" || p.status === "awaiting_decision"
    || p.status === "needs_input";
  // Advice do especialista em BC (referências fora do texto) + mapa de complements.
  let advice = null;
  let recs = null;
  if (needsHelp) {
    const cacheKey = `${p.updated_at || ""}:${p.status}`;
    const hit = adviceCache.get(id);
    if (hit && hit.key === cacheKey) {
      advice = hit.advice;
      recs = hit.recs;
    } else {
      advice = await api(`/api/projects/${id}/business-case-advice`).catch(() => null);
      if (!advice) {
        recs = await api(`/api/projects/${id}/recommendations`).catch(() => ({
          business_case: {}, navigability: {}, references_by_criterion: {},
        }));
      } else {
        recs = {
          business_case: advice.complements_by_criterion?.business_case || {},
          navigability: advice.complements_by_criterion?.navigability || {},
          references_by_criterion: advice.references_by_criterion || {},
        };
      }
      // Só cacheia quando o advice veio — evita fixar falha transitória e permite retry.
      if (advice) adviceCache.set(id, { key: cacheKey, advice, recs });
    }
  }

  el.innerHTML = `
    <h3>${p.name} ${statusBadge(p)} ${verdict}</h3>
    <div class="kv">${p.id}</div>
    ${intake ? `<div class="kv">Nome sugerido: <b>${intake.suggested_name || "—"}</b> ·
       Business Case <b>${intake.value_score ?? "—"}%</b> · Jornada <b>${intake.clarity_score ?? "—"}%</b>
       · corte ${intake.cutoff ?? 80}% · ${intake.auto_cutoff ? "nota automática" : "decisão do usuário"}</div>` : ""}
    ${pipelineStepper(p)}
    <div class="kv mono">Tokens: ${tokens.toLocaleString("pt-BR")} · Custo: $${(p.cost_usd || 0).toFixed(4)}</div>
    ${catalogChip(p)}
    ${p.status === "delivered"
      ? `<h4 class="detail-h">🎁 Sua entrega</h4>${deliverables(p)}` : ""}
    ${p.block_reason ? `<div class="extract" style="border-color:rgba(251,191,36,.4)">⚠ ${p.block_reason}</div>` : ""}
    ${domainConfirmPanel(p)}
    ${p.status === "awaiting_decision" ? decisionBar(p.id) : ""}
    ${bcEval ? scorecardHtml("Relevância do Business Case", bcEval) : ""}
    ${uxEval?.deferred
      ? `<div class="extract">Navegabilidade <b>adiada ao Design</b>: a navegação não foi
         informada — o fluxo será desenhado pelo agente 03 a partir do business case.</div>`
      : (uxEval ? scorecardHtml("Navegabilidade / Jornada do usuário", uxEval) : "")}
    ${ex.resumo ? `<div class="extract"><b>Extraído do business case:</b><br>${ex.resumo}${ex.palavras ? ` <small>(${ex.palavras} palavras)</small>` : ""}</div>` : ""}
    ${needsHelp && advice ? advicePanel(advice) : ""}
    ${needsHelp ? complementSection(p, bcEval, uxEval, intake?.cutoff ?? 80, recs) : ""}
    <h4 style="margin:16px 0 0;font-size:13px;color:var(--muted)">Trilha de auditoria</h4>
    <ul class="timeline">${audit || "<li>—</li>"}</ul>`;
  el.dataset.pid = id;
  _detailSig = sig;

  // Marca o valor recém-renderizado (vindo do servidor) como "salvo" — usado pelo guard
  // de auto-refresh para não sobrescrever edições/recomendações ainda não persistidas.
  el.querySelectorAll(".complement-row").forEach((row) => {
    const ta = row.querySelector(".complement-text");
    if (ta) ta.dataset.saved = ta.value;
    const rec = recs?.[row.dataset.scorecard]?.[row.dataset.cid];
    if (rec) row.dataset.recommendation = rec;
  });
  wireDeliverableCard(el);   // liga Abrir app / baixar ZIP quando a entrega aparece no detalhe
}

// ---- Modal de celebração no Go-Live ----
function openGoLiveModal(p) {
  const modal = $("#goliveModal");
  if (!modal) return;
  // ADR-005 C5: demo estrutural não é "Go-Live fiel" — copy e celebração honestas.
  const demo = deliveryState(p) === "delivered_demo";
  const titleEl = $("#goliveTitle");
  const emojiEl = modal.querySelector(".golive-emoji");
  if (titleEl) titleEl.textContent = demo ? t("golive.title.demo") : t("golive.title");
  if (emojiEl) emojiEl.textContent = demo ? "🧩" : "🎉";
  $("#goliveSub").innerHTML = demo
    ? `<b>${_esc(p.name || p.id)}</b> ${_esc(t("golive.sub.demo"))}`
    : `<b>${_esc(p.name || p.id)}</b> passou por todas as 12 estações e `
      + "está pronta para uso. Abra a aplicação, baixe o código ou leia a documentação.";
  const act = (label, href, cls) => href
    ? `<a class="btn-primary ${cls || ""}" href="${_esc(href)}" target="_blank" rel="noopener">${label}</a>` : "";
  $("#goliveActions").innerHTML =
    act("🚀 Abrir aplicação", p.app_url) + act("⬇ Baixar código", p.source_url, "ghost")
    + act("📖 Documentação", p.docs_url, "ghost")
    + `<button type="button" class="link-btn" data-golive-close>Continuar aqui</button>`;
  modal.hidden = false;
  $("#goliveClose")?.focus();
  if (!demo && !prefersReducedMotion()) _confetti();
}
function closeGoLiveModal() {
  const modal = $("#goliveModal");
  if (modal) modal.hidden = true;
}
document.addEventListener("click", (e) => {
  if (e.target.closest("#goliveClose,[data-golive-close]")
      || e.target.id === "goliveModal") closeGoLiveModal();
});
document.addEventListener("keydown", (e) => {
  if (e.key === "Escape" && !$("#goliveModal")?.hidden) closeGoLiveModal();
});

// Confete leve em canvas (respeita prefers-reduced-motion no chamador).
function _confetti() {
  const cv = $("#confettiCanvas");
  if (!cv || !cv.getContext) return;
  cv.width = window.innerWidth; cv.height = window.innerHeight;
  const ctx = cv.getContext("2d");
  const colors = ["#7c86ff", "#22d3ee", "#c084fc", "#34d399", "#fbbf24", "#fb7185"];
  const parts = Array.from({ length: 140 }, () => ({
    x: Math.random() * cv.width, y: -20 - Math.random() * cv.height * 0.5,
    r: 4 + Math.random() * 5, c: colors[Math.floor(Math.random() * colors.length)],
    vy: 2 + Math.random() * 3, vx: -1 + Math.random() * 2, a: Math.random() * Math.PI,
  }));
  const t0 = performance.now();
  (function frame(t) {
    ctx.clearRect(0, 0, cv.width, cv.height);
    parts.forEach((p) => {
      p.y += p.vy; p.x += p.vx; p.a += 0.1;
      ctx.fillStyle = p.c;
      ctx.fillRect(p.x, p.y, p.r, p.r * 1.6);
    });
    if (t - t0 < 2600 && !$("#goliveModal")?.hidden) requestAnimationFrame(frame);
    else ctx.clearRect(0, 0, cv.width, cv.height);
  })(t0);
}

// ---- Visão do processo em execução (stepper dos 12 agentes) ----
function stageLabel(s) {
  const key = "agent." + s;
  const val = t(key);
  return val === key ? s.replace(/^\d+-/, "").replace(/-/g, " ") : val;
}

// Trilha de 12 estações com nomes humanos + destaque da estação atual e legenda de progresso.
function pipelineStepper(p) {
  const idx = STAGES.indexOf(p.current_stage);
  const attention = p.status === "blocked" || p.status === "awaiting_decision"
    || p.status === "failed" || p.status === "needs_input";
  const done = p.status === "delivered";
  const doneCount = done ? 12 : Math.max(0, idx);
  const caption = done
    ? t("stepper.delivered")
    : (idx >= 0
        ? t("stepper.current.html", { stage: stageLabel(STAGES[idx]), n: doneCount })
        : t("stepper.waiting"));
  const steps = STAGES.map((s, i) => {
    let cls = "pending";
    if (done) cls = "done";
    else if (i < idx) cls = "done";
    else if (i === idx) cls = attention ? "attention" : "current";
    return `<div class="step ${cls}" title="${stageLabel(s)} (${s})" aria-label="${stageLabel(s)}">
      <span class="step-dot"></span><span class="step-label">${stageLabel(s)}</span>
    </div>`;
  }).join("");
  return `<div class="pipeline-progress">
    <div class="pp-caption ${attention ? "warn" : done ? "ok" : ""}">${caption}</div>
    <div class="stepper" role="list">${steps}</div>
  </div>`;
}

function scoreColor(s) { return s >= 80 ? "var(--ok)" : s >= 60 ? "var(--warn)" : "var(--err)"; }

function scorecardHtml(title, card) {
  const rows = (card.criteria || []).map((c) => {
    const ref = c.reference || {};
    const refTxt = ref.source
      ? `📚 ${ref.source}${ref.author ? " — " + ref.author : ""}${ref.locator ? " · " + ref.locator : ""}`
      : "";
    return `<div class="crit">
      <div class="crit-head">
        <span class="crit-name">${c.name} <small>(${c.weight}%)</small></span>
        <span class="crit-score" style="color:${scoreColor(c.score)}">${c.score}/100</span>
      </div>
      <div class="crit-bar"><div style="width:${c.score}%;background:${scoreColor(c.score)}"></div></div>
      <div class="crit-reason">${c.reason || ""}</div>
      ${refTxt ? `<div class="crit-ref">${refTxt}${c.persisted ? ' <span class="tag-persist">persistido</span>' : ""}</div>` : ""}
    </div>`;
  }).join("");
  const ok = card.approved;
  return `<details class="scorecard" ${ok ? "" : "open"}>
    <summary>
      <span>${title}</span>
      <span class="sc-total" style="color:${scoreColor(card.total)}">${card.total}/100
        <span class="badge ${ok ? "delivered" : "blocked"}">${ok ? "aprovado" : "abaixo do corte"}</span></span>
    </summary>
    <div class="gauge" title="Nota ${card.total}/100 · corte 80%">
      <span class="gauge-fill" style="width:${card.total}%;background:${scoreColor(card.total)}"></span>
      <span class="gauge-mark" aria-hidden="true"></span>
    </div>
    <div class="sc-class">${card.classification || ""}</div>
    ${rows}
  </details>`;
}

function decisionBar(id) {
  return `<div class="decision-bar">
    <span>Nota de corte automática desmarcada — analise os scorecards e decida:</span>
    <div class="decision-actions">
      <button class="link-btn primary" data-action="decision" data-id="${id}" data-approve="true">✓ Aprovar desenvolvimento</button>
      <button class="link-btn" data-action="decision" data-id="${id}" data-approve="false">✕ Rejeitar</button>
    </div>
  </div>`;
}

async function submitDecision(id, approve) {
  const fd = new FormData();
  fd.append("approve", approve ? "true" : "false");
  try {
    await fetch(`/api/projects/${id}/decision`, {
      method: "POST", credentials: "same-origin", body: fd });
    loadProjects();
  } catch (err) {
    alert("Erro ao registrar decisão: " + err.message);
  }
}

// ---- Complementar quesitos abaixo do corte (texto próprio ou recomendação ótima) ----
// As recomendações vêm do advisor de Business Case (proposed_complement) e ficam em
// row.dataset.recommendation — usar/salvar são operações síncronas.
function advicePanel(advice) {
  if (!advice) return "";
  const adapted = (advice.adapted_business_case || "").replace(/</g, "&lt;");
  const nav = (advice.adapted_navigation_spec || "").replace(/</g, "&lt;");
  const benches = (advice.market_benchmarks || []).slice(0, 5).map((b) => {
    const refs = (b.references || []).map(formatRef).filter(Boolean).join(" · ");
    return `<li><span>${b.insight || ""}</span>${refs ? `<div class="advice-ref">${refs}</div>` : ""}</li>`;
  }).join("");
  const allRefs = [];
  for (const s of (advice.criterion_suggestions || [])) {
    for (const r of (s.references || [])) allRefs.push(r);
  }
  return `<div class="advice-panel" data-advice-id="${advice.project_id || ""}">
    <h4>Recomendação automática — texto pronto para submissão</h4>
    <p class="section-sub">${advice.summary || ""}</p>
    <p class="section-sub">O texto abaixo cobre os pontos apontados pelo Intake, com base no
      business case enviado e em benchmarks de soluções similares. Está escrito como se você
      tivesse reescrito o material — pode usar e reenviar direto.</p>
    <details class="advice-adapted" open>
      <summary>Business case reescrito (pronto para envio)</summary>
      <pre class="advice-pre" id="adaptedBcText">${adapted}</pre>
      <div class="complement-actions">
        <button type="button" class="link-btn" data-action="copy-adapted-bc">📋 Copiar business case</button>
      </div>
    </details>
    ${nav ? `<details class="advice-adapted">
      <summary>Navegação / jornada reescrita (pronta para envio)</summary>
      <pre class="advice-pre" id="adaptedNavText">${nav}</pre>
      <button type="button" class="link-btn" data-action="copy-adapted-nav">📋 Copiar navegação</button>
    </details>` : ""}
    ${benches ? `<h5 class="advice-h5">Benchmarks usados na reescrita</h5><ul class="advice-bench">${benches}</ul>` : ""}
    ${refsHtml(allRefs.slice(0, 12))}
    <div class="complement-actions" style="margin-top:12px">
      <button type="button" class="btn-primary" data-action="apply-advice"
        data-id="${advice.project_id}">✨ Usar recomendação automática e reenviar</button>
    </div>
  </div>`;
}

function formatRef(r) {
  if (!r) return "";
  const bits = [r.source, r.author, r.locator].filter(Boolean);
  const kind = r.kind === "benchmark_heuristic" ? " · heurística" : "";
  return bits.length ? `📚 ${bits.join(" — ")}${kind}` : "";
}

function refsHtml(refs) {
  if (!refs || !refs.length) return "";
  const items = refs.map((r) => {
    const head = formatRef(r);
    const snip = r.snippet ? `<div class="advice-snip">${String(r.snippet).replace(/</g, "&lt;")}</div>` : "";
    return `<li>${head}${snip}</li>`;
  }).join("");
  return `<div class="advice-refs"><div class="advice-refs-title">Referências</div><ul>${items}</ul></div>`;
}

function complementSection(p, bcEval, uxEval, cutoff, recs) {
  const weakBc = (bcEval?.criteria || []).filter((c) => c.score < cutoff);
  const weakUx = (uxEval?.criteria || []).filter((c) => c.score < cutoff);
  if (!weakBc.length && !weakUx.length) return "";
  const complements = p.complements || {};
  const refMap = recs?.references_by_criterion || {};
  const row = (scorecard, c) => {
    const saved = complements[scorecard]?.[c.id];
    const savedTag = saved
      ? `<span class="tag-persist">${saved.source === "recommendation" ? "recomendação salva" : "seu texto salvo"}</span>`
      : "";
    const refs = refMap?.[scorecard]?.[c.id] || [];
    return `<div class="complement-row" data-scorecard="${scorecard}" data-cid="${c.id}">
      <div class="complement-head">
        <span>${c.name} <small>(${c.score}/100)</small></span>${savedTag}
      </div>
      <textarea class="complement-text" rows="3"
        placeholder="Escreva um complemento para este critério...">${saved?.text || ""}</textarea>
      ${refsHtml(refs)}
      <div class="complement-actions">
        <button type="button" class="link-btn" data-action="use-recommendation"
          data-id="${p.id}" data-scorecard="${scorecard}" data-cid="${c.id}">💡 Usar recomendação ótima</button>
        <button type="button" class="link-btn primary" data-action="save-complement"
          data-id="${p.id}" data-scorecard="${scorecard}" data-cid="${c.id}">💾 Salvar</button>
      </div>
    </div>`;
  };
  return `<div class="complement-section">
    <h4 style="margin:16px 0 8px;font-size:13px;color:var(--muted)">Ou complementar quesito a quesito</h4>
    <p class="section-sub" style="margin:0 0 10px">Opcional: edite um critério específico. Preferimos a
      <b>recomendação automática completa</b> acima (pronta para submissão). Referências ficam
      fora do texto.</p>
    ${weakBc.map((c) => row("business_case", c)).join("")}
    ${weakUx.map((c) => row("navigability", c)).join("")}
    <button type="button" class="btn-primary" style="margin-top:6px"
      data-action="resubmit" data-id="${p.id}">🔁 Reenviar só com complementos salvos</button>
  </div>`;
}

function useRecommendation(id, scorecard, cid, btn) {
  const row = btn.closest(".complement-row");
  row.querySelector(".complement-text").value = row.dataset.recommendation || "";
}

async function saveComplement(id, scorecard, cid, btn) {
  const row = btn.closest(".complement-row");
  const text = row.querySelector(".complement-text").value.trim();
  if (!text) return;
  const isRecommendation = row.dataset.recommendation === text;
  const fd = new FormData();
  fd.append("scorecard", scorecard); fd.append("criterion_id", cid);
  fd.append("text", text); fd.append("source", isRecommendation ? "recommendation" : "user");
  try {
    await fetch(`/api/projects/${id}/complements`, {
      method: "POST", credentials: "same-origin", body: fd });
    showDetail(id);
  } catch (err) {
    alert("Erro ao salvar complemento: " + err.message);
  }
}

async function resubmitProject(id) {
  const complements = await api(`/api/projects/${id}/complements`).catch(() => ({}));
  const total = Object.values(complements).reduce((n, m) => n + Object.keys(m || {}).length, 0);
  if (!total && !confirm("Nenhum complemento salvo ainda. Reenviar mesmo assim?")) return;
  try {
    await fetch(`/api/projects/${id}/resubmit`, { method: "POST", credentials: "same-origin" });
    loadProjects();
  } catch (err) {
    alert("Erro ao reenviar: " + err.message);
  }
}

// Delegação de eventos (evita handlers inline onclick="...", incompatíveis com CSPs
// estritas): um único listener no container cobre decisão, recomendação, salvar e reenviar.
async function applyAdviceAndResubmit(id) {
  if (!confirm("Substituir o business case e a navegação pela recomendação automática e reenviar para avaliação?")) {
    return;
  }
  try {
    await api(`/api/projects/${id}/apply-advice`, { method: "POST" });
    loadProjects();
  } catch (err) {
    alert("Erro ao aplicar recomendação: " + err.message);
  }
}

$("#projectDetail").addEventListener("click", (e) => {
  const btn = e.target.closest("[data-action]");
  if (!btn) return;
  const { action, id, scorecard, cid, approve } = btn.dataset;
  if (action === "decision") submitDecision(id, approve === "true");
  else if (action === "use-recommendation") useRecommendation(id, scorecard, cid, btn);
  else if (action === "save-complement") saveComplement(id, scorecard, cid, btn);
  else if (action === "resubmit") resubmitProject(id);
  else if (action === "apply-advice") applyAdviceAndResubmit(id);
  else if (action === "copy-adapted-bc" || action === "copy-adapted-nav") {
    const pre = btn.closest(".advice-adapted")?.querySelector(".advice-pre");
    const text = pre?.innerText || "";
    const label = action === "copy-adapted-nav" ? "📋 Copiar navegação" : "📋 Copiar business case";
    if (text) navigator.clipboard?.writeText(text).then(
      () => { btn.textContent = "✓ Copiado"; setTimeout(() => { btn.textContent = label; }, 1500); },
      () => alert("Não foi possível copiar automaticamente — selecione o texto manualmente."),
    );
  }
});

function deliverables(p) {
  const portBadge = p._port
    ? `<span class="port-badge" title="Porta dedicada do backend">porta ${p._port}</span>`
    : "";
  return `<div class="links">
    ${p.app_url ? `<button type="button" class="link-btn primary" data-action="open-app"
      data-id="${p.id}" data-url="${p.app_url}">🚀 Abrir aplicação</button>` : ""}
    ${p.source_url ? `<button type="button" class="link-btn" data-action="download-source"
      data-id="${p.id}" data-name="${p.name || p.id}">📦 Código-fonte</button>` : ""}
    ${p.docs_url ? `<a class="link-btn" href="${p.docs_url}" target="_blank" rel="noopener">📄 Documentação</a>` : ""}
  </div>${portBadge}`;
}

async function openApp(btn) {
  const id = btn.dataset.id;
  const url = btn.dataset.url;
  const label = btn.textContent;
  btn.disabled = true;
  btn.classList.add("busy");
  btn.textContent = "⏳ Subindo…";
  try {
    const info = await api(`/api/projects/${id}/runtime/start`, { method: "POST" });
    const card = btn.closest(".deliverable");
    if (card && info.port) {
      let badge = card.querySelector(".port-badge");
      if (!badge) {
        badge = document.createElement("span");
        badge.className = "port-badge";
        card.appendChild(badge);
      }
      badge.textContent = `porta ${info.port}`;
      badge.title = "Porta dedicada do backend";
    }
    window.open(info.app_url || url, "_blank", "noopener");
  } catch (err) {
    alert("Não foi possível abrir a aplicação: " + (err.message || err));
  } finally {
    btn.disabled = false;
    btn.classList.remove("busy");
    btn.textContent = label;
  }
}

function projectSlug(name, id) {
  const slug = (name || "").trim().replace(/[^A-Za-z0-9]+/g, "-").replace(/^-|-$/g, "").slice(0, 60);
  return slug || id;
}

async function downloadSource(btn) {
  const id = btn.dataset.id;
  const name = btn.dataset.name || id;
  const label = btn.textContent;
  btn.disabled = true;
  btn.classList.add("busy");
  btn.textContent = "⏳ Preparando ZIP…";
  try {
    const res = await fetch(`/api/projects/${id}/source.zip`, { credentials: "same-origin" });
    if (!res.ok) {
      const detail = await res.json().catch(() => ({}));
      throw new Error(detail.detail || res.statusText);
    }
    const cd = res.headers.get("Content-Disposition") || "";
    const m = /filename="?([^"]+)"?/i.exec(cd);
    const filename = m ? m[1] : `${projectSlug(name, id)}.zip`;
    const blob = await res.blob();
    const a = document.createElement("a");
    a.href = URL.createObjectURL(blob);
    a.download = filename;
    document.body.appendChild(a);
    a.click();
    a.remove();
    URL.revokeObjectURL(a.href);
  } catch (err) {
    alert("Não foi possível baixar o código-fonte: " + (err.message || err));
  } finally {
    btn.disabled = false;
    btn.classList.remove("busy");
    btn.textContent = label;
  }
}

// ---- Consumo (vitrine curada + administração) ----
// A vitrine pública vem SEMPRE de GET /api/catalog (curadoria no backend), nunca de um
// filtro client-side sobre /api/projects.
function wireDeliverableCard(d) {
  d.querySelectorAll("[data-action=open-app]").forEach((btn) => {
    btn.addEventListener("click", () => openApp(btn));
  });
  d.querySelectorAll("[data-action=download-source]").forEach((btn) => {
    btn.addEventListener("click", () => downloadSource(btn));
  });
}

// Aba "Meus downloads" (usuário): entregas próprias (delivered) com abrir/ZIP/docs.
async function loadMyDownloads(el) {
  const mine = (await api("/api/projects").catch(() => [])).filter((p) => p.status === "delivered");
  if (!mine.length) {
    el.innerHTML = '<div class="empty-illus"><div class="ei-emoji">📦</div>'
      + '<p class="empty-hint">Você ainda não tem entregas para baixar. Quando um projeto for '
      + 'concluído, o app publicado, o ZIP do código e a documentação aparecem aqui.</p></div>';
    return;
  }
  el.innerHTML = "";
  for (const p of mine) {
    const d = document.createElement("div");
    d.className = "deliverable";
    d.innerHTML = `<h3>${_esc(p.name || p.id)}</h3><div class="meta">${_esc(p.id)}</div>${deliverables(p)}`;
    wireDeliverableCard(d);
    el.appendChild(d);
  }
}

// Zona A — Vitrine (o que o visitante vê).
async function loadShowcase() {
  const el = $("#catalogShowcase");
  if (!el) return;
  if (!_isAdmin && _consumeView === "downloads") return loadMyDownloads(el);
  const items = await api("/api/catalog").catch(() => []);
  if (!items.length) {
    el.innerHTML = `<p class="empty-hint">${_esc(t("consume.empty.showcase"))}</p>`;
    return;
  }
  el.innerHTML = "";
  for (const p of items) {
    try {
      const st = await api(`/api/projects/${p.id}/runtime/status`);
      if (st.port) p._port = st.port;
    } catch { /* ignore */ }
    const d = document.createElement("div");
    d.className = "deliverable";
    const star = p.catalog_featured ? '<span class="feat-badge">★ destaque</span>' : "";
    d.innerHTML = `<h3>${p.name} ${star}</h3><div class="meta">${p.id}</div>${deliverables(p)}`;
    wireDeliverableCard(d);
    el.appendChild(d);
  }
}

// Zona B — Administrar vitrine (curadoria: visível / destaque / ordem).
async function loadCatalogAdmin() {
  const el = $("#catalogAdmin");
  if (!el || el.hidden) return;
  const items = await api("/api/catalog?include_hidden=true").catch(() => []);
  if (!items.length) {
    el.innerHTML = `<p class="empty-hint">${_esc(t("consume.empty.curate"))}</p>`;
    return;
  }
  el.innerHTML = items.map((p) => `
    <div class="cat-row" data-id="${p.id}">
      <div class="cat-row-main"><b>${p.name || p.id}</b><span class="meta">${p.id}</span></div>
      <label class="cat-sw"><input type="checkbox" data-f="visible" ${p.catalog_visible ? "checked" : ""}/> Visível</label>
      <label class="cat-sw"><input type="checkbox" data-f="featured" ${p.catalog_featured ? "checked" : ""}/> ★ Destaque</label>
      <label class="cat-ord">Ordem <input type="number" data-f="order" value="${p.catalog_order || 0}" step="1" /></label>
      <button type="button" class="link-btn primary" data-action="save-catalog" data-id="${p.id}">Salvar</button>
      <span class="cat-msg" aria-live="polite"></span>
    </div>`).join("");
  el.querySelectorAll("[data-action=save-catalog]").forEach((btn) => {
    btn.addEventListener("click", () => saveCatalog(btn));
  });
}

async function saveCatalog(btn) {
  const row = btn.closest(".cat-row");
  const id = btn.dataset.id;
  const body = {
    visible: row.querySelector("[data-f=visible]").checked,
    featured: row.querySelector("[data-f=featured]").checked,
    order: parseInt(row.querySelector("[data-f=order]").value, 10) || 0,
  };
  const msg = row.querySelector(".cat-msg");
  btn.disabled = true;
  msg.textContent = "salvando…";
  try {
    await api(`/api/projects/${id}/catalog`, {
      method: "PATCH",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(body),
    });
    msg.textContent = "✓ salvo";
    await loadShowcase();          // reflete a curadoria na vitrine imediatamente
  } catch (err) {
    msg.textContent = "erro: " + (err.message || err);
  } finally {
    btn.disabled = false;
  }
}

// Compat: o loop e o deep-link chamam loadDeliverables() → agora carrega a vitrine.
async function loadDeliverables() {
  await loadShowcase();
  await loadCatalogAdmin();
}

// A curadoria da vitrine agora é controlada pela ROTA admin/showcase (perfil admin),
// via body.curate-on em refreshActive() — sem toggle solto na aba Consumo.

// ---- Monitoramento (observabilidade de agentes) ----
const numBR = (n) => (n || 0).toLocaleString("pt-BR");
function fmtMetric(m) {
  if (m.value === null || m.value === undefined) return "—";
  if (m.unit === "%") return `${m.value}%`;
  if (m.unit === "USD") return `$${m.value}`;
  if (m.unit === "ms") return `${numBR(Math.round(m.value))} ms`;
  if (m.unit === "/100") return `${m.value}/100`;
  return `${m.value}`;
}
function statCard(v, l, bar) {
  return `<div class="stat"><div class="value">${v}</div><div class="label">${l}</div>${
    bar != null ? `<div class="bar"><div style="width:${Math.min(100, Math.round(bar))}%"></div></div>` : ""}</div>`;
}
function metricCard(m) {
  return `<div class="metric ${m.status}">
    <div class="metric-top"><span class="metric-label">${m.label}</span>
      <span class="mbadge ${m.status}">${m.status}</span></div>
    <div class="metric-value">${fmtMetric(m)}</div>
    <div class="metric-def">${m.definition || ""}</div></div>`;
}

let monWired = false;
function monState() {
  return {
    scope: $("#monScope").value,
    project_id: $("#monProject").value || "",
    period: $("#monPeriod").value,
    liveOnly: $("#monLiveOnly").checked,
  };
}
function wireMonitoring() {
  if (monWired) return;
  monWired = true;
  $("#monScope").addEventListener("change", () => {
    $("#monProjectWrap").hidden = $("#monScope").value !== "project";
    loadMonitoring();
  });
  ["#monProject", "#monPeriod"].forEach((s) => $(s).addEventListener("change", loadMonitoring));
  $("#monLiveOnly").addEventListener("change", loadMonitoring);
}
async function ensureMonProjects() {
  const sel = $("#monProject");
  if (sel.dataset.loaded) return;
  const projects = await api("/api/projects").catch(() => []);
  sel.innerHTML = projects.map((p) => `<option value="${p.id}">${p.name} · ${p.id}</option>`).join("");
  sel.dataset.loaded = "1";
}

async function loadMonitoring() {
  wireMonitoring();
  await ensureMonProjects();
  const st = monState();
  if (st.scope === "project" && !st.project_id) {
    $("#monConsumption").innerHTML = '<p class="empty-hint">Nenhuma solução disponível ainda.</p>';
    $("#monAgents").innerHTML = ""; $("#monDashboard").innerHTML = ""; $("#monCatalog").innerHTML = "";
    return;
  }
  const qs = new URLSearchParams({ scope: st.scope, period: st.period });
  if (st.scope === "project") qs.set("project_id", st.project_id);
  const s = await api(`/api/monitoring/summary?${qs}`).catch(() => null);
  if (!s) { $("#monConsumption").innerHTML = '<p class="empty-hint">Indisponível.</p>'; return; }
  renderConsumption(s.consumption);
  renderAgents(s.consumption.agents);
  renderDashboard(s.dashboard, st.liveOnly);
  await renderCatalog(st.liveOnly);
}

function renderConsumption(c) {
  const cards = [
    statCard(numBR(c.tokens_total), `Tokens (in ${numBR(c.tokens_in)} · out ${numBR(c.tokens_out)})`),
    statCard(`$${c.cost_period.toFixed(4)}`, "Custo no período"),
    statCard(`$${c.cost_today.toFixed(2)}`, `Custo hoje · orçamento $${c.daily_budget}`,
             (c.pct_daily || 0) * 100),
    statCard(`$${c.cost_month.toFixed(2)}`, `Custo no mês · orçamento $${c.monthly_budget}`,
             (c.pct_monthly || 0) * 100),
  ];
  if (c.project_id != null) {
    cards.push(statCard(`${Math.round((c.pct_project || 0) * 100)}%`,
      `Orçamento da solução ($${c.per_project_budget})`, (c.pct_project || 0) * 100));
  }
  $("#monConsumption").innerHTML = cards.join("");
}

function renderAgents(agents) {
  if (!agents || !agents.length) {
    $("#monAgents").innerHTML = '<p class="empty-hint">Sem consumo por agente no período.</p>'; return;
  }
  const rows = agents.map((a) => `<tr>
    <td>${a.label || a.agent_id}</td>
    <td class="num">${numBR(a.tokens_in)}</td>
    <td class="num">${numBR(a.tokens_out)}</td>
    <td class="num">$${(a.cost_usd || 0).toFixed(4)}</td>
    <td class="num">${numBR(a.calls)}</td>
    <td class="num">${a.avg_latency_ms != null ? numBR(Math.round(a.avg_latency_ms)) + " ms" : "—"}</td>
  </tr>`).join("");
  $("#monAgents").innerHTML = `<table class="mon-table">
    <thead><tr><th>Agente</th><th class="num">Tokens in</th><th class="num">out</th>
      <th class="num">Custo</th><th class="num">Chamadas</th><th class="num">Latência méd.</th></tr></thead>
    <tbody>${rows}</tbody></table>`;
}

function renderDashboard(d, liveOnly) {
  let items = [...(d.core || []), ...(d.multiagent || [])];
  if (liveOnly) items = items.filter((m) => m.status === "live");
  $("#monDashboard").innerHTML = items.map(metricCard).join("")
    || '<p class="empty-hint">Nenhuma métrica no filtro atual.</p>';
}

async function renderCatalog(liveOnly) {
  const cat = await api("/api/monitoring/catalog").catch(() => null);
  if (!cat) { $("#monCatalog").innerHTML = ""; return; }
  $("#monCatalog").innerHTML = cat.groups.map((g) => {
    let metrics = g.metrics;
    if (liveOnly) metrics = metrics.filter((m) => m.status === "live");
    if (!metrics.length) return "";
    const chips = metrics.map((m) =>
      `<span class="cat-metric ${m.status}">${m.label}<span class="mbadge ${m.status}">${m.status}</span></span>`).join("");
    return `<details class="cat-group"><summary>${g.group}. ${g.title}
      <span class="cat-count">${metrics.length}</span></summary>
      <div class="cat-metrics">${chips}</div></details>`;
  }).join("");
}

// ---- Administração (CRUD das bases RAG) ----
const admState = { collection: "", q: "", offset: 0, limit: 20, editing: null };
let admWired = false;

function wireAdmin() {
  if (admWired) return;
  admWired = true;
  $("#admCollection").addEventListener("change", () => {
    admState.collection = $("#admCollection").value; admState.offset = 0;
    admState.editing = null; $("#admForm").hidden = true; loadAdminDocs();
  });
  $("#admRefresh").addEventListener("click", () => { admState.editing = null; $("#admForm").hidden = true; loadAdminDocs(true); });
  $("#admSearch").addEventListener("keydown", (e) => {
    if (e.key === "Enter") { admState.q = $("#admSearch").value.trim(); admState.offset = 0; loadAdminDocs(); }
  });
  $("#admNew").addEventListener("click", () => openAdminForm(null));
  $("#admFile").addEventListener("change", () => ingestAdminFiles());
  // Delegação: ações da tabela (editar/excluir) e do formulário (salvar/cancelar) e paginação.
  $("#admin").addEventListener("click", onAdminClick);
}

async function loadAdmin() {
  wireAdmin();
  const cols = await api("/api/admin/rag/collections").catch(() => null);
  if (!cols) { $("#admDocs").innerHTML = '<p class="empty-hint">Indisponível.</p>'; return; }
  const sel = $("#admCollection");
  if (!sel.dataset.loaded) {
    sel.innerHTML = cols.map((c) => `<option value="${c.name}">${c.label} (${c.count})</option>`).join("");
    sel.dataset.loaded = "1";
    admState.collection = sel.value;
  } else {
    // Atualiza contagens preservando a seleção.
    const cur = sel.value;
    sel.innerHTML = cols.map((c) => `<option value="${c.name}">${c.label} (${c.count})</option>`).join("");
    sel.value = cur; admState.collection = cur;
  }
  loadAdminDocs();
}

async function loadAdminDocs(force) {
  const { collection, q, limit, offset } = admState;
  if (!collection) return;
  const qs = new URLSearchParams({ q, limit, offset });
  const res = await api(`/api/admin/rag/collections/${encodeURIComponent(collection)}/documents?${qs}`)
    .catch(() => null);
  if (!res) { $("#admDocs").innerHTML = '<p class="empty-hint">Erro ao listar.</p>'; return; }
  $("#admCount").textContent = `${res.total} documento(s) · coleção ${collection}`;
  if (!res.items.length) {
    $("#admDocs").innerHTML = '<p class="empty-hint">Nenhum documento. Use “＋ Novo” ou ingira um arquivo.</p>';
    $("#admPager").innerHTML = ""; return;
  }
  const rows = res.items.map((it) => {
    const m = it.meta || {};
    const preview = (it.text || "").slice(0, 160).replace(/</g, "&lt;");
    const metaTxt = [m.source, m.author_or_org, m.locator, m.updated_at]
      .filter(Boolean).join(" · ");
    return `<tr>
      <td class="mono adm-id" title="${it.id}">${it.id}</td>
      <td class="adm-prev">${preview}${(it.text || "").length > 160 ? "…" : ""}
        <div class="adm-meta">${metaTxt}</div></td>
      <td class="adm-actions">
        <button type="button" class="link-btn" data-adm="edit" data-id="${it.id}">✎ Editar</button>
        <button type="button" class="link-btn danger" data-adm="delete" data-id="${it.id}">🗑 Excluir</button>
      </td></tr>`;
  }).join("");
  $("#admDocs").innerHTML = `<table class="mon-table adm-table">
    <thead><tr><th>ID</th><th>Prévia · metadados</th><th></th></tr></thead>
    <tbody>${rows}</tbody></table>`;
  const page = Math.floor(offset / limit) + 1, pages = Math.ceil(res.total / limit) || 1;
  $("#admPager").innerHTML = `
    <button type="button" class="link-btn" data-adm="prev" ${offset <= 0 ? "disabled" : ""}>← Anterior</button>
    <span class="kv">Página ${page} de ${pages}</span>
    <button type="button" class="link-btn" data-adm="next" ${offset + limit >= res.total ? "disabled" : ""}>Próxima →</button>`;
  void force;
}

function openAdminForm(doc) {
  admState.editing = doc ? doc.id : null;
  const m = (doc && doc.meta) || {};
  const title = doc ? "Editar documento" : "Novo documento";
  $("#admForm").hidden = false;
  $("#admForm").innerHTML = `
    <h4>${title} <span class="kv mono">${doc ? doc.id : admState.collection}</span></h4>
    <label class="field"><span>Texto <em>(obrigatório)</em></span>
      <textarea id="admText" rows="6" placeholder="Conteúdo do documento…">${doc ? (doc.text || "").replace(/</g, "&lt;") : ""}</textarea></label>
    <div class="field-row">
      <label class="field"><span>Source / título</span>
        <input id="admMetaSource" value="${m.source || ""}" /></label>
      <label class="field"><span>Autor / org</span>
        <input id="admMetaAuthor" value="${m.author_or_org || ""}" /></label>
      <label class="field"><span>Página / seção</span>
        <input id="admMetaPage" value="${m.locator || ""}" /></label>
    </div>
    <div class="admin-form-actions">
      <button type="button" class="btn-primary" data-adm="save">💾 Salvar</button>
      <button type="button" class="link-btn" data-adm="cancel">Cancelar</button>
    </div>`;
  $("#admForm").scrollIntoView({ behavior: "smooth", block: "nearest" });
}

async function saveAdminDoc() {
  const text = $("#admText").value.trim();
  if (!text) { admResult("error", "Texto é obrigatório."); return; }
  const metadata = JSON.stringify({
    source: $("#admMetaSource").value.trim(),
    author: $("#admMetaAuthor").value.trim(),
    page: $("#admMetaPage").value.trim(),
  });
  const col = encodeURIComponent(admState.collection);
  const fd = new FormData();
  fd.append("text", text); fd.append("metadata", metadata);
  try {
    if (admState.editing) {
      await api(`/api/admin/rag/collections/${col}/documents/${encodeURIComponent(admState.editing)}`,
        { method: "PUT", body: fd });
      admResult("ok", "Documento atualizado.");
    } else {
      const r = await api(`/api/admin/rag/collections/${col}/documents`, { method: "POST", body: fd });
      admResult("ok", `Documento criado (${r.chunks} chunk[s]).`);
    }
    $("#admForm").hidden = true; admState.editing = null;
    loadAdmin();
  } catch (err) { admResult("error", err.message); }
}

async function deleteAdminDoc(id) {
  if (!confirm(`Excluir o documento?\n\n${id}\n\nColeção: ${admState.collection}`)) return;
  const col = encodeURIComponent(admState.collection);
  try {
    await api(`/api/admin/rag/collections/${col}/documents/${encodeURIComponent(id)}`, { method: "DELETE" });
    admResult("ok", "Documento excluído.");
    loadAdmin();
  } catch (err) { admResult("error", err.message); }
}

async function ingestAdminFiles() {
  const input = $("#admFile");
  if (!input.files.length) return;
  $("#admUploadName").textContent = [...input.files].map((f) => f.name).join(", ");
  const fd = new FormData();
  for (const f of input.files) fd.append("files", f);
  const col = encodeURIComponent(admState.collection);
  try {
    const r = await api(`/api/admin/rag/collections/${col}/ingest`, { method: "POST", body: fd });
    admResult("ok", `Ingerido: ${r.chunks} chunk(s) de ${r.ingested.length} arquivo(s).`);
    input.value = ""; $("#admUploadName").textContent = "";
    loadAdmin();
  } catch (err) { admResult("error", err.message); input.value = ""; }
}

function admResult(kind, msg) {
  $("#admResult").innerHTML = `<span class="${kind}">${kind === "ok" ? "✅" : "⚠"} ${msg}</span>`;
  setTimeout(() => { if ($("#admResult")) $("#admResult").innerHTML = ""; }, 6000);
}

async function onAdminClick(e) {
  const btn = e.target.closest("[data-adm]");
  if (!btn) return;
  const { adm, id } = btn.dataset;
  if (adm === "next") { admState.offset += admState.limit; loadAdminDocs(); }
  else if (adm === "prev") { admState.offset = Math.max(0, admState.offset - admState.limit); loadAdminDocs(); }
  else if (adm === "edit") {
    const col = encodeURIComponent(admState.collection);
    const doc = await api(`/api/admin/rag/documents/${col}/${encodeURIComponent(id)}`).catch(() => null);
    if (doc) openAdminForm(doc);
  }
  else if (adm === "delete") deleteAdminDoc(id);
  else if (adm === "save") saveAdminDoc();
  else if (adm === "cancel") { $("#admForm").hidden = true; admState.editing = null; }
}

// ---- Loop ----
function activeTab() { return document.querySelector(".panel.active")?.id; }
// loadProjects() já atualiza o medidor de tokens; nas demais abas o medidor é atualizado
// à parte. Assim o mesmo ciclo não chama refreshTokenMeter() e loadProjects() em duplicado.
function refreshActive() {
  const tab = activeTab();   // (não usar `t`: é o helper global de i18n)
  if (tab === "track") return loadProjects();
  if (tab === "home") return loadHome();
  if (tab === "pipeline") return loadPipeline();
  if (tab === "help") return loadHelp();
  refreshTokenMeter();
  if (tab === "ops") return loadOps();
  if (tab === "adminProjects") return loadAdminProjects();
  if (tab === "adminAudit") return loadAdminAudit();
  if (tab === "quality") return loadQuality();
  // Vitrine: curadoria só quando o perfil admin está na rota admin/showcase (body.curate-on).
  if (tab === "consume") {
    const curate = document.body.classList.contains("curate-on") && _isAdmin;
    const adm = $("#catalogAdmin");
    if (adm) adm.hidden = !curate;
    const p = loadShowcase();
    return curate ? p.then(() => loadCatalogAdmin()) : p;
  }
  if (tab === "monitoring") return loadMonitoring();
  if (tab === "admin") return loadAdmin();
  if (tab === "users") return loadUsers();
  if (tab === "config") return loadConfig();
  return Promise.resolve();
}

// Trava in-flight: não dispara um novo refresh enquanto o anterior ainda está rodando.
let refreshInFlight = false;
async function periodicRefresh() {
  if (refreshInFlight) return;
  // Enquanto o usuário edita um complemento não re-renderiza a lista/detalhe (perderia o
  // texto não salvo), mas mantém o medidor de tokens vivo.
  if (activeTab() === "track" && hasUnsavedComplementEdits()) {
    refreshTokenMeter();
    return;
  }
  refreshInFlight = true;
  try {
    await refreshActive();
  } catch { /* silencioso — o próximo ciclo tenta de novo */ } finally {
    refreshInFlight = false;
  }
}
// Polling controlado: só roda enquanto autenticado (para no logout/401). Evita o loop de
// erro silencioso a cada 5s com sessão ausente (ADR-004).
let _pollTimer = null;
function startPolling() {
  if (_pollTimer) return;
  _pollTimer = setInterval(periodicRefresh, 5000);
}
function stopPolling() {
  if (_pollTimer) { clearInterval(_pollTimer); _pollTimer = null; }
}

// ---- Wiring das telas de autenticação ----
function showAuthTab(which) {
  const login = which === "login";
  $("#tabLogin").classList.toggle("active", login);
  $("#tabRegister").classList.toggle("active", !login);
  $("#tabLogin").setAttribute("aria-selected", String(login));
  $("#tabRegister").setAttribute("aria-selected", String(!login));
  $("#loginForm").hidden = !login;
  $("#registerForm").hidden = login;
  showAuthError("loginError", "");
  showAuthError("registerError", "");
}

$("#tabLogin").onclick = () => showAuthTab("login");
$("#tabRegister").onclick = () => showAuthTab("register");

async function afterAuthSuccess(user) {
  setAuthed(user);
  navigate(DEFAULT_ROUTE());   // vai para a home do perfil (usuário ou admin)
}

$("#loginForm").addEventListener("submit", async (e) => {
  e.preventDefault();
  showAuthError("loginError", "");
  const btn = $("#loginSubmit");
  btn.disabled = true;
  try {
    const user = await api("/api/auth/login", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        email: $("#loginEmail").value.trim(),
        password: $("#loginPassword").value,
      }),
    });
    $("#loginForm").reset();
    await afterAuthSuccess(user);
  } catch (err) {
    showAuthError("loginError", err.message || t("auth.err.login"));
  } finally {
    btn.disabled = false;
  }
});

$("#registerForm").addEventListener("submit", async (e) => {
  e.preventDefault();
  showAuthError("registerError", "");
  const btn = $("#registerSubmit");
  btn.disabled = true;
  try {
    const user = await api("/api/auth/register", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        email: $("#regEmail").value.trim(),
        password: $("#regPassword").value,
        display_name: $("#regName").value.trim(),
      }),
    });
    $("#registerForm").reset();
    await afterAuthSuccess(user);
  } catch (err) {
    showAuthError("registerError", err.message || t("auth.err.register"));
  } finally {
    btn.disabled = false;
  }
});

$("#logoutBtn").onclick = async () => {
  try { await api("/api/auth/logout", { method: "POST" }); } catch { /* idempotente */ }
  setAnon();
  showAuthTab("login");
};

// ---- Gestão de usuários (admin) ----
function _esc(s) {
  return String(s ?? "").replace(/[&<>"']/g, (c) =>
    ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
}

function renderUsersTable(users) {
  if (!users.length) return `<p class="section-sub">${_esc(t("users.empty"))}</p>`;
  const rows = users.map((u) => {
    const nextRole = u.role === "admin" ? "user" : "admin";
    return `<tr>
      <td>${_esc(u.email)}</td>
      <td>${_esc(u.display_name || "—")}</td>
      <td>${_esc(t(u.role === "admin" ? "users.role.admin" : "users.role.user"))}</td>
      <td>${_esc(t(u.disabled ? "users.status.disabled" : "users.status.active"))}</td>
      <td class="user-actions">
        <button class="link-btn" data-act="role" data-id="${_esc(u.id)}" data-role="${nextRole}">
          ${_esc(t(u.role === "admin" ? "users.act.demote" : "users.act.promote"))}</button>
        <button class="link-btn" data-act="toggle" data-id="${_esc(u.id)}"
          data-disabled="${u.disabled ? "false" : "true"}">${_esc(t(u.disabled ? "users.act.activate" : "users.act.deactivate"))}</button>
        <button class="link-btn danger" data-act="delete" data-id="${_esc(u.id)}">${_esc(t("users.act.remove"))}</button>
      </td></tr>`;
  }).join("");
  return `<table class="mon-table"><thead><tr>
      <th>${_esc(t("users.col.email"))}</th><th>${_esc(t("users.col.name"))}</th><th>${_esc(t("users.col.role"))}</th><th>${_esc(t("users.col.status"))}</th><th>${_esc(t("users.col.actions"))}</th>
    </tr></thead><tbody>${rows}</tbody></table>`;
}

async function loadUsers() {
  if (!_isAdmin) return;
  const wrap = $("#usersTable");
  try {
    wrap.innerHTML = renderUsersTable(await api("/api/admin/users"));
  } catch (err) {
    wrap.innerHTML = `<p class="auth-error">${_esc(err.message)}</p>`;
  }
}

async function _patchUser(id, body) {
  await api(`/api/admin/users/${id}`, {
    method: "PATCH", headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
}

$("#usersTable").addEventListener("click", async (e) => {
  const btn = e.target.closest("button[data-act]");
  if (!btn) return;
  showAuthError("userError", "");
  const id = btn.dataset.id;
  try {
    if (btn.dataset.act === "role") await _patchUser(id, { role: btn.dataset.role });
    else if (btn.dataset.act === "toggle") await _patchUser(id, { disabled: btn.dataset.disabled === "true" });
    else if (btn.dataset.act === "delete") {
      if (!confirm("Remover este usuário? Esta ação não pode ser desfeita.")) return;
      await api(`/api/admin/users/${id}`, { method: "DELETE" });
    }
    await loadUsers();
  } catch (err) {
    showAuthError("userError", err.message || t("users.err.generic"));
  }
});

$("#userCreateForm").addEventListener("submit", async (e) => {
  e.preventDefault();
  showAuthError("userError", "");
  const btn = $("#ucSubmit");
  btn.disabled = true;
  try {
    await api("/api/admin/users", {
      method: "POST", headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        email: $("#ucEmail").value.trim(), password: $("#ucPassword").value,
        display_name: $("#ucName").value.trim(), role: $("#ucRole").value,
      }),
    });
    $("#userCreateForm").reset();
    await loadUsers();
  } catch (err) {
    showAuthError("userError", err.message || t("users.err.create"));
  } finally {
    btn.disabled = false;
  }
});

// ============================================================================
// Configuração da fábrica (admin) — GET/PUT /api/admin/config
// ============================================================================
let _configValues = {};   // valores carregados (baseline para o diff no salvar)

async function loadConfig() {
  if (!_isAdmin) return;
  const form = $("#configForm");
  try {
    const cfg = await api("/api/admin/config");
    _configValues = cfg.values || {};
    form.innerHTML = renderConfigForm(cfg.fields || [], _configValues);
  } catch (err) {
    form.innerHTML = `<p class="auth-error">${_esc(err.message)}</p>`;
  }
}

function renderConfigForm(fields, values) {
  const order = [];
  const byGroup = {};
  for (const f of fields) {
    if (!byGroup[f.group]) { byGroup[f.group] = []; order.push(f.group); }
    byGroup[f.group].push(f);
  }
  const groups = order.map((g) => {
    const rows = byGroup[g].map((f) => configField(f, values[f.key])).join("");
    return `<fieldset class="config-group"><legend>${_esc(g)}</legend>${rows}</fieldset>`;
  });
  return groups.join("")
    + `<div class="config-actions">
         <button type="submit" class="btn-primary" id="configSave">Salvar alterações</button>
         <span class="config-status" id="configStatus" role="status" aria-live="polite"></span>
       </div>`;
}

function configField(f, value) {
  const id = "cfg_" + f.key;
  let input;
  if (f.type === "bool") {
    input = `<label class="config-switch"><input type="checkbox" id="${id}" data-key="${f.key}"`
      + ` data-type="bool"${value ? " checked" : ""} /><span>ativado</span></label>`;
  } else if (f.type === "enum") {
    const opts = (f.choices || []).map((c) =>
      `<option value="${_esc(c)}"${String(value) === String(c) ? " selected" : ""}>${_esc(c)}</option>`).join("");
    input = `<select id="${id}" data-key="${f.key}" data-type="enum">${opts}</select>`;
  } else if (f.type === "string") {
    input = `<input type="text" id="${id}" data-key="${f.key}" data-type="string"`
      + ` value="${_esc(String(value ?? ""))}" />`;
  } else {
    const step = f.type === "int" ? "1" : (f.step || "any");
    const min = f.min != null ? ` min="${f.min}"` : "";
    const max = f.max != null ? ` max="${f.max}"` : "";
    input = `<input type="number" id="${id}" data-key="${f.key}" data-type="${f.type}"`
      + ` step="${step}"${min}${max} value="${_esc(String(value ?? ""))}" />`;
  }
  return `<label class="config-row" for="${id}"><span class="config-label">${_esc(f.label)}</span>${input}</label>`;
}

function _readConfigInput(el) {
  const t = el.dataset.type;
  if (t === "bool") return el.checked;
  if (t === "int") return el.value === "" ? "" : parseInt(el.value, 10);
  if (t === "float") return el.value === "" ? "" : parseFloat(el.value);
  return el.value;
}

function setConfigStatus(msg, kind) {
  const el = $("#configStatus");
  if (!el) return;
  el.textContent = msg;
  el.className = "config-status" + (kind ? " " + kind : "");
}

// Submit delegado no document (o formulário é re-renderizado a cada carregamento).
document.addEventListener("submit", async (e) => {
  if (e.target.id !== "configForm") return;
  e.preventDefault();
  const btn = $("#configSave");
  const changes = {};
  $$("#configForm [data-key]").forEach((el) => {
    const v = _readConfigInput(el);
    if (v === "" || v === null || Number.isNaN(v)) return;   // ignora vazio/incompleto
    if (JSON.stringify(v) !== JSON.stringify(_configValues[el.dataset.key])) {
      changes[el.dataset.key] = v;
    }
  });
  if (!Object.keys(changes).length) { setConfigStatus("Nada alterado.", "ok"); return; }
  btn.disabled = true;
  setConfigStatus("Salvando…", "");
  try {
    const cfg = await api("/api/admin/config", {
      method: "PUT", headers: { "Content-Type": "application/json" },
      body: JSON.stringify(changes),
    });
    _configValues = cfg.values || {};
    setConfigStatus("✓ Configuração salva e aplicada.", "ok");
  } catch (err) {
    setConfigStatus(err.message || "Falha ao salvar.", "err");
  } finally {
    btn.disabled = false;
  }
});

// ============================================================================
// Dashboards operacionais (Início/Pipeline do usuário; Ops/Projetos/Auditoria/
// Qualidade do admin). Mapeamento negócio→cor: sucesso=verde, falha=vermelho,
// interrompido=amarelo, em execução=azul.
// ============================================================================
// Rótulo da categoria via i18n (resolvido a cada uso → segue a troca de idioma).
function catLabel(k) { return t("cat." + k); }
const CAT_COLOR = { success: "#34d399", fail: "#fb7185",
  interrupted: "#fbbf24", running: "#7c86ff" };
const CAT_KEYS = ["success", "fail", "interrupted", "running"];

function statusCat(s) {
  s = (s || "").toLowerCase();
  if (s === "delivered") return "success";
  if (s === "failed") return "fail";
  if (s === "blocked" || s === "needs_input" || s === "awaiting_decision") return "interrupted";
  return "running";                                    // running, submitted
}
function projTokens(p) { return (p.tokens_in || 0) + (p.tokens_out || 0); }
function userOf(p) { return p.submitted_by || p.owner_id || "—"; }
function cssVar(n) {
  return getComputedStyle(document.documentElement).getPropertyValue(n).trim() || "#8a93ad";
}
function countByCat(projects) {
  const c = { success: 0, fail: 0, interrupted: 0, running: 0 };
  projects.forEach((p) => { c[statusCat(p.status)]++; });
  return c;
}
// KPIs coloridos. Com `navMap` (cat→rota), cada card vira botão navegável.
function catCards(counts, navMap) {
  return CAT_KEYS.map((k) => {
    const inner = `<div class="stat-v">${counts[k]}</div><div class="stat-l">${_esc(catLabel(k))}</div>`;
    return navMap && navMap[k]
      ? `<button class="stat cat-${k}" data-nav="${navMap[k]}" title="${_esc(catLabel(k))}">${inner}</button>`
      : `<div class="stat cat-${k}">${inner}</div>`;
  }).join("");
}

// Barra de progresso compacta das 12 estações + rótulo humano da estação atual.
function miniProgress(p) {
  const idx = STAGES.indexOf(p.current_stage);
  const done = p.status === "delivered";
  const pct = done ? 100 : Math.round((Math.max(0, idx) / STAGES.length) * 100);
  const label = done ? t("mini.delivered")
    : (idx >= 0 ? t("mini.current", { stage: stageLabel(STAGES[idx]), n: Math.max(0, idx) }) : t("stepper.waiting"));
  const cat = statusCat(p.status);
  return `<div class="mini-prog"><div class="mp-bar cat-${cat}"><span style="width:${pct}%"></span></div>
    <div class="mp-label">${label}</div></div>`;
}

// Empty state acolhedor (ilustração + copy + CTA opcional).
function emptyState(emoji, title, sub, ctaLabel, ctaRoute) {
  const cta = ctaLabel ? `<button class="btn-primary" data-nav="${ctaRoute}">${ctaLabel}</button>` : "";
  return `<div class="empty-illus"><div class="ei-emoji" aria-hidden="true">${emoji}</div>
    <div class="ei-title">${_esc(title)}</div><p class="empty-hint">${_esc(sub)}</p>${cta}</div>`;
}
function catBadges(counts) {
  return CAT_KEYS.filter((k) => counts[k]).map((k) =>
    `<span class="cat-dot cat-${k}" title="${_esc(catLabel(k))}">${counts[k]}</span>`).join("");
}

// ---- Início (usuário) — dashboard com hero dinâmico, KPIs clicáveis e progresso ----
async function loadHome() {
  const projects = await api("/api/projects").catch(() => []);
  refreshTokenMeter(projects);
  const counts = countByCat(projects);
  const tokens = projects.reduce((a, p) => a + projTokens(p), 0);
  const cost = projects.reduce((a, p) => a + (p.cost_usd || 0), 0);
  $("#homeHero").innerHTML = projects.length
    ? `<h2 class="home-hero-title">${_esc(t("home.hero.title.some"))}</h2>
       <p class="home-hero-sub">${t("home.hero.sub.some.html", {
         running: counts.running, success: counts.success, interrupted: counts.interrupted,
         pend: t(counts.interrupted === 1 ? "home.pend.one" : "home.pend.many") })}</p>`
    : `<h2 class="home-hero-title">${_esc(t("home.hero.title.empty"))}</h2>
       <p class="home-hero-sub">${_esc(t("home.hero.sub.empty"))}</p>`;
  $("#homeCounts").innerHTML = catCards(counts, {
    success: "app/track", fail: "app/track", interrupted: "app/inbox", running: "app/track" });
  $("#homeTokens").innerHTML =
    `<div class="home-token-card">
       <div class="htc-v">${tokens.toLocaleString("pt-BR")} <small>${_esc(t("home.tokens.label"))}</small>
         · $${cost.toFixed(4)}</div>
       <div class="section-sub">${_esc(t("home.tokens.sub"))}</div>
     </div>`;
  $("#homeList").innerHTML = projects.length
    ? projects.map((p) => `<div class="home-row cat-${statusCat(p.status)}"
        data-open-track="${_esc(p.id)}" tabindex="0" role="button"
        aria-label="${_esc(p.name || p.id)}">
        <div class="hr-top"><span class="hr-name">${_esc(p.name || p.id)}</span>
          ${statusBadge(p)}</div>
        ${miniProgress(p)}
        <div class="hr-meta">${projTokens(p).toLocaleString("pt-BR")} tokens
          · $${(p.cost_usd || 0).toFixed(4)}</div>
      </div>`).join("")
    : emptyState("📭", t("home.empty.title"),
        t("home.empty.sub"), t("home.empty.cta"), "app/submit");
}

// ---- Como funciona (usuário) — mapa das 12 estações ----
function loadHelp() {
  const el = $("#helpAgents");
  if (!el) return;
  el.innerHTML = STAGES.map((s, i) => `<div class="agent-node">
    <span class="an-num">${s.slice(0, 2)}</span>
    <span class="an-name">${stageLabel(s)}</span>
    ${i < STAGES.length - 1 ? '<span class="an-arrow" aria-hidden="true">→</span>' : ""}
  </div>`).join("");
}

// ---- Pipeline (usuário) — fila de vários projetos ----
async function loadPipeline() {
  const projects = await api("/api/projects").catch(() => []);
  refreshTokenMeter(projects);
  $("#pipelineList").innerHTML = projects.length
    ? projects.map((p) => `<div class="pipeline-item">
        <div class="pi-head"><b>${_esc(p.name || p.id)}</b>
          ${statusBadge(p)}</div>
        ${pipelineStepper(p)}
        <div class="pi-meta">${projTokens(p).toLocaleString("pt-BR")} tokens
          · $${(p.cost_usd || 0).toFixed(4)}</div>
      </div>`).join("")
    : `<p class="empty-hint">${t("pipeline.empty.html")}</p>`;
}

// ---- Painel operacional (admin) ----
let _opsDoughnut = null, _opsLine = null, _opsSig = null;
async function loadOps() {
  if (!_isAdmin) return;
  const projects = await api("/api/projects").catch(() => []);
  const counts = countByCat(projects);
  $("#opsCounts").innerHTML = catCards(counts);
  $("#opsByUser").innerHTML = renderByUser(projects, false);
  // Gráficos: só (re)desenha quando os dados mudam (evita flicker/rebuild a cada poll de 5s).
  const sig = projects.map((p) => `${p.id}:${p.status}:${projTokens(p)}`).join("|");
  if (sig !== _opsSig) { _opsSig = sig; renderOpsDoughnut(counts); renderOpsLine(projects); }
  const s = await api("/api/monitoring/summary?scope=global&period=all").catch(() => null);
  $("#opsProductivity").innerHTML = renderAgentTable(s && s.consumption && s.consumption.agents);
  $("#opsAlerts").innerHTML = renderOpsAlerts(counts, s && s.consumption);
}

// Faixa de alertas operacionais: atenção necessária, orçamento e fila.
function renderOpsAlerts(counts, consumption) {
  const alerts = [];
  if (counts.interrupted)
    alerts.push({ lvl: "warn", txt: `${counts.interrupted} projeto(s) precisam de atenção `
      + "(bloqueados / aguardando decisão / precisa de input).", nav: "admin/ops" });
  if (counts.fail)
    alerts.push({ lvl: "err", txt: `${counts.fail} projeto(s) falharam — verifique a auditoria.`,
      nav: "admin/audit" });
  const pd = (consumption?.pct_daily || 0) * 100;
  if (pd >= 80)
    alerts.push({ lvl: "err", txt: `Orçamento diário em ${Math.round(pd)}% `
      + `($${(consumption.cost_today || 0).toFixed(2)} de $${consumption.daily_budget}).`,
      nav: "admin/finops" });
  if (counts.running)
    alerts.push({ lvl: "info", txt: `${counts.running} projeto(s) em execução na fila.` });
  if (!alerts.length)
    return '<div class="alert alert-ok">✓ Tudo tranquilo — nenhum alerta operacional.</div>';
  return alerts.map((a) => `<div class="alert alert-${a.lvl}"`
    + `${a.nav ? ` data-nav="${a.nav}" role="button" tabindex="0"` : ""}>${a.txt}</div>`).join("");
}

function renderOpsDoughnut(counts) {
  const cv = document.getElementById("opsDoughnut");
  if (!cv || !window.Chart) { if (cv) cv.parentElement.innerHTML = _chartFallback(); return; }
  if (_opsDoughnut) _opsDoughnut.destroy();
  _opsDoughnut = new Chart(cv, {
    type: "doughnut",
    data: { labels: CAT_KEYS.map((k) => catLabel(k)),
      datasets: [{ data: CAT_KEYS.map((k) => counts[k]),
        backgroundColor: CAT_KEYS.map((k) => CAT_COLOR[k]), borderWidth: 0 }] },
    options: { responsive: true, maintainAspectRatio: false, cutout: "60%",
      plugins: { legend: { position: "bottom", labels: { color: cssVar("--muted") } } } },
  });
}

function renderOpsLine(projects) {
  const cv = document.getElementById("opsLine");
  if (!cv || !window.Chart) { if (cv) cv.parentElement.innerHTML = _chartFallback(); return; }
  const users = [...new Set(projects.map(userOf))];
  const labels = projects.map((p) => p.name || p.id);
  const palette = ["#7c86ff", "#22d3ee", "#c084fc", "#34d399", "#fbbf24", "#fb7185", "#60a5fa"];
  const datasets = users.map((u, i) => ({
    label: u, borderColor: palette[i % palette.length],
    backgroundColor: palette[i % palette.length], spanGaps: true, tension: 0.3, pointRadius: 4,
    data: projects.map((p) => (userOf(p) === u ? projTokens(p) : null)),
  }));
  if (_opsLine) _opsLine.destroy();
  _opsLine = new Chart(cv, {
    type: "line", data: { labels, datasets },
    options: { responsive: true, maintainAspectRatio: false,
      plugins: { legend: { position: "bottom", labels: { color: cssVar("--muted") } } },
      scales: { x: { ticks: { color: cssVar("--muted"), maxRotation: 40, autoSkip: true } },
        y: { beginAtZero: true, ticks: { color: cssVar("--muted") } } } },
  });
}
function _chartFallback() {
  return '<p class="empty-hint">Gráfico indisponível (Chart.js não carregou — offline?).</p>';
}

// Agrupa projetos por usuário (com resultado e, opcionalmente, custo).
function renderByUser(projects, withCost) {
  const byUser = {};
  projects.forEach((p) => { (byUser[userOf(p)] = byUser[userOf(p)] || []).push(p); });
  const users = Object.keys(byUser).sort();
  if (!users.length) return `<p class="empty-hint">${_esc(t("empty.noProjects"))}</p>`;
  return users.map((u) => {
    const list = byUser[u];
    const cost = list.reduce((a, p) => a + (p.cost_usd || 0), 0);
    const rows = list.map((p) => `<tr>
      <td>${_esc(p.name || p.id)}</td>
      <td>${statusBadge(p)}</td>
      <td class="num">${projTokens(p).toLocaleString("pt-BR")}</td>
      ${withCost ? `<td class="num">$${(p.cost_usd || 0).toFixed(4)}</td>` : ""}
    </tr>`).join("");
    return `<div class="user-group">
      <div class="user-group-head"><b>${_esc(u)}</b>
        <span class="ug-badges">${catBadges(countByCat(list))}</span>
        ${withCost ? `<span class="ug-cost">$${cost.toFixed(4)}</span>` : ""}</div>
      <table class="mon-table"><thead><tr><th>${_esc(t("col.project"))}</th><th>${_esc(t("col.status"))}</th>
        <th class="num">${_esc(t("col.tokens"))}</th>${withCost ? `<th class="num">${_esc(t("col.cost"))}</th>` : ""}</tr></thead>
        <tbody>${rows}</tbody></table>
    </div>`;
  }).join("");
}

function renderAgentTable(agents) {
  if (!agents || !agents.length) return `<p class="empty-hint">${_esc(t("empty.noAgentConsumption"))}</p>`;
  const rows = agents.map((a) => `<tr>
    <td>${_esc(a.label || a.agent_id)}</td>
    <td class="num">${(a.tokens_in || 0).toLocaleString("pt-BR")}</td>
    <td class="num">${(a.tokens_out || 0).toLocaleString("pt-BR")}</td>
    <td class="num">$${(a.cost_usd || 0).toFixed(4)}</td>
    <td class="num">${(a.calls || 0).toLocaleString("pt-BR")}</td>
    <td class="num">${a.avg_latency_ms != null
      ? Math.round(a.avg_latency_ms).toLocaleString("pt-BR") + " ms" : "—"}</td>
  </tr>`).join("");
  return `<table class="mon-table"><thead><tr><th>${_esc(t("col.agent"))}</th><th class="num">${_esc(t("col.in"))}</th>
    <th class="num">${_esc(t("col.out"))}</th><th class="num">${_esc(t("col.cost"))}</th><th class="num">${_esc(t("col.calls"))}</th>
    <th class="num">${_esc(t("col.avgLatency"))}</th></tr></thead><tbody>${rows}</tbody></table>`;
}

// ---- Projetos (admin) — visões Por usuário / Por status / Por custo ----
function renderByStatus(projects) {
  const byCat = { success: [], fail: [], interrupted: [], running: [] };
  projects.forEach((p) => byCat[statusCat(p.status)].push(p));
  const groups = CAT_KEYS.filter((k) => byCat[k].length).map((k) => {
    const list = byCat[k];
    const cost = list.reduce((a, p) => a + (p.cost_usd || 0), 0);
    return `<div class="user-group">
      <div class="user-group-head"><span class="cat-dot cat-${k}">${list.length}</span>
        <b>${_esc(catLabel(k))}</b><span class="ug-cost">$${cost.toFixed(4)}</span></div>
      <table class="mon-table"><thead><tr><th>${_esc(t("col.project"))}</th><th>${_esc(t("col.user"))}</th>
        <th class="num">${_esc(t("col.tokens"))}</th><th class="num">${_esc(t("col.cost"))}</th></tr></thead>
        <tbody>${list.map((p) => `<tr><td>${_esc(p.name || p.id)}</td><td>${_esc(userOf(p))}</td>
          <td class="num">${projTokens(p).toLocaleString("pt-BR")}</td>
          <td class="num">$${(p.cost_usd || 0).toFixed(4)}</td></tr>`).join("")}</tbody></table>
    </div>`;
  });
  return groups.join("") || `<p class="empty-hint">${_esc(t("empty.noProjects"))}</p>`;
}
function renderByCost(projects) {
  const sorted = [...projects].sort((a, b) => (b.cost_usd || 0) - (a.cost_usd || 0));
  if (!sorted.length) return `<p class="empty-hint">${_esc(t("empty.noProjects"))}</p>`;
  const rows = sorted.map((p) => `<tr><td>${_esc(p.name || p.id)}</td><td>${_esc(userOf(p))}</td>
    <td>${statusBadge(p)}</td>
    <td class="num">${projTokens(p).toLocaleString("pt-BR")}</td>
    <td class="num">$${(p.cost_usd || 0).toFixed(4)}</td></tr>`).join("");
  return `<div class="user-group"><table class="mon-table"><thead><tr><th>${_esc(t("col.project"))}</th>
    <th>${_esc(t("col.user"))}</th><th>${_esc(t("col.status"))}</th><th class="num">${_esc(t("col.tokens"))}</th><th class="num">${_esc(t("col.costDown"))}</th></tr></thead>
    <tbody>${rows}</tbody></table></div>`;
}
async function loadAdminProjects() {
  if (!_isAdmin) return;
  const projects = await api("/api/projects").catch(() => []);
  $("#adminProjectsByUser").innerHTML = _adminProjView === "status" ? renderByStatus(projects)
    : _adminProjView === "cost" ? renderByCost(projects)
    : renderByUser(projects, true);
}

// ---- Auditoria & Governança (admin) — por agente e por modelo ----
let _auditSig = null;
async function loadAdminAudit() {
  if (!_isAdmin) return;
  const projects = await api("/api/projects").catch(() => []);
  const s = await api("/api/monitoring/summary?scope=global&period=all").catch(() => null);
  $("#auditByAgent").innerHTML = renderAgentTable(s && s.consumption && s.consumption.agents);
  // Por modelo: agrega a trilha de auditoria dos projetos. Custoso (N detalhes) → só quando muda.
  const sig = projects.map((p) => `${p.id}:${p.updated_at || ""}`).join("|");
  if (sig === _auditSig) return;
  _auditSig = sig;
  const details = await Promise.all(projects.map((p) => api(`/api/projects/${p.id}`).catch(() => null)));
  const byModel = {};
  details.filter(Boolean).forEach((p) => (p.audit || []).forEach((a) => {
    if (!a.model) return;
    const e = (byModel[a.model] = byModel[a.model] || { model: a.model, tin: 0, tout: 0, cost: 0, calls: 0 });
    e.tin += a.tokens_in || 0; e.tout += a.tokens_out || 0; e.cost += a.cost_usd || 0; e.calls++;
  }));
  const models = Object.values(byModel).sort((a, b) => b.calls - a.calls);
  $("#auditByModel").innerHTML = models.length
    ? `<table class="mon-table"><thead><tr><th>${_esc(t("col.model"))}</th><th class="num">${_esc(t("col.in"))}</th>
        <th class="num">${_esc(t("col.out"))}</th><th class="num">${_esc(t("col.cost"))}</th><th class="num">${_esc(t("col.calls"))}</th></tr></thead>
        <tbody>${models.map((m) => `<tr><td>${_esc(m.model)}</td>
          <td class="num">${m.tin.toLocaleString("pt-BR")}</td>
          <td class="num">${m.tout.toLocaleString("pt-BR")}</td>
          <td class="num">$${m.cost.toFixed(4)}</td>
          <td class="num">${m.calls.toLocaleString("pt-BR")}</td></tr>`).join("")}</tbody></table>`
    : '<p class="empty-hint">Sem eventos de auditoria com modelo ainda.</p>';
}

// ---- Qualidade (admin) — scorecards do Intake, filtrável por "abaixo de 80%" ----
let _qualSig = null, _qualDetails = [], _qualBelowOnly = false;
async function loadQuality() {
  if (!_isAdmin) return;
  const projects = await api("/api/projects").catch(() => []);
  const sig = projects.map((p) => `${p.id}:${p.updated_at || ""}:${p.status}`).join("|");
  if (sig !== _qualSig) {
    _qualSig = sig;
    _qualDetails = (await Promise.all(
      projects.map((p) => api(`/api/projects/${p.id}`).catch(() => null)))).filter(Boolean);
  }
  renderQualityTable();
}
function _below80(p) {
  const it = p.intake || {};
  return (it.value_score != null && it.value_score < 80)
    || (it.clarity_score != null && it.clarity_score < 80);
}
function renderQualityTable() {
  const list = _qualBelowOnly ? _qualDetails.filter(_below80) : _qualDetails;
  const pct = (v) => (v != null ? v + "%" : "—");
  const rows = list.map((p) => {
    const it = p.intake || {};
    return `<tr>
      <td>${_esc(p.name || p.id)}</td>
      <td>${statusBadge(p)}</td>
      <td class="num" style="color:${it.value_score != null ? scoreColor(it.value_score) : "inherit"}">${pct(it.value_score)}</td>
      <td class="num" style="color:${it.clarity_score != null ? scoreColor(it.clarity_score) : "inherit"}">${pct(it.clarity_score)}</td>
      <td class="num">${it.is_business_case ? "✓" : "—"}</td>
    </tr>`;
  }).join("");
  $("#qualityList").innerHTML = rows
    ? `<table class="mon-table"><thead><tr><th>${_esc(t("col.project"))}</th><th>${_esc(t("col.status"))}</th>
        <th class="num">${_esc(t("col.businessCase"))}</th><th class="num">${_esc(t("col.journey"))}</th>
        <th class="num">${_esc(t("col.bcValid"))}</th></tr></thead><tbody>${rows}</tbody></table>`
    : `<p class="empty-hint">${_esc(t(_qualBelowOnly ? "empty.qualityAbove" : "empty.qualityNone"))}</p>`;
}
$("#qualBelow")?.addEventListener("change", (e) => {
  _qualBelowOnly = e.target.checked;
  renderQualityTable();
});

// Boot: descobre a sessão e só então decide entre portal e tela de login.
// Se autenticado, o router aplica a rota (respeitando deep-link) ou a home do perfil.
bootstrap().then(() => { if (_authed) applyRoute(); });
window.addEventListener("hashchange", () => { if (_authed) applyRoute(); });

// Troca de idioma: o runtime (i18n/index.js) já reaplica o HTML estático via applyI18n.
// Aqui rerenderizamos a UI dinâmica (menus, abas, badges de status, painel ativo) e o
// rótulo de modo do rodapé, para que tudo siga o novo idioma sem recarregar a página.
window.addEventListener("i18n:changed", () => {
  if (_mode) $("#modeTag").textContent = t("mode." + _mode);
  if (!_authed) return;
  renderSidebar();
  renderCtxTabs();
  refreshActive();
});

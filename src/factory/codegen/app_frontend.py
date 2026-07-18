"""Gerador de front-end **por projeto** (SPA self-contained, sem branding da fábrica).

Renderiza a partir do **contrato de navegação** (`app-contract.json`): máquina de estados
com telas hub/list/form/confirm/error, `binds` (mount GET / submit POST → success_to/
error_to) e `transitions`. Navegação por URL (hash), consumo real da API sob
`/apps/<id>/api/...`. O tema (cor/tipografia/raio) é derivado do nome — dois projetos NÃO
ficam visualmente iguais. Não reutiliza CSS/identidade do portal da fábrica.
"""

from __future__ import annotations

import hashlib
import html
import json
from typing import Any

_FONTS = (
    "system-ui, -apple-system, 'Segoe UI', Roboto, sans-serif",
    "'Trebuchet MS', system-ui, sans-serif",
    "Georgia, 'Times New Roman', serif",
    "'Helvetica Neue', Arial, sans-serif",
    "'Courier New', ui-monospace, monospace",
)


def _theme(project_name: str) -> dict[str, str]:
    """Tema determinístico e distinto por projeto (derivado do nome)."""
    h = int(hashlib.sha256((project_name or "app").encode("utf-8")).hexdigest(), 16)
    hue = h % 360
    dark = (h >> 8) % 2 == 0
    radius = (6, 10, 14, 20)[(h >> 16) % 4]
    font = _FONTS[(h >> 24) % len(_FONTS)]
    if dark:
        base = {"bg": "#0e1116", "surface": "#171b22", "text": "#eef1f6",
                "muted": "#9aa4b2", "border": "rgba(255,255,255,.12)"}
    else:
        base = {"bg": "#f5f6f8", "surface": "#ffffff", "text": "#1a1f26",
                "muted": "#5b6472", "border": "rgba(0,0,0,.12)"}
    base.update({
        "accent": f"hsl({hue}, 72%, {'60' if dark else '45'}%)",
        "accent2": f"hsl({(hue + 38) % 360}, 70%, {'55' if dark else '42'}%)",
        "radius": f"{radius}px",
        "font": font,
    })
    return base


def render_frontend(project_name: str, contract: dict[str, Any],
                    primary_entity: str) -> str:
    """HTML self-contained da app do projeto, dirigido pelo contrato de navegação."""
    theme = _theme(project_name)
    contract_js = json.dumps(contract or {}, ensure_ascii=False).replace("<", "\\u003c")
    tokens = {
        "__TITLE__": html.escape(project_name or "Aplicação"),
        "__ENTITY__": html.escape(primary_entity or "registro"),
        "__CONTRACT__": contract_js,
        "__BG__": theme["bg"], "__SURFACE__": theme["surface"], "__TEXT__": theme["text"],
        "__MUTED__": theme["muted"], "__BORDER__": theme["border"],
        "__ACCENT__": theme["accent"], "__ACCENT2__": theme["accent2"],
        "__RADIUS__": theme["radius"], "__FONT__": theme["font"],
    }
    out = _SHELL
    for k, v in tokens.items():
        out = out.replace(k, v)
    return out


# Casca HTML com marcadores __TOKEN__ (CSS/JS literais — sem conflito de chaves de f-string).
_SHELL = """<!doctype html>
<html lang="pt-br"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>__TITLE__</title>
<style>
:root{--bg:__BG__;--surface:__SURFACE__;--text:__TEXT__;--muted:__MUTED__;
--border:__BORDER__;--accent:__ACCENT__;--accent2:__ACCENT2__;--radius:__RADIUS__}
*{box-sizing:border-box}
body{margin:0;min-height:100vh;background:var(--bg);color:var(--text);
font-family:__FONT__;line-height:1.55}
header{display:flex;align-items:center;gap:12px;padding:18px 24px;
border-bottom:1px solid var(--border);position:sticky;top:0;background:var(--bg)}
header .logo{width:26px;height:26px;border-radius:8px;
background:linear-gradient(135deg,var(--accent),var(--accent2))}
header h1{font-size:17px;margin:0;font-weight:700;letter-spacing:-.2px}
#userbox{margin-left:auto;display:none;align-items:center;gap:10px;font-size:13px}
#userbox .uname{color:var(--muted);font-weight:600}
#logout{background:var(--surface);border:1px solid var(--border);color:var(--muted);
padding:7px 13px;border-radius:999px;cursor:pointer;font:inherit;font-size:13px;font-weight:600}
nav{display:flex;gap:6px;flex-wrap:wrap;padding:14px 24px 0}
nav button{background:var(--surface);border:1px solid var(--border);color:var(--muted);
padding:8px 15px;border-radius:999px;cursor:pointer;font:inherit;font-size:13px;font-weight:600}
nav button.active{color:#fff;border-color:transparent;
background:linear-gradient(135deg,var(--accent),var(--accent2))}
main{max-width:900px;margin:22px auto;padding:0 24px 60px}
.card{background:var(--surface);border:1px solid var(--border);border-radius:var(--radius);
padding:26px;box-shadow:0 8px 30px -18px rgba(0,0,0,.4)}
.auth-card{max-width:400px;margin:40px auto}
h2{margin:0 0 6px;font-size:22px}.muted{color:var(--muted);margin:.2em 0 1.1em}
table{width:100%;border-collapse:collapse;font-size:14px}
th,td{text-align:left;padding:9px 12px;border-bottom:1px solid var(--border)}
th{color:var(--muted);font-weight:600;text-transform:capitalize}
form{display:grid;gap:14px;max-width:420px}
label{display:grid;gap:5px;font-size:13px;color:var(--muted)}
input,select{padding:10px 12px;border:1px solid var(--border);border-radius:10px;
background:var(--bg);color:var(--text);font:inherit}
button.primary,form button{background:linear-gradient(135deg,var(--accent),var(--accent2));
color:#fff;border:0;border-radius:10px;padding:11px 18px;font:inherit;font-weight:600;cursor:pointer;
justify-self:start}
button[disabled]{opacity:.6;cursor:progress}
.authtabs{display:flex;gap:4px;padding:4px;margin-bottom:16px;border:1px solid var(--border);
border-radius:12px}
.authtabs button{flex:1;border:0;background:transparent;color:var(--muted);padding:8px;
border-radius:9px;cursor:pointer;font:inherit;font-weight:600}
.authtabs button.active{color:#fff;background:linear-gradient(135deg,var(--accent),var(--accent2))}
.urow{display:flex;gap:8px;flex-wrap:wrap;max-width:100%;align-items:center;margin-bottom:14px}
.urow input,.urow select{flex:1 1 130px;min-width:120px}
.urow button{flex:0 0 auto}
.uacts{display:flex;gap:6px;flex-wrap:wrap}
.uacts button{background:var(--surface);border:1px solid var(--border);color:var(--muted);
padding:5px 9px;border-radius:8px;cursor:pointer;font:inherit;font-size:12px}
.ctas{display:flex;gap:10px;flex-wrap:wrap;margin-top:18px}
.msg{font-size:13px;min-height:1.2em;margin-top:6px}.msg.ok{color:#22c55e}.msg.err{color:#ef4444}
.err{color:#ef4444}.empty,.loading{color:var(--muted);padding:18px 0}
footer{text-align:center;color:var(--muted);font-size:12px;padding:22px}
</style></head>
<body>
<header><div class="logo"></div><h1 id="brand" style="cursor:pointer">__TITLE__</h1>
<div id="userbox"><span class="uname" id="uname"></span><button id="logout">Sair</button></div></header>

<div id="authview" style="display:none"><main><div class="card auth-card">
<h2>Bem-vindo</h2><p class="muted">Acesse para usar a aplicação.</p>
<div class="authtabs"><button id="tabLogin" class="active" type="button">Entrar</button>
<button id="tabReg" type="button">Criar conta</button></div>
<form id="loginForm" novalidate>
<label>E-mail<input id="lEmail" type="email" autocomplete="email" required></label>
<label>Senha<input id="lPass" type="password" autocomplete="current-password" required></label>
<div class="msg err" id="lMsg"></div>
<button type="submit">Entrar</button></form>
<form id="regForm" style="display:none" novalidate>
<label>Nome<input id="rName" type="text" autocomplete="name"></label>
<label>E-mail<input id="rEmail" type="email" autocomplete="email" required></label>
<label>Senha<input id="rPass" type="password" autocomplete="new-password" required
placeholder="Ao menos 8 caracteres, com letras e números"></label>
<div class="msg err" id="rMsg"></div>
<button type="submit">Criar conta e entrar</button></form>
</div></main></div>

<div id="app" style="display:none"><nav id="nav"></nav>
<main><div class="card" id="view"></div></main></div>
<footer>__TITLE__ — aplicação do domínio de __ENTITY__</footer>
<script>
const CONTRACT = __CONTRACT__;
// Telas de auth são tratadas pelo gate fixo (abaixo) — não entram na navegação do contrato.
const SCREENS = (CONTRACT.screens || []).filter(s=>s.type!=='auth');
const ENTRY = (SCREENS.find(s=>s.id===CONTRACT.entry_screen) ? CONTRACT.entry_screen
  : (SCREENS[0]||{}).id);
const TRANS = CONTRACT.transitions || [];
const BY_ID = Object.fromEntries(SCREENS.map(s=>[s.id,s]));
const API_BASE = location.pathname.replace(/\\/+$/,'') + '/api';
const esc = (s)=>String(s==null?'':s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
let LAST_ERROR = '';
let TOKEN = localStorage.getItem('app_token') || '';
let ME = null;
const CTA_LABEL = {cta_next:'Continuar',cta_back:'Voltar à lista',cta_retry:'Tentar de novo',
  cta_create:'Novo',cta_list:'Ver lista',brand:'Início'};

async function api(path,opts){
  opts = opts || {};
  const headers = {};
  if(opts.body) headers['Content-Type'] = 'application/json';
  if(TOKEN) headers['Authorization'] = 'Bearer ' + TOKEN;
  const res = await fetch(API_BASE + path, {
    method: opts.method || 'GET', headers,
    body: opts.body ? JSON.stringify(opts.body) : undefined});
  const txt = await res.text(); let data = null;
  try { data = txt ? JSON.parse(txt) : null; } catch { data = {raw:txt}; }
  if(!res.ok){
    if(res.status===401 && path.indexOf('/v1/auth/')!==0){ setToken('',null); showAuth(); }
    const e = new Error((data && data.detail) || res.statusText || 'erro');
    e.status = res.status; e.data = data; throw e; }
  return data;
}
function view(){ return document.getElementById('view'); }

// ---- Sessão / gate de autenticação ----
function setToken(t,user){ TOKEN=t||''; ME=user||null;
  if(t) localStorage.setItem('app_token',t); else localStorage.removeItem('app_token'); }
function showAuth(){ document.getElementById('app').style.display='none';
  document.getElementById('userbox').style.display='none';
  document.getElementById('authview').style.display=''; }
function showApp(){ document.getElementById('authview').style.display='none';
  document.getElementById('app').style.display='';
  const ub=document.getElementById('userbox'); ub.style.display='flex';
  document.getElementById('uname').textContent = (ME&&(ME.displayName||ME.email))||'';
  route(); }
async function boot(){
  if(TOKEN){ try{ ME = await api('/v1/auth/me'); showApp(); return; }catch(e){ setToken('',null); } }
  showAuth();
}
function doLogout(){ if(TOKEN){ api('/v1/auth/logout',{method:'POST'}).catch(()=>{}); }
  setToken('',null); showAuth(); }
function authTab(login){
  document.getElementById('tabLogin').classList.toggle('active',login);
  document.getElementById('tabReg').classList.toggle('active',!login);
  document.getElementById('loginForm').style.display = login?'':'none';
  document.getElementById('regForm').style.display = login?'none':'';
}
document.getElementById('tabLogin').onclick=()=>authTab(true);
document.getElementById('tabReg').onclick=()=>authTab(false);
document.getElementById('logout').onclick=doLogout;
document.getElementById('loginForm').addEventListener('submit', async e=>{
  e.preventDefault(); const m=document.getElementById('lMsg'); m.textContent='';
  const btn=e.target.querySelector('button'); btn.disabled=true;
  try{ const d = await api('/v1/auth/login',{method:'POST',
      body:{email:document.getElementById('lEmail').value.trim(),password:document.getElementById('lPass').value}});
    setToken(d.token,d.user); showApp();
  }catch(err){ m.textContent=(err.data&&err.data.detail)||'Não foi possível entrar.'; }
  finally{ btn.disabled=false; }
});
document.getElementById('regForm').addEventListener('submit', async e=>{
  e.preventDefault(); const m=document.getElementById('rMsg'); m.textContent='';
  const btn=e.target.querySelector('button'); btn.disabled=true;
  try{ const d = await api('/v1/auth/register',{method:'POST',
      body:{name:document.getElementById('rName').value.trim(),
        email:document.getElementById('rEmail').value.trim(),
        password:document.getElementById('rPass').value}});
    setToken(d.token,d.user); showApp();
  }catch(err){ m.textContent=(err.data&&err.data.detail)||'Não foi possível criar a conta.'; }
  finally{ btn.disabled=false; }
});

// ---- Navegação do contrato + gestão de usuários ----
function ctasOf(id){ return TRANS.filter(t=>(t.from===id || t.from==='*') && BY_ID[t.to]); }
function ctaButtons(id){
  const cs = ctasOf(id); if(!cs.length) return '';
  return '<div class="ctas">'+cs.map(t=>{
    const label = CTA_LABEL[t.trigger] || (BY_ID[t.to]||{}).title || t.to;
    return `<button class="primary" data-goto="${esc(t.to)}">${esc(label)}</button>`;
  }).join('')+'</div>';
}
function navBar(activeId){
  const main = SCREENS.filter(s=>s.type!=='confirm' && s.type!=='error');
  let html = main.map(s=>
    `<button data-goto="${esc(s.id)}" class="${s.id===activeId?'active':''}">${esc(s.title)}</button>`
  ).join('');
  if(ME && ME.role==='admin'){
    html += `<button data-goto="__users__" class="${activeId==='__users__'?'active':''}">Usuários</button>`;
  }
  document.getElementById('nav').innerHTML = html;
}
async function renderList(s){
  const v = view();
  v.innerHTML = `<h2>${esc(s.title)}</h2><p class="muted">${esc(s.purpose||'')}</p>`
    + `<div class="loading">Carregando…</div>${ctaButtons(s.id)}`;
  const b = (s.binds||[]).find(x=>x.on==='mount' && x.method==='GET');
  if(!b){ const l=v.querySelector('.loading'); if(l) l.remove(); return; }
  try{
    const d = await api(b.path);
    const rows = (d && (d.items || d[b.map_to])) || (Array.isArray(d)?d:[]);
    const box = v.querySelector('.loading');
    if(!rows.length){ box.textContent = 'Nada por aqui ainda.'; return; }
    const cols = Object.keys(rows[0]);
    box.outerHTML = `<table><thead><tr>${cols.map(c=>`<th>${esc(c)}</th>`).join('')}</tr></thead>`
      + `<tbody>${rows.map(it=>'<tr>'+cols.map(c=>`<td>${esc(it[c])}</td>`).join('')+'</tr>').join('')}</tbody></table>`;
  }catch(e){ const box=v.querySelector('.loading'); if(box){ box.textContent='Falha ao carregar — tente de novo.'; box.className='err'; } }
}
function renderForm(s){
  const v = view();
  const inputs = (s.fields||[]).map(f=>`<label>${esc(f.label)}${f.required?' *':''}`
    + `<input name="${esc(f.name)}" type="${esc(f.type)}" ${f.required?'required':''}></label>`).join('');
  v.innerHTML = `<h2>${esc(s.title)}</h2><p class="muted">${esc(s.purpose||'')}</p>`
    + `<form id="f">${inputs}<button type="submit">Enviar</button><div class="msg" id="m"></div></form>`;
  const b = (s.binds||[]).find(x=>x.on==='submit');
  document.getElementById('f').addEventListener('submit', async e=>{
    e.preventDefault();
    if(!b){ document.getElementById('m').textContent = 'Sem endpoint configurado.'; return; }
    const body = {}; new FormData(e.target).forEach((val,k)=>{ body[k]=val; });
    const btn = e.target.querySelector('button[type=submit]'); btn.disabled = true;
    try{
      await api(b.path, {method: b.method, body});
      go(b.success_to || 'confirm');
    }catch(err){
      LAST_ERROR = (err.data && err.data.detail) || err.message || 'erro';
      go(b.error_to || 'error');
    }finally{ btn.disabled = false; }
  });
}
function renderMessage(s){
  const extra = (s.type==='error' && LAST_ERROR) ? `<p class="err">${esc(LAST_ERROR)}</p>` : '';
  view().innerHTML = `<h2>${esc(s.title)}</h2><p class="muted">${esc(s.purpose||'')}</p>${extra}${ctaButtons(s.id)}`;
}
function renderHub(s){
  view().innerHTML = `<h2>${esc(s.title)}</h2><p class="muted">${esc(s.purpose||'')}</p>${ctaButtons(s.id)}`;
}
async function renderUsers(){
  navBar('__users__');
  const v = view();
  v.innerHTML = `<h2>Usuários</h2><p class="muted">Cadastro e gestão de contas (administrador).</p>`
    + `<form id="uc" class="urow"><input id="ucName" placeholder="Nome">`
    + `<input id="ucEmail" type="email" placeholder="E-mail" required>`
    + `<input id="ucPass" type="password" placeholder="Senha (8+, letras e números)" required>`
    + `<select id="ucRole"><option value="user">Usuário</option><option value="admin">Admin</option></select>`
    + `<button type="submit">Criar</button></form><div class="msg err" id="uMsg"></div>`
    + `<div id="utable" class="loading">Carregando…</div>`;
  document.getElementById('uc').addEventListener('submit', async e=>{
    e.preventDefault(); const m=document.getElementById('uMsg'); m.textContent='';
    try{ await api('/v1/users',{method:'POST',body:{
        displayName:document.getElementById('ucName').value.trim(),
        email:document.getElementById('ucEmail').value.trim(),
        password:document.getElementById('ucPass').value,
        role:document.getElementById('ucRole').value}});
      document.getElementById('uc').reset(); loadUsers();
    }catch(err){ m.textContent=(err.data&&err.data.detail)||'Falha ao criar usuário.'; }
  });
  await loadUsers();
}
async function loadUsers(){
  const box = document.getElementById('utable');
  try{
    const d = await api('/v1/users');
    const rows = d.items||[];
    box.className=''; box.innerHTML = `<table><thead><tr><th>E-mail</th><th>Nome</th><th>Papel</th><th>Status</th><th>Ações</th></tr></thead><tbody>`
      + rows.map(u=>`<tr><td>${esc(u.email)}</td><td>${esc(u.displayName||'—')}</td>`
        + `<td>${u.role==='admin'?'Admin':'Usuário'}</td><td>${u.disabled?'Desativado':'Ativo'}</td>`
        + `<td class="uacts"><button data-uact="role" data-id="${u.id}" data-role="${u.role==='admin'?'user':'admin'}">${u.role==='admin'?'Rebaixar':'Promover'}</button>`
        + `<button data-uact="toggle" data-id="${u.id}" data-dis="${u.disabled?'false':'true'}">${u.disabled?'Ativar':'Desativar'}</button>`
        + `<button data-uact="del" data-id="${u.id}">Remover</button></td></tr>`).join('')
      + `</tbody></table>`;
  }catch(e){ box.className='err'; box.textContent='Falha ao carregar usuários.'; }
}
async function usersAction(btn){
  const id=btn.dataset.id, m=document.getElementById('uMsg'); if(m) m.textContent='';
  try{
    if(btn.dataset.uact==='role') await api('/v1/users/'+id,{method:'PATCH',body:{role:btn.dataset.role}});
    else if(btn.dataset.uact==='toggle') await api('/v1/users/'+id,{method:'PATCH',body:{disabled:btn.dataset.dis==='true'}});
    else if(btn.dataset.uact==='del'){ if(!confirm('Remover este usuário?')) return; await api('/v1/users/'+id,{method:'DELETE'}); }
    loadUsers();
  }catch(err){ if(m) m.textContent=(err.data&&err.data.detail)||'Falha na operação.'; }
}
async function render(id){
  if(id==='__users__'){ if(ME&&ME.role==='admin') return renderUsers(); id=ENTRY; }
  const s = BY_ID[id];
  if(!s){
    document.getElementById('nav').innerHTML = '';
    view().innerHTML = `<h2>Tela não encontrada</h2><p class="err">Rota inválida.</p>`
      + `<div class="ctas"><button class="primary" data-goto="${esc(ENTRY)}">Início</button></div>`;
    return;
  }
  navBar(id);
  if(s.type==='form') return renderForm(s);
  if(s.type==='list') return renderList(s);
  if(s.type==='confirm' || s.type==='error') return renderMessage(s);
  return renderHub(s);
}
function go(id){ location.hash = '#/' + id; }
function route(){
  if(!TOKEN){ showAuth(); return; }
  const id = location.hash.replace(/^#\\/?/,'');
  if(!id){ go(ENTRY); return; }   // redireciona para o entry (a URL reflete a tela)
  render(id);
}
document.addEventListener('click', e=>{
  const ub = e.target.closest('[data-uact]');
  if(ub){ e.preventDefault(); usersAction(ub); return; }
  const b = e.target.closest('[data-goto]');
  if(b){ e.preventDefault(); go(b.dataset.goto); }
});
document.getElementById('brand').addEventListener('click', ()=>{ if(TOKEN) go(ENTRY); });
window.addEventListener('hashchange', route);
boot();
</script></body></html>
"""

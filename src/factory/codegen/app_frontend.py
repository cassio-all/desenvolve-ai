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
nav{display:flex;gap:6px;flex-wrap:wrap;padding:14px 24px 0}
nav button{background:var(--surface);border:1px solid var(--border);color:var(--muted);
padding:8px 15px;border-radius:999px;cursor:pointer;font:inherit;font-size:13px;font-weight:600}
nav button.active{color:#fff;border-color:transparent;
background:linear-gradient(135deg,var(--accent),var(--accent2))}
main{max-width:900px;margin:22px auto;padding:0 24px 60px}
.card{background:var(--surface);border:1px solid var(--border);border-radius:var(--radius);
padding:26px;box-shadow:0 8px 30px -18px rgba(0,0,0,.4)}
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
.ctas{display:flex;gap:10px;flex-wrap:wrap;margin-top:18px}
.msg{font-size:13px;min-height:1.2em;margin-top:6px}.msg.ok{color:#22c55e}.msg.err{color:#ef4444}
.err{color:#ef4444}.empty,.loading{color:var(--muted);padding:18px 0}
footer{text-align:center;color:var(--muted);font-size:12px;padding:22px}
</style></head>
<body>
<header><div class="logo"></div><h1 id="brand" style="cursor:pointer">__TITLE__</h1></header>
<nav id="nav"></nav>
<main><div class="card" id="view"></div></main>
<footer>__TITLE__ — aplicação do domínio de __ENTITY__</footer>
<script>
const CONTRACT = __CONTRACT__;
const SCREENS = CONTRACT.screens || [];
const ENTRY = CONTRACT.entry_screen;
const TRANS = CONTRACT.transitions || [];
const BY_ID = Object.fromEntries(SCREENS.map(s=>[s.id,s]));
const API_BASE = location.pathname.replace(/\\/+$/,'') + '/api';
const esc = (s)=>String(s==null?'':s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
let LAST_ERROR = '';
const CTA_LABEL = {cta_next:'Continuar',cta_back:'Voltar à lista',cta_retry:'Tentar de novo',
  cta_create:'Novo',cta_list:'Ver lista',brand:'Início'};

async function api(path,opts){
  opts = opts || {};
  const res = await fetch(API_BASE + path, {
    method: opts.method || 'GET',
    headers: opts.body ? {'Content-Type':'application/json'} : undefined,
    body: opts.body ? JSON.stringify(opts.body) : undefined});
  const txt = await res.text(); let data = null;
  try { data = txt ? JSON.parse(txt) : null; } catch { data = {raw:txt}; }
  if(!res.ok){ const e = new Error((data && data.detail) || res.statusText || 'erro');
    e.status = res.status; e.data = data; throw e; }
  return data;
}
function view(){ return document.getElementById('view'); }
function ctasOf(id){ return TRANS.filter(t=>t.from===id || t.from==='*'); }
function ctaButtons(id){
  const cs = ctasOf(id); if(!cs.length) return '';
  return '<div class="ctas">'+cs.map(t=>{
    const label = CTA_LABEL[t.trigger] || (BY_ID[t.to]||{}).title || t.to;
    return `<button class="primary" data-goto="${esc(t.to)}">${esc(label)}</button>`;
  }).join('')+'</div>';
}
function navBar(activeId){
  const main = SCREENS.filter(s=>s.type!=='confirm' && s.type!=='error');
  document.getElementById('nav').innerHTML = main.map(s=>
    `<button data-goto="${esc(s.id)}" class="${s.id===activeId?'active':''}">${esc(s.title)}</button>`
  ).join('');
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
async function render(id){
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
  const id = location.hash.replace(/^#\\/?/,'');
  if(!id){ go(ENTRY); return; }   // redireciona para o entry (a URL reflete a tela)
  render(id);
}
document.addEventListener('click', e=>{
  const b = e.target.closest('[data-goto]');
  if(b){ e.preventDefault(); go(b.dataset.goto); }
});
document.getElementById('brand').addEventListener('click', ()=>go(ENTRY));
window.addEventListener('hashchange', route);
route();
</script></body></html>
"""

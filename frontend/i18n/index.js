/* ============================================================================
   i18n do portal — runtime puro (sem bundler, sem dependências).
   Carregado ANTES de app.js, de forma SÍNCRONA, para que:
     - `t()` esteja disponível já na avaliação dos `const` de topo de app.js;
     - o HTML estático (tela de login etc.) nasça traduzido, sem "flash" de PT
       para quem lê em EN/ES no primeiro load.
   Os dicionários (pt-BR/en/es) são registrados em window.__I18N_DICTS pelos
   arquivos i18n/*.js carregados antes deste. PT-BR é a fonte da verdade das
   chaves; faltando tradução, cai para pt-BR e, por fim, para a própria chave.
   Detecção: localStorage('factory_lang') → navigator.languages → 'pt-BR'.
   NÃO usa IP/geolocalização.
   ========================================================================== */
(function () {
  "use strict";

  var DICTS = window.__I18N_DICTS || (window.__I18N_DICTS = {});
  var SUPPORTED = ["pt-BR", "en", "es"];
  var DEFAULT = "pt-BR";
  var STORAGE_KEY = "factory_lang";
  var active = DEFAULT;

  // pt/pt-BR/pt-PT → pt-BR · en/en-US/en-GB → en · es/es-ES/es-MX → es · resto → null
  function normalize(raw) {
    if (!raw) return null;
    var s = String(raw).toLowerCase();
    if (s.indexOf("pt") === 0) return "pt-BR";
    if (s.indexOf("en") === 0) return "en";
    if (s.indexOf("es") === 0) return "es";
    return null;
  }

  // 1) override manual (localStorage) → 2) idioma do navegador → 3) fallback pt-BR
  function detect() {
    try {
      var saved = normalize(localStorage.getItem(STORAGE_KEY));
      if (saved) return saved;
    } catch (e) { /* localStorage indisponível (modo privado) — segue para o navegador */ }
    var langs = (navigator.languages && navigator.languages.length)
      ? navigator.languages
      : [navigator.language || navigator.userLanguage];
    for (var i = 0; i < langs.length; i++) {
      var n = normalize(langs[i]);
      if (n) return n;
    }
    return DEFAULT;
  }

  function dictFor(lang) { return DICTS[lang] || DICTS[DEFAULT] || {}; }

  // t('chave') / t('chave', {name}) — interpola {placeholders}. Fallback: ativo → pt-BR → chave.
  function t(key, params) {
    var d = dictFor(active);
    var val = Object.prototype.hasOwnProperty.call(d, key) ? d[key] : undefined;
    if (val === undefined) {
      var fb = DICTS[DEFAULT] || {};
      val = Object.prototype.hasOwnProperty.call(fb, key) ? fb[key] : key;
    }
    if (params) {
      val = String(val).replace(/\{(\w+)\}/g, function (m, k) {
        return (params[k] !== undefined && params[k] !== null) ? params[k] : m;
      });
    }
    return val;
  }

  // Aplica traduções ao DOM estático:
  //   data-i18n            → textContent
  //   data-i18n-html       → innerHTML (strings ricas AUTORADAS por nós; nunca dados do usuário)
  //   data-i18n-placeholder|title|aria-label → atributo correspondente
  var ATTRS = ["placeholder", "title", "aria-label"];
  function applyI18n(root) {
    root = root || document;
    var nodes = root.querySelectorAll("[data-i18n]");
    for (var i = 0; i < nodes.length; i++) {
      nodes[i].textContent = t(nodes[i].getAttribute("data-i18n"));
    }
    var htmlNodes = root.querySelectorAll("[data-i18n-html]");
    for (var j = 0; j < htmlNodes.length; j++) {
      htmlNodes[j].innerHTML = t(htmlNodes[j].getAttribute("data-i18n-html"));
    }
    for (var a = 0; a < ATTRS.length; a++) {
      var attr = ATTRS[a];
      var an = root.querySelectorAll("[data-i18n-" + attr + "]");
      for (var k = 0; k < an.length; k++) {
        an[k].setAttribute(attr, t(an[k].getAttribute("data-i18n-" + attr)));
      }
    }
    if (root === document || root === document.documentElement || root === document.body) {
      document.title = t("meta.title");
      var md = document.querySelector('meta[name="description"]');
      if (md) md.setAttribute("content", t("meta.description"));
    }
  }

  // Troca o idioma ativo. `opts.persist === false` (uso interno/boot) não grava no localStorage.
  function setLang(lang, opts) {
    var n = normalize(lang) || DEFAULT;
    active = n;
    document.documentElement.lang = n;
    if (!opts || opts.persist !== false) {
      try { localStorage.setItem(STORAGE_KEY, n); } catch (e) { /* modo privado — ignora */ }
    }
    applyI18n(document);
    syncSelector();
    dispatchChanged(n);
  }

  function getLang() { return active; }

  function dispatchChanged(lang) {
    var ev;
    try {
      ev = new CustomEvent("i18n:changed", { detail: { lang: lang } });
    } catch (e) {
      ev = document.createEvent("CustomEvent");
      ev.initCustomEvent("i18n:changed", true, false, { lang: lang });
    }
    window.dispatchEvent(ev);
  }

  // ---- Seletor de idioma (discreto, na topbar) ----
  function syncSelector() {
    var sel = document.getElementById("langSelect");
    if (sel && sel.value !== active) sel.value = active;
  }
  function wireSelector() {
    var sel = document.getElementById("langSelect");
    if (!sel) return;
    sel.value = active;
    sel.addEventListener("change", function () { setLang(sel.value); });
  }

  // ---- Boot síncrono: define idioma + <html lang> antes de qualquer render ----
  active = detect();
  document.documentElement.lang = active;

  window.i18n = {
    t: t, applyI18n: applyI18n, setLang: setLang, getLang: getLang,
    normalize: normalize, supported: SUPPORTED, "default": DEFAULT,
  };
  window.t = t;              // helper global usado por app.js
  window.applyI18n = applyI18n;

  // Os scripts ficam no fim do <body>, então o DOM estático já está parseado aqui.
  function boot() { applyI18n(document); wireSelector(); }
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", boot);
  } else {
    boot();
  }
})();

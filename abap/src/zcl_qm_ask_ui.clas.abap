"! SAP QM Fragen: die Seite der Webanwendung.
"! Erzeugt aus web/index.html mit web/werkzeuge/abap-seite-erzeugen.mjs. Nicht von Hand ändern.
CLASS zcl_qm_ask_ui DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-METHODS get
      RETURNING VALUE(rv_html) TYPE string.

  PRIVATE SECTION.
    CLASS-DATA gt_part TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    CLASS-METHODS a IMPORTING s TYPE string.
    CLASS-METHODS n IMPORTING s TYPE string.
    CLASS-METHODS p1.
    CLASS-METHODS p2.
    CLASS-METHODS p3.
    CLASS-METHODS p4.
    CLASS-METHODS p5.
ENDCLASS.


CLASS zcl_qm_ask_ui IMPLEMENTATION.

  METHOD get.
    CLEAR gt_part.
    p1( ).
    p2( ).
    p3( ).
    p4( ).
    p5( ).
    rv_html = concat_lines_of( table = gt_part ).
  ENDMETHOD.

  METHOD a.
    APPEND s TO gt_part.
  ENDMETHOD.

  METHOD n.
    APPEND s && cl_abap_char_utilities=>newline TO gt_part.
  ENDMETHOD.

  METHOD p1.
    n( `<!DOCTYPE html>` ).
    n( `<html lang="de">` ).
    n( `<head>` ).
    n( `<meta charset="utf-8">` ).
    n( `<meta name="viewport" content="width=device-width, initial-scale=1">` ).
    n( `<title>SAP QM Fragen</title>` ).
    n( `<link rel="icon" href="data:,">` ).
    n( `<style>` ).
    n( `:root{` ).
    a( `  --bg:#f3f6fc; --surface:#fff; --fg:#0b1530; --muted:#5a6478; --border:#dbe3f2; --line:#edf1f8; --soft:#f6f8f` ).
    n( `d;` ).
    a( `  --primary:#0851fd; --primary-hover:#0646db; --deep:#0a2a8c; --on-primary:#fff; --primary-soft:#e6eeff; --rin` ).
    n( `g:#0851fd;` ).
    a( `  --series:#0851fd; --series-2:#7aa2ff; --good:#0aac23; --warning:#fbb315; --critical:#dc3c3d; --err-soft:#fde` ).
    n( `cec; --err-ink:#8f1f20;` ).
    n( `  --shadow:0 10px 30px rgba(11,21,48,.07); --r:20px;` ).
    n( `  --font:"Poppins","Segoe UI Variable Text","Segoe UI",system-ui,-apple-system,Roboto,Arial,sans-serif;` ).
    n( `}` ).
    n( `*{box-sizing:border-box}` ).
    n( `html{background:var(--bg)}` ).
    a( `body{margin:0;background:var(--bg);color:var(--fg);font:15px/1.55 var(--font);display:grid;grid-template-colum` ).
    n( `ns:264px minmax(0,1fr);min-height:100vh}` ).
    n( `button,input,select{font:inherit;color:inherit}` ).
    n( `:focus-visible{outline:2px solid var(--ring);outline-offset:2px}` ).
    n( `.side{position:sticky;top:0;height:100vh;padding:14px 0 14px 14px}` ).
    a( `.side-in{height:100%;border-radius:24px;background:linear-gradient(180deg,#0851fd 0%,#0a44d6 50%,#0a2a8c 100%)` ).
    a( `;color:#fff;display:flex;flex-direction:column;padding:26px 0 22px;box-shadow:0 18px 40px rgba(8,81,253,.28);o` ).
    n( `verflow:auto}` ).
    n( `.side :focus-visible{outline-color:#fff}` ).
    n( `.brand{font-weight:600;font-size:18px;display:flex;align-items:center;gap:12px;padding:0 26px 28px}` ).
    a( `.brand b{background:#fff;color:var(--primary);border-radius:10px;padding:5px 9px;font-size:14px;font-weight:70` ).
    n( `0;letter-spacing:.02em}` ).
    n( `.nav{display:flex;flex-direction:column;gap:4px}` ).
    a( `.nav button{border:0;border-left:4px solid transparent;background:none;padding:12px 22px;min-height:46px;curso` ).
    a( `r:pointer;color:rgba(255,255,255,.9);font-weight:500;text-align:left;border-radius:0 12px 12px 0;margin-right:` ).
    n( `14px}` ).
    n( `.nav button:hover{background:rgba(255,255,255,.1)}` ).
    a( `.nav button[aria-current=page]{background:rgba(255,255,255,.16);border-left-color:#fff;color:#fff;font-weight:` ).
    n( `600}` ).
    n( `.side-note{padding:0 26px;font-size:13.5px;line-height:1.5;color:rgba(255,255,255,.9)}` ).
    a( `.sys{margin-top:auto;padding:18px 26px 0;color:rgba(255,255,255,.9);font-size:13px;line-height:1.5;overflow-wr` ).
    n( `ap:anywhere}` ).
    a( `.demo-flag{margin:14px 14px 0;padding:10px 12px;border-radius:12px;background:rgba(255,255,255,.14);font-size:` ).
    n( `13px;line-height:1.45}` ).
    n( `.demo-flag a{color:#fff;font-weight:600}` ).
    n( `main{padding:30px 30px 44px;max-width:1500px;width:100%;min-width:0}` ).
    a( `h1{font-size:30px;line-height:1.2;font-weight:700;letter-spacing:-.01em;margin:0 0 6px} h2{font-size:16px;font` ).
    n( `-weight:600;margin:0} .sub{color:var(--muted);margin:0 0 20px;max-width:80ch}` ).
    n( `.bar{display:flex;flex-wrap:wrap;gap:12px;align-items:end;margin-bottom:20px}` ).
    n( `label.f{display:flex;flex-direction:column;gap:4px;font-size:13.5px;color:var(--muted)}` ).
    a( `input,select{background:var(--surface);border:1px solid var(--border);border-radius:12px;padding:8px 12px;min-` ).
    n( `height:44px}` ).
    n( `input:hover,select:hover{border-color:#b7c5e3}` ).
    a( `.btn{border:1px solid var(--border);background:var(--surface);border-radius:12px;padding:8px 16px;min-height:4` ).
    n( `4px;cursor:pointer;font-weight:600;transition:background .15s,border-color .15s,box-shadow .15s}` ).
    n( `.btn:hover{background:var(--soft);border-color:#b7c5e3} .btn[disabled]{opacity:.5;cursor:default}` ).
    a( `.btn.p{background:var(--primary);border-color:var(--primary);color:var(--on-primary);box-shadow:0 8px 18px rgb` ).
    n( `a(8,81,253,.26)} .btn.p:hover{background:var(--primary-hover);border-color:var(--primary-hover)}` ).
    n( `.btn.s{min-height:36px;padding:4px 12px;font-size:13.5px;border-radius:10px}` ).
    a( `.link{border:0;background:none;color:var(--primary);cursor:pointer;padding:6px 4px;min-height:36px;font-size:1` ).
    n( `3.5px;font-weight:500;text-decoration:none}` ).
    n( `.link:hover{text-decoration:underline}` ).
    n( `.grid{display:grid;gap:20px;grid-template-columns:repeat(12,minmax(0,1fr))}` ).
    a( `.card{background:var(--surface);border:0;border-radius:var(--r);box-shadow:var(--shadow);padding:22px;min-widt` ).
    n( `h:0;grid-column:span 6}` ).
    n( `.card.tile{grid-column:span 3;display:flex;flex-direction:column;gap:2px} .card.wide{grid-column:span 12}` ).
    a( `@media(max-width:1100px){.card,.card.tile{grid-column:span 12}} @media(min-width:600px) and (max-width:1100px)` ).
    n( `{.card.tile{grid-column:span 6}}` ).
    a( `.card-h{display:flex;flex-wrap:wrap;align-items:start;justify-content:space-between;gap:4px 8px;margin-bottom:` ).
    n( `14px}` ).
    n( `.card-h .tools{display:flex;flex-wrap:wrap;gap:2px}` ).
    a( `.tile .num{font-size:30px;font-weight:700;line-height:1.15;letter-spacing:-.01em;font-variant-numeric:tabular-` ).
    n( `nums} .tile .lbl{order:-1;color:var(--fg);font-size:14px;font-weight:500}` ).
    n( `.muted{color:var(--muted)} .small{font-size:13.5px}` ).
    a( `.msg{border-radius:12px;padding:10px 14px;font-size:14px;background:var(--line)} .msg.err{background:var(--err` ).
    n( `-soft);color:var(--err-ink)}` ).
    a( `.rows{display:grid;grid-template-columns:minmax(80px,34%) 1fr auto;gap:10px 12px;align-items:center;font-size:` ).
    n( `14px}` ).
    a( `.rows .l{overflow:hidden;text-overflow:ellipsis;white-space:nowrap} .rows .v{text-align:right;font-variant-num` ).
    n( `eric:tabular-nums;font-weight:600}` ).
    a( `.track{height:10px;position:relative;background:var(--line);border-radius:999px} .track i{position:absolute;le` ).
    a( `ft:0;top:0;bottom:0;background:linear-gradient(90deg,var(--series-2),var(--series));border-radius:999px;min-wi` ).
    n( `dth:6px}` ).
    n( `.rowhit{display:contents;cursor:default} .rowhit:hover .track i{filter:brightness(.9)}` ).
    n( `.stat{display:inline-flex;align-items:center;gap:6px} .stat svg{flex-shrink:0}` ).
    a( `.cols{display:flex;align-items:flex-end;gap:3px;height:180px;padding-top:6px;border-bottom:1px solid var(--lin` ).
    n( `e)}` ).
    a( `.cols .c{flex:1;min-width:3px;height:100%;display:flex;align-items:flex-end;justify-content:center} .cols .c i` ).
    a( `{display:block;width:100%;max-width:16px;background:linear-gradient(180deg,var(--series) 0%,rgba(8,81,253,.28)` ).
    n( ` 100%);border-radius:999px 999px 0 0;min-height:2px}` ).
    n( `.cols .c:hover i{filter:brightness(.9)}` ).
    n( `.xax{display:flex;justify-content:space-between;color:var(--muted);font-size:12px;margin-top:6px}` ).
    n( `.scroll{overflow:auto;max-height:520px;border:1px solid var(--line);border-radius:14px}` ).
    a( `table{border-collapse:collapse;width:100%;font-size:13.5px} th,td{padding:9px 12px;text-align:left;border-bott` ).
    n( `om:1px solid var(--line);white-space:nowrap}` ).
    a( `th{position:sticky;top:0;background:var(--soft);font-weight:600;z-index:1} th button{border:0;background:none;` ).
    n( `font:inherit;font-weight:600;cursor:pointer;padding:0}` ).
    n( `tbody tr:hover td{background:var(--soft)}` ).
    a( `td.n,th.n{text-align:right;font-variant-numeric:tabular-nums} th small{display:block;color:var(--muted);font-w` ).
    n( `eight:400}` ).
    a( `#tip{position:fixed;z-index:20;pointer-events:none;background:var(--fg);color:#fff;border-radius:10px;padding:` ).
    n( `7px 10px;font-size:13px;max-width:320px;display:none;box-shadow:0 8px 20px rgba(11,21,48,.25)}` ).
    a( `.qb{display:grid;gap:20px;grid-template-columns:minmax(260px,1fr) minmax(280px,1.2fr) minmax(300px,1.3fr)} @me` ).
    n( `dia(max-width:1250px){.qb{grid-template-columns:1fr}}` ).
    a( `.step{display:inline-grid;place-items:center;width:26px;height:26px;border-radius:50%;background:var(--primary` ).
    n( `);color:#fff;font-size:13px;font-weight:600;margin-right:8px}` ).
    n( `.list{max-height:330px;overflow:auto;border:1px solid var(--line);border-radius:14px}` ).
    a( `.list button,.list label{display:flex;gap:8px;align-items:baseline;width:100%;text-align:left;border:0;border-` ).
    n( `bottom:1px solid var(--line);background:none;padding:9px 12px;min-height:44px;cursor:pointer}` ).
    a( `.list button:hover,.list label:hover{background:var(--primary-soft)} .list code,.chip code{font:600 13px ui-mo` ).
    n( `nospace,Consolas,monospace}` ).
    n( `.list .d{color:var(--muted);font-size:13.5px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}` ).
    a( `.chip{border:1px solid var(--line);background:var(--soft);border-radius:14px;padding:12px;margin-bottom:8px} .` ).
    n( `chip .how{font-size:13.5px;color:var(--muted);margin:4px 0}` ).
    a( `.line{display:flex;flex-wrap:wrap;gap:6px;align-items:center;margin-bottom:6px} .line select,.line input{min-h` ).
    n( `eight:40px;padding:6px 10px;min-width:0} .line input{flex:1 1 90px}` ).
    n( `.key{font-size:11px;border:1px solid var(--border);border-radius:6px;padding:0 5px;color:var(--muted)}` ).
    a( `dialog{border:0;border-radius:var(--r);padding:24px;width:min(720px,94vw);max-height:88vh;box-shadow:0 30px 80` ).
    n( `px rgba(11,21,48,.3);color:var(--fg)} dialog::backdrop{background:rgba(11,21,48,.45)}` ).
    a( `.spin{display:inline-block;width:16px;height:16px;border:2px solid var(--border);border-top-color:var(--primar` ).
    n( `y);border-radius:50%;animation:sp .8s linear infinite;vertical-align:-3px}` ).
    a( `@keyframes sp{to{transform:rotate(360deg)}} @media(prefers-reduced-motion:reduce){.spin{animation:none}.btn{tr` ).
    n( `ansition:none}}` ).
    n( `@media(max-width:900px){` ).
    n( `  body{display:block}` ).
    n( `  .side{position:static;height:auto;padding:10px 10px 0}` ).
    n( `  .side-in{border-radius:18px;padding:16px 0 14px;overflow:visible}` ).
    n( `  .brand{padding:0 18px 12px}` ).
    n( `  .nav{flex-direction:row;flex-wrap:wrap;padding:0 12px;gap:6px}` ).
    n( `  .nav button{border-left:0;border-radius:10px;margin:0;padding:8px 12px;min-height:44px}` ).
    n( `  .side-note{display:none}` ).
    n( `  .sys{margin-top:8px;padding:6px 18px 0}` ).
    n( `  main{padding:20px 14px 36px}` ).
    n( `  h1{font-size:24px}` ).
    n( `}` ).
    n( `a.btn{color:var(--fg)}` ).
    n( `.ask{margin-bottom:10px} .ask-row{display:flex;gap:8px;margin-top:4px}` ).
    a( `.ask-row input{flex:1;min-width:0;font-size:17px;padding:12px 16px;min-height:54px;border-radius:14px;box-shad` ).
    n( `ow:var(--shadow);border-color:transparent} .ask-row .btn{min-height:54px;border-radius:14px;padding:8px 22px}` ).
    a( `.sug{display:flex;flex-wrap:wrap;gap:8px;margin:0 0 18px} .sug button{border:1px solid var(--border);backgroun` ).
    n( `d:var(--surface);border-radius:999px;padding:8px 14px;min-height:40px;cursor:pointer;font-size:14px}` ).
    a( `.sug button:hover{background:var(--primary-soft);border-color:var(--primary)} .sug .h{align-self:center;color:` ).
    n( `var(--muted);font-size:14px}` ).
    a( `.verst{display:grid;grid-template-columns:max-content 1fr;gap:6px 16px;margin:0;font-size:15px} .verst dt{colo` ).
    n( `r:var(--muted)} .verst dd{margin:0}` ).
    a( `.gross{font-size:44px;font-weight:700;line-height:1.1;font-variant-numeric:tabular-nums} .gross small{font-siz` ).
    n( `e:16px;font-weight:400;color:var(--muted);margin-left:8px}` ).
    a( `.hilfe{margin-top:16px} .hilfe summary{cursor:pointer;font-weight:600;min-height:32px} .hilfe dl{display:grid;` ).
    a( `grid-template-columns:max-content 1fr;gap:8px 16px;margin:12px 0 0;font-size:15px} .hilfe dt{color:var(--muted` ).
    n( `)} .hilfe dd{margin:0}` ).
    a( `pre.tech{background:var(--soft);border-radius:8px;padding:12px;overflow:auto;font:13px/1.5 ui-monospace,Consol` ).
    n( `as,monospace;margin:8px 0 0;white-space:pre-wrap}` ).
    n( `#antwort .card{margin-bottom:16px}` ).
    n( `@media(max-width:700px){.verst,.hilfe dl{grid-template-columns:1fr}.gross{font-size:34px}}` ).
    n( `</style>` ).
    n( `</head>` ).
    n( `<body>` ).
    n( `<aside class="side"><div class="side-in">` ).
    n( `  <div class="brand"><b>QM</b>Fragen</div>` ).
    n( `  <nav class="nav" id="nav" aria-label="Abschnitte"></nav>` ).
    n( `  <div class="sys" id="sys"></div>` ).
    n( `</div></aside>` ).
    n( `<main id="view" tabindex="-1">` ).
    n( `  <h1>QM Fragen</h1>` ).
    a( `  <p class="sub">Frage in normaler Sprache stellen, die Antwort kommt direkt aus SAP. Darunter steht immer, wi` ).
    n( `e die Frage verstanden wurde.</p>` ).
    n( `  <form class="ask" id="form">` ).
    n( `    <label class="f" for="frage">Deine Frage</label>` ).
    n( `    <div class="ask-row">` ).
    a( `      <input id="frage" type="text" autocomplete="off" spellcheck="false" placeholder="z. B. Rückweisungen Wer` ).
    n( `k 1010 im letzten Quartal nach Lieferant">` ).
    n( `      <button class="btn p" id="los">Fragen</button>` ).
    n( `    </div>` ).
    n( `  </form>` ).
    n( `  <div id="vorschlag"></div>` ).
    n( `  <div id="antwort"></div>` ).
    n( `  <details class="card wide hilfe"><summary>Was ich verstehe</summary><div id="hilfe"></div></details>` ).
    n( `</main>` ).
    n( `<div id="tip" role="tooltip"></div>` ).
    n( `<script>` ).
    n( `'use strict';` ).
    n( `/* ---------- Grundlagen ---------- */` ).
    n( `const BASE = location.pathname.replace(/index\.html$/, '').replace(/\/?$/, '/');` ).
    n( `const KEEP = new URLSearchParams([...new URLSearchParams(location.search)].filter(([k]) => /^sap-/.test(k)));` ).
    n( `const $ = (s, r = document) => r.querySelector(s);` ).
    n( `function h(tag, attrs, ...kids) {` ).
    n( `  const e = document.createElement(tag);` ).
    n( `  for (const [k, v] of Object.entries(attrs || {})) {` ).
    n( `    if (v == null || v === false) continue;` ).
    n( `    if (k.startsWith('on')) e.addEventListener(k.slice(2), v);` ).
    n( `    else if (k === 'class') e.className = v;` ).
    n( `    else if (k === 'html') e.innerHTML = v;` ).
    n( `    else if (k in e && typeof v !== 'string') e[k] = v;` ).
    n( `    else e.setAttribute(k, v === true ? '' : v);` ).
    n( `  }` ).
    a( `  for (const c of kids.flat(9)) if (c != null && c !== false) e.append(c.nodeType ? c : document.createTextNod` ).
    n( `e(c));` ).
    n( `  return e;` ).
    n( `}` ).
    n( `async function api(path, params, body) {` ).
  ENDMETHOD.

  METHOD p2.
    n( `  const url = new URL(BASE + 'api/' + path, location.origin);` ).
    n( `  for (const [k, v] of KEEP) url.searchParams.set(k, v);` ).
    n( `  for (const [k, v] of Object.entries(params || {})) url.searchParams.set(k, v);` ).
    n( `  let res;` ).
    n( `  try {` ).
    a( `    res = await fetch(url, body ? { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSO` ).
    n( `N.stringify(body), credentials: 'same-origin' } : { credentials: 'same-origin' });` ).
    n( `  } catch (e) { throw new Error('SAP ist nicht erreichbar.'); }` ).
    n( `  let data = null;` ).
    n( `  try { data = await res.json(); } catch (e) { /* keine JSON-Antwort */ }` ).
    a( `  if (!res.ok || !data || data.error) throw new Error((data && data.error) || ``SAP antwortet mit Status ${res.` ).
    n( `status}.``);` ).
    n( `  return data;` ).
    n( `}` ).
    n( `const NUM = new Set(['INT1', 'INT2', 'INT4', 'INT8', 'DEC', 'CURR', 'QUAN', 'FLTP', 'D16D', 'D34D']);` ).
    n( `const isNum = (c) => NUM.has(c.dt);` ).
    a( `const nf = (dec) => new Intl.NumberFormat('de-DE', { minimumFractionDigits: dec, maximumFractionDigits: dec })` ).
    n( `;` ).
    n( `function fmt(c, v) {` ).
    n( `  if (v == null || v === '') return '';` ).
    a( `  if (c.dt === 'DATS') { const d = String(v).replace(/-/g, ''); return /^0*$/.test(d) ? '' : ``${d.slice(6, 8)}` ).
    n( `.${d.slice(4, 6)}.${d.slice(0, 4)}``; }` ).
    a( `  if (c.dt === 'TIMS') { const t = String(v).replace(/:/g, ''); return /^0*$/.test(t) ? '' : ``${t.slice(0, 2)}` ).
    n( `:${t.slice(2, 4)}``; }` ).
    a( `  if (isNum(c)) { const n = Number(v); return Number.isFinite(n) ? nf(c.dt === 'FLTP' ? 2 : Math.min(c.dec || ` ).
    n( `0, 3)).format(n) : String(v); }` ).
    n( `  const s = String(v);` ).
    a( `  return c.cv && /^0+\d/.test(s) && /^\d+$/.test(s) ? s.replace(/^0+/, '') : s;   // führende Nullen von Schlü` ).
    n( `sseln ausblenden` ).
    n( `}` ).
    n( `async function runQuery(q) {` ).
    n( `  const r = await api('query', null, q);` ).
    n( `  r.rows = (r.rows || []).map((o) => r.columns.map((c) => o[c.id] ?? o[c.id.toLowerCase()]));` ).
    n( `  return r;` ).
    n( `}` ).
    n( `const tip = $('#tip');` ).
    n( `function hover(el, text) {` ).
    a( `  el.addEventListener('mousemove', (e) => { tip.textContent = text; tip.style.display = 'block'; tip.style.lef` ).
    n( `t = Math.min(e.clientX + 12, innerWidth - 330) + 'px'; tip.style.top = e.clientY + 14 + 'px'; });` ).
    n( `  el.addEventListener('mouseleave', () => { tip.style.display = 'none'; });` ).
    n( `  el.setAttribute('title', text);` ).
    n( `  return el;` ).
    n( `}` ).
    a( `const today = () => { const d = new Date(); return ``${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '` ).
    n( `0')}${String(d.getDate()).padStart(2, '0')}``; };` ).
    n( `` ).
    n( `/* === Sprachregeln: Anfang ===` ).
    n( `   Übersetzt eine Frage in normaler Sprache in eine Abfrage für die Schnittstelle (api/query).` ).
    n( `   Reine Funktion ohne Seite und ohne SAP: gleiche Frage, gleiches Datum -> gleiche Abfrage.` ).
    n( `   An dieser Stelle lässt sich später ein KI-Dienst anschließen, der dasselbe Ergebnis liefert. */` ).
    n( `const C = (f, agg, a) => ({ a: a || 'T1', f, agg: agg || '' });` ).
    n( `const N = () => ({ a: 'T1', f: '', agg: 'COUNT' });` ).
    n( `const F = (f, op, v, a) => ({ a: a || 'T1', f, op, v: v == null ? '' : v });` ).
    n( `const clone = (o) => JSON.parse(JSON.stringify(o));` ).
    n( `const ON = (la, lf, rf) => ({ la, lf, rf: rf || lf });` ).
    n( `const ZU_QALS = { tab: 'QALS', alias: 'T2', kind: 'I', cond: [ON('T1', 'PRUEFLOS')] };` ).
    n( `const ZU_QMEL = { tab: 'QMEL', alias: 'T2', kind: 'I', cond: [ON('T1', 'QMNUM')] };` ).
    n( `const ART = (la, alias) => ({ tab: 'TQ80', alias, kind: 'I', cond: [ON(la, 'QMART')] });` ).
    n( `const D = (f, a) => [{ a: a || 'T1', f }];` ).
    a( `// Themen: Tabelle, feste Verknüpfungen, Datumsfeld, Zählweise, Felder für Filter und Gruppierung, Zusätze wie` ).
    n( ` „offen“` ).
    n( `const THEMEN = {` ).
    a( `  los: { name: 'Prüflose', base: 'QALS', date: ['T1', 'ENSTEHDAT', 'Prüflos erstellt'], sum: C('LOSMENGE', 'SU` ).
    n( `M'),` ).
    a( `    list: [C('PRUEFLOS'), C('ART'), C('MATNR'), C('WERK'), C('ENSTEHDAT'), C('LOSMENGE'), C('MENGENEINH'), C('` ).
    n( `KTEXTLOS')], dateCol: 5,` ).
    a( `    dim: { werk: D('WERK'), material: D('MATNR'), lieferant: D('LIFNR'), pruefart: D('ART'), charge: D('CHARG'` ).
    n( `), prueflos: D('PRUEFLOS') },` ).
    a( `    mods: { offen: ['ohne Verwendungsentscheid', [F('STAT35', 'EMPTY')]], zu: ['mit Verwendungsentscheid', [F(` ).
    n( `'STAT35', 'EQ', 'X')]] } },` ).
    a( `  ve: { name: 'Verwendungsentscheide', base: 'QAVE', joins: [ZU_QALS], fixed: [F('KZART', 'EQ', 'L')], date: [` ).
    n( `'T1', 'VDATUM', 'Datum des Verwendungsentscheids'], count: C('PRUEFLOS', 'COUNTD'),` ).
    a( `    list: [C('PRUEFLOS'), C('VBEWERTUNG'), C('VCODE'), C('VDATUM'), C('ART', '', 'T2'), C('MATNR', '', 'T2'), ` ).
    n( `C('WERK', '', 'T2'), C('LIFNR', '', 'T2')], dateCol: 4,` ).
    a( `    dim: { werk: D('WERK', 'T2'), material: D('MATNR', 'T2'), lieferant: D('LIFNR', 'T2'), pruefart: D('ART', ` ).
    a( `'T2'), charge: D('CHARG', 'T2'), bewertung: D('VBEWERTUNG'), code: [{ a: 'T1', f: 'VCODEGRP' }, { a: 'T1', f: ` ).
    n( `'VCODE' }], prueflos: D('PRUEFLOS') },` ).
    a( `    mods: { rueck: ['Bewertung = Rückweisung', [F('VBEWERTUNG', 'EQ', 'R')]], annahme: ['Bewertung = Annahme',` ).
    n( ` [F('VBEWERTUNG', 'EQ', 'A')]] } },` ).
    a( `  erg: { name: 'Merkmalsergebnisse', base: 'QAMR', joins: [ZU_QALS, { tab: 'QAMV', alias: 'T3', kind: 'I', con` ).
    a( `d: [ON('T1', 'PRUEFLOS'), ON('T1', 'VORGLFNR'), ON('T1', 'MERKNR')] }], date: ['T2', 'ENSTEHDAT', 'Prüflos ers` ).
    n( `tellt'],` ).
    a( `    list: [C('PRUEFLOS'), C('MERKNR'), C('KURZTEXT', '', 'T3'), C('MBEWERTG'), C('MATNR', '', 'T2'), C('WERK',` ).
    n( ` '', 'T2'), C('ENSTEHDAT', '', 'T2')], dateCol: 7,` ).
    a( `    dim: { werk: D('WERK', 'T2'), material: D('MATNR', 'T2'), lieferant: D('LIFNR', 'T2'), pruefart: D('ART', ` ).
    n( `'T2'), bewertung: D('MBEWERTG'), merkmal: D('KURZTEXT', 'T3'), prueflos: D('PRUEFLOS') },` ).
    a( `    mods: { rueck: ['Bewertung = Rückweisung', [F('MBEWERTG', 'EQ', 'R')]], annahme: ['Bewertung = Annahme', [` ).
    n( `F('MBEWERTG', 'EQ', 'A')]] } },` ).
    a( `  meld: { name: 'Qualitätsmeldungen', base: 'QMEL', joins: [ART('T1', 'T2')], fixed: [F('QMTYP', 'EQ', '02', '` ).
    n( `T2')], date: ['T1', 'ERDAT', 'Meldung angelegt'],` ).
    a( `    list: [C('QMNUM'), C('QMART'), C('QMTXT'), C('MATNR'), C('MAWERK'), C('ERDAT'), C('PRIOK'), C('QMDAB')], d` ).
    n( `ateCol: 6,` ).
    a( `    dim: { werk: D('MAWERK'), material: D('MATNR'), lieferant: D('LIFNUM'), meldungsart: D('QMART'), prioritae` ).
    n( `t: D('PRIOK'), meldung: D('QMNUM') },` ).
    a( `    mods: { offen: ['nicht abgeschlossen', [F('QMDAB', 'EMPTY')]], zu: ['abgeschlossen', [F('QMDAB', 'FILLED')` ).
    a( `]], ueberf: ['offen und Wunschtermin überschritten', (h) => [F('QMDAB', 'EMPTY'), F('LTRMN', 'FILLED'), F('LTR` ).
    n( `MN', 'LT', h)]] } },` ).
    a( `  fehler: { name: 'Fehlerpositionen', base: 'QMFE', joins: [ZU_QMEL, ART('T2', 'T3')], fixed: [F('QMTYP', 'EQ'` ).
    n( `, '02', 'T3')], date: ['T2', 'ERDAT', 'Meldung angelegt'],` ).
    a( `    list: [C('QMNUM'), C('FENUM'), C('FEGRP'), C('FECOD'), C('FETXT'), C('MATNR', '', 'T2'), C('MAWERK', '', '` ).
    n( `T2'), C('ERDAT', '', 'T2')], dateCol: 8,` ).
    a( `    dim: { fehlerart: [{ a: 'T1', f: 'FEGRP' }, { a: 'T1', f: 'FECOD' }], werk: D('MAWERK', 'T2'), material: D` ).
    n( `('MATNR', 'T2'), lieferant: D('LIFNUM', 'T2'), meldungsart: D('QMART', 'T2'), meldung: D('QMNUM') } },` ).
    a( `  mass: { name: 'Maßnahmen', base: 'QMSM', joins: [ZU_QMEL, ART('T2', 'T3')], fixed: [F('QMTYP', 'EQ', '02', '` ).
    n( `T3')], date: ['T1', 'ERDAT', 'Maßnahme angelegt'],` ).
    a( `    list: [C('QMNUM'), C('MANUM'), C('MATXT'), C('MNGRP'), C('MNCOD'), C('PETER'), C('ERLDAT'), C('ERNAM'), C(` ).
    n( `'QMTXT', '', 'T2')], dateCol: 6,` ).
    a( `    dim: { gruppe: D('MNGRP'), meldungsart: D('QMART', 'T2'), material: D('MATNR', 'T2'), werk: D('MAWERK', 'T` ).
    n( `2'), bearbeiter: D('ERNAM'), meldung: D('QMNUM') },` ).
    a( `    mods: { offen: ['nicht erledigt', [F('ERLDAT', 'EMPTY'), F('KZLOESCH', 'EMPTY')]], zu: ['erledigt', [F('ER` ).
    a( `LDAT', 'FILLED')]], ueberf: ['nicht erledigt und geplantes Ende überschritten', (h) => [F('ERLDAT', 'EMPTY'), ` ).
    n( `F('KZLOESCH', 'EMPTY'), F('PETER', 'FILLED'), F('PETER', 'LT', h)]] } },` ).
    a( `  plan: { name: 'Prüfpläne', base: 'PLKO', fixed: [F('PLNTY', 'EQ', 'Q')], date: ['T1', 'ANDAT', 'Plan angeleg` ).
    n( `t'],` ).
    a( `    list: [C('PLNNR'), C('PLNAL'), C('KTEXT'), C('WERKS'), C('VERWE'), C('STATU'), C('DATUV'), C('ANDAT')], da` ).
    n( `teCol: 8,` ).
    n( `    dim: { werk: D('WERKS'), status: D('STATU'), verwendung: D('VERWE'), bearbeiter: D('ANNAM'),` ).
    a( `      material: [{ a: 'T8', f: 'MATNR', need: { tab: 'MAPL', alias: 'T8', kind: 'I', cond: [ON('T1', 'PLNTY'),` ).
    n( ` ON('T1', 'PLNNR'), ON('T1', 'PLNAL')] } }] } },` ).
    n( `  plmk: { name: 'Planmerkmale', base: 'PLMK', fixed: [F('PLNTY', 'EQ', 'Q')],` ).
    a( `    list: [C('PLNNR'), C('MERKNR'), C('KURZTEXT'), C('VERWMERKM'), C('PMETHODE')], dim: { merkmal: D('KURZTEXT` ).
    n( `'), stammmerkmal: D('VERWMERKM') } },` ).
    a( `  qpmk: { name: 'Stammprüfmerkmale', base: 'QPMK', list: [C('ZAEHLER'), C('MKMNR'), C('VERSION'), C('SORTFELD'` ).
    n( `), C('LOEKZ')], dim: { werk: D('ZAEHLER'), status: D('LOEKZ') } },` ).
    n( `};` ).
    a( `const DIM_NAME = { werk: 'Werk', material: 'Material', lieferant: 'Lieferant', pruefart: 'Prüfart', charge: 'C` ).
    n( `harge', meldungsart: 'Meldungsart', prioritaet: 'Priorität', status: 'Status', bewertung: 'Bewertung',` ).
    a( `  fehlerart: 'Fehlerart', merkmal: 'Merkmal', gruppe: 'Maßnahmengruppe', verwendung: 'Verwendung', bearbeiter:` ).
    a( ` 'Angelegt von', code: 'Code', stammmerkmal: 'Stammprüfmerkmal', monat: 'Monat', jahr: 'Jahr', tag: 'Tag', pru` ).
    n( `eflos: 'Prüflos', meldung: 'Meldung' };` ).
    n( `// Wörter für Gruppierung („nach Werk“, „pro Monat“, „welche Lieferanten …“)` ).
    n( `const DIM_WORT = [` ).
    a( `  ['werk', 'werk|werke|werken|werks|plant'], ['material', 'material|materialien|materialnummer|materialnummern` ).
    n( `|artikel'], ['lieferant', 'lieferant|lieferanten|vendor|supplier'],` ).
    a( `  ['pruefart', 'prüfart|prüfarten'], ['charge', 'charge|chargen'], ['monat', 'monat|monate|monaten|month'], ['` ).
    n( `jahr', 'jahr|jahre|jahren|year'], ['tag', 'tag|tage|tagen|datum|day'],` ).
    a( `  ['meldungsart', 'meldungsart|meldungsarten'], ['prioritaet', 'priorität|prioritäten|prio'], ['status', 'stat` ).
    n( `us'], ['bewertung', 'bewertung|bewertungen'],` ).
    a( `  ['fehlerart', 'fehlerart|fehlerarten|fehlercode|fehlercodes|fehlergruppe|fehlergruppen'], ['stammmerkmal', '` ).
    a( `stammprüfmerkmal|stammprüfmerkmalen|stammmerkmal'], ['merkmal', 'merkmal|merkmale|merkmalen|prüfmerkmal|prüfme` ).
    n( `rkmalen'],` ).
    a( `  ['gruppe', 'maßnahmengruppe|maßnahmengruppen|massnahmengruppe|gruppe'], ['verwendung', 'verwendung|verwendun` ).
    n( `gen'], ['bearbeiter', 'bearbeiter|ersteller|anleger|benutzer|user'], ['code', 've-code|code|codes'],` ).
    n( `];` ).
    a( `const MONATE = ['januar', 'februar', 'märz', 'april', 'mai', 'juni', 'juli', 'august', 'september', 'oktober',` ).
    n( ` 'november', 'dezember'];` ).
    a( `const MON_KURZ = { jan: 0, feb: 1, 'mär': 2, maerz: 2, mrz: 2, apr: 3, jun: 5, jul: 6, aug: 7, sep: 8, sept: 8` ).
    n( `, okt: 9, nov: 10, dez: 11 };` ).
    a( `const FUELL = new Set(('der die das den dem des ein eine einen einem einer und oder mit ohne für von vom im in` ).
    a( ` am an auf aus bei zu zum zur ist sind war waren gibt es wurde wurden haben hat hatte hatten mir uns bitte mal` ).
    n( ` '` ).
    a( `  + 'sap qm aktuell aktuelle aktuellen derzeit noch nicht wird werden sich pro je nach per the of all me by is` ).
    n( ` are there we wir ich sie er gab kamen kam dazu davon insgesamt gesamt jeweils denn eigentlich so auch nur '` ).
    a( `  + 'bis seit ab zwischen über unter alle allen aller wo was wer wann wie unsere unser unserem unseren our').s` ).
    n( `plit(' '));` ).
    n( `` ).
    n( `function interpret(text, now) {` ).
    n( `  now = now || new Date();` ).
    n( `  const out = { ok: false, frage: text, parts: [], unknown: [], ignored: [] };` ).
    a( `  const ymd = (d) => ``${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '0')}${String(d.getDate()).padS` ).
    n( `tart(2, '0')}``;` ).
    n( `  const dmy = (s) => ``${s.slice(6, 8)}.${s.slice(4, 6)}.${s.slice(0, 4)}``;` ).
    n( `  const heute = ymd(now), Y = now.getFullYear(), M = now.getMonth(), T = now.getDate();` ).
    a( `  let s = ' ' + String(text || '').toLowerCase().replace(/[„“”‚‘’]/g, '"').replace(/[?!;]/g, ' ').replace(/\s+` ).
    n( `/g, ' ') + ' ';` ).
    n( `  const L = '(?<![\\p{L}\\p{N}])', R = '(?![\\p{L}\\p{N}])';` ).
    n( `  const rx = (src) => new RegExp(L + '(?:' + src + ')' + R, 'u');` ).
    a( `  const take = (src) => { const m = s.match(rx(src)); if (m) s = s.slice(0, m.index) + ' ' + s.slice(m.index +` ).
    n( ` m[0].length); return m; };` ).
    n( `  const has = (src) => rx(src).test(s);` ).
    n( `` ).
    n( `  /* 1. Werte: Werk 1010, Material 4711, Lieferant 100023, Prüfart 01 … (mehrere mit „und“ oder Komma) */` ).
    n( `  const WERT = '[\\p{L}\\p{N}][\\p{L}\\p{N}\\-_/.]*', MITZAHL = '(?=[\\p{L}\\-_/.]*\\p{N})' + WERT;` ).
    a( `  const liste = (m) => [m[1], ...(m[2] ? m[2].split(/\s*(?:,|und|oder)\s*/).filter(Boolean) : [])].map((x) => ` ).
    n( `x.replace(/[.,]$/, '').toUpperCase());` ).
    n( `  const werte = {};` ).
    a( `  for (const [k, wort] of [['werk', 'werke?n?s?|plant'], ['material', 'materialnummer|materialnr\\.?|material|` ).
    a( `materialien|artikel'], ['lieferant', 'lieferant(?:en)?(?:nummer)?|vendor|supplier'], ['pruefart', 'prüfart(?:e` ).
    n( `n)?'],` ).
    a( `    ['charge', 'chargen?'], ['meldungsart', 'meldungsart(?:en)?'], ['prioritaet', 'priorität|prio'], ['prueflo` ).
    a( `s', 'prüflos(?:nummer)?'], ['meldung', 'meldung(?:snummer)?|qm-meldung'], ['status', 'status'], ['verwendung',` ).
    n( ` 'verwendung']]) {` ).
    a( `    const m = take(``(?:${wort})\\s+(?:nr\\.?\\s+|nummer\\s+)?(${MITZAHL})((?:\\s*(?:,|und|oder)\\s*${MITZAHL})` ).
    n( `*)``);` ).
    n( `    if (m) werte[k] = liste(m);` ).
    n( `  }` ).
    n( `  // Lieferant mit Namen: Lieferant "Müller" oder Lieferant Müller` ).
    n( `  let liefName = '';` ).
    a( `  { const m = take('(?:lieferant(?:en)?|vendor|supplier)\\s+"([^"]+)"') || (() => { const c = s.match(rx('(?:l` ).
    a( `ieferant(?:en)?|vendor|supplier)\\s+(\\p{L}[\\p{L}\\p{N}&.\\-]{2,})')); return c && !FUELL.has(c[1]) && !bekan` ).
    a( `nt(c[1]) ? take('(?:lieferant(?:en)?|vendor|supplier)\\s+(\\p{L}[\\p{L}\\p{N}&.\\-]{2,})') : null; })(); if (m` ).
    n( `) liefName = m[1].toUpperCase(); }` ).
    n( `` ).
    n( `  /* 2. Zeitraum */` ).
    n( `  let zeit = null;` ).
    a( `  const dat = (a, b, c) => { let y = Number(c); if (y < 100) y += 2000; return new Date(y, Number(b) - 1, Numb` ).
    n( `er(a)); };` ).
    n( `  const DT = '(\\d{1,2})\\.(\\d{1,2})\\.(\\d{2,4})';` ).
    n( `  const MON = MONATE.join('|') + '|' + Object.keys(MON_KURZ).join('\\.?|') + '\\.?';` ).
    a( `  const mon = (w) => { w = w.replace('.', ''); const i = MONATE.indexOf(w); return i >= 0 ? i : MON_KURZ[w]; }` ).
  ENDMETHOD.

  METHOD p3.
    n( `;` ).
    n( `  const span = (a, b, label) => { zeit = { von: a ? ymd(a) : '', bis: b ? ymd(b) : '', label }; };` ).
    n( `  const quartal = (q, y) => span(new Date(y, (q - 1) * 3, 1), new Date(y, q * 3, 0), ``${q}. Quartal ${y}``);` ).
    n( `  let m;` ).
    a( `  if ((m = take(``(?:vom|von|zwischen)\\s+(?:dem\\s+)?${DT}\\s*(?:bis|und|-|–)\\s*(?:zum\\s+|dem\\s+)?${DT}``) |` ).
    n( `| take(``${DT}\\s*(?:bis|-|–)\\s*${DT}``))) span(dat(m[1], m[2], m[3]), dat(m[4], m[5], m[6]));` ).
    n( `  else if ((m = take(``(?:seit|ab)\\s+(?:dem\\s+)?${DT}``))) span(dat(m[1], m[2], m[3]), null);` ).
    n( `  else if ((m = take(``bis\\s+(?:zum\\s+)?${DT}``))) span(null, dat(m[1], m[2], m[3]));` ).
    a( `  else if ((m = take(``(?:seit|ab)\\s+(${MON})(?:\\s+((?:19|20)\\d{2}))?``))) { const mo = mon(m[1]), y = m[2] ?` ).
    n( ` Number(m[2]) : (mo > M ? Y - 1 : Y); span(new Date(y, mo, 1), null); }` ).
    n( `  else if ((m = take('(?:seit|ab)\\s+((?:19|20)\\d{2})'))) span(new Date(Number(m[1]), 0, 1), null);` ).
    a( `  else if ((m = take(``(?:im\\s+|in\\s+)?(${MON})(?:\\s+((?:19|20)\\d{2}))?``))) { const mo = mon(m[1]), y = m[2` ).
    a( `] ? Number(m[2]) : (mo > M ? Y - 1 : Y); span(new Date(y, mo, 1), new Date(y, mo + 1, 0), ``${MONATE[mo][0].toU` ).
    n( `pperCase()}${MONATE[mo].slice(1)} ${y}``); }` ).
    a( `  else if ((m = take('(?:im\\s+|in\\s+)?q([1-4])(?:\\s*[/ ]\\s*((?:19|20)\\d{2}))?') || take('(?:im\\s+)?([1-4` ).
    n( `])\\.\\s*quartal(?:\\s+((?:19|20)\\d{2}))?'))) quartal(Number(m[1]), m[2] ? Number(m[2]) : Y);` ).
    a( `  else if ((m = take('(?:in\\s+den\\s+|der\\s+|die\\s+)?(?:letzten?|vergangenen?|letzte)\\s+(\\d+)\\s+(tagen?|` ).
    n( `wochen?|monaten?|jahren?)'))) {` ).
    n( `    const n = Number(m[1]), u = m[2][0], a = new Date(Y, M, T);` ).
    a( `    if (u === 't') a.setDate(a.getDate() - n); else if (u === 'w') a.setDate(a.getDate() - 7 * n); else if (u ` ).
    n( `=== 'm') a.setMonth(a.getMonth() - n); else a.setFullYear(a.getFullYear() - n);` ).
    a( `    span(a, new Date(Y, M, T), ``letzte ${n} ${u === 't' ? 'Tage' : u === 'w' ? 'Wochen' : u === 'm' ? 'Monate'` ).
    n( ` : 'Jahre'}``);` ).
    n( `  } else if (take('heute|today')) span(new Date(Y, M, T), new Date(Y, M, T), 'heute');` ).
    n( `  else if (take('gestern|yesterday')) span(new Date(Y, M, T - 1), new Date(Y, M, T - 1), 'gestern');` ).
    a( `  else if ((m = take('(?:in\\s+|im\\s+)?(?:der\\s+|dem\\s+)?(?:letzte[mnrs]?|vergangene[mnrs]?|vorige[mnrs]?)\` ).
    n( `\s+(woche|monat|quartal|jahr)|vor(woche|monat|quartal|jahr)|last\\s+(week|month|quarter|year)'))) {` ).
    n( `    const u = (m[1] || m[2] || { week: 'woche', month: 'monat', quarter: 'quartal', year: 'jahr' }[m[3]]);` ).
    a( `    if (u === 'woche') { const mo = new Date(Y, M, T - ((now.getDay() + 6) % 7) - 7); span(mo, new Date(mo.get` ).
    n( `FullYear(), mo.getMonth(), mo.getDate() + 6), 'letzte Woche'); }` ).
    n( `    else if (u === 'monat') span(new Date(Y, M - 1, 1), new Date(Y, M, 0), 'letzter Monat');` ).
    a( `    else if (u === 'quartal') { const q = Math.floor(M / 3); if (q === 0) quartal(4, Y - 1); else quartal(q, Y` ).
    n( `); zeit.label = 'letztes Quartal (' + zeit.label + ')'; }` ).
    n( `    else span(new Date(Y - 1, 0, 1), new Date(Y - 1, 11, 31), ``letztes Jahr (${Y - 1})``);` ).
    a( `  } else if ((m = take('(?:in\\s+|im\\s+)?(?:diese[mnrs]?|aktuelle[mnrs]?|laufende[mnrs]?)\\s+(woche|monat|qua` ).
    n( `rtal|jahr)|this\\s+(week|month|quarter|year)|heuer'))) {` ).
    n( `    const u = m[1] || { week: 'woche', month: 'monat', quarter: 'quartal', year: 'jahr' }[m[2]] || 'jahr';` ).
    n( `    if (u === 'woche') span(new Date(Y, M, T - ((now.getDay() + 6) % 7)), new Date(Y, M, T), 'diese Woche');` ).
    n( `    else if (u === 'monat') span(new Date(Y, M, 1), new Date(Y, M, T), 'dieser Monat');` ).
    a( `    else if (u === 'quartal') span(new Date(Y, Math.floor(M / 3) * 3, 1), new Date(Y, M, T), 'dieses Quartal')` ).
    n( `;` ).
    n( `    else span(new Date(Y, 0, 1), new Date(Y, M, T), ``dieses Jahr (${Y})``);` ).
    a( `  } else if ((m = take('(?:im\\s+jahr\\s+|in\\s+|im\\s+)?((?:19|20)\\d{2})'))) span(new Date(Number(m[1]), 0, ` ).
    n( `1), new Date(Number(m[1]), 11, 31), ``Jahr ${m[1]}``);` ).
    n( `` ).
    n( `  /* 3. Rangfolge: Top 10, die 5 häufigsten, die letzten 20 */` ).
    n( `  let top = 0, neueste = 0;` ).
    n( `  if ((m = take('top\\s*(\\d+)'))) top = Number(m[1]);` ).
    a( `  else if ((m = take('(?:die\\s+|den\\s+)?(\\d+)\\s+(?:häufigsten|meisten|größten|höchsten|wichtigsten)'))) to` ).
    n( `p = Number(m[1]);` ).
    a( `  else if (take('(?:die\\s+|den\\s+)?(?:am\\s+häufigsten|am\\s+meisten|häufigste[nrs]?|meiste[nrs]?|größte[nrs` ).
    n( `]?|höchste[nrs]?)')) top = 10;` ).
    n( `  if ((m = take('(?:die\\s+)?(?:letzten|neuesten|jüngsten)\\s+(\\d+)'))) neueste = Number(m[1]);` ).
    n( `  else if (take('neueste[nrs]?|jüngste[nrs]?|zuletzt')) neueste = 50;` ).
    n( `` ).
    n( `  /* 4. Gruppierung */` ).
    n( `  const dims = [];` ).
    a( `  const DW = DIM_WORT.map((d) => d[1]).join('|'), dimOf = (w) => (DIM_WORT.find((d) => d[1].split('|').include` ).
    n( `s(w)) || [])[0];` ).
    n( `  const addDim = (w) => { const d = dimOf(w); if (d && !dims.includes(d)) dims.push(d); };` ).
    a( `  while ((m = take(``(?:gruppiert\\s+nach|aufgeteilt\\s+nach|aufgeschlüsselt\\s+nach|verteilt\\s+auf|nach|pro|j` ).
    a( `e|per|by)\\s+(?:dem\\s+|der\\s+|den\\s+)?(${DW})((?:\\s*(?:,|und)\\s*(?:${DW}))*)``))) { addDim(m[1]); (m[2] ||` ).
    n( ` '').split(/\s*(?:,|und)\s*/).filter(Boolean).forEach(addDim); }` ).
    n( `  if (take('monatlich|monatsweise|monthly')) addDim('monat');` ).
    n( `  if (take('jährlich|yearly')) addDim('jahr');` ).
    n( `  if (take('täglich|daily')) addDim('tag');` ).
    a( `  // „welche Lieferanten haben die meisten …“, „Top 5 Lieferanten“, „Materialien mit den meisten …“ (die Rangw` ).
    n( `örter sind oben schon entnommen)` ).
    a( `  if (top && (m = take('(?:welche[rns]?\\s+)?(lieferanten|materialien|werke|prüfarten|merkmale|fehlerarten|mel` ).
    n( `dungsarten|chargen)'))) addDim(m[1]);` ).
    n( `` ).
    n( `  /* 5. Zusätze */` ).
    n( `  const mods = [];` ).
    a( `  if (take('ohne\\s+(?:verwendungsentscheid|ve)|offene?[nrs]?|unerledigte?[nrs]?|ausstehende?[nrs]?|open')) mo` ).
    n( `ds.push('offen');` ).
    n( `  if (take('überfällige?[nrs]?|verspätete?[nrs]?|overdue')) mods.push('ueberf');` ).
    a( `  if (take('mit\\s+(?:verwendungsentscheid|ve)|abgeschlossene?[nrs]?|erledigte?[nrs]?|geschlossene?[nrs]?|clos` ).
    n( `ed')) mods.push('zu');` ).
    n( `` ).
    n( `  /* 6. Thema */` ).
    n( `  const SUBJ = [` ).
    n( `    ['quote', 'rückweis(?:e|ungs)?quoten?|rückweis(?:e|ungs)?raten?|ablehnungsquoten?|rejection\\s+rate'],` ).
    a( `    ['veR', 'rückweisung(?:en)?|zurückgewiesene?[nrs]?|rückgewiesene?[nrs]?|abgelehnte?[nrs]?|rejected|rejecti` ).
    n( `ons?'],` ).
    n( `    ['veA', 'annahmen?|angenommene?[nrs]?|accepted'],` ).
    n( `    ['ve', 'verwendungsentscheide?n?s?|ve|usage\\s+decisions?'],` ).
    n( `    ['erg', 'merkmalsergebnis(?:se|sen)?|prüfergebnis(?:se|sen)?|messwerte?n?|ergebnis(?:se|sen)?|results?'],` ).
    n( `    ['fehler', 'fehlerpositionen?|fehlern?|mängel|mangel|defects?'],` ).
    n( `    ['mass', 'maßnahmen?|massnahmen?|aufgaben?|tasks?'],` ).
    a( `    ['meld', 'qm-meldung(?:en)?|q-meldung(?:en)?|qualitätsmeldung(?:en)?|meldung(?:en)?|reklamation(?:en)?|bea` ).
    n( `nstandung(?:en)?|notifications?|complaints?'],` ).
    n( `    ['plan', 'prüfpl[aä]n(?:e|en|s)?|pläne|inspection\\s+plans?'],` ).
    n( `    ['qpmk', 'stammprüfmerkmal(?:e|en)?|stammmerkmal(?:e|en)?'],` ).
    n( `    ['plmk', 'planmerkmal(?:e|en)?|prüfmerkmal(?:e|en)?|merkmal(?:e|en)?'],` ).
    n( `    ['los', 'prüflos(?:e|en|es)?|lose[ns]?|los|inspection\\s+lots?|lots?'],` ).
    n( `  ];` ).
    n( `  const found = SUBJ.filter(([, src]) => has(src)).map(([k]) => k);` ).
    n( `  SUBJ.forEach(([, src]) => { while (take(src)); });` ).
    n( `  let key = found[0], quote = false;` ).
    n( `  if (key === 'quote') { quote = true; key = 've'; }` ).
    n( `  else if (key === 'veR' || key === 'veA') {` ).
    n( `    // „Merkmale mit den meisten Rückweisungen“: gemeint sind Merkmalsergebnisse` ).
    n( `    const beiMerkmal = dims.includes('merkmal') || found.includes('erg');` ).
    n( `    mods.push(key === 'veR' ? 'rueck' : 'annahme'); key = beiMerkmal ? 'erg' : 've';` ).
    n( `  }` ).
    a( `  if (key === 'plmk' && found.length > 1 && dims.includes('merkmal') === false && found.includes('erg')) key =` ).
    n( ` 'erg';` ).
    a( `  if (!key) key = dims.includes('fehlerart') ? 'fehler' : dims.includes('meldungsart') || werte.meldungsart ||` ).
    n( ` werte.meldung ? 'meld' : dims.includes('gruppe') ? 'mass' : werte.prueflos || werte.pruefart ? 'los' : '';` ).
    n( `` ).
    n( `  /* 7. Absicht */` ).
    n( `  const zaehlen = !!take('wie\\s*viele?|wieviele?|anzahl|zahl|how\\s+many|count');` ).
    n( `  if (!key && has('losmengen?|prüflosmengen?')) key = 'los';` ).
    n( `  const summe = !!take('summe|gesamtmenge|menge|mengen|losmengen?|prüflosmengen?|stückzahl|total|sum');` ).
    n( `  take('zeige?|zeig|liste|auflisten|anzeigen|welche[rns]?|show|list');` ).
    a( `  out.unknown = s.replace(/["()|]/g, ' ').split(/[\s,]+/).map((w) => w.replace(/^[.\-:]+|[.\-:]+$/g, '')).filt` ).
    n( `er((w) => w && !FUELL.has(w));` ).
    a( `  if (!key) { out.msg = 'Ich habe nicht erkannt, worum es geht. Nenne bitte ein Thema: Prüflose, Verwendungsen` ).
    n( `tscheide, Rückweisungen, Merkmalsergebnisse, Meldungen, Fehler, Maßnahmen oder Prüfpläne.'; return out; }` ).
    n( `` ).
    n( `  /* 8. Abfrage zusammensetzen */` ).
    a( `  const th = THEMEN[key], q = { base: th.base, joins: clone(th.joins || []), cols: [], filt: clone(th.fixed ||` ).
    n( ` []), sort: [], maxrows: 500 };` ).
    n( `  const need = (j) => { if (j && !q.joins.some((x) => x.alias === j.alias)) q.joins.push(clone(j)); };` ).
    a( `  const feld = (k) => { const d = th.dim && th.dim[k]; if (!d) return null; d.forEach((x) => need(x.need)); re` ).
    n( `turn d; };` ).
    n( `  const bed = [];` ).
    n( `  for (const mod of mods) {` ).
    n( `    const def = th.mods && th.mods[mod];` ).
    a( `    if (!def) { out.ignored.push(``„${{ offen: 'offen', ueberf: 'überfällig', zu: 'abgeschlossen', rueck: 'Rück` ).
    n( `weisung', annahme: 'Annahme' }[mod]}“ gibt es bei ${th.name} nicht``); continue; }` ).
    n( `    q.filt.push(...(typeof def[1] === 'function' ? def[1](heute) : clone(def[1]))); bed.push(def[0]);` ).
    n( `  }` ).
    n( `  for (const [k, vals] of Object.entries(werte)) {` ).
    n( `    const d = feld(k);` ).
    a( `    if (!d) { out.ignored.push(``${DIM_NAME[k]} ${vals.join(', ')}: Dieses Feld gibt es bei ${th.name} nicht``);` ).
    n( ` continue; }` ).
    n( `    const f = d[d.length - 1];` ).
    a( `    q.filt.push(vals.length > 1 ? F(f.f, 'IN', vals.join(','), f.a) : F(f.f, 'EQ', vals[0], f.a)); bed.push(``$` ).
    n( `{DIM_NAME[k]} = ${vals.join(' oder ')}``);` ).
    n( `  }` ).
    n( `  const lief = th.dim && th.dim.lieferant;` ).
    a( `  const zuLfa1 = () => need({ tab: 'LFA1', alias: 'T9', kind: liefName ? 'I' : 'L', cond: [ON(lief[0].a, lief[` ).
    n( `0].f, 'LIFNR')] });` ).
    n( `  if (liefName) {` ).
    n( `    if (!lief) out.ignored.push(``Lieferant ${liefName}: Dieses Feld gibt es bei ${th.name} nicht``);` ).
    a( `    else { zuLfa1(); q.filt.push(F('MCOD1', 'CP', ``*${liefName}*``, 'T9')); bed.push(``Name des Lieferanten enth` ).
    n( `ält „${liefName}“``); }` ).
    n( `  }` ).
    n( `  if (zeit) {` ).
    n( `    if (!th.date) out.ignored.push(``Zeitraum: ${th.name} haben hier kein Datum``);` ).
    a( `    else { if (zeit.von) q.filt.push(F(th.date[1], 'GE', zeit.von, th.date[0])); if (zeit.bis) q.filt.push(F(t` ).
    n( `h.date[1], 'LE', zeit.bis, th.date[0])); }` ).
    n( `  }` ).
    n( `  let unit = '';` ).
    a( `  for (const u of ['tag', 'monat', 'jahr']) if (dims.includes(u)) { unit = u; dims.splice(dims.indexOf(u), 1);` ).
    n( ` }` ).
    a( `  if (unit && !th.date) { out.ignored.push(``Gruppierung nach ${DIM_NAME[unit]}: ${th.name} haben hier kein Dat` ).
    n( `um``); unit = ''; }` ).
    n( `  const dimCols = [], dimNames = [];` ).
    n( `  for (const k of dims) {` ).
    n( `    const d = feld(k);` ).
    a( `    if (!d) { out.ignored.push(``Gruppierung nach ${DIM_NAME[k]}: Dieses Feld gibt es bei ${th.name} nicht``); c` ).
    n( `ontinue; }` ).
    n( `    d.forEach((x) => dimCols.push(C(x.f, '', x.a))); dimNames.push(DIM_NAME[k]);` ).
    n( `    if (k === 'lieferant') { zuLfa1(); dimCols.push(C('NAME1', '', 'T9')); }` ).
    n( `  }` ).
    n( `  const mass = summe && th.sum ? clone(th.sum) : (th.count ? clone(th.count) : N());` ).
    n( `  if (summe && !th.sum) out.ignored.push(``Summe: Bei ${th.name} wird gezählt``);` ).
    n( `  let kind;` ).
    n( `  if (quote) {` ).
    n( `    kind = 'quote'; q.cols = [...dimCols, C('VBEWERTUNG'), clone(th.count)]; q.maxrows = 5000;` ).
    a( `    if (unit) { out.ignored.push(``Gruppierung nach ${DIM_NAME[unit]}: bei der Quote noch nicht möglich``); unit` ).
    n( ` = ''; }` ).
    a( `  } else if (unit && !dimCols.length) { kind = 'time'; q.cols = [C(th.date[1], '', th.date[0]), mass]; q.maxro` ).
    n( `ws = 5000; }` ).
    n( `  else if (dimCols.length) {` ).
    a( `    if (unit) out.ignored.push(``Gruppierung nach ${DIM_NAME[unit]} zusammen mit ${dimNames.join(', ')}: Es geh` ).
    n( `t nur eines von beiden``);` ).
    a( `    kind = 'group'; q.cols = [...dimCols, mass]; q.sort = [{ col: q.cols.length, desc: true }]; q.maxrows = to` ).
    n( `p || 500;` ).
    n( `  } else if (zaehlen || (summe && th.sum)) { kind = 'count'; q.cols = [mass]; q.maxrows = 1; }` ).
    a( `  else { kind = 'list'; q.cols = clone(th.list); if (th.dateCol) q.sort = [{ col: th.dateCol, desc: true }, { ` ).
    a( `col: 1, desc: true }]; q.maxrows = neueste || 200; out.countQ = { ...clone(q), cols: [th.count ? clone(th.coun` ).
    n( `t) : N()], sort: [], maxrows: 1 }; }` ).
    n( `` ).
    n( `  /* 9. In Worten zurückgeben, was verstanden wurde */` ).
    n( `  const massName = mass.agg === 'SUM' ? 'Summe Losmenge' : 'Anzahl';` ).
    a( `  out.parts.push(['Thema', th.name + ({ ve: ' zum Prüflos (ohne Teillose)', meld: ' (ohne Instandhaltungs- und` ).
    n( ` Servicemeldungen)', fehler: ' aus Qualitätsmeldungen', mass: ' aus Qualitätsmeldungen' }[key] || '')]);` ).
    n( `  if (bed.length) out.parts.push(['Bedingungen', bed.join(' · ')]);` ).
    a( `  if (zeit && th.date) out.parts.push(['Zeitraum', ``${zeit.label ? zeit.label + ': ' : ''}${zeit.von ? dmy(zei` ).
    n( `t.von) : 'Anfang'} bis ${zeit.bis ? dmy(zeit.bis) : 'heute'} (${th.date[2]})``]);` ).
    a( `  out.parts.push(['Auswertung', kind === 'quote' ? ``Rückweisequote${dimNames.length ? ' je ' + dimNames.join('` ).
    n( ` und ') : ''}: Anteil der Prüflose mit Bewertung Rückweisung an allen Prüflosen mit Verwendungsentscheid``` ).
    a( `    : kind === 'time' ? ``${massName} je ${DIM_NAME[unit]}`` : kind === 'group' ? ``${massName} je ${dimNames.joi` ).
    n( `n(' und ')}${top ? ``, die ${top} größten`` : ''}``` ).
    n( `    : kind === 'count' ? massName : ``Liste${neueste ? ``, die neuesten ${neueste}`` : ', neueste zuerst'}``]);` ).
    n( `  Object.assign(out, { ok: true, key, kind, q, unit, top, name: th.name, mass: massName, dimNames });` ).
    n( `  return out;` ).
  ENDMETHOD.

  METHOD p4.
    a( `  function bekannt(w) { return DIM_WORT.some((d) => d[1].split('|').includes(w)) || MONATE.includes(w) || /^(l` ).
    n( `etzte[mnrs]?|diese[mnrs]?|heute|gestern|top|nach|offene?[nrs]?)$/.test(w); }` ).
    n( `}` ).
    n( `/* === Sprachregeln: Ende === */` ).
    n( `` ).
    a( `const ICON = { good: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7"` ).
    a( ` r="7" fill="#0aac23"/><path d="M3.8 7.2l2.2 2.2 4.2-4.6" fill="none" stroke="#fff" stroke-width="1.8"/></svg>` ).
    a( `', critical: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7" r="7" f` ).
    n( `ill="#dc3c3d"/><path d="M4.4 4.4l5.2 5.2M9.6 4.4l-5.2 5.2" stroke="#fff" stroke-width="1.8"/></svg>' };` ).
    n( `function barChart(r, w) {` ).
    n( `  const vi = r.columns.length - 1, vc = r.columns[vi];` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const max = Math.max(...r.rows.map((x) => Number(x[vi]) || 0), 1);` ).
    n( `  const box = h('div', { class: 'rows' });` ).
    n( `  for (const row of r.rows.slice(0, 25)) {` ).
    n( `    const raw = row[0] == null ? '' : String(row[0]);` ).
    n( `    let label = row.slice(0, vi).map((v, i) => fmt(r.columns[i], v)).filter(Boolean).join(' · ') || '(leer)';` ).
    n( `    if (w.labels && raw in w.labels) label = w.labels[raw];` ).
    n( `    const st = w.status ? (raw === 'A' ? 'good' : raw === 'R' ? 'critical' : '') : '';` ).
    n( `    const val = Number(row[vi]) || 0, vt = fmt(vc, val) || '0';` ).
    n( `    box.append(hover(h('div', { class: 'rowhit' },` ).
    a( `      h('div', { class: 'l' }, st ? h('span', { class: 'stat', html: ICON[st] }) : null, st ? ' ' : '', label)` ).
    n( `,` ).
    a( `      h('div', { class: 'track' }, h('i', { style: ``width:${(val / max * 100).toFixed(1)}%;${st ? ``background:` ).
    n( `var(--${st})`` : ''}`` })),` ).
    n( `      h('div', { class: 'v' }, vt)), ``${label}: ${vt}``));` ).
    n( `  }` ).
    a( `  return h('div', {}, box, r.rows.length > 25 ? h('p', { class: 'muted small' }, ``Die ersten 25 von ${r.rows.l` ).
    n( `ength} Werten.``) : null);` ).
    n( `}` ).
    n( `function timeChart(r) {` ).
    n( `  const m = new Map();` ).
    a( `  for (const row of r.rows) { const d = String(row[0] || '').replace(/-/g, ''); if (/^0*$/.test(d)) continue; ` ).
    n( `const k = d.slice(0, 6); m.set(k, (m.get(k) || 0) + (Number(row[1]) || 0)); }` ).
    n( `  if (!m.size) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const keys = [...m.keys()].sort(), all = [];` ).
    n( `  let [y, mo] = [Number(keys[0].slice(0, 4)), Number(keys[0].slice(4))];` ).
    n( `  const last = keys[keys.length - 1];` ).
    a( `  for (let i = 0; i < 240; i++) { const k = ``${y}${String(mo).padStart(2, '0')}``; all.push(k); if (k >= last) ` ).
    n( `break; if (++mo > 12) { mo = 1; y++; } }` ).
    n( `  // Mehr als 36 Monate: nach Jahren zusammenfassen, damit alle Daten sichtbar bleiben` ).
    n( `  const byYear = all.length > 36, data = new Map();` ).
    a( `  for (const k of all) { const g = byYear ? k.slice(0, 4) : k; data.set(g, (data.get(g) || 0) + (m.get(k) || 0` ).
    n( `)); }` ).
    a( `  const shown = [...data.keys()], max = Math.max(...data.values(), 1), lbl = (k) => (byYear ? k : ``${k.slice(4` ).
    n( `)}/${k.slice(0, 4)}``);` ).
    a( `  return h('div', {}, h('div', { class: 'muted small' }, ``${byYear ? 'höchstes Jahr' : 'höchster Monat'}: ${nf` ).
    n( `(0).format(max)}``),` ).
    a( `    h('div', { class: 'cols' }, shown.map((k) => hover(h('div', { class: 'c' }, h('i', { style: ``height:${(dat` ).
    n( `a.get(k) / max * 100).toFixed(1)}%`` })), ``${lbl(k)}: ${nf(0).format(data.get(k))}``))),` ).
    a( `    h('div', { class: 'xax' }, h('span', {}, lbl(shown[0])), shown.length > 2 ? h('span', {}, lbl(shown[Math.f` ).
    n( `loor(shown.length / 2)])) : null, shown.length > 1 ? h('span', {}, lbl(shown[shown.length - 1])) : null),` ).
    a( `    byYear ? h('p', { class: 'muted small' }, 'Nach Jahren zusammengefasst, weil der Zeitraum länger als 36 Mo` ).
    n( `nate ist.') : null);` ).
    n( `}` ).
    a( `function colTitle(c) { const agg = { COUNT: 'Anzahl', COUNTD: 'Anzahl', SUM: 'Summe', MIN: 'Kleinster', MAX: '` ).
    n( `Größter', AVG: 'Mittelwert' }[c.agg]; return c.f ? (agg ? ``${agg} ${c.t || c.f}`` : c.t || c.f) : 'Anzahl'; }` ).
    n( `function resultTable(r, onSort) {` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  return h('div', {}, h('div', { class: 'scroll', tabindex: '0' }, h('table', {},` ).
    n( `    h('thead', {}, h('tr', {}, r.columns.map((c, i) => h('th', { class: isNum(c) ? 'n' : '' },` ).
    a( `      onSort ? h('button', { title: 'Nach dieser Spalte sortieren', onclick: () => onSort(i + 1) }, colTitle(c` ).
    n( `)) : colTitle(c), c.f ? h('small', {}, ``${c.tab}-${c.f}``) : null)))),` ).
    a( `    h('tbody', {}, r.rows.map((row) => h('tr', {}, row.map((v, i) => h('td', { class: isNum(r.columns[i]) ? 'n` ).
    n( `' : '' }, fmt(r.columns[i], v)))))))),` ).
    a( `    r.more ? h('p', { class: 'muted small' }, ``Es gibt mehr Zeilen. Gezeigt sind die ersten ${nf(0).format(r.r` ).
    n( `ows.length)}.``) : null);` ).
    n( `}` ).
    n( `` ).
    n( `// Inhalt eines Elements ersetzen; leere Teile (null, false) werden weggelassen` ).
    n( `const set = (el, ...kids) => el.replaceChildren(...kids.flat(9).filter((k) => k != null && k !== false));` ).
    n( `/* ---------- Seite ---------- */` ).
    a( `const BEISPIELE = ['Rückweisungen im letzten Quartal nach Lieferant', 'Wie viele Prüflose gab es dieses Jahr?'` ).
    n( `, 'Prüflose pro Monat', 'Rückweisequote je Material', 'Offene Meldungen nach Priorität',` ).
    a( `  'Überfällige Maßnahmen', 'Top 5 Fehlerarten', 'Merkmale mit den meisten Rückweisungen', 'Prüfpläne nach Stat` ).
    n( `us', 'die letzten 20 Prüflose'];` ).
    n( `const BEW = { A: 'Annahme', R: 'Rückweisung', F: 'Fehlgeschlagen', '': 'ohne Bewertung' };` ).
    a( `const verlauf = { get() { try { return JSON.parse(localStorage.getItem('qmfragen.verlauf') || '[]'); } catch (` ).
    a( `e) { return []; } }, add(t) { try { localStorage.setItem('qmfragen.verlauf', JSON.stringify([t, ...this.get().` ).
    n( `filter((x) => x !== t)].slice(0, 8))); } catch (e) { /* kein Speicher */ } } };` ).
    n( `let lauf = 0;` ).
    n( `function vorschlaege() {` ).
    a( `  const alt = verlauf.get(), chip = (t) => h('button', { type: 'button', onclick: () => { $('#frage').value = ` ).
    n( `t; fragen(); } }, t);` ).
    a( `  set($('#vorschlag'), h('div', { class: 'sug' }, h('span', { class: 'h' }, 'Beispiele:'), BEISPIELE.map(chip)` ).
    a( `), alt.length ? h('div', { class: 'sug' }, h('span', { class: 'h' }, 'Zuletzt gefragt:'), alt.map(chip)) : nul` ).
    n( `l);` ).
    n( `}` ).
    n( `function save(text, name) {` ).
    a( `  const a = h('a', { href: URL.createObjectURL(new Blob(['\ufeff' + text], { type: 'text/csv' })), download: ``` ).
    n( `${name}_${today()}.csv`` });` ).
    n( `  document.body.append(a); a.click(); a.remove();` ).
    n( `}` ).
    a( `function csv(r) { const esc = (v) => ``"${String(v == null ? '' : v).replace(/"/g, '""')}"``; save([r.columns.ma` ).
    a( `p((c) => esc(c.title || colTitle(c))).join(';'), ...r.rows.map((row) => row.map((v, i) => esc(fmt(r.columns[i]` ).
    n( `, v))).join(';'))].join('\r\n'), 'qm_frage'); }` ).
    n( `// Rückweisequote: je Gruppe alle Entscheide und die Rückweisungen zählen, daraus den Anteil` ).
    n( `function quote(r) {` ).
    n( `  const n = r.columns.length - 2, m = new Map();` ).
    a( `  for (const row of r.rows) { const k = JSON.stringify(row.slice(0, n)); const g = m.get(k) || m.set(k, { d: r` ).
    a( `ow.slice(0, n), all: 0, rej: 0 }).get(k); const c = Number(row[n + 1]) || 0; g.all += c; if (row[n] === 'R') g` ).
    n( `.rej += c; }` ).
    a( `  const rows = [...m.values()].map((g) => [...g.d, g.all, g.rej, g.all ? g.rej / g.all * 100 : 0]).sort((a, b)` ).
    n( ` => b[n + 2] - a[n + 2] || b[n] - a[n]);` ).
    a( `  return { columns: [...r.columns.slice(0, n), { id: 'A', f: '', t: '', title: 'Verwendungsentscheide', dt: 'I` ).
    a( `NT4', dec: 0 }, { id: 'R', f: '', t: '', title: 'davon Rückweisung', dt: 'INT4', dec: 0 }, { id: 'Q', f: '', t` ).
    n( `: '', title: 'Rückweisequote in %', dt: 'DEC', dec: 1 }], rows, more: r.more };` ).
    n( `}` ).
    n( `// Nach Tag, Monat oder Jahr zusammenfassen` ).
    n( `function zeitreihe(r, unit) {` ).
    n( `  const len = unit === 'jahr' ? 4 : unit === 'monat' ? 6 : 8, m = new Map();` ).
    a( `  for (const row of r.rows) { const d = String(row[0] || '').replace(/-/g, ''); if (/^0*$/.test(d)) continue; ` ).
    n( `const k = d.slice(0, len); m.set(k, (m.get(k) || 0) + (Number(row[1]) || 0)); }` ).
    a( `  const lbl = (k) => (len === 4 ? k : len === 6 ? ``${k.slice(4)}/${k.slice(0, 4)}`` : ``${k.slice(6)}.${k.slice(` ).
    n( `4, 6)}.${k.slice(0, 4)}``);` ).
    a( `  return { columns: [{ id: 'Z', f: '', t: '', title: { jahr: 'Jahr', monat: 'Monat', tag: 'Tag' }[unit], dt: '` ).
    a( `CHAR', dec: 0 }, { ...r.columns[1], title: colTitle(r.columns[1]) }], rows: [...m.keys()].sort().map((k) => [l` ).
    n( `bl(k), m.get(k)]), more: r.more };` ).
    n( `}` ).
    n( `function tabelle(r) {` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  return h('div', {}, h('div', { class: 'scroll', tabindex: '0' }, h('table', {},` ).
    a( `    h('thead', {}, h('tr', {}, r.columns.map((c) => h('th', { class: isNum(c) ? 'n' : '' }, c.title || colTitl` ).
    n( `e(c), c.f ? h('small', {}, ``${c.tab}-${c.f}``) : null)))),` ).
    a( `    h('tbody', {}, r.rows.map((row) => h('tr', {}, row.map((v, i) => h('td', { class: isNum(r.columns[i]) ? 'n` ).
    a( `' : '' }, r.columns[i].f === 'VBEWERTUNG' || r.columns[i].f === 'MBEWERTG' ? (BEW[v == null ? '' : v] || v) : ` ).
    n( `fmt(r.columns[i], v)))))))),` ).
    a( `    r.more ? h('p', { class: 'muted small' }, ``Es gibt mehr Zeilen. Gezeigt sind die ersten ${nf(0).format(r.r` ).
    n( `ows.length)}.``) : null);` ).
    n( `}` ).
    n( `function saeulen(r) {` ).
    n( `  const max = Math.max(...r.rows.map((x) => Number(x[1]) || 0), 1);` ).
    n( `  return h('div', {}, h('div', { class: 'muted small' }, ``höchster Wert: ${nf(0).format(max)}``),` ).
    a( `    h('div', { class: 'cols' }, r.rows.map((x) => hover(h('div', { class: 'c' }, h('i', { style: ``height:${((N` ).
    n( `umber(x[1]) || 0) / max * 100).toFixed(1)}%`` })), ``${x[0]}: ${fmt(r.columns[1], x[1]) || '0'}``))),` ).
    a( `    h('div', { class: 'xax' }, h('span', {}, r.rows[0][0]), r.rows.length > 2 ? h('span', {}, r.rows[Math.floo` ).
    n( `r(r.rows.length / 2)][0]) : null, r.rows.length > 1 ? h('span', {}, r.rows[r.rows.length - 1][0]) : null));` ).
    n( `}` ).
    n( `function technik(q) {` ).
    n( `  const al = { T1: q.base }; (q.joins || []).forEach((j) => { al[j.alias] = j.tab; });` ).
    n( `  const f = (x) => ``${al[x.a || 'T1']}-${x.f}``;` ).
    a( `  const lines = [``Tabelle: ${q.base}``, ...(q.joins || []).map((j) => ``${j.kind === 'L' ? 'dazu (auch ohne Tref` ).
    a( `fer)' : 'verknüpft mit'} ${j.tab} über ${j.cond.map((c) => (c.c ? ``${c.rf} = „${c.v}“`` : ``${al[c.la]}-${c.lf} ` ).
    n( `= ${c.rf}``)).join(', ')}``),` ).
    a( `    ``Spalten: ${q.cols.map((c) => (c.agg ? ``${{ COUNT: 'Anzahl', COUNTD: 'Anzahl verschiedener', SUM: 'Summe' ` ).
    n( `}[c.agg] || c.agg}${c.f ? ' ' + f(c) : ' Zeilen'}`` : f(c))).join(', ')}``,` ).
    a( `    ...(q.filt || []).map((x) => ``Filter: ${f(x)} ${{ EQ: '=', NE: '≠', GE: '≥', LE: '≤', GT: '>', LT: '<', CP` ).
    n( `: 'enthält', IN: 'einer von', EMPTY: 'ist leer', FILLED: 'ist gefüllt' }[x.op] || x.op} ${x.v || ''}``)];` ).
    n( `  return h('pre', { class: 'tech' }, lines.join('\n'));` ).
    n( `}` ).
    n( `async function fragen() {` ).
    n( `  const text = $('#frage').value.trim(), box = $('#antwort'), nr = ++lauf;` ).
    n( `  if (!text) { $('#frage').focus(); return; }` ).
    n( `  const a = interpret(text, new Date());` ).
    a( `  const hinweise = [a.ok && a.unknown.length ? h('div', { class: 'msg', style: 'margin-top:12px' }, h('b', {},` ).
    a( ` 'Nicht berücksichtigt: '), a.unknown.map((w) => ``„${w}“``).join(', '), '. Diese Wörter kenne ich nicht, sie ha` ).
    n( `ben die Antwort nicht verändert.') : null,` ).
    a( `    (a.ignored || []).map((t) => h('div', { class: 'msg', style: 'margin-top:8px' }, h('b', {}, 'Nicht möglich` ).
    n( `: '), t, '.'))];` ).
    a( `  if (!a.ok) { set(box, h('section', { class: 'card wide' }, h('div', { class: 'msg err' }, a.msg), hinweise))` ).
    n( `; return; }` ).
    n( `  verlauf.add(text); vorschlaege();` ).
    a( `  const res = h('div', {}, h('span', { class: 'spin', role: 'status', 'aria-label': 'lädt' }), ' SAP liest …')` ).
    n( `, tools = h('div', { class: 'tools' });` ).
    a( `  const link = DASH ? DASH + (KEEP.toString() ? '?' + KEEP.toString() : '') + '#abfrage=' + encodeURIComponent` ).
    n( `(JSON.stringify(a.q)) : '';` ).
    n( `  set(box, ` ).
    a( `    h('section', { class: 'card wide' }, h('div', { class: 'card-h' }, h('h2', {}, 'So habe ich die Frage vers` ).
    n( `tanden')), h('dl', { class: 'verst' }, a.parts.map(([k, v]) => [h('dt', {}, k), h('dd', {}, v)])), hinweise),` ).
    a( `    h('section', { class: 'card wide', id: 'ergebnis' }, h('div', { class: 'card-h' }, h('h2', {}, 'Antwort'),` ).
    n( ` tools), res,` ).
    a( `      h('details', { style: 'margin-top:14px' }, h('summary', { style: 'cursor:pointer;min-height:32px', class` ).
    n( `: 'small muted' }, 'Technische Abfrage'), technik(a.q))));` ).
    n( `  box.scrollIntoView({ block: 'start' });` ).
    n( `  try {` ).
    n( `    const raw = await runQuery(a.q);` ).
    n( `    if (nr !== lauf) return;` ).
    n( `    let r = raw, kopf = null, bild = null;` ).
    a( `    if (a.kind === 'count') { const c = raw.columns[0], v = raw.rows[0] ? raw.rows[0][0] : 0; set(res, h('div'` ).
    a( `, { class: 'gross' }, fmt(c, v) || '0', h('small', {}, a.mass === 'Anzahl' ? a.name : ``${a.mass} (${a.name})``)` ).
    n( `)); r = null; }` ).
    n( `    else if (a.kind === 'quote') {` ).
    n( `      r = quote(raw);` ).
    a( `      if (!a.dimNames.length) { const x = r.rows[0] || [0, 0, 0]; set(res, h('div', { class: 'gross' }, nf(1).` ).
    a( `format(x[2]) + ' %', h('small', {}, ``${nf(0).format(x[1])} Rückweisungen bei ${nf(0).format(x[0])} Verwendungs` ).
    n( `entscheiden``))); r = null; }` ).
    a( `      else { if (a.top) r.rows = r.rows.slice(0, a.top); kopf = ``${nf(0).format(r.rows.length)} Gruppen, höchs` ).
    n( `te Quote zuerst.``; }` ).
    a( `    } else if (a.kind === 'time') { r = zeitreihe(raw, a.unit); kopf = ``${nf(0).format(r.rows.length)} ${{ jah` ).
    n( `r: 'Jahre', monat: 'Monate', tag: 'Tage' }[a.unit]} mit Daten.``; if (r.rows.length) bild = saeulen(r); }` ).
    a( `    else if (a.kind === 'group') { kopf = ``${nf(0).format(r.rows.length)} Gruppen, größte zuerst.``; if (r.rows` ).
    a( `.length && r.rows.length <= 60) bild = barChart(raw, raw.columns[0].f === 'VBEWERTUNG' || raw.columns[0].f ===` ).
    n( ` 'MBEWERTG' ? { labels: BEW, status: 1 } : {}); }` ).
    n( `    else {` ).
    n( `      kopf = ``${nf(0).format(r.rows.length)} Zeilen.``;` ).
    a( `      if (raw.more && a.countQ) { try { const c = await runQuery(a.countQ); kopf = ``${nf(0).format(c.rows[0][0` ).
    a( `])} ${a.name} insgesamt, gezeigt sind die ${nf(0).format(r.rows.length)} neuesten.``; r.more = false; } catch (` ).
    n( `e) { /* Zahl bleibt weg */ } }` ).
    n( `    }` ).
    n( `    if (nr !== lauf) return;` ).
  ENDMETHOD.

  METHOD p5.
    a( `    if (r) { set(res, h('p', { class: 'muted small', style: 'margin-top:0' }, kopf), bild ? h('div', { style: ` ).
    a( `'max-width:760px;margin-bottom:16px' }, bild) : null, tabelle(r)); if (r.rows.length) tools.append(h('button',` ).
    n( ` { class: 'btn s', type: 'button', onclick: () => csv(r) }, 'Als CSV speichern')); }` ).
    a( `    if (link) tools.append(h('a', { class: 'btn s', href: link, style: 'display:inline-flex;align-items:center` ).
    n( `;text-decoration:none' }, 'In QM Dashboards öffnen'));` ).
    n( `  } catch (e) { if (nr === lauf) set(res, h('div', { class: 'msg err' }, e.message)); }` ).
    n( `}` ).
    n( `$('#hilfe').append(h('dl', {},` ).
    a( `  h('dt', {}, 'Themen'), h('dd', {}, 'Prüflose, Verwendungsentscheide, Rückweisungen, Annahmen, Rückweisequote` ).
    n( `, Merkmalsergebnisse, Qualitätsmeldungen, Fehler, Maßnahmen, Prüfpläne, Planmerkmale, Stammprüfmerkmale'),` ).
    a( `  h('dt', {}, 'Einschränken'), h('dd', {}, 'Werk 1010 · Material 4711 · Lieferant 100023 oder Lieferant Müller` ).
    n( ` · Prüfart 01 · Charge · Meldungsart Q2 · Priorität 1 · offen, überfällig, abgeschlossen'),` ).
    a( `  h('dt', {}, 'Zeitraum'), h('dd', {}, 'heute, gestern, diese Woche, letzter Monat, letztes Quartal, dieses Ja` ).
    n( `hr, 2025, im März 2026, Q3 2026, letzte 30 Tage, seit Januar, vom 01.01.2026 bis 31.03.2026'),` ).
    a( `  h('dt', {}, 'Gruppieren'), h('dd', {}, 'nach Werk, Material, Lieferant, Prüfart, Bewertung, Meldungsart, Pri` ).
    n( `orität, Fehlerart, Merkmal, Maßnahmengruppe, Status · pro Tag, Monat oder Jahr'),` ).
    n( `  h('dt', {}, 'Rangfolge'), h('dd', {}, 'Top 10, die 5 häufigsten, die letzten 20'),` ).
    a( `  h('dt', {}, 'Zählen oder Liste'), h('dd', {}, '„Wie viele …“ liefert eine Zahl, „Summe Losmenge …“ eine Summ` ).
    n( `e, ohne beides kommt eine Liste.')),` ).
    a( `  h('p', { class: 'muted small' }, 'Die Fragen übersetzt ein festes Regelwerk für QM-Begriffe, kein KI-Dienst.` ).
    n( ` Was nicht verstanden wurde, steht unter der Antwort.'));` ).
    n( `$('#form').addEventListener('submit', (e) => { e.preventDefault(); fragen(); });` ).
    n( `const dashDa = () => {};` ).
    a( `// Laufen die QM Dashboards auf demselben System? Dann lässt sich jede Abfrage dort im Baukasten öffnen. Nötig` ).
    n( ` sind sie nicht.` ).
    n( `let DASH = null;` ).
    n( `const dashWeg = BASE.replace(/zqm_(check|ask)\/$/, 'zqm_dash/');` ).
    a( `if (dashWeg !== BASE) fetch(dashWeg + 'api/info' + (KEEP.toString() ? '?' + KEEP.toString() : ''), { credentia` ).
    a( `ls: 'same-origin' }).then((r) => (r.ok ? r.json() : null)).then((i) => { if (i && i.system) { DASH = dashWeg; ` ).
    n( `dashDa(); } }).catch(() => {});` ).
    n( `vorschlaege();` ).
    a( `api('info').then((i) => { $('#sys').textContent = ``SAP ${i.system} · Mandant ${i.client} · ${i.user}``; }).catc` ).
    n( `h((e) => { $('#sys').textContent = e.message; });` ).
    n( `const start = new URLSearchParams(location.hash.slice(1)).get('frage');` ).
    n( `if (start) { $('#frage').value = start; fragen(); } else $('#frage').focus();` ).
    n( `$('#nav').replaceChildren(` ).
    a( `  h('button', { 'aria-current': 'page', onclick: () => { scrollTo({ top: 0 }); $('#frage').focus(); } }, 'Frag` ).
    n( `e stellen'),` ).
    a( `  h('button', { onclick: () => { const d = $('.hilfe'); d.open = true; d.scrollIntoView({ block: 'start' }); }` ).
    n( ` }, 'Was ich verstehe'));` ).
    n( `</script>` ).
    n( `</body>` ).
    n( `</html>` ).
    n( `` ).
  ENDMETHOD.

ENDCLASS.

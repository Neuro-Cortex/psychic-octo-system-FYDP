Markdown e click-able tree kora jay na, tai ekta **single HTML file** banay dilam. Eta browser e khule interactive tree dekhay.

**Save:** Code-tuku copy kore `fydp-tree.html` nam diye save koro, tarpor double-click kore browser e khulo.

```html
<!DOCTYPE html>
<html lang="bn">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>FYDP Roadmap — Tree View</title>
<style>
  :root { --line:#cbd5e1; --muted:#64748b; --border:#e2e8f0; }
  * { box-sizing:border-box; }
  body { margin:0; font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif; background:#f1f5f9; color:#0f172a; }
  header { background:#0f172a; color:#fff; padding:14px 24px; }
  header h1 { margin:0; font-size:18px; }
  header p { margin:4px 0 0; font-size:13px; color:#94a3b8; }
  footer { padding:12px 24px; font-size:12px; color:var(--muted); }

  .toolbar { position:sticky; top:0; z-index:10; display:flex; flex-wrap:wrap; gap:8px; align-items:center;
             padding:10px 24px; background:#fff; border-bottom:1px solid var(--border); }
  .label { font-size:12px; color:var(--muted); margin-right:4px; }
  .chip { border:1.5px solid; border-radius:999px; padding:4px 12px; font-size:13px; cursor:pointer; font-weight:500; }
  .btn { border:1px solid #cbd5e1; background:#fff; border-radius:6px; padding:5px 10px; font-size:12px; cursor:pointer; }
  .btn:hover { background:#f8fafc; }
  .spacer { flex:1; }
  .overall { font-size:13px; color:var(--muted); }

  .layout { display:grid; grid-template-columns:1fr 400px; gap:18px; padding:18px 24px; align-items:start; }
  @media (max-width:900px) { .layout { grid-template-columns:1fr; } }

  /* ---------- Tree ---------- */
  .children { margin-left:20px; padding-left:16px; border-left:2px solid var(--line); display:none; }
  .open > .children { display:block; }
  .node { position:relative; margin:8px 0; }
  .node::before { content:""; position:absolute; left:-16px; top:19px; width:14px; border-top:2px solid var(--line); }
  .top::before { display:none; }
  .top { margin-top:0; }
  .node.dim { opacity:.28; }
  .header { display:flex; align-items:center; gap:8px; background:#fff; border:1px solid var(--border);
            border-radius:10px; padding:8px 12px; cursor:pointer; box-shadow:0 1px 2px rgba(0,0,0,.05); }
  .header:hover { border-color:#94a3b8; }
  .selected > .header { box-shadow:0 0 0 2px #2563eb; }
  .caret { display:inline-block; width:12px; font-size:11px; color:var(--muted); transition:transform .15s; }
  .open > .header .caret { transform:rotate(90deg); }
  .leaf > .header .caret { visibility:hidden; }
  .week > .header { background:#f8fafc; font-weight:600; }
  .team > .header { background:#eef2ff; }
  .top > .header { background:#0f172a; color:#fff; }
  .top > .header .meta { color:#94a3b8; }
  .meta { margin-left:auto; font-size:12px; color:var(--muted); white-space:nowrap; }
  .code { font:600 12px ui-monospace,Menlo,Consolas,monospace; background:#f1f5f9; border-radius:4px; padding:2px 6px; white-space:nowrap; }
  .title { flex:1; font-size:14px; min-width:0; }
  .dot { width:11px; height:11px; border-radius:50%; flex:none; cursor:pointer; box-shadow:0 0 0 1px #94a3b8; }
  .owners { display:flex; gap:4px; }
  .av { height:20px; min-width:20px; padding:0 6px; border-radius:999px; color:#fff; font-size:11px; font-weight:600;
        display:inline-flex; align-items:center; justify-content:center; }
  .bar { display:inline-flex; gap:2px; flex:none; }
  .bar i { width:8px; height:10px; border-radius:2px; background:#e2e8f0; display:inline-block; }

  /* ---------- Detail panel ---------- */
  .panel { position:sticky; top:68px; background:#fff; border:1px solid var(--border); border-radius:12px;
           padding:16px; max-height:calc(100vh - 90px); overflow:auto; }
  .panel h2 { margin:6px 0; font-size:17px; }
  .panel h3 { margin:16px 0 6px; font-size:12px; text-transform:uppercase; letter-spacing:.05em; color:var(--muted); }
  .panel p { margin:4px 0; font-size:14px; line-height:1.5; }
  .pill { display:inline-block; font-size:12px; border-radius:999px; padding:2px 8px; background:#f1f5f9; margin-right:4px; }
  .ownerrow { display:flex; align-items:center; gap:10px; padding:6px 8px; border-radius:8px; cursor:pointer; font-size:14px; }
  .ownerrow:hover { background:#f1f5f9; }
  .ownerrow small { color:var(--muted); font-size:12px; }
  ul.plain { list-style:none; padding:0; margin:0; }
  ul.plain li { display:flex; gap:8px; align-items:center; padding:6px 0; border-bottom:1px dashed var(--border); font-size:14px; cursor:pointer; }
  ul.plain li:hover { color:#2563eb; }
  .progress { height:8px; background:#e2e8f0; border-radius:999px; overflow:hidden; margin:8px 0 4px; }
  .progress > div { height:100%; background:#22c55e; }
  .note { background:#fffbeb; border:1px solid #fde68a; border-radius:8px; padding:8px 10px; font-size:13px; margin-top:12px; }
  select { padding:5px 8px; border-radius:6px; border:1px solid #cbd5e1; font-size:13px; }
</style>
</head>
<body>

<header>
  <h1>🎯 FYDP Roadmap — Causal Feature Identification &amp; Activation Steering</h1>
  <p>Week → Task → Owner tree · Task e click = detail · Member chip = filter · ● dot = status change · bar = D1–D7 timeline</p>
</header>
<div class="toolbar" id="toolbar"></div>
<div class="layout">
  <main id="tree"></main>
  <aside class="panel" id="detail"></aside>
</div>
<footer>Dependency line-gulo roadmap er flow theke ansha (inferred) — team er sathe confirm kore nio. Task status ei browser e save thake.</footer>

<script>
/* ================= DATA ================= */
const TEAM = ['Pollob','Ovhishek','Sayeeda','Tanmoy','Sihab'];

const INFO = {
  Pollob:   { color:'#2563eb', init:'Po', role:'Lead · Planning, Overleaf integration, Phase C (context-adaptive steering)' },
  Ovhishek: { color:'#16a34a', init:'Ov', role:'Phase A · causal feature identification (SAE, activation/attribution patching)' },
  Sayeeda:  { color:'#db2777', init:'Sa', role:'Literature review (Ch 2), gap-analysis table, references, graphical abstract' },
  Tanmoy:   { color:'#ea580c', init:'Ta', role:'Phase B · interaction discovery (synergy / antagonism)' },
  Sihab:    { color:'#7c3aed', init:'Si', role:'Data pipeline, baselines, evaluation, plots & tables' },
};

const STATUS = [
  { key:'todo',  label:'Not started', color:'#cbd5e1' },
  { key:'doing', label:'In progress', color:'#f59e0b' },
  { key:'done',  label:'Done',        color:'#22c55e' },
];

const WEEKS = [
  {
    n:1, title:'Lock Scope + Setup', days:'D1–D7',
    goal:'Pura pipeline ekbar cholbe: 1 prompt → SAE feature → steering → output → metric',
    cpShort:'Smoke test + Ch 2 draft',
    cpFull:'Smoke test pass kora + Ch 2 draft supervisor ke submit kora.',
    cpFail:'Pretrained SAE na pele ba GPU memory na hole chhoto model e nammo. Tool niye 1 din er beshi nosto na.',
    journal:{ writer:'Pollob', reflect:'Sayeeda' },
    tasks:[
      { code:'W1-1', title:'Model, layer, dataset, metric lock', day:'D1', owners:TEAM,
        output:'1 page decision sheet (shared folder)', deps:[],
        note:'Eta lock hole baki sob kaj ei decision er upor depend kore.' },
      { code:'W1-2', title:'GitHub repo, folder structure, Colab/Kaggle env, task board', day:'D1–D2', owners:['Pollob'],
        output:'Repo link + board (sobar access ache)', deps:[] },
      { code:'W1-3', title:'Model + pretrained SAE load, top activating feature print', day:'D2–D4', owners:['Ovhishek'],
        output:'notebook 01_sae_load.ipynb', deps:['W1-1'] },
      { code:'W1-4', title:'Dataset collect + clean + train/val/test split', day:'D2–D4', owners:['Sihab'],
        output:'data/ folder + split file', deps:['W1-1'] },
      { code:'W1-5', title:'Interaction score formula + toy test (2 features)', day:'D3–D5', owners:['Tanmoy'],
        output:'1 page math note + toy notebook', deps:[] },
      { code:'W1-6', title:'Ch 2 literature review draft + gap-analysis table', day:'D1–D7', owners:['Sayeeda'],
        output:'Overleaf Ch 2 draft + gap table', deps:[] },
      { code:'W1-7', title:'Metric script: refusal rate, ASR, utility drop', day:'D5–D6', owners:['Sihab'],
        output:'src/metrics.py', deps:[] },
      { code:'W1-8', title:'End-to-end smoke test', day:'D6', owners:['Ovhishek','Sihab'],
        output:'smoke_test log', deps:['W1-3','W1-4','W1-7'] },
      { code:'W1-9', title:'Weekly journal draft + review meeting', day:'D7', owners:['Pollob'],
        output:'Journal Week 1', deps:[] },
    ]
  },
  {
    n:2, title:'Phase A + Baselines', days:'D1–D7',
    goal:'Causal feature list (Phase A) + baseline steering result ready',
    cpShort:'Causal list + baseline table',
    cpFull:'Top causal feature list ready, baseline result table ready, steering code diye alpha change korle output bodlay.',
    cpFail:'',
    journal:{ writer:'Pollob', reflect:'Ovhishek' },
    tasks:[
      { code:'W2-1', title:'Causal ranking: ablate/patch each feature, rank by effect size', day:'D1–D4', owners:['Ovhishek'],
        output:'results/causal_rank.csv (top 50)', deps:['W1-8'] },
      { code:'W2-2', title:'Correlational vs causal ranking comparison', day:'D4–D5', owners:['Ovhishek'],
        output:'1 comparison table + 1 plot', deps:['W2-1'] },
      { code:'W2-3', title:'Baseline steering (diff-in-means / CAA), alpha sweep', day:'D1–D4', owners:['Sihab'],
        output:'results/baseline.csv + table', deps:['W1-8'] },
      { code:'W2-4', title:'Steering code: hook, alpha, generate, unit test', day:'D2–D5', owners:['Pollob'],
        output:'src/steer.py', deps:['W1-3'] },
      { code:'W2-5', title:'Top-K causal feature pair list + activation cache', day:'D4–D6', owners:['Tanmoy'],
        output:'results/pairs.csv + cache', deps:['W2-1'] },
      { code:'W2-6', title:'Methodology draft + graphical abstract', day:'D1–D6', owners:['Sayeeda'],
        output:'Overleaf Ch 3 draft + figure', deps:[] },
      { code:'W2-7', title:'Weekly journal + review meeting, Week 3 plan', day:'D7', owners:['Pollob'],
        output:'Journal Week 2', deps:[] },
    ]
  },
  {
    n:3, title:'Phase B + C (Core Novelty)', days:'D1–D7',
    goal:'Feature interaction (Phase B) ber kora ar seta diye adaptive steering banano (Phase C) — main novelty',
    cpShort:'Matrix + main table + ablation',
    cpFull:'Interaction matrix, main result table, ablation table ready. Bhalo hok ba kharap, result ta final.',
    cpFail:'Interaction-aware method baseline er cheye bhalo na hole → negative/mixed result report kora (Fallback).',
    journal:{ writer:'Pollob', reflect:'Tanmoy' },
    tasks:[
      { code:'W3-1', title:'Pairwise synergy score (steer A, B, A+B) + label', day:'D1–D4', owners:['Tanmoy'],
        output:'interaction_matrix.csv + heatmap', deps:['W2-5'] },
      { code:'W3-2', title:'Interaction-aware adaptive steering', day:'D2–D5', owners:['Pollob'],
        output:'src/adaptive_steer.py', deps:['W3-1','W2-4'] },
      { code:'W3-3', title:'Robustness: causal ranking stable across categories & 2 layers', day:'D1–D3', owners:['Ovhishek'],
        output:'robustness table', deps:['W2-1'] },
      { code:'W3-4', title:'Full evaluation: baseline vs causal-only vs proposed + trade-off curve', day:'D4–D6', owners:['Sihab'],
        output:'results/main_table.csv + curve', deps:['W3-2','W2-3'] },
      { code:'W3-5', title:'Ablation: with vs without interaction', day:'D5–D6', owners:['Sihab','Ovhishek'],
        output:'ablation table', deps:['W3-2'] },
      { code:'W3-6', title:'Results chapter skeleton + experiment setup section', day:'D1–D6', owners:['Sayeeda'],
        output:'Overleaf Ch 4 skeleton', deps:[] },
      { code:'W3-7', title:'Go / No-Go meeting', day:'D6', owners:TEAM,
        output:'decision note', deps:['W3-4','W3-5'],
        note:'Go/No-Go rule: proposed method jodi baseline er cheye safety ba safety-utility balance e bhalo na hoy → Fallback (negative/mixed result report).' },
      { code:'W3-8', title:'Weekly journal + Week 4 task assign', day:'D7', owners:['Pollob'],
        output:'Journal Week 3', deps:[] },
    ]
  },
  {
    n:4, title:'Finalize + Write + Buffer', days:'D1–D7',
    goal:'Notun experiment na kore result freeze, report merge, proofreading, slides. D3 er por notun experiment nai.',
    cpShort:'Final PDF + slides',
    cpFull:'Final PDF supervisor er kache submitted, slides ready.',
    cpFail:'',
    journal:{ writer:'Pollob', reflect:'Sihab' },
    tasks:[
      { code:'W4-1', title:'Gap-fill experiment (only missing/weak results)', day:'D1–D2', owners:TEAM,
        output:'frozen results/ folder', deps:['W3-7'],
        note:'D3 theke experiment freeze. Notun experiment nai.' },
      { code:'W4-2', title:'Final figures/tables, reproducibility (seed, requirements, README)', day:'D1–D3', owners:['Sihab'],
        output:'figures/ + README', deps:['W3-4'] },
      { code:'W4-3', title:'Phase A section (method + result + discussion)', day:'D2–D5', owners:['Ovhishek'],
        output:'Overleaf section', deps:['W4-1'] },
      { code:'W4-4', title:'Phase B section (interaction method + matrix + analysis)', day:'D2–D5', owners:['Tanmoy'],
        output:'Overleaf section', deps:['W4-1'] },
      { code:'W4-5', title:'Phase C section + abstract + conclusion', day:'D2–D5', owners:['Pollob'],
        output:'Overleaf section', deps:['W4-1'] },
      { code:'W4-6', title:'Evaluation / experimental setup + results description', day:'D2–D5', owners:['Sihab'],
        output:'Overleaf section', deps:['W4-2'] },
      { code:'W4-7', title:'Introduction, Ch 2 final, references, Overleaf merge', day:'D3–D6', owners:['Sayeeda'],
        output:'merged draft v1', deps:['W1-6'] },
      { code:'W4-8', title:'Cross-read: comment dibe, reference & figure number check', day:'D6', owners:TEAM,
        output:'comment list resolved', deps:['W4-3','W4-4','W4-5','W4-6','W4-7'] },
      { code:'W4-9', title:'Slides/demo (5–8 slide) + final PDF', day:'D6–D7', owners:['Pollob','Sihab'],
        output:'slides + final PDF', deps:['W4-8'] },
      { code:'W4-10', title:'Weekly journal + final submission checklist', day:'D7', owners:['Pollob'],
        output:'Journal Week 4', deps:['W4-9'] },
    ]
  },
];

/* ================= DERIVED ================= */
const TASKS = WEEKS.flatMap(w => w.tasks.map(t => ({ ...t, week:w.n })));
const byCode = Object.fromEntries(TASKS.map(t => [t.code, t]));

/* ================= STATE ================= */
const KEY = 'fydp-tree-status-v1';
let statusMap = JSON.parse(localStorage.getItem(KEY) || '{}');
let activeMember = null;
let selected = null;
const openSet = new Set(['root','team','week-1']);

/* ================= HELPERS ================= */
const el = (tag, cls, html) => { const e = document.createElement(tag); if (cls) e.className = cls; if (html !== undefined) e.innerHTML = html; return e; };
const weekOf = n => WEEKS.find(w => w.n === n);
const st = code => statusMap[code] || 'todo';
const stInfo = key => STATUS.find(s => s.key === key);
const doneCount = list => list.filter(t => st(t.code) === 'done').length;
const dependents = code => TASKS.filter(t => t.deps.includes(code));
const saveStatus = () => localStorage.setItem(KEY, JSON.stringify(statusMap));
const isAll = owners => owners.length === TEAM.length;

function cycle(code) {
  const order = STATUS.map(s => s.key);
  statusMap[code] = order[(order.indexOf(st(code)) + 1) % order.length];
  saveStatus(); refresh();
}

function avatars(owners) {
  if (isAll(owners)) return '<span class="av" style="background:#334155">Sobai</span>';
  return owners.map(o => `<span class="av" style="background:${INFO[o].color}" title="${o}">${INFO[o].init}</span>`).join('');
}

function dayBar(t) {
  const m = t.day.match(/D(\d+)(?:\D+D(\d+))?/);
  const a = +m[1], b = m[2] ? +m[2] : a;
  const color = t.owners.length === 1 ? INFO[t.owners[0]].color : '#334155';
  let cells = '';
  for (let d = 1; d <= 7; d++) cells += `<i style="${d >= a && d <= b ? `background:${color}` : ''}"></i>`;
  return `<span class="bar" title="${t.day}">${cells}</span>`;
}

const liTask = t => `<li data-code="${t.code}">
  <span class="dot" style="background:${stInfo(st(t.code)).color}"></span>
  <span class="code">${t.code}</span><span style="flex:1">${t.title}</span>
  <span class="meta">W${t.week} · ${t.day}</span></li>`;

/* ================= TREE ================= */
function makeNode({ id, cls='', html, expandable=true, dim=false, isSel=false, onClick }) {
  const open = expandable && openSet.has(id);
  const node = el('div', ['node', cls, open ? 'open' : '', dim ? 'dim' : '', isSel ? 'selected' : '', expandable ? '' : 'leaf'].join(' '));
  const header = el('div', 'header', `<span class="caret">▶</span>${html}`);
  header.addEventListener('click', () => {
    if (expandable) {
      const isOpen = node.classList.toggle('open');
      isOpen ? openSet.add(id) : openSet.delete(id);
    }
    if (onClick) onClick();
  });
  const children = el('div', 'children');
  node.append(header, children);
  return { node, header, children };
}

function teamBranch() {
  const team = makeNode({
    id:'team', cls:'team',
    html:`👥 <b>Team</b><span class="meta">${TEAM.length} members · click = filter</span>`
  });
  TEAM.forEach(m => {
    const count = TASKS.filter(t => t.owners.includes(m)).length;
    const leaf = makeNode({
      id:'m-'+m, expandable:false, isSel: activeMember === m,
      html:`<span class="av" style="background:${INFO[m].color}">${INFO[m].init}</span>
            <span class="title">${m}</span><span class="meta">${count} tasks</span>`,
      onClick:() => setMember(m)
    });
    team.children.appendChild(leaf.node);
  });
  return team.node;
}

function taskLeaf(t) {
  const s = stInfo(st(t.code));
  const dim = !!activeMember && !t.owners.includes(activeMember);
  const leaf = makeNode({
    id:'task-'+t.code, expandable:false, dim,
    isSel: selected?.type === 'task' && selected.code === t.code,
    html:`<span class="dot" style="background:${s.color}" title="${s.label} — click to change"></span>
          <span class="code">${t.code}</span>
          <span class="title">${t.title}</span>
          <span class="owners">${avatars(t.owners)}</span>
          ${dayBar(t)}
          <span class="meta">${t.day}</span>`,
    onClick:() => select({ type:'task', code:t.code })
  });
  leaf.header.querySelector('.dot').addEventListener('click', e => { e.stopPropagation(); cycle(t.code); });
  return leaf.node;
}

function weekBranch(w) {
  const memberIn = !activeMember || w.tasks.some(t => t.owners.includes(activeMember));
  const week = makeNode({
    id:'week-'+w.n, cls:'week', dim:!memberIn,
    isSel: selected?.type === 'week' && selected.n === w.n,
    html:`<b>Week ${w.n}</b><span class="title">${w.title}</span>
          <span class="meta">${w.days} · ${doneCount(w.tasks)}/${w.tasks.length} done</span>`,
    onClick:() => select({ type:'week', n:w.n })
  });
  w.tasks.forEach(t => week.children.appendChild(taskLeaf(t)));
  const gate = makeNode({
    id:'gate-'+w.n, expandable:false,
    isSel: selected?.type === 'gate' && selected.n === w.n,
    html:`🚦 <b>Checkpoint + Journal</b><span class="title">${w.cpShort}</span>`,
    onClick:() => select({ type:'gate', n:w.n })
  });
  week.children.appendChild(gate.node);
  return week.node;
}

function buildTree() {
  const tree = document.getElementById('tree');
  tree.innerHTML = '';
  const root = makeNode({
    id:'root', cls:'top',
    html:`🎯 <b>FYDP Project</b><span class="meta">${WEEKS.length} weeks · ${TASKS.length} tasks</span>`,
    onClick:() => select(null)
  });
  root.children.append(teamBranch(), ...WEEKS.map(weekBranch));
  tree.appendChild(root.node);
}

/* ================= DETAIL PANEL ================= */
function memberSummary(m) {
  const mine = TASKS.filter(t => t.owners.includes(m));
  return `<h3>${m}-er kaj (${mine.length})</h3>
          <p>${INFO[m].role}</p>
          <ul class="plain">${mine.map(liTask).join('')}</ul>`;
}

function overviewHTML() {
  const done = doneCount(TASKS);
  const pct = Math.round(done / TASKS.length * 100);
  const rows = TEAM.map(m => {
    const n = TASKS.filter(t => t.owners.includes(m)).length;
    return `<div class="ownerrow" data-member="${m}">
      <span class="av" style="background:${INFO[m].color}">${INFO[m].init}</span>
      <div><b>${m}</b> <small>· ${n} tasks</small><br><small>${INFO[m].role}</small></div></div>`;
  }).join('');
  return `<div class="pill">Overview</div>
    <h2>FYDP Roadmap</h2>
    <p>${WEEKS.length} weeks · ${TASKS.length} tasks · ${done} done</p>
    <div class="progress"><div style="width:${pct}%"></div></div>
    <h3>Team (click = filter)</h3>
    ${rows}
    ${activeMember ? memberSummary(activeMember)
      : '<div class="note">Upor theke ekjon member select korle tar shob kaj dekhbe. Tree-te kono task click korle detail dekhbe.</div>'}`;
}

function taskHTML(t) {
  const s = stInfo(st(t.code));
  const deps = t.deps.map(c => byCode[c]);
  const next = dependents(t.code);
  return `<div class="pill">Week ${t.week}</div><div class="pill">${t.day}</div>
    <h2><span class="code">${t.code}</span> ${t.title}</h2>
    <p><b>Output:</b> ${t.output}</p>

    <h3>Status</h3>
    <select data-status="${t.code}">
      ${STATUS.map(x => `<option value="${x.key}"${x.key === s.key ? ' selected' : ''}>${x.label}</option>`).join('')}
    </select>

    <h3>Kon kaj korce (click = shudhu tar kaj highlight)</h3>
    ${t.owners.map(o => `<div class="ownerrow" data-member="${o}">
      <span class="av" style="background:${INFO[o].color}">${INFO[o].init}</span>
      <div><b>${o}</b><br><small>${INFO[o].role}</small></div></div>`).join('')}

    <h3>Ager ki lagbe</h3>
    ${deps.length ? `<ul class="plain">${deps.map(liTask).join('')}</ul>`
                  : '<p>Kono prerequisite nei — ekhon shuru kora jabe.</p>'}

    <h3>Pore ki lagbe (ei task er upor depend kore)</h3>
    ${next.length ? `<ul class="plain">${next.map(liTask).join('')}</ul>`
                  : '<p>Ei task er upor kono task depend kore na.</p>'}

    ${t.note ? `<div class="note">${t.note}</div>` : ''}`;
}

function weekHTML(w) {
  const d = doneCount(w.tasks);
  const pct = Math.round(d / w.tasks.length * 100);
  return `<div class="pill">${w.days}</div>
    <h2>Week ${w.n}: ${w.title}</h2>
    <p><b>Goal:</b> ${w.goal}</p>
    <div class="progress"><div style="width:${pct}%"></div></div>
    <p style="font-size:12px;color:#64748b">${d}/${w.tasks.length} task done</p>
    <h3>Tasks (click = detail)</h3>
    <ul class="plain">${w.tasks.map(liTask).join('')}</ul>`;
}

function gateHTML(w) {
  return `<div class="pill">Week ${w.n} · Gate</div>
    <h2>🚦 Checkpoint</h2>
    <p>${w.cpFull}</p>
    ${w.cpFail ? `<div class="note"><b>Risk / Fallback:</b> ${w.cpFail}</div>` : ''}
    <h3>📝 Journal</h3>
    <p>Draft likhbe: <b>${w.journal.writer}</b></p>
    <p>Reflective entry: <b>${w.journal.reflect}</b> (ekta technical + ekta process learning)</p>`;
}

function renderDetail() {
  const box = document.getElementById('detail');
  if (!selected)                      box.innerHTML = overviewHTML();
  else if (selected.type === 'task')  box.innerHTML = taskHTML(byCode[selected.code]);
  else if (selected.type === 'week')  box.innerHTML = weekHTML(weekOf(selected.n));
  else                                box.innerHTML = gateHTML(weekOf(selected.n));
}

/* ================= TOOLBAR ================= */
function renderToolbar() {
  const tb = document.getElementById('toolbar');
  tb.innerHTML = '<span class="label">Member filter:</span>';

  const chip = (label, color, active, onClick) => {
    const c = el('span', 'chip', label);
    c.style.borderColor = color;
    c.style.color = active ? '#fff' : color;
    c.style.background = active ? color : '#fff';
    c.onclick = onClick;
    return c;
  };
  const btn = (label, fn) => { const b = el('button', 'btn', label); b.onclick = fn; return b; };

  tb.append(chip('All', '#334155', !activeMember, () => { activeMember = null; refresh(); }));
  TEAM.forEach(m => tb.append(chip(m, INFO[m].color, activeMember === m, () => setMember(m))));

  tb.append(
    el('span', 'spacer'),
    btn('Expand all', () => { WEEKS.forEach(w => openSet.add('week-'+w.n)); openSet.add('team'); openSet.add('root'); refresh(); }),
    btn('Collapse all', () => { openSet.clear(); openSet.add('root'); refresh(); }),
    btn('Reset status', () => { if (confirm('Sob task status reset korbe?')) { statusMap = {}; saveStatus(); refresh(); } }),
    el('span', 'overall', `Overall: ${doneCount(TASKS)}/${TASKS.length} done`)
  );
}

/* ================= ACTIONS ================= */
function select(obj) { selected = obj; refresh(); }
function setMember(m) { activeMember = activeMember === m ? null : m; refresh(); }
function refresh() { renderToolbar(); buildTree(); renderDetail(); }

// Detail panel: owner / link click + status change (event delegation)
const detail = document.getElementById('detail');
detail.addEventListener('click', e => {
  const mem = e.target.closest('[data-member]');
  if (mem) return setMember(mem.dataset.member);
  const link = e.target.closest('[data-code]');
  if (link) return select({ type:'task', code:link.dataset.code });
});
detail.addEventListener('change', e => {
  if (e.target.matches('select[data-status]')) {
    statusMap[e.target.dataset.status] = e.target.value;
    saveStatus(); refresh();
  }
});

refresh();
</script>
</body>
</html>
```

## Kivabe kaj kore

**Tree structure:**

```text
🎯 FYDP Project
├─ 👥 Team
│  ├─ Pollob      (click = shudhu tar kaj highlight)
│  ├─ Ovhishek
│  └─ ...
├─ ▼ Week 1 · Lock Scope + Setup   (0/9 done)
│  ├─ ● W1-1  Model, layer, dataset, metric lock   [Sobai]  ▇▇░░░░░  D1
│  ├─ ● W1-2  GitHub repo + board                  [Po]     ▇▇░░░░░  D1–D2
│  ├─ ...
│  └─ 🚦 Checkpoint + Journal
├─ ▶ Week 2 ...
```

**Click korle ki hobe:**

| Action | Result |
|---|---|
| Week e click | Week er goal, progress, sob task list |
| Task e click | Kon kaj korce (owner), output, age ki lagbe, pore ki lagbe, status |
| Member chip / Team e member click | Shudhu oi member-er task highlight hobe, baki gulo faded |
| Owner name e click (detail panel e) | Oi member filter hobe |
| ● dot e click | Status cycle: Not started → In progress → Done |
| Checkpoint + Journal e click | Gate er success criteria, fallback, kon member journal likhbe |
| Bar (D1–D7) | Task kon din theke kon din porjonto cholbe, timeline bujha jabe |

## Notes

- **Dependency lines** roadmap er flow theke ansha (jemon "W1-8 smoke test er age W1-3, W1-4, W1-7 lagbe"). Roadmap e explicit kora chilo na, tai team er sathe ekbar confirm kore nio.
- **Status** browser er localStorage e save thake, tai je browser e kaj korba sheikhane changes thakbe. Team er sobar jonne shared status chaile Google Sheet ba Notion er moto shared tool e rakha better hobe.
- Eta **GitHub Pages** e upload korle team er shobai ekta link diye khulte parbe.

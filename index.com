<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Yard Belize</title>
<style>
  :root {
    --green: #2e7d32;
    --green-light: #e8f5e9;
    --green-dark: #1b5e20;
    --gray: #666;
    --border: #ddd;
  }
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
    background: #f4f7f4;
    color: #222;
    padding: 16px;
    max-width: 900px;
    margin: 0 auto;
  }

  .page-title {
    font-size: 1.6rem;
    font-weight: 800;
    color: var(--green-dark);
    letter-spacing: 1px;
    text-align: left;
    padding: 8px 4px 2px;
  }
  .page-subtitle {
    font-size: 0.75rem;
    color: var(--gray);
    text-align: left;
    letter-spacing: 1px;
    text-transform: uppercase;
    padding: 0 4px 16px;
  }

  .card {
    background: white;
    border-radius: 12px;
    padding: 16px;
    margin-bottom: 16px;
    box-shadow: 0 1px 3px rgba(0,0,0,0.08);
  }
  .card h2 {
    font-size: 1.05rem;
    color: var(--green-dark);
    margin-bottom: 12px;
  }

  form { display: grid; gap: 10px; }
  label { font-size: 0.85rem; font-weight: 600; color: var(--gray); }
  input, select, textarea {
    width: 100%;
    padding: 10px;
    border: 1px solid var(--border);
    border-radius: 8px;
    font-size: 0.95rem;
    font-family: inherit;
  }
  input:focus, select:focus, textarea:focus {
    outline: 2px solid var(--green);
    border-color: var(--green);
  }
  .row { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
  @media (max-width: 500px) { .row { grid-template-columns: 1fr; } }

  button {
    background: var(--green);
    color: white;
    border: none;
    padding: 12px;
    border-radius: 8px;
    font-size: 1rem;
    font-weight: 600;
    cursor: pointer;
  }
  button:hover { background: var(--green-dark); }
  button.secondary {
    background: white;
    color: var(--green);
    border: 1px solid var(--green);
  }
  button.danger {
    background: #c62828;
    padding: 6px 10px;
    font-size: 0.8rem;
  }

  .action-bar {
    display: grid;
    grid-template-columns: 1fr auto;
    gap: 10px;
  }
  .menu-btn {
    padding: 12px 18px;
    font-size: 1.2rem;
    line-height: 1;
  }

  /* ---------- FULL-SCREEN OVERLAYS ---------- */
  .form-overlay {
    position: fixed;
    inset: 0;
    background: #f4f7f4;
    z-index: 1000;
    overflow-y: auto;
    padding: 16px;
    display: none;
  }
  .form-overlay.open { display: block; }
  .form-overlay-inner {
    max-width: 900px;
    margin: 0 auto;
    background: white;
    border-radius: 12px;
    padding: 16px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.15);
  }
  .overlay-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 16px;
    padding-bottom: 12px;
    border-bottom: 1px solid var(--border);
  }
  .overlay-header h2 {
    font-size: 1.15rem;
    color: var(--green-dark);
  }
  .overlay-close {
    background: white;
    color: var(--gray);
    border: 1px solid var(--border);
    padding: 8px 12px;
    font-size: 1rem;
    border-radius: 8px;
    cursor: pointer;
    font-weight: 600;
  }
  .overlay-close:hover { background: #eee; }

  /* ---------- MENU OVERLAY ---------- */
  .menu-overlay {
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.4);
    z-index: 1100;
    display: none;
  }
  .menu-overlay.open { display: block; }
  .menu-panel {
    position: absolute;
    top: 0;
    right: 0;
    width: 280px;
    max-width: 85vw;
    height: 100%;
    background: white;
    padding: 20px;
    display: flex;
    flex-direction: column;
    gap: 8px;
    box-shadow: -4px 0 20px rgba(0,0,0,0.15);
    overflow-y: auto;
  }
  .menu-panel h3 {
    font-size: 1.1rem;
    color: var(--green-dark);
    margin-bottom: 8px;
    padding-bottom: 12px;
    border-bottom: 1px solid var(--border);
  }
  .menu-item {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 12px;
    border-radius: 8px;
    background: white;
    color: #222;
    border: 1px solid var(--border);
    font-size: 0.95rem;
    font-weight: 500;
    cursor: pointer;
    text-align: left;
    width: 100%;
  }
  .menu-item:hover { background: var(--green-light); }
  .menu-item.danger-item { color: #c62828; }

  /* ---------- CLIENT ROSTER PANEL ---------- */
  .roster-list {
    display: flex;
    flex-direction: column;
    gap: 10px;
    margin-top: 4px;
  }
  .client-card {
    border-left: 4px solid var(--green);
    background: var(--green-light);
    padding: 12px;
    border-radius: 8px;
  }
  .client-name { font-weight: 700; margin-bottom: 4px; font-size: 1rem; }
  .client-meta { font-size: 0.85rem; color: var(--gray); line-height: 1.6; }
  .client-meta a { color: var(--green-dark); text-decoration: none; font-weight: 600; }
  .client-meta a:hover { text-decoration: underline; }
  .client-actions { margin-top: 10px; }
  .client-add-btn {
    padding: 8px 12px;
    font-size: 0.85rem;
    background: var(--green);
    color: white;
    border: none;
    border-radius: 8px;
    font-weight: 600;
    cursor: pointer;
  }
  .client-add-btn:hover { background: var(--green-dark); }
  .roster-count { font-size: 0.8rem; color: var(--gray); margin-bottom: 12px; }
  .roster-search { margin-bottom: 12px; }

  /* ---------- REVENUE LEDGER ---------- */
  .rev-stats {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 10px;
    margin-bottom: 16px;
  }
  .rev-stat {
    background: var(--green-light);
    border-radius: 10px;
    padding: 14px 10px;
    text-align: center;
  }
  .rev-stat .num { font-size: 1.3rem; font-weight: 800; color: var(--green-dark); line-height: 1.2; }
  .rev-stat .label { font-size: 0.7rem; color: var(--gray); text-transform: uppercase; margin-top: 4px; letter-spacing: 0.5px; }
  .rev-filter-bar { display: flex; gap: 8px; margin-bottom: 12px; flex-wrap: wrap; }
  .rev-filter-bar button {
    padding: 6px 14px;
    font-size: 0.85rem;
    background: white;
    color: var(--gray);
    border: 1px solid var(--border);
    border-radius: 20px;
  }
  .rev-filter-bar button.active { background: var(--green); color: white; border-color: var(--green); }
  .rev-row {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 10px;
    padding: 12px;
    border-radius: 8px;
    border-left: 4px solid var(--green);
    background: var(--green-light);
    margin-bottom: 8px;
  }
  .rev-row.unpaid { border-left-color: #ff9800; background: #fff8e1; }
  .rev-row.paid { border-left-color: #2e7d32; }
  .rev-row-main { flex: 1; min-width: 0; }
  .rev-client { font-weight: 700; font-size: 0.95rem; margin-bottom: 2px; }
  .rev-meta { font-size: 0.8rem; color: var(--gray); line-height: 1.4; }
  .rev-amount { font-weight: 800; font-size: 1.05rem; color: var(--green-dark); white-space: nowrap; }
  .rev-badge {
    display: inline-block;
    font-size: 0.65rem;
    font-weight: 700;
    padding: 2px 8px;
    border-radius: 10px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
  }
  .rev-badge.paid { background: #c8e6c9; color: #1b5e20; }
  .rev-badge.unpaid { background: #ffe0b2; color: #e65100; }
  .rev-row-actions { display: flex; flex-direction: column; gap: 6px; align-items: flex-end; }
  .rev-toggle-btn {
    padding: 6px 10px;
    font-size: 0.75rem;
    background: var(--green);
    color: white;
    border: none;
    border-radius: 6px;
    font-weight: 600;
    cursor: pointer;
  }
  .rev-toggle-btn:hover { background: var(--green-dark); }
  .rev-toggle-btn.mark-unpaid { background: #ff9800; }
  .rev-toggle-btn.mark-unpaid:hover { background: #e68900; }

  /* ---------- TEAM PORTAL PANEL ---------- */
  .portal-intro { font-size: 0.9rem; color: var(--gray); line-height: 1.5; margin-bottom: 16px; }
  .portal-link-box {
    display: flex;
    gap: 8px;
    margin-bottom: 16px;
  }
  .portal-link-box input {
    font-family: monospace;
    font-size: 0.8rem;
  }
  .portal-copy-btn {
    padding: 10px 14px;
    font-size: 0.85rem;
    white-space: nowrap;
  }
  .portal-options {
    display: flex;
    flex-direction: column;
    gap: 10px;
    margin-bottom: 16px;
    padding: 12px;
    background: var(--green-light);
    border-radius: 8px;
  }
  .portal-options label {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 0.85rem;
    color: #222;
    font-weight: 500;
    cursor: pointer;
  }
  .portal-options input[type="checkbox"] {
    width: auto;
    margin: 0;
  }
  .portal-share-btns {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 8px;
  }
  .portal-share-btns button {
    font-size: 0.9rem;
    padding: 10px;
  }
  .portal-notice {
    font-size: 0.75rem;
    color: var(--gray);
    margin-top: 12px;
    padding: 10px;
    background: #fff3e0;
    border-radius: 8px;
    line-height: 1.5;
  }

  /* ---------- READ-ONLY BANNER (Team Portal mode) ---------- */
  .readonly-banner {
    display: none;
    background: #fff3e0;
    color: #e65100;
    border: 1px solid #ffcc80;
    padding: 10px 14px;
    border-radius: 10px;
    font-size: 0.85rem;
    font-weight: 600;
    margin-bottom: 16px;
    text-align: center;
  }
  body.team-mode .readonly-banner { display: block; }
  body.team-mode #openAddBtn,
  body.team-mode #addForDayBtn,
  body.team-mode #cancelAddBtn,
  body.team-mode #menuClearBtn,
  body.team-mode .rev-toggle-btn,
  body.team-mode .client-add-btn,
  body.team-mode .job-actions { display: none !important; }

  .job {
    border-left: 4px solid var(--green);
    background: var(--green-light);
    padding: 12px;
    border-radius: 8px;
    margin-bottom: 10px;
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 10px;
  }
  .job.done {
    border-left-color: #999;
    background: #f0f0f0;
    opacity: 0.7;
  }
  .job.done .job-title { text-decoration: line-through; }
  .job-title { font-weight: 700; margin-bottom: 4px; }
  .job-meta { font-size: 0.85rem; color: var(--gray); line-height: 1.5; }
  .job-actions { display: flex; flex-direction: column; gap: 6px; }

  .empty {
    text-align: center;
    color: var(--gray);
    padding: 20px;
    font-style: italic;
  }

  /* ---------- CALENDAR ---------- */
  .cal-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 12px;
  }
  .cal-title { font-size: 1.1rem; font-weight: 700; color: var(--green-dark); }
  .cal-nav { display: flex; gap: 6px; }
  .cal-nav button {
    padding: 6px 12px;
    font-size: 0.9rem;
    background: white;
    color: var(--green);
    border: 1px solid var(--border);
    border-radius: 8px;
    cursor: pointer;
  }
  .cal-nav button:hover { background: var(--green-light); }

  .cal-grid {
    display: grid;
    grid-template-columns: repeat(7, 1fr);
    gap: 4px;
  }
  .cal-dow {
    text-align: center;
    font-size: 0.7rem;
    font-weight: 700;
    color: var(--gray);
    text-transform: uppercase;
    padding: 6px 0;
  }
  .cal-cell {
    min-height: 64px;
    border: 1px solid #eee;
    border-radius: 8px;
    padding: 4px;
    cursor: pointer;
    background: white;
    position: relative;
    transition: background 0.15s;
  }
  .cal-cell:hover { background: var(--green-light); }
  .cal-cell.other-month { background: #fafafa; opacity: 0.4; }
  .cal-cell.today { border: 2px solid var(--green); }
  .cal-cell.selected { background: var(--green-light); border-color: var(--green); }
  .cal-num { font-size: 0.8rem; font-weight: 600; color: #333; margin-bottom: 2px; }
  .cal-cell.today .cal-num {
    background: var(--green);
    color: white;
    border-radius: 50%;
    width: 20px;
    height: 20px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
  }
  .cal-dots { display: flex; flex-wrap: wrap; gap: 2px; }
  .cal-dot { width: 6px; height: 6px; border-radius: 50%; background: var(--green); }
  .cal-dot.done { background: #999; }

  .selected-day-panel {
    margin-top: 16px;
    padding-top: 16px;
    border-top: 1px solid var(--border);
  }
  .selected-day-panel h3 {
    font-size: 0.95rem;
    color: var(--green-dark);
    margin-bottom: 10px;
  }

  .add-for-day {
    display: inline-block;
    background: var(--green);
    color: white;
    padding: 8px 14px;
    border-radius: 8px;
    font-size: 0.85rem;
    cursor: pointer;
    margin-bottom: 12px;
    border: none;
    font-weight: 600;
  }
  .add-for-day:hover { background: var(--green-dark); }
</style>
</head>
<body>

<!-- ================= READ-ONLY BANNER (Team Portal only) ================= -->
<div class="readonly-banner" id="readonlyBanner">
  👥 Team View — you can view the operation tool but can't make changes.
</div>

<!-- ================= PAGE TITLE ================= -->
<h1 class="page-title">YARD BELIZE</h1>
<div class="page-subtitle">OPERATION TOOL</div>

<!-- ================= CALENDAR ================= -->
<div class="card">
  <h2>📅 Calendar</h2>
  <div class="cal-header">
    <button class="secondary" onclick="changeMonth(-1)">‹ Prev</button>
    <div class="cal-title" id="calTitle"></div>
    <button class="secondary" onclick="changeMonth(1)">Next ›</button>
  </div>
  <div class="cal-grid" id="calGrid"></div>

  <div class="selected-day-panel" id="selectedDayPanel" style="display:none;">
    <h3 id="selectedDayTitle"></h3>
    <button class="add-for-day" id="addForDayBtn">➕ Add job on this day</button>
    <div id="selectedDayJobs"></div>
  </div>
</div>

<!-- ================= ACTION BAR ================= -->
<div class="card">
  <div class="action-bar">
    <button id="openAddBtn" type="button">➕ Add Job</button>
    <button class="menu-btn secondary" id="openMenuBtn" type="button" title="Menu">☰</button>
  </div>
</div>

<!-- ================= ADD FORM OVERLAY ================= -->
<div class="form-overlay" id="formOverlay">
  <div class="form-overlay-inner">
    <div class="overlay-header">
      <h2>➕ Add a Job</h2>
      <button class="overlay-close" id="closeAddBtn" type="button">✕ Close</button>
    </div>

    <form id="jobForm">
      <div class="row">
        <div>
          <label for="client">Client Name *</label>
          <input type="text" id="client" required placeholder="e.g. Smith Residence">
        </div>
        <div>
          <label for="phone">Phone</label>
          <input type="tel" id="phone" placeholder="e.g. 555-123-4567">
        </div>
      </div>

      <div class="row">
        <div>
          <label for="service">Service *</label>
          <select id="service" required>
            <option value="">— Select —</option>
            <option>Mowing</option>
            <option>Edging &amp; Trimming</option>
            <option>Weeding</option>
            <option>Mulching</option>
            <option>Leaf Cleanup</option>
            <option>Hedge Trimming</option>
            <option>Spring/Fall Cleanup</option>
            <option>Sod / Seeding</option>
            <option>Irrigation</option>
            <option>Other</option>
          </select>
        </div>
        <div>
          <label for="date">Date *</label>
          <input type="date" id="date" required>
        </div>
      </div>

      <div class="row">
        <div>
          <label for="time">Time</label>
          <input type="time" id="time">
        </div>
        <div>
          <label for="price">Price ($)</label>
          <input type="number" id="price" min="0" step="0.01" placeholder="0.00">
        </div>
      </div>

      <div>
        <label for="recurring">Repeat</label>
        <select id="recurring">
          <option value="none">One-time</option>
          <option value="weekly">Weekly</option>
          <option value="biweekly">Every 2 weeks</option>
          <option value="monthly">Monthly</option>
        </select>
      </div>

      <div>
        <label for="notes">Notes</label>
        <textarea id="notes" rows="2" placeholder="Gate code, dog in yard, etc."></textarea>
      </div>

      <button type="submit">Save Job</button>
      <button type="button" class="secondary" id="cancelAddBtn">Cancel</button>
    </form>
  </div>
</div>

<!-- ================= CLIENT ROSTER OVERLAY ================= -->
<div class="form-overlay" id="rosterOverlay">
  <div class="form-overlay-inner">
    <div class="overlay-header">
      <h2>👥 Client Roster</h2>
      <button class="overlay-close" id="closeRosterBtn" type="button">✕ Close</button>
    </div>
    <div class="roster-search">
      <input type="text" id="rosterSearch" placeholder="Search by name or phone...">
    </div>
    <div class="roster-count" id="rosterCount"></div>
    <div class="roster-list" id="rosterList"></div>
  </div>
</div>

<!-- ================= REVENUE LEDGER OVERLAY ================= -->
<div class="form-overlay" id="ledgerOverlay">
  <div class="form-overlay-inner">
    <div class="overlay-header">
      <h2>💰 Revenue Ledger</h2>
      <button class="overlay-close" id="closeLedgerBtn" type="button">✕ Close</button>
    </div>

    <div class="rev-stats">
      <div class="rev-stat">
        <div class="num" id="revTotal">$0</div>
        <div class="label">Total Billed</div>
      </div>
      <div class="rev-stat">
        <div class="num" id="revPaid">$0</div>
        <div class="label">Paid</div>
      </div>
      <div class="rev-stat">
        <div class="num" id="revOutstanding">$0</div>
        <div class="label">Outstanding</div>
      </div>
    </div>

    <div class="rev-filter-bar" id="revFilterBar">
      <button class="active" data-revfilter="all">All</button>
      <button data-revfilter="paid">Paid</button>
      <button data-revfilter="unpaid">Outstanding</button>
      <button data-revfilter="thisMonth">This Month</button>
    </div>

    <div id="ledgerList"></div>
  </div>
</div>

<!-- ================= TEAM PORTAL OVERLAY ================= -->
<div class="form-overlay" id="portalOverlay">
  <div class="form-overlay-inner">
    <div class="overlay-header">
      <h2>👥 Team Portal</h2>
      <button class="overlay-close" id="closePortalBtn" type="button">✕ Close</button>
    </div>

    <p class="portal-intro">
      Share this link with your team. When they open it, they'll see the Operation Tool in <strong>read-only mode</strong> — they can view the calendar, clients, and revenue, but can't add, edit, or delete anything.
    </p>

    <div class="portal-link-box">
      <input type="text" id="portalLink" readonly>
      <button class="portal-copy-btn" id="copyPortalBtn" type="button">📋 Copy</button>
    </div>

    <div class="portal-options">
      <label><input type="checkbox" id="optHideRevenue" checked> Hide Revenue Ledger from team</label>
      <label><input type="checkbox" id="optHideRoster"> Hide Client Roster from team</label>
    </div>

    <div class="portal-share-btns">
      <button id="sharePortalBtn" type="button">📤 Share Link</button>
      <button class="secondary" id="openPortalPreviewBtn" type="button">👁 Preview</button>
    </div>

    <div class="portal-notice">
      ⚠️ <strong>How it works:</strong> The link adds <code>?team=1</code> to your app URL. When opened, the app enters read-only mode. Since this is a client-side app, team members will see <em>their own</em> copy of the data — if you need real-time sync, we'd need to add a backend (Supabase/Firebase).
    </div>
  </div>
</div>

<!-- ================= MENU OVERLAY ================= -->
<div class="menu-overlay" id="menuOverlay">
  <div class="menu-panel">
    <h3>Menu</h3>
    <button class="menu-item" id="menuCloseBtn" type="button">✕ Close Menu</button>
    <button class="menu-item" id="menuRosterBtn" type="button">👥 Client Roster</button>
    <button class="menu-item" id="menuLedgerBtn" type="button">💰 Revenue Ledger</button>
    <button class="menu-item" id="menuPortalBtn" type="button">👥 Team Portal</button>
    <button class="menu-item" id="menuTodayBtn" type="button">📅 Jump to Today</button>
    <button class="menu-item" id="menuUpcomingBtn" type="button">🔜 Show Upcoming Jobs</button>
    <button class="menu-item danger-item" id="menuClearBtn" type="button">🗑 Clear All Jobs</button>
  </div>
</div>

<script>
// ---------- Team mode detection ----------
const urlParams = new URLSearchParams(window.location.search);
const TEAM_MODE = urlParams.get('team') === '1' ||
                  urlParams.get('team') === 'true';
if (TEAM_MODE) document.body.classList.add('team-mode');

// ---------- Storage ----------
const KEY = 'greenedge_jobs_v1';

function loadJobs() {
  try { return JSON.parse(localStorage.getItem(KEY)) || []; }
  catch { return []; }
}
function saveJobs(jobs) {
  localStorage.setItem(KEY, JSON.stringify(jobs));
}

let jobs = loadJobs();

// Calendar state
let calYear, calMonth;
let selectedDate = null;
let currentRevFilter = 'all';

const today = new Date();
calYear = today.getFullYear();
calMonth = today.getMonth();

// ---------- Helpers ----------
function todayStr() { return dateKey(new Date()); }
function dateKey(d) {
  return d.getFullYear() + '-' + String(d.getMonth()+1).padStart(2,'0') + '-' + String(d.getDate()).padStart(2,'0');
}
function parseKey(s) {
  const [y, m, d] = s.split('-').map(Number);
  return new Date(y, m - 1, d);
}
function fmtDate(dateStr) {
  if (!dateStr) return '';
  return parseKey(dateStr).toLocaleDateString(undefined, { weekday: 'short', month: 'short', day: 'numeric' });
}
function fmtTime(t) {
  if (!t) return '';
  const [h, m] = t.split(':').map(Number);
  const ampm = h >= 12 ? 'PM' : 'AM';
  const hh = h % 12 === 0 ? 12 : h % 12;
  return `${hh}:${String(m).padStart(2,'0')} ${ampm}`;
}
function fmtMoney(n) {
  const num = Number(n) || 0;
  return '$' + num.toLocaleString(undefined, { minimumFractionDigits: 0, maximumFractionDigits: 2 });
}
function escapeHtml(s) {
  const div = document.createElement('div');
  div.textContent = s || '';
  return div.innerHTML;
}

// ---------- Overlays ----------
const formOverlay = document.getElementById('formOverlay');
const menuOverlay = document.getElementById('menuOverlay');
const rosterOverlay = document.getElementById('rosterOverlay');
const ledgerOverlay = document.getElementById('ledgerOverlay');
const portalOverlay = document.getElementById('portalOverlay');

function openForm(prefill) {
  if (TEAM_MODE) return;
  if (prefill) {
    if (prefill.client) document.getElementById('client').value = prefill.client;
    if (prefill.phone) document.getElementById('phone').value = prefill.phone;
    if (prefill.date) document.getElementById('date').value = prefill.date;
  }
  formOverlay.classList.add('open');
  document.body.style.overflow = 'hidden';
  window.scrollTo(0, 0);
  setTimeout(() => {
    if (prefill && prefill.client) document.getElementById('service').focus();
    else document.getElementById('client').focus();
  }, 50);
}
function closeForm() {
  formOverlay.classList.remove('open');
  if (!rosterOverlay.classList.contains('open') && !ledgerOverlay.classList.contains('open') && !portalOverlay.classList.contains('open'))
    document.body.style.overflow = '';
}

function openMenu() { menuOverlay.classList.add('open'); }
function closeMenu() { menuOverlay.classList.remove('open'); }

function openRoster() {
  rosterOverlay.classList.add('open');
  document.body.style.overflow = 'hidden';
  document.getElementById('rosterSearch').value = '';
  renderRoster();
  window.scrollTo(0, 0);
}
function closeRoster() {
  rosterOverlay.classList.remove('open');
  if (!formOverlay.classList.contains('open') && !ledgerOverlay.classList.contains('open') && !portalOverlay.classList.contains('open'))
    document.body.style.overflow = '';
}

function openLedger() {
  ledgerOverlay.classList.add('open');
  document.body.style.overflow = 'hidden';
  currentRevFilter = 'all';
  document.querySelectorAll('#revFilterBar button').forEach(b => b.classList.remove('active'));
  document.querySelector('#revFilterBar button[data-revfilter="all"]').classList.add('active');
  renderLedger();
  window.scrollTo(0, 0);
}
function closeLedger() {
  ledgerOverlay.classList.remove('open');
  if (!formOverlay.classList.contains('open') && !rosterOverlay.classList.contains('open') && !portalOverlay.classList.contains('open'))
    document.body.style.overflow = '';
}

function openPortal() {
  portalOverlay.classList.add('open');
  document.body.style.overflow = 'hidden';
  buildPortalLink();
  window.scrollTo(0, 0);
}
function closePortal() {
  portalOverlay.classList.remove('open');
  if (!formOverlay.classList.contains('open') && !rosterOverlay.classList.contains('open') && !ledgerOverlay.classList.contains('open'))
    document.body.style.overflow = '';
}

document.getElementById('openAddBtn').addEventListener('click', () => openForm());
document.getElementById('closeAddBtn').addEventListener('click', closeForm);
document.getElementById('cancelAddBtn').addEventListener('click', closeForm);

document.getElementById('openMenuBtn').addEventListener('click', openMenu);
document.getElementById('menuCloseBtn').addEventListener('click', closeMenu);
menuOverlay.addEventListener('click', (e) => {
  if (e.target === menuOverlay) closeMenu();
});

document.getElementById('closeRosterBtn').addEventListener('click', closeRoster);
document.getElementById('closeLedgerBtn').addEventListener('click', closeLedger);
document.getElementById('closePortalBtn').addEventListener('click', closePortal);

document.addEventListener('keydown', (e) => {
  if (e.key === 'Escape') {
    if (portalOverlay.classList.contains('open')) closePortal();
    else if (ledgerOverlay.classList.contains('open')) closeLedger();
    else if (rosterOverlay.classList.contains('open')) closeRoster();
    else if (formOverlay.classList.contains('open')) closeForm();
    else if (menuOverlay.classList.contains('open')) closeMenu();
  }
});

// ---------- Team Portal ----------
function buildPortalLink() {
  // Build base URL to current page, then add team=1 + hide flags
  const base = window.location.origin + window.location.pathname;
  const params = new URLSearchParams();
  params.set('team', '1');
  if (document.getElementById('optHideRevenue').checked) params.set('hideRev', '1');
  if (document.getElementById('optHideRoster').checked) params.set('hideRoster', '1');
  document.getElementById('portalLink').value = base + '?' + params.toString();
}

document.getElementById('optHideRevenue').addEventListener('change', buildPortalLink);
document.getElementById('optHideRoster').addEventListener('change', buildPortalLink);

document.getElementById('copyPortalBtn').addEventListener('click', () => {
  const inp = document.getElementById('portalLink');
  inp.select();
  inp.setSelectionRange(0, 99999);
  try {
    navigator.clipboard.writeText(inp.value).then(() => {
      const btn = document.getElementById('copyPortalBtn');
      const old = btn.textContent;
      btn.textContent = '✓ Copied';
      setTimeout(() => btn.textContent = old, 1500);
    });
  } catch {
    document.execCommand('copy');
    const btn = document.getElementById('copyPortalBtn');
    const old = btn.textContent;
    btn.textContent = '✓ Copied';
    setTimeout(() => btn.textContent = old, 1500);
  }
});

document.getElementById('sharePortalBtn').addEventListener('click', async () => {
  const url = document.getElementById('portalLink').value;
  if (navigator.share) {
    try {
      await navigator.share({
        title: 'Yard Belize — Team View',
        text: 'View our Yard Belize operation tool:',
        url
      });
    } catch (e) { /* user cancelled */ }
  } else {
    // fallback: copy
    document.getElementById('copyPortalBtn').click();
  }
});

document.getElementById('openPortalPreviewBtn').addEventListener('click', () => {
  const url = document.getElementById('portalLink').value;
  window.open(url, '_blank');
});

// ---------- Revenue Ledger ----------
function getFilteredRevenueJobs() {
  const t = todayStr();
  const thisMonthKey = t.slice(0, 7);

  let list = jobs.filter(j => Number(j.price) > 0);
  if (currentRevFilter === 'paid') list = list.filter(j => j.paid);
  if (currentRevFilter === 'unpaid') list = list.filter(j => !j.paid);
  if (currentRevFilter === 'thisMonth') list = list.filter(j => (j.date || '').startsWith(thisMonthKey));

  list.sort((a, b) => (b.date + (b.time || '')).localeCompare(a.date + (a.time || '')));
  return list;
}

function renderLedger() {
  const priced = jobs.filter(j => Number(j.price) > 0);
  const total = priced.reduce((s, j) => s + (Number(j.price) || 0), 0);
  const paid = priced.filter(j => j.paid).reduce((s, j) => s + (Number(j.price) || 0), 0);
  const outstanding = total - paid;

  document.getElementById('revTotal').textContent = fmtMoney(total);
  document.getElementById('revPaid').textContent = fmtMoney(paid);
  document.getElementById('revOutstanding').textContent = fmtMoney(outstanding);

  const list = getFilteredRevenueJobs();
  const container = document.getElementById('ledgerList');

  if (list.length === 0) {
    container.innerHTML = '<div class="empty">No revenue records here yet.</div>';
    return;
  }

  container.innerHTML = list.map(job => {
    const isPaid = !!job.paid;
    return `
      <div class="rev-row ${isPaid ? 'paid' : 'unpaid'}">
        <div class="rev-row-main">
          <div class="rev-client">${escapeHtml(job.client)}</div>
          <div class="rev-meta">
            ${escapeHtml(job.service)} • ${fmtDate(job.date)}${job.time ? ' • ' + fmtTime(job.time) : ''}
            <br>
            <span class="rev-badge ${isPaid ? 'paid' : 'unpaid'}">${isPaid ? 'Paid' : 'Outstanding'}</span>
          </div>
        </div>
        <div class="rev-row-actions">
          <div class="rev-amount">${fmtMoney(job.price)}</div>
          ${!TEAM_MODE ? `<button class="rev-toggle-btn ${isPaid ? 'mark-unpaid' : ''}"
                  onclick="togglePaid('${job.id}')">
            ${isPaid ? '↩ Mark Unpaid' : '✓ Mark Paid'}
          </button>` : ''}
        </div>
      </div>
    `;
  }).join('');
}

window.togglePaid = function(id) {
  if (TEAM_MODE) return;
  const job = jobs.find(j => j.id === id);
  if (!job) return;
  job.paid = !job.paid;
  saveJobs(jobs);
  renderLedger();
  renderAll();
};

document.querySelectorAll('#revFilterBar button').forEach(btn => {
  btn.addEventListener('click', () => {
    document.querySelectorAll('#revFilterBar button').forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
    currentRevFilter = btn.dataset.revfilter;
    renderLedger();
  });
});

// ---------- Client Roster ----------
function getClients() {
  const map = new Map();
  for (const j of jobs) {
    const name = (j.client || '').trim();
    if (!name) continue;
    const key = name.toLowerCase();
    if (!map.has(key)) {
      map.set(key, { name, phone: j.phone || '', jobCount: 0, lastDate: '', nextDate: '' });
    }
    const c = map.get(key);
    c.jobCount++;
    if (j.phone && !c.phone) c.phone = j.phone;
    if (!c.lastDate || j.date > c.lastDate) c.lastDate = j.date;
    if (!j.done) {
      if (!c.nextDate || j.date < c.nextDate) c.nextDate = j.date;
    }
  }
  return [...map.values()].sort((a, b) => a.name.localeCompare(b.name));
}

function renderRoster() {
  const query = document.getElementById('rosterSearch').value.trim().toLowerCase();
  let clients = getClients();

  if (query) {
    clients = clients.filter(c =>
      c.name.toLowerCase().includes(query) ||
      (c.phone || '').toLowerCase().includes(query)
    );
  }

  document.getElementById('rosterCount').textContent =
    `${clients.length} client${clients.length === 1 ? '' : 's'}`;

  const list = document.getElementById('rosterList');
  if (clients.length === 0) {
    list.innerHTML = '<div class="empty">No clients yet. Add a job to create one!</div>';
    return;
  }

  list.innerHTML = clients.map(c => {
    const tel = c.phone ? c.phone.replace(/[^\d+]/g, '') : '';
    return `
      <div class="client-card">
        <div class="client-name">${escapeHtml(c.name)}</div>
        <div class="client-meta">
          ${c.phone ? `📞 <a href="tel:${escapeHtml(tel)}">${escapeHtml(c.phone)}</a><br>` : ''}
          🧾 ${c.jobCount} job${c.jobCount === 1 ? '' : 's'}<br>
          ${c.nextDate ? `🔜 Next: ${fmtDate(c.nextDate)}` : '✅ No upcoming jobs'}
        </div>
        ${!TEAM_MODE ? `<div class="client-actions">
          <button class="client-add-btn"
            data-client="${escapeHtml(c.name)}"
            data-phone="${escapeHtml(c.phone)}"
            onclick="addJobForClient(this)">➕ Add Job</button>
        </div>` : ''}
      </div>
    `;
  }).join('');
}

window.addJobForClient = function(btn) {
  if (TEAM_MODE) return;
  const client = btn.getAttribute('data-client') || '';
  const phone = btn.getAttribute('data-phone') || '';
  closeRoster();
  openForm({ client, phone, date: todayStr() });
};

document.getElementById('rosterSearch').addEventListener('input', renderRoster);

// ---------- Menu actions ----------
document.getElementById('menuRosterBtn').addEventListener('click', () => {
  closeMenu();
  openRoster();
});

document.getElementById('menuLedgerBtn').addEventListener('click', () => {
  closeMenu();
  openLedger();
});

document.getElementById('menuPortalBtn').addEventListener('click', () => {
  closeMenu();
  openPortal();
});

document.getElementById('menuTodayBtn').addEventListener('click', () => {
  const now = new Date();
  calYear = now.getFullYear();
  calMonth = now.getMonth();
  selectedDate = todayStr();
  renderAll();
  closeMenu();
});

document.getElementById('menuUpcomingBtn').addEventListener('click', () => {
  const t = todayStr();
  const upcoming = jobs.filter(j => j.date >= t && !j.done)
    .sort((a,b) => (a.date + (a.time||'')).localeCompare(b.date + (b.time||'')));
  if (upcoming.length === 0) {
    alert('No upcoming jobs.');
  } else {
    const first = upcoming[0];
    calYear = parseKey(first.date).getFullYear();
    calMonth = parseKey(first.date).getMonth();
    selectedDate = first.date;
    renderAll();
  }
  closeMenu();
});

document.getElementById('menuClearBtn').addEventListener('click', () => {
  if (TEAM_MODE) return;
  if (jobs.length === 0) { alert('No jobs to clear.'); closeMenu(); return; }
  if (!confirm('Delete ALL jobs? This cannot be undone.')) return;
  jobs = [];
  saveJobs(jobs);
  selectedDate = null;
  renderAll();
  closeMenu();
});

// ---------- Add Job ----------
document.getElementById('jobForm').addEventListener('submit', (e) => {
  e.preventDefault();
  if (TEAM_MODE) return;

  const job = {
    id: Date.now().toString() + Math.random().toString(36).slice(2,6),
    client: document.getElementById('client').value.trim(),
    phone: document.getElementById('phone').value.trim(),
    service: document.getElementById('service').value,
    date: document.getElementById('date').value,
    time: document.getElementById('time').value,
    price: document.getElementById('price').value,
    recurring: document.getElementById('recurring').value,
    notes: document.getElementById('notes').value.trim(),
    done: false,
    paid: false,
    createdAt: new Date().toISOString()
  };

  jobs.push(job);

  if (job.recurring !== 'none') {
    const next = { ...job, id: job.id + '_r', done: false, paid: false, createdAt: new Date().toISOString() };
    const d = parseKey(job.date);
    if (job.recurring === 'weekly') d.setDate(d.getDate() + 7);
    if (job.recurring === 'biweekly') d.setDate(d.getDate() + 14);
    if (job.recurring === 'monthly') d.setMonth(d.getMonth() + 1);
    next.date = dateKey(d);
    jobs.push(next);
  }

  saveJobs(jobs);
  e.target.reset();
  document.getElementById('date').value = todayStr();
  closeForm();
  renderAll();
});

// ---------- Calendar ----------
function changeMonth(delta) {
  calMonth += delta;
  if (calMonth < 0) { calMonth = 11; calYear--; }
  if (calMonth > 11) { calMonth = 0; calYear++; }
  selectedDate = null;
  renderCalendar();
  renderSelectedDay();
}

function renderCalendar() {
  const months = ['January','February','March','April','May','June','July','August','September','October','November','December'];
  document.getElementById('calTitle').textContent = months[calMonth] + ' ' + calYear;

  const grid = document.getElementById('calGrid');
  const dows = ['Sun','Mon','Tue','Wed','Thu','Fri','Sat'];
  let html = dows.map(d => `<div class="cal-dow">${d}</div>`).join('');

  const firstDay = new Date(calYear, calMonth, 1).getDay();
  const daysInMonth = new Date(calYear, calMonth + 1, 0).getDate();
  const daysInPrev = new Date(calYear, calMonth, 0).getDate();

  const todayK = todayStr();

  for (let i = firstDay - 1; i >= 0; i--) {
    const dayNum = daysInPrev - i;
    html += `<div class="cal-cell other-month"><div class="cal-num">${dayNum}</div></div>`;
  }

  for (let day = 1; day <= daysInMonth; day++) {
    const key = `${calYear}-${String(calMonth+1).padStart(2,'0')}-${String(day).padStart(2,'0')}`;
    const dayJobs = jobs.filter(j => j.date === key);
    const dots = dayJobs.slice(0, 6).map(j =>
      `<div class="cal-dot ${j.done ? 'done' : ''}"></div>`
    ).join('');

    let cls = 'cal-cell';
    if (key === todayK) cls += ' today';
    if (key === selectedDate) cls += ' selected';

    html += `<div class="${cls}" onclick="selectDay('${key}')">
      <div class="cal-num">${day}</div>
      <div class="cal-dots">${dots}</div>
    </div>`;
  }

  const totalCells = firstDay + daysInMonth;
  const remaining = (7 - (totalCells % 7)) % 7;
  for (let i = 1; i <= remaining; i++) {
    html += `<div class="cal-cell other-month"><div class="cal-num">${i}</div></div>`;
  }

  grid.innerHTML = html;
}

window.selectDay = function(key) {
  selectedDate = (selectedDate === key) ? null : key;
  renderCalendar();
  renderSelectedDay();
};

function renderSelectedDay() {
  const panel = document.getElementById('selectedDayPanel');
  if (!selectedDate) {
    panel.style.display = 'none';
    return;
  }
  panel.style.display = 'block';
  document.getElementById('selectedDayTitle').textContent =
    parseKey(selectedDate).toLocaleDateString(undefined, { weekday:'long', month:'long', day:'numeric', year:'numeric' });

  const dayJobs = jobs.filter(j => j.date === selectedDate)
    .sort((a,b) => (a.time || '').localeCompare(b.time || ''));

  const container = document.getElementById('selectedDayJobs');
  if (dayJobs.length === 0) {
    container.innerHTML = '<div class="empty">No jobs on this day.</div>';
  } else {
    container.innerHTML = dayJobs.map(job => `
      <div class="job ${job.done ? 'done' : ''}">
        <div>
          <div class="job-title">${escapeHtml(job.client)}</div>
          <div class="job-meta">
            ${escapeHtml(job.service)}${job.time ? ' • ' + fmtTime(job.time) : ''}
            ${job.price ? ' • $' + Number(job.price).toFixed(2) : ''}
            ${job.paid ? ' • <strong>Paid</strong>' : ''}
          </div>
        </div>
        ${!TEAM_MODE ? `<div class="job-actions">
          <button class="secondary" onclick="toggleDone('${job.id}')">${job.done ? '↩ Undo' : '✓ Done'}</button>
          <button class="danger" onclick="deleteJob('${job.id}')">✕</button>
        </div>` : ''}
      </div>
    `).join('');
  }
}

document.getElementById('addForDayBtn').addEventListener('click', () => {
  if (TEAM_MODE) return;
  if (!selectedDate) return;
  openForm({ date: selectedDate });
});

// ---------- Actions ----------
window.toggleDone = function(id) {
  if (TEAM_MODE) return;
  const job = jobs.find(j => j.id === id);
  if (job) { job.done = !job.done; saveJobs(jobs); renderAll(); }
};

window.deleteJob = function(id) {
  if (TEAM_MODE) return;
  if (!confirm('Delete this job?')) return;
  jobs = jobs.filter(j => j.id !== id);
  saveJobs(jobs);
  renderAll();
};

// ---------- Master render ----------
function renderAll() {
  renderCalendar();
  renderSelectedDay();
}

// ---------- Init ----------
document.getElementById('date').value = todayStr();
renderAll();
</script>
</body>
</html>

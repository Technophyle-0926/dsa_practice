/* DSA Practice dashboard: pure render functions (data in, HTML string out).
 * No DOM access here, so the same code runs in the browser and in node tests.
 * Every field from data/*.json is treated as optional: missing values render as "-"
 * or an empty state instead of throwing. */
(function (root) {
  'use strict';

  // ---------- small helpers ----------
  const IST_MS = 5.5 * 3600 * 1000; // Asia/Kolkata, no DST
  const DAY = 86400000;
  const FLOOR_US = 1000; // times under 1 ms count as 1 ms

  function esc(v) {
    return String(v == null ? '' : v)
      .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
  }
  const arr = (v) => (Array.isArray(v) ? v : []);
  const obj = (v) => (v && typeof v === 'object' && !Array.isArray(v) ? v : {});
  const num = (v) => (typeof v === 'number' && isFinite(v) ? v : null);

  function fmtMs(us) {
    us = num(us);
    if (us == null) return '-';
    const ms = us / 1000;
    if (ms >= 100) return ms.toFixed(0) + ' ms';
    return ms.toFixed(ms >= 10 ? 1 : 2) + ' ms';
  }
  function fmtPts(p) {
    p = num(p);
    return p == null ? '-' : p.toFixed(1);
  }
  function fmtMb(m) {
    m = num(m);
    return m == null ? '-' : m + ' MB';
  }
  function istDay(t) { // epoch ms -> 'YYYY-MM-DD' in IST
    return new Date(t + IST_MS).toISOString().slice(0, 10);
  }
  function parseTime(s) {
    const t = Date.parse(s);
    return isNaN(t) ? null : t;
  }
  function fmtDate(s) {
    const t = parseTime(s);
    if (t == null) return '-';
    const d = new Date(t + IST_MS);
    return d.getUTCDate() + ' ' + MONTHS[d.getUTCMonth()] + ' ' + d.getUTCFullYear();
  }
  function fmtAgo(s, now) {
    const t = parseTime(s);
    if (t == null) return '';
    const m = Math.round((now - t) / 60000);
    if (m < 1) return 'just now';
    if (m < 60) return m + ' min ago';
    const h = Math.round(m / 60);
    if (h < 24) return h + ' h ago';
    const d = Math.round(h / 24);
    if (d < 30) return d + (d === 1 ? ' day ago' : ' days ago');
    return fmtDate(s);
  }
  const MONTHS = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

  const STATUS = {
    pass: 'passed', fail: 'wrong answer', error: 'threw an error', timeout: 'too slow',
    memory: 'memory limit', compile: "doesn't compile with the required signature", crash: 'crashed',
    unimplemented: 'not finished', 'no-tests': 'no tests yet', solved: 'solved',
  };
  const statusLabel = (s) => (s == null ? 'not tested yet' : STATUS[s] || String(s));
  function statusPill(s) {
    const cls = s === 'pass' || s === 'solved' ? 'ok' : s == null || s === 'no-tests' ? 'muted' : 'bad';
    return '<span class="pill pill-' + cls + '">' + esc(statusLabel(s)) + '</span>';
  }

  // Fixed categorical palette slots (CSS vars --s1..--s8); color follows the user name, not the rank.
  function userColorIndex(ctx, user) {
    const i = ctx.userOrder.indexOf(user);
    return i < 0 ? 0 : i % 8;
  }
  // GitHub profile photo (github.com/<user>.png), with the initials underneath as a fallback when it can't load.
  function avatarUrl(user, size) {
    return /^[A-Za-z0-9-]{1,39}$/.test(String(user || '')) ? 'https://github.com/' + encodeURIComponent(user) + '.png?size=' + (size || 64) : null;
  }
  function avatar(ctx, user, size) {
    const initials = String(user || '?').replace(/[^A-Za-z0-9]/g, '').slice(0, 2).toUpperCase() || '?';
    const url = avatarUrl(user, size);
    return '<span class="avatar c' + (userColorIndex(ctx, user) + 1) + '" aria-hidden="true">' + esc(initials) +
      (url ? '<img src="' + esc(url) + '" alt="" loading="lazy" decoding="async" referrerpolicy="no-referrer" onerror="this.remove()">' : '') + '</span>';
  }
  function userLink(ctx, user) {
    if (!user) return '-';
    const me = ctx.me && ctx.me === user;
    return '<a class="user' + (me ? ' is-me' : '') + '" href="#/user/' + encodeURIComponent(user) + '">' +
      avatar(ctx, user) + '<span class="uname">' + esc(user) + '</span>' + (me ? ' <span class="you">you</span>' : '') + '</a>';
  }
  // Pace bar (the signature element): share of the best value, filled in the user's series color.
  // Decorative only (aria-hidden): the number next to it carries the meaning.
  function paceBar(ctx, user, frac) {
    if (num(frac) == null) return '<span class="pace pace-none" aria-hidden="true"></span>';
    const w = Math.max(0, Math.min(1, frac)) * 100;
    return '<span class="pace" aria-hidden="true"><span class="pace-fill s' + (userColorIndex(ctx, user) + 1) + '" style="width:' + w.toFixed(1) + '%"></span></span>';
  }
  // Narrow-screen list row: line 1 rank · user · value, line 2 pace bar, line 3 muted details.
  function rankItem(ctx, user, rank, value, bar, meta, extra) {
    return '<li class="rl-item' + (ctx.me === user ? ' me-row' : '') + '"><div class="rl-top"><span class="rl-rank">' + esc(rank) + '</span>' +
      userLink(ctx, user) + (extra || '') + '<span class="rl-val">' + value + '</span></div>' + bar +
      (meta ? '<div class="rl-meta">' + meta + '</div>' : '') + '</li>';
  }
  // Narrow-screen list row for any wide table: main + right on line 1, muted details below.
  function nlItem(main, right, sub, cls) {
    return '<li class="nl-item' + (cls ? ' ' + cls : '') + '"><div class="nl-top"><div class="nl-main">' + main + '</div>' +
      (right ? '<div class="nl-right">' + right + '</div>' : '') + '</div>' + (sub ? '<div class="nl-sub">' + sub + '</div>' : '') + '</li>';
  }
  function nlist(items, label) {
    return '<ul class="nlist narrow-only"' + (label ? ' aria-label="' + esc(label) + '"' : '') + '>' + items.join('') + '</ul>';
  }
  const wide = (html) => '<div class="wide-only">' + html + '</div>';
  const userList = (ctx, users) => '<span class="ulist">' + users.map((u) => userLink(ctx, u)).join('') + '</span>';
  // Long paths wrap at the slashes, not mid-word.
  const wbrPath = (p) => esc(p).replace(/\//g, '/<wbr>');
  function problemHref(path) { return '#/problem/' + String(path || '').split('/').map(encodeURIComponent).join('/'); }
  function problemLink(ctx, path) {
    const p = ctx.byPath[path];
    const title = p ? p.title || path : path;
    return '<a href="' + problemHref(path) + '">' + esc(title) + '</a>';
  }
  function ghUrl(ctx, path, file) {
    const repo = ctx.meta.repo || 'Technophyle-0926/dsa_practice';
    return 'https://github.com/' + repo.split('/').map(encodeURIComponent).join('/') + '/blob/main/' +
      String(path || '').split('/').map(encodeURIComponent).join('/') + (file ? '/' + file : '');
  }
  function safeHttp(u) {
    return typeof u === 'string' && /^https?:\/\//i.test(u) ? u : null;
  }
  function empty(title, body) {
    return '<div class="empty"><p class="empty-title">' + esc(title) + '</p>' + (body ? '<p>' + body + '</p>' : '') + '</div>';
  }
  function card(title, body, opts) {
    opts = opts || {};
    return '<section class="card' + (opts.cls ? ' ' + opts.cls : '') + '"' + (opts.id ? ' id="' + esc(opts.id) + '"' : '') + '>' +
      (title ? '<header class="card-head"><h2>' + title + '</h2>' + (opts.extra || '') + '</header>' : '') + body + '</section>';
  }
  function table(head, rows, opts) {
    opts = opts || {};
    return '<div class="table-wrap"><table' + (opts.cls ? ' class="' + opts.cls + '"' : '') + '>' +
      (opts.caption ? '<caption class="sr-only">' + esc(opts.caption) + '</caption>' : '') +
      '<thead><tr>' + head.map((h) => {
        const n = /^#|num:/.test(h);
        return '<th scope="col"' + (n ? ' class="num"' : '') + '>' + h.replace(/^num:/, '') + '</th>';
      }).join('') + '</tr></thead><tbody>' + rows.join('') + '</tbody></table></div>';
  }

  // ---------- context ----------
  function buildCtx(data, opts) {
    opts = opts || {};
    const meta = obj(data.meta);
    const problems = arr(data.problems).filter((p) => p && typeof p.path === 'string')
      .slice().sort((a, b) => a.path.localeCompare(b.path)); // folder numbers give course order
    const byPath = {};
    problems.forEach((p) => { byPath[p.path] = p; });
    const lb = arr(data.leaderboard).filter((r) => r && r.user)
      .slice().sort((a, b) => (num(a.rank) || 1e9) - (num(b.rank) || 1e9) || (num(b.points) || 0) - (num(a.points) || 0));
    const users = obj(data.users);
    const names = new Set(lb.map((r) => r.user));
    Object.keys(users).forEach((u) => names.add(u));
    const userOrder = Array.from(names).sort((a, b) => a.toLowerCase().localeCompare(b.toLowerCase()));
    const cats = arr(meta.categories).filter((c) => c);
    const catByFolder = {};
    cats.forEach((c) => { if (c.folder) catByFolder[c.folder] = c; });
    const levels = [];
    problems.forEach((p) => { if (p.level && levels.indexOf(p.level) < 0) levels.push(p.level); });
    return {
      meta, problems, byPath, lb, users, userOrder, cats, catByFolder, levels,
      h2h: arr(data.h2h), hall: obj(data.hall), weekly: obj(data.weekly), config: obj(data.config),
      me: opts.me && names.has(opts.me) ? opts.me : opts.me || null,
      now: opts.now || Date.now(),
      today: istDay(opts.now || Date.now()),
    };
  }
  function categoryOf(ctx, p) {
    if (!p) return null;
    const folder = String(p.path).split('/')[0];
    if (ctx.catByFolder[folder]) return ctx.catByFolder[folder];
    const c = ctx.cats.find((c) => c.key === p.category || c.name === p.category);
    return c || { key: p.category || folder, name: p.category || folder, folder };
  }
  function catName(ctx, p) { const c = categoryOf(ctx, p); return c ? c.name || c.key : '-'; }

  function isSolvedBy(p, user, ctx) {
    const r = obj(p.results)[user];
    if (r && r.status === 'pass') return true;
    if (!p.tested) {
      // untested problems: "solved" comes from the user's history (results are for tested ones)
      const u = ctx && ctx.users[user];
      return !!(u && arr(u.history).some((e) => e && e.problem === p.path && (e.status === 'solved' || e.status === 'pass')));
    }
    return false;
  }
  function solversOf(ctx, p) {
    return ctx.userOrder.filter((u) => isSolvedBy(p, u, ctx));
  }

  // ---------- markdown (tiny, safe: everything is escaped first) ----------
  function mdInline(s, base) {
    // s is raw text; escape it, then apply a few inline rules on the escaped text
    const codes = [];
    s = String(s).replace(/`([^`]+)`/g, (m, c) => { codes.push(c); return '\u0000' + (codes.length - 1) + '\u0000'; });
    s = esc(s);
    s = s.replace(/\[([^\]]+)\]\(([^)\s]+)\)/g, (m, text, href) => {
      const raw = href.replace(/&amp;/g, '&');
      let url = null;
      if (/^https?:\/\//i.test(raw)) url = raw;
      else if (/^#/.test(raw)) url = raw;
      else if (!/^[a-z][a-z0-9+.-]*:/i.test(raw) && base) {
        try { url = new URL(raw, base).href; } catch (e) { url = null; }
      }
      if (!url) return text;
      const ext = /^https?:/i.test(url);
      return '<a href="' + esc(url) + '"' + (ext ? ' rel="noopener" target="_blank"' : '') + '>' + text + '</a>';
    });
    s = s.replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>').replace(/__([^_]+)__/g, '<strong>$1</strong>');
    s = s.replace(/(^|[^*])\*([^*\s][^*]*)\*/g, '$1<em>$2</em>').replace(/(^|\W)_([^_\s][^_]*)_(?=\W|$)/g, '$1<em>$2</em>');
    s = s.replace(/\u0000(\d+)\u0000/g, (m, i) => '<code>' + esc(codes[+i]) + '</code>');
    return s;
  }
  function md(src, base, shift) {
    shift = num(shift) != null ? shift : 1; // page already has an h1/h2
    const lines = String(src == null ? '' : src).replace(/\r\n?/g, '\n').split('\n');
    const out = [];
    let i = 0;
    const isTableSep = (l) => /^\s*\|?\s*:?-{2,}:?\s*(\|\s*:?-{2,}:?\s*)*\|?\s*$/.test(l);
    const cells = (l) => l.trim().replace(/^\|/, '').replace(/\|$/, '').split('|').map((c) => c.trim());
    while (i < lines.length) {
      const l = lines[i];
      if (/^\s*$/.test(l)) { i++; continue; }
      let m;
      if (/^```/.test(l)) {
        const buf = [];
        i++;
        while (i < lines.length && !/^```/.test(lines[i])) buf.push(lines[i++]);
        i++;
        out.push('<pre><code>' + esc(buf.join('\n')) + '</code></pre>');
        continue;
      }
      if ((m = /^(#{1,6})\s+(.*)$/.exec(l))) {
        const n = Math.min(6, m[1].length + shift);
        out.push('<h' + n + '>' + mdInline(m[2].replace(/\s+#+\s*$/, ''), base) + '</h' + n + '>');
        i++; continue;
      }
      if (/^\s*([-*_])(\s*\1){2,}\s*$/.test(l)) { out.push('<hr>'); i++; continue; }
      if (/\|/.test(l) && i + 1 < lines.length && isTableSep(lines[i + 1])) {
        const head = cells(l);
        i += 2;
        const rows = [];
        while (i < lines.length && /\|/.test(lines[i]) && !/^\s*$/.test(lines[i])) rows.push(cells(lines[i++]));
        out.push('<div class="table-wrap"><table><thead><tr>' + head.map((h) => '<th scope="col">' + mdInline(h, base) + '</th>').join('') +
          '</tr></thead><tbody>' + rows.map((r) => '<tr>' + head.map((_, k) => '<td>' + mdInline(r[k] || '', base) + '</td>').join('') + '</tr>').join('') +
          '</tbody></table></div>');
        continue;
      }
      if (/^\s*>/.test(l)) {
        const buf = [];
        while (i < lines.length && /^\s*>/.test(lines[i])) buf.push(lines[i++].replace(/^\s*>\s?/, ''));
        out.push('<blockquote>' + md(buf.join('\n'), base, shift) + '</blockquote>');
        continue;
      }
      if (/^\s*([-*+]|\d+[.)])\s+/.test(l)) {
        const ordered = /^\s*\d/.test(l);
        const items = [];
        while (i < lines.length && /^\s*([-*+]|\d+[.)])\s+/.test(lines[i])) {
          let item = lines[i++].replace(/^\s*([-*+]|\d+[.)])\s+/, '');
          while (i < lines.length && /^\s{2,}\S/.test(lines[i]) && !/^\s*([-*+]|\d+[.)])\s+/.test(lines[i])) item += ' ' + lines[i++].trim();
          items.push('<li>' + mdInline(item, base) + '</li>');
        }
        out.push((ordered ? '<ol>' : '<ul>') + items.join('') + (ordered ? '</ol>' : '</ul>'));
        continue;
      }
      const buf = [];
      while (i < lines.length && !/^\s*$/.test(lines[i]) && !/^(#{1,6}\s|```|\s*>|\s*([-*+]|\d+[.)])\s+)/.test(lines[i]) &&
        !(/\|/.test(lines[i]) && i + 1 < lines.length && isTableSep(lines[i + 1]))) buf.push(lines[i++]);
      if (!buf.length) { buf.push(lines[i++]); }
      out.push('<p>' + buf.map((b) => mdInline(b, base)).join('<br>') + '</p>');
    }
    return out.join('\n');
  }

  // ---------- charts ----------
  function niceMax(v) {
    if (!(v > 0)) return 10;
    const p = Math.pow(10, Math.floor(Math.log10(v)));
    for (const k of [1, 2, 2.5, 5, 10]) if (k * p >= v) return k * p;
    return 10 * p;
  }
  /* Points-over-time line chart. series: [{user, points:[{date, points}]}]. Returns SVG + legend + table. */
  function pointsChart(ctx, series) {
    series = series.map((s) => ({
      user: s.user,
      pts: arr(s.points).filter((p) => p && /^\d{4}-\d{2}-\d{2}/.test(p.date) && num(p.points) != null)
        .map((p) => ({ t: Date.parse(p.date.slice(0, 10) + 'T00:00:00Z'), v: p.points, date: p.date.slice(0, 10) }))
        .sort((a, b) => a.t - b.t),
    })).filter((s) => s.pts.length);
    if (!series.length) return empty('No points history yet', 'The chart fills in as solutions get merged.');
    const W = 720, H = 260, L = 48, R = 16, T = 12, B = 28;
    let t0 = Infinity, t1 = -Infinity, vmax = 0;
    series.forEach((s) => s.pts.forEach((p) => { t0 = Math.min(t0, p.t); t1 = Math.max(t1, p.t); vmax = Math.max(vmax, p.v); }));
    const todayT = Date.parse(ctx.today + 'T00:00:00Z');
    if (todayT > t1 && todayT - t1 < 400 * DAY) t1 = todayT;
    if (t1 - t0 < 7 * DAY) t0 = t1 - 7 * DAY;
    const ymax = niceMax(vmax);
    const x = (t) => L + (W - L - R) * (t - t0) / (t1 - t0);
    const y = (v) => T + (H - T - B) * (1 - v / ymax);
    let g = '';
    let over = '';
    const pct = (a, b) => (100 * a / b).toFixed(2) + '%';
    for (let k = 0; k <= 4; k++) {
      const v = ymax * k / 4;
      g += '<line class="grid" x1="' + L + '" x2="' + (W - R) + '" y1="' + y(v).toFixed(1) + '" y2="' + y(v).toFixed(1) + '"/>' +
        '';
      over += '<span class="ctick ctick-y" style="left:' + pct(L - 6, W) + ';top:' + pct(y(v), H) + '">' + Math.round(v) + '</span>';
    }
    // month ticks
    const d0 = new Date(t0);
    let mt = Date.UTC(d0.getUTCFullYear(), d0.getUTCMonth() + 1, 1);
    const span = (t1 - t0) / DAY;
    const step = span > 400 ? 3 : span > 200 ? 2 : 1;
    let mi = 0;
    while (mt <= t1) {
      const md_ = new Date(mt);
      if (mi++ % step === 0) {
        over += '<span class="ctick ctick-x" style="left:' + pct(x(mt), W) + ';top:' + pct(H - 20, H) + '">' + MONTHS[md_.getUTCMonth()] + '</span>';
      }
      mt = Date.UTC(md_.getUTCFullYear(), md_.getUTCMonth() + 1, 1);
    }
    let lines = '';
    let labels = '';
    const direct = series.length <= 4;
    const ends = [];
    series.forEach((s) => {
      const c = userColorIndex(ctx, s.user) + 1;
      let d = '';
      s.pts.forEach((p, k) => {
        // step line: points stay flat until the next change
        if (k === 0) d += 'M' + x(p.t).toFixed(1) + ' ' + y(0).toFixed(1) + 'V' + y(p.v).toFixed(1);
        else d += 'H' + x(p.t).toFixed(1) + 'V' + y(p.v).toFixed(1);
      });
      d += 'H' + x(t1).toFixed(1);
      const last = s.pts[s.pts.length - 1];
      lines += '<path class="line s' + c + (ctx.me === s.user ? ' is-me' : '') + '" d="' + d + '"><title>' + esc(s.user) + '</title></path>';
      ends.push({ user: s.user, c, yy: y(last.v) });
    });
    if (direct) {
      ends.sort((a, b) => a.yy - b.yy);
      for (let k = 1; k < ends.length; k++) if (ends[k].yy - ends[k - 1].yy < 26) ends[k].yy = ends[k - 1].yy + 26;
      ends.forEach((e) => {
        over += '<span class="cend" style="left:' + pct(W - R, W) + ';top:' + pct(Math.min(e.yy, H - B), H) + '" title="' + esc(e.user) + '">' + avatar(ctx, e.user, 48) + '</span>';
      });
    }
    const payload = { t0, t1, L, R, W, H, T, B, ymax, series: series.map((s) => ({ user: s.user, c: userColorIndex(ctx, s.user) + 1, pts: s.pts.map((p) => [p.t, p.v]) })) };
    const svg = '<div class="chart" data-chart="' + esc(JSON.stringify(payload)) + '">' +
      '<svg viewBox="0 0 ' + W + ' ' + H + '" role="img" aria-label="Points over time per contributor" preserveAspectRatio="none">' +
      g + lines + labels + '<line class="crosshair" x1="0" x2="0" y1="' + T + '" y2="' + (H - B) + '" style="display:none"/></svg>' +
      '<div class="chart-over" aria-hidden="true">' + over + '</div>' +
      '<div class="tooltip" role="status" hidden></div></div>';
    const legend = '<ul class="legend">' + series.map((s) => '<li><span class="swatch s' + (userColorIndex(ctx, s.user) + 1) + '"></span>' + avatar(ctx, s.user, 40) + esc(s.user) + '</li>').join('') + '</ul>';
    const rows = series.map((s) => {
      const last = s.pts[s.pts.length - 1];
      return '<tr><td>' + userLink(ctx, s.user) + '</td><td>' + esc(s.pts[0].date) + '</td><td>' + esc(last.date) + '</td><td class="num">' + fmtPts(last.v) + '</td></tr>';
    });
    const items = series.map((s) => {
      const last = s.pts[s.pts.length - 1];
      return nlItem(userLink(ctx, s.user), '<span class="strong">' + fmtPts(last.v) + '</span> <span class="muted">pts</span>', 'first points ' + esc(s.pts[0].date) + ' · last change ' + esc(last.date));
    });
    const tbl = '<details class="as-table"><summary>Show as table</summary>' +
      wide(table(['Contributor', 'First points', 'Last change', 'num:Points'], rows, { caption: 'Points over time' })) + nlist(items, 'Points over time') + '</details>';
    const lead = series.map((s) => ({ user: s.user, v: s.pts[s.pts.length - 1].v })).sort((a, b) => b.v - a.v)[0];
    const sum = '<p class="chart-sum">Leader: <strong>' + esc(lead.user) + '</strong> with ' + fmtPts(lead.v) + ' pts</p>';
    return sum + legend + svg + tbl;
  }

  /* GitHub-style heatmap of new solves per IST day, last 52 weeks (+ current week). */
  function heatmap(map, today) {
    map = obj(map);
    const end = Date.parse(today + 'T00:00:00Z');
    const endDow = new Date(end).getUTCDay(); // 0 = Sunday
    const start = end - (52 * 7 + endDow) * DAY;
    const cell = 11, gap = 3, top = 16, left = 28;
    const weeks = Math.round((end - start) / DAY / 7) + 1;
    const level = (n) => (n <= 0 ? 0 : n === 1 ? 1 : n === 2 ? 2 : n <= 4 ? 3 : 4);
    let rects = '', months = '', total = 0, activeDays = 0, lastMonth = -1;
    for (let w = 0; w < weeks; w++) {
      for (let d = 0; d < 7; d++) {
        const t = start + (w * 7 + d) * DAY;
        if (t > end) break;
        const key = new Date(t).toISOString().slice(0, 10);
        const n = num(map[key]) || 0;
        total += n; if (n > 0) activeDays++;
        const dt = new Date(t);
        if (d === 0 && dt.getUTCMonth() !== lastMonth && dt.getUTCDate() <= 7) { // label the month's first full week
          if (w < weeks - 2) months += '<text class="tick" x="' + (left + w * (cell + gap)) + '" y="10">' + MONTHS[dt.getUTCMonth()] + '</text>';
          lastMonth = dt.getUTCMonth();
        }
        rects += '<rect class="hm l' + level(n) + '" x="' + (left + w * (cell + gap)) + '" y="' + (top + d * (cell + gap)) + '" width="' + cell + '" height="' + cell + '" rx="2"><title>' +
          esc(key + ': ' + (n === 0 ? 'no new solves' : n + ' new solve' + (n === 1 ? '' : 's'))) + '</title></rect>';
      }
    }
    const dayLabels = ['Mon', 'Wed', 'Fri'].map((s, k) => '<text class="tick" x="0" y="' + (top + (1 + 2 * k) * (cell + gap) + 9) + '">' + s + '</text>').join('');
    const W = left + weeks * (cell + gap), H = top + 7 * (cell + gap);
    return '<div class="heatmap-wrap"><svg class="heatmap" viewBox="0 0 ' + W + ' ' + H + '" style="min-width:' + W + 'px;max-width:' + Math.round(W * 14 / 11) + 'px" role="img" aria-label="' +
      esc(total + ' new solves on ' + activeDays + ' days in the last year') + '">' + months + dayLabels + rects + '</svg></div>' +
      '<div class="hm-legend"><span>' + total + ' new solve' + (total === 1 ? '' : 's') + ' in the last year</span><span class="hm-scale">Less ' +
      [0, 1, 2, 3, 4].map((k) => '<i class="hm-key l' + k + '"></i>').join('') + ' More</span></div>';
  }

  // ---------- views ----------
  function leaderboardTable(ctx, opts) {
    opts = opts || {};
    if (!ctx.lb.length) return empty('No contributors yet', 'Run <code>./dsa user &lt;github-username&gt;</code> and submit a solution to appear here.');
    const best = Math.max(0, ...ctx.lb.map((r) => num(r.points) || 0));
    const frac = (r) => (best > 0 ? (num(r.points) || 0) / best : 0);
    const n = (v) => (num(v) != null ? v : '-');
    const rows = ctx.lb.map((r) => {
      const st = obj(r.streak);
      const cur = num(st.current) || 0;
      return '<tr' + (ctx.me === r.user ? ' class="me-row"' : '') + '><td class="num">' + esc(r.rank != null ? r.rank : '-') + '</td><td>' + userLink(ctx, r.user) +
        '</td><td class="num pace-td"><span class="pace-cell">' + paceBar(ctx, r.user, frac(r)) + '<span class="strong">' + fmtPts(r.points) + '</span></span></td><td class="num">' + esc(num(r.passing) != null ? r.passing : '-') +
        '</td><td class="num">' + esc(num(r.failing) != null ? r.failing : '-') + '</td><td class="num">' + esc(num(r.solved) != null ? r.solved : '-') +
        '</td><td class="num">' + (cur > 0 ? '<span class="streak" title="current streak">' + cur + 'd</span>' : '0') +
        (num(st.longest) != null ? ' <span class="muted" title="longest streak">/ ' + st.longest + '</span>' : '') +
        '</td><td class="num">' + esc(num(r.badges) != null ? r.badges : '-') + '</td></tr>';
    });
    const items = ctx.lb.map((r) => {
      const st = obj(r.streak);
      const cur = num(st.current) || 0;
      const streak = (cur > 0 ? '🔥 ' + cur + 'd' : 'no streak') + (num(st.longest) != null ? ' (best ' + st.longest + ')' : '');
      const meta = [n(r.passing) + ' passing', n(r.failing) + ' not passing', n(r.solved) + ' solved', streak,
        n(r.badges) + (r.badges === 1 ? ' badge' : ' badges')].map((x) => '<span class="nw">' + esc(x) + '</span>').join(' · ');
      return rankItem(ctx, r.user, r.rank != null ? r.rank : '-', '<span class="strong">' + fmtPts(r.points) + '</span> <span class="muted">pts</span>', paceBar(ctx, r.user, frac(r)), meta);
    });
    return '<div class="wide-only">' + table(['#', 'Contributor', 'num:Points', 'num:Passing', 'num:Not passing', 'num:Solved', 'num:Streak', 'num:Badges'], rows, { caption: 'Leaderboard', cls: 'lb' }) + '</div>' +
      '<ol class="rlist narrow-only" aria-label="Leaderboard">' + items.join('') + '</ol>';
  }

  // "You" strip on the Overview: where the signed-in user stands and the one next action.
  function youStrip(ctx) {
    if (!ctx.me) return '';
    const i = ctx.lb.findIndex((r) => r.user === ctx.me);
    const r = i >= 0 ? ctx.lb[i] : null;
    const bits = [];
    if (r) {
      bits.push('<span class="ys-rank">#' + esc(r.rank != null ? r.rank : i + 1) + ' <span class="muted">of ' + ctx.lb.length + '</span></span>');
      bits.push('<span class="ys-pts">' + fmtPts(r.points) + ' <span class="muted">pts</span></span>');
    } else bits.push('<span class="ys-rank">Not ranked yet</span>');
    const meta = [];
    if (r && i > 0) {
      const above = ctx.lb[i - 1];
      meta.push(fmtPts((num(above.points) || 0) - (num(r.points) || 0)) + ' pts behind ' + esc(above.user));
    } else if (r && ctx.lb.length > 1) {
      meta.push('Leading by ' + fmtPts((num(r.points) || 0) - (num(ctx.lb[1].points) || 0)) + ' pts');
    }
    const cur = r ? num(obj(r.streak).current) || 0 : 0;
    meta.push(cur > 0 ? '<span class="streak nw">' + cur + 'd streak</span>' : 'no streak');
    const next = suggestions(ctx, ctx.me, 1)[0];
    const action = next ? '<a class="btn btn-primary ys-next" href="' + problemHref(next.path) + '">Solve next: <span class="ys-next-t">' + esc(next.title || next.path) + '</span></a>' : '';
    return '<section class="you-strip" aria-label="You">' +
      '<a class="ys-me" href="#/me" title="Your dashboard">' + avatar(ctx, ctx.me, 96) + '<span class="sr-only">' + esc(ctx.me) + '</span></a>' +
      '<div class="ys-body"><div class="ys-line">' + bits.join('') + '</div><div class="ys-meta">' + meta.join(' · ') + '</div></div>' + action + '</section>';
  }

  function potwCard(ctx) {
    const cur = obj(ctx.weekly.current);
    if (!cur.path) return card('Problem of the week', empty('No pick yet', 'A new problem is picked every Monday morning (IST).'), { cls: 'potw' });
    const p = ctx.byPath[cur.path];
    const solvers = p ? solversOf(ctx, p) : [];
    const body = '<p class="potw-title">' + '<a href="' + problemHref(cur.path) + '">' + esc(cur.title || (p && p.title) || cur.path) + '</a></p>' +
      '<p class="muted">' + esc(cur.week || '') + (p ? ' · ' + esc(catName(ctx, p)) + ' · ' + esc(p.level || '') : '') + '</p>' +
      (solvers.length ? '<p>Solved by ' + solvers.map((u) => userLink(ctx, u)).join(' ') + '</p>' : '<p>Nobody has solved it yet. First pass this week earns the badge.</p>');
    return card('Problem of the week', body, { cls: 'potw' });
  }

  function coverage(ctx) {
    const cats = ctx.cats.length ? ctx.cats : [];
    if (!cats.length) return empty('No categories', '');
    const rows = cats.map((c) => {
      const total = num(c.total) || 0, tested = num(c.tested) || 0;
      const pct = total ? Math.round(100 * tested / total) : 0;
      return '<li><span class="bar-label">' + esc(c.name || c.key) + '</span><span class="bar" aria-hidden="true"><span style="width:' + pct + '%"></span></span>' +
        '<span class="bar-val">' + tested + ' / ' + total + '</span></li>';
    });
    return '<ul class="bars">' + rows.join('') + '</ul>';
  }
  function coverageCounts(ctx) {
    const m = ctx.meta;
    return {
      tested: num(m.testedProblems) != null ? m.testedProblems : ctx.problems.filter((p) => p.tested).length,
      total: num(m.totalProblems) != null ? m.totalProblems : ctx.problems.length,
    };
  }

  function allEvents(ctx) {
    const ev = [];
    Object.keys(ctx.users).forEach((u) => arr(obj(ctx.users[u]).history).forEach((e) => {
      if (e && parseTime(e.at) != null) ev.push(Object.assign({ user: u }, e));
    }));
    // Mark each user's first passing event per problem; later passing ones are resubmissions.
    const seen = new Set();
    ev.sort((a, b) => parseTime(a.at) - parseTime(b.at)).forEach((e) => {
      const key = e.user + '\u0000' + e.problem;
      if ((e.status === 'pass' || e.status === 'solved') && !seen.has(key)) { seen.add(key); e.first = true; }
    });
    return ev.reverse();
  }
  function activity(ctx, limit, user) {
    let ev = allEvents(ctx);
    if (user) ev = ev.filter((e) => e.user === user);
    ev = ev.slice(0, limit || 12);
    if (!ev.length) return empty('No activity yet', 'Submissions show up here after they are merged.');
    return '<ol class="feed">' + ev.map((e) => {
      const ok = e.status === 'pass' || e.status === 'solved';
      return '<li><span class="dot ' + (ok ? 'ok' : 'bad') + '" aria-hidden="true"></span><div>' + (user ? '' : userLink(ctx, e.user) + ' ') + // on a person's own page the name is redundant
        ((v) => (user ? v.charAt(0).toUpperCase() + v.slice(1) : v))(ok ? (e.first ? 'solved' : 'resubmitted') : 'submitted') + ' ' + problemLink(ctx, e.problem) +
        (ok ? '' : ' · ' + statusPill(e.status)) +
        (num(e.timeUs) != null ? ' · <span class="mono">' + fmtMs(e.timeUs) + '</span>' : '') +
        '<div class="muted small">' + esc(fmtAgo(e.at, ctx.now)) + (e.kind === 'backfill' ? ' · from git history' : '') + '</div></div></li>';
    }).join('') + '</ol>';
  }

  function overview(ctx) {
    const m = ctx.meta;
    const series = ctx.userOrder.map((u) => ({ user: u, points: obj(ctx.users[u]).pointsOverTime }));
    const cov = coverageCounts(ctx);
    const n = ctx.lb.length;
    const summary = [n + (n === 1 ? ' contributor' : ' contributors'), cov.tested + ' of ' + cov.total + ' problems tested']
      .concat(m.generatedAt ? ['<span title="' + esc(fmtDate(m.generatedAt)) + '">updated ' + esc(fmtAgo(m.generatedAt, ctx.now)) + '</span>'] : []);
    return '<div class="page-head"><h1>Overview</h1><p class="muted">' + summary.join(' · ') + '</p></div>' +
      youStrip(ctx) +
      card('Leaderboard', leaderboardTable(ctx), { cls: 'lb-card' }) +
      '<div class="grid-2">' + potwCard(ctx) + card('Latest activity', activity(ctx, 8)) + '</div>' +
      card('Points over time', pointsChart(ctx, series)) +
      '<details class="card fold"><summary><h2>Test coverage · ' + cov.tested + ' of ' + cov.total + '</h2></summary>' + coverage(ctx) + '</details>';
  }
  function stat(label, value, sub) {
    return '<div class="stat"><div class="stat-label">' + esc(label) + '</div><div class="stat-value">' + value + '</div>' + (sub ? '<div class="stat-sub">' + esc(sub) + '</div>' : '') + '</div>';
  }

  // Problems
  function filterProblems(ctx, f) {
    f = f || {};
    const q = String(f.q || '').trim().toLowerCase();
    return ctx.problems.filter((p) => {
      if (q && !(String(p.title || '').toLowerCase().includes(q) || p.path.toLowerCase().includes(q))) return false;
      if (f.cat && (categoryOf(ctx, p) || {}).folder !== f.cat && (categoryOf(ctx, p) || {}).key !== f.cat) return false;
      if (f.level && p.level !== f.level) return false;
      if (f.tested === 'yes' && !p.tested) return false;
      if (f.tested === 'no' && p.tested) return false;
      if (f.solvedBy === '__nobody') { if (solversOf(ctx, p).length) return false; }
      else if (f.solvedBy === '__notme') { if (ctx.me && isSolvedBy(p, ctx.me, ctx)) return false; }
      else if (f.solvedBy && !isSolvedBy(p, f.solvedBy, ctx)) return false;
      return true;
    });
  }
  function problemRows(ctx, f) {
    const list = filterProblems(ctx, f);
    if (!list.length) return empty('No problems match', 'Try clearing a filter.');
    const LIMIT = 300;
    const rows = list.slice(0, LIMIT).map((p) => {
      const solvers = solversOf(ctx, p);
      const rec = obj(p.record);
      return '<tr><td>' + problemLink(ctx, p.path) + (p.kind === 'reading' ? ' <span class="pill pill-muted">reading</span>' : '') +
        '</td><td>' + esc(catName(ctx, p)) + '</td><td>' + esc(p.level || '-') + '</td><td>' +
        (p.tested ? '<span class="pill pill-ok">tested</span>' : '<span class="pill pill-muted">no tests</span>') +
        '</td><td><span class="avatars">' + solvers.slice(0, 6).map((u) => avatar(ctx, u).replace('aria-hidden="true"', 'title="' + esc(u) + '"')).join('') +
        (solvers.length > 6 ? '<span class="muted small">+' + (solvers.length - 6) + '</span>' : '') + '</span><span class="sr-only">' + esc(solvers.join(', ') || 'nobody') + '</span>' +
        '</td><td class="num mono">' + (rec.user ? fmtMs(rec.timeUs) : '-') + '</td></tr>';
    });
    const items = list.slice(0, LIMIT).map((p) => {
      const solvers = solversOf(ctx, p);
      const rec = obj(p.record);
      const who = solvers.length ? '<span class="avatars">' + solvers.slice(0, 6).map((u) => avatar(ctx, u)).join('') + (solvers.length > 6 ? '<span class="muted small">+' + (solvers.length - 6) + '</span>' : '') +
        '</span><span class="sr-only">Solved by ' + esc(solvers.join(', ')) + '</span>' : '<span>Not solved yet</span>';
      return nlItem(problemLink(ctx, p.path) + (p.kind === 'reading' ? ' <span class="pill pill-muted">reading</span>' : ''),
        p.tested ? '<span class="pill pill-ok">tested</span>' : '<span class="pill pill-muted">no tests</span>',
        '<div>' + esc(catName(ctx, p)) + ' · ' + esc(p.level || '-') + '</div>' + (solvers.length || rec.user ? '<div class="nl-split">' + who + (rec.user ? '<span>record <span class="mono">' + fmtMs(rec.timeUs) + '</span></span>' : '') + '</div>' : ''));
    });
    return '<p class="muted small" aria-live="polite">' + list.length + ' problem' + (list.length === 1 ? '' : 's') + (list.length > LIMIT ? ' (showing first ' + LIMIT + ')' : '') + '</p>' +
      wide(table(['Problem', 'Category', 'Level', 'Tests', 'Solved by', 'num:Record'], rows, { caption: 'Problems' })) + nlist(items, 'Problems');
  }
  function option(v, label, sel) { return '<option value="' + esc(v) + '"' + (sel === v ? ' selected' : '') + '>' + esc(label) + '</option>'; }
  function problemsView(ctx, f) {
    f = f || {};
    const cats = ctx.cats.length ? ctx.cats : [];
    const form = '<form class="filters problem-filters" role="search" onsubmit="return false">' +
      '<label class="f-q"><span>Search</span><input type="search" name="q" value="' + esc(f.q || '') + '" placeholder="Title or path" autocomplete="off"></label>' +
      '<label><span>Category</span><select name="cat">' + option('', 'All', f.cat || '') + cats.map((c) => option(c.folder || c.key, c.name || c.key, f.cat)).join('') + '</select></label>' +
      '<label><span>Level</span><select name="level">' + option('', 'All', f.level || '') + ctx.levels.map((l) => option(l, l, f.level)).join('') + '</select></label>' +
      '<label><span>Tests</span><select name="tested">' + option('', 'All', f.tested || '') + option('yes', 'Tested', f.tested) + option('no', 'No tests', f.tested) + '</select></label>' +
      '<label><span>Solved by</span><select name="solvedBy">' + option('', 'Anyone', f.solvedBy || '') + option('__nobody', 'Nobody yet', f.solvedBy) +
      (ctx.me ? option('__notme', 'Not solved by me', f.solvedBy) : '') + ctx.userOrder.map((u) => option(u, u, f.solvedBy)).join('') + '</select></label>' +
      '</form>';
    return '<div class="page-head"><h1>Problems</h1><p class="muted">' + ctx.problems.length + ' problem' + (ctx.problems.length === 1 ? '' : 's') + '. Search by title or filter by category, level and who solved them.</p></div>' +
      card('', form + '<div id="problem-results">' + problemRows(ctx, f) + '</div>');
  }

  function problemView(ctx, path) {
    const p = ctx.byPath[path];
    if (!p) return '<div class="page-head"><h1>Problem not found</h1></div>' + empty('No such problem in the data', '<a href="#/problems">Back to problems</a>');
    const res = obj(p.results);
    const rec = obj(p.record);
    const users = Object.keys(res);
    users.sort((a, b) => {
      const ra = obj(res[a]), rb = obj(res[b]);
      const pa = ra.status === 'pass' ? 0 : 1, pb = rb.status === 'pass' ? 0 : 1;
      if (pa !== pb) return pa - pb;
      if (pa === 0) return (num(ra.timeUs) || 1e15) - (num(rb.timeUs) || 1e15);
      return (num(rb.passed) || 0) - (num(ra.passed) || 0);
    });
    const floored = (us) => Math.max(num(us) || 0, FLOOR_US);
    const passTimes = users.filter((u) => obj(res[u]).status === 'pass' && num(obj(res[u]).timeUs) != null).map((u) => floored(res[u].timeUs));
    const fastest = passTimes.length ? Math.min(...passTimes) : null;
    let rank = 0;
    const rows = [], items = [];
    users.forEach((u) => {
      const r = obj(res[u]);
      const pass = r.status === 'pass';
      if (pass) rank++;
      const bar = paceBar(ctx, u, pass && fastest != null && num(r.timeUs) != null ? fastest / floored(r.timeUs) : null);
      const recPill = rec.user === u ? ' <span class="pill pill-gold" title="record holder">record</span>' : '';
      const tests = num(r.passed) != null ? r.passed + (num(r.total) != null ? ' / ' + r.total : '') : '-';
      rows.push('<tr' + (ctx.me === u ? ' class="me-row"' : '') + '><td class="num">' + (pass ? rank : '-') + '</td><td>' + userLink(ctx, u) +
        recPill + '</td><td>' + statusPill(r.status) +
        '</td><td class="num">' + tests +
        '</td><td class="num mono">' + (pass ? fmtMs(r.timeUs) : '-') + '</td><td class="num mono">' + (pass ? fmtMb(r.memoryMb) : '-') +
        '</td><td class="num pace-td"><span class="pace-cell">' + bar + '<span class="strong">' + fmtPts(r.points) + '</span></span></td></tr>');
      const meta = (pass ? '' : statusPill(r.status) + ' · ') + esc(tests) + ' tests' + (pass ? ' · <span class="mono">' + esc(fmtMb(r.memoryMb)) + '</span>' : '') +
        ' · ' + fmtPts(r.points) + ' pts';
      items.push(rankItem(ctx, u, pass ? rank : '-', pass ? '<span class="mono strong">' + fmtMs(r.timeUs) + '</span>' : '<span class="muted">-</span>', pass ? bar : '', meta, recPill));
    });
    const g = obj(p.gfg);
    const links = '<a class="btn" href="' + esc(ghUrl(ctx, p.path, 'README.md')) + '" target="_blank" rel="noopener">On GitHub</a>' +
      (safeHttp(g.article) ? '<a class="btn" href="' + esc(g.article) + '" target="_blank" rel="noopener">GfG article</a>' : '') +
      (safeHttp(g.practice) ? '<a class="btn" href="' + esc(g.practice) + '" target="_blank" rel="noopener">GfG practice</a>' : '');
    const solvers = p.tested ? [] : solversOf(ctx, p);
    let body;
    if (p.tested) {
      body = rows.length ? '<div class="wide-only">' + table(['#', 'Contributor', 'Status', 'num:Tests', 'num:Time', 'num:Memory', 'num:Points'], rows, { caption: 'Standings' }) + '</div>' +
        '<ol class="rlist narrow-only" aria-label="Standings">' + items.join('') + '</ol>'
        : empty('No submissions yet', 'Be the first: <code>./dsa start</code> it and <code>./dsa submit</code>.');
    } else {
      body = '<p class="muted">This ' + (p.kind === 'reading' ? 'reading item' : 'problem') + ' has no tests yet, so there is no timing or points.</p>' +
        (solvers.length ? '<p>Done by ' + solvers.map((u) => userLink(ctx, u)).join(' ') + '</p>' : empty('Nobody has done it yet', ''));
    }
    const potw = obj(ctx.weekly.current).path === p.path ? ' <span class="pill pill-gold">problem of the week</span>' : '';
    return '<nav class="crumbs" aria-label="Breadcrumb"><a href="#/problems">Problems</a> / ' + esc(catName(ctx, p)) + ' / ' + esc(p.level || '') + '</nav>' +
      '<div class="page-head"><h1>' + esc(p.title || p.path) + potw + '</h1><p class="muted mono small path">' + wbrPath(p.path) + '</p><div class="btn-row">' + links + '</div></div>' +
      (p.tested && rec.user ? '<div class="stats stats-3">' + stat('Record', esc(fmtMs(rec.timeUs)), rec.user) + stat('Passing', users.filter((u) => obj(res[u]).status === 'pass').length) + stat('Attempted', users.length) + '</div>' : '') +
      card(p.tested ? 'Standings' : 'Done by', body);
  }

  // Head-to-head
  function h2hPair(ctx, a, b) {
    const e = ctx.h2h.find((x) => x && ((x.a === a && x.b === b) || (x.a === b && x.b === a)));
    if (e) {
      const swap = e.a !== a;
      return {
        shared: num(e.shared) != null ? e.shared : arr(e.problems).length,
        aWins: swap ? e.bWins : e.aWins, bWins: swap ? e.aWins : e.bWins, ties: e.ties,
        problems: arr(e.problems).map((p) => ({ path: p.path, aUs: swap ? p.bUs : p.aUs, bUs: swap ? p.aUs : p.bUs })),
      };
    }
    // fallback: compute from current results (same rules: 1 ms floor, equal after floor = tie)
    const problems = ctx.problems.filter((p) => obj(obj(p.results)[a]).status === 'pass' && obj(obj(p.results)[b]).status === 'pass')
      .map((p) => ({ path: p.path, aUs: p.results[a].timeUs, bUs: p.results[b].timeUs }));
    const out = { shared: problems.length, aWins: 0, bWins: 0, ties: 0, problems };
    problems.forEach((p) => { const w = winner(p.aUs, p.bUs); if (w < 0) out.aWins++; else if (w > 0) out.bWins++; else out.ties++; });
    return out;
  }
  function winner(aUs, bUs) {
    const x = Math.max(num(aUs) || 0, FLOOR_US), y = Math.max(num(bUs) || 0, FLOOR_US);
    return x < y ? -1 : y < x ? 1 : 0;
  }
  function h2hView(ctx, a, b) {
    const names = ctx.userOrder;
    if (names.length < 2) {
      return '<div class="page-head"><h1>Compare</h1></div>' + empty('Needs two contributors', 'Head-to-head opens up once a friend submits a solution.');
    }
    if (!a || names.indexOf(a) < 0) a = ctx.me && names.indexOf(ctx.me) >= 0 ? ctx.me : (ctx.lb[0] || {}).user || names[0];
    if (!b || names.indexOf(b) < 0 || b === a) b = names.find((u) => u !== a);
    const sel = (name, v) => '<label><span>' + (name === 'a' ? 'Contributor' : 'Versus') + '</span><select name="' + name + '">' + names.map((u) => option(u, u, v)).join('') + '</select></label>';
    const form = '<form class="filters h2h-form" onsubmit="return false">' + sel('a', a) + '<span class="vs" aria-hidden="true">vs</span>' + sel('b', b) + '</form>';
    const r = h2hPair(ctx, a, b);
    const la = obj(ctx.lb.find((x) => x.user === a)), lbb = obj(ctx.lb.find((x) => x.user === b));
    const score = '<div class="h2h-score"><div class="side">' + userLink(ctx, a) + '<div class="big">' + (r.aWins || 0) + '</div><div class="muted small">' + fmtPts(la.points) + ' pts</div></div>' +
      '<div class="mid"><div class="muted small">ties</div><div class="big muted">' + (r.ties || 0) + '</div><div class="muted small">' + r.shared + ' shared</div></div>' +
      '<div class="side">' + userLink(ctx, b) + '<div class="big">' + (r.bWins || 0) + '</div><div class="muted small">' + fmtPts(lbb.points) + ' pts</div></div></div>';
    const rows = r.problems.map((p) => {
      const w = winner(p.aUs, p.bUs);
      const x = Math.max(num(p.aUs) || 0, FLOOR_US), y = Math.max(num(p.bUs) || 0, FLOOR_US);
      const ratio = w === 0 ? '1.0×' : (Math.max(x, y) / Math.min(x, y)).toFixed(1) + '×';
      return '<tr><td>' + problemLink(ctx, p.path) + '</td><td class="num mono' + (w < 0 ? ' win' : '') + '">' + fmtMs(p.aUs) + '</td><td class="num mono' + (w > 0 ? ' win' : '') + '">' + fmtMs(p.bUs) +
        '</td><td>' + (w === 0 ? 'tie' : esc(w < 0 ? a : b)) + '</td><td class="num">' + ratio + '</td></tr>';
    });
    const items = r.problems.map((p) => {
      const w = winner(p.aUs, p.bUs);
      const x = Math.max(num(p.aUs) || 0, FLOOR_US), y = Math.max(num(p.bUs) || 0, FLOOR_US);
      const t = (u, us, won) => '<span class="nw' + (won ? ' win' : '') + '">' + esc(u) + ' <span class="mono">' + fmtMs(us) + '</span></span>';
      return nlItem(problemLink(ctx, p.path), '', t(a, p.aUs, w < 0) + ' · ' + t(b, p.bUs, w > 0) + ' · <span class="nw">' +
        (w === 0 ? 'tie' : esc(w < 0 ? a : b) + ' ' + (Math.max(x, y) / Math.min(x, y)).toFixed(1) + '× faster') + '</span>');
    });
    return '<div class="page-head"><h1>Compare</h1><p class="muted">Head-to-head on the problems both pass. Times under 1 ms count as 1 ms, so those are ties.</p></div>' +
      card('', form + score) +
      card('Shared problems', rows.length ? wide(table(['Problem', 'num:' + esc(a), 'num:' + esc(b), 'Faster', 'num:Ratio'], rows, { caption: 'Shared problems' })) + nlist(items, 'Shared problems') : empty('No shared passing problems yet', ''));
  }

  // Hall of fame
  function hallView(ctx) {
    const recs = arr(ctx.hall.records).filter((r) => r && r.path);
    const groups = {};
    const order = [];
    recs.slice().sort((a, b) => a.path.localeCompare(b.path)).forEach((r) => {
      const c = categoryOf(ctx, ctx.byPath[r.path] || { path: r.path });
      const k = (c && (c.name || c.key)) || '-';
      if (!groups[k]) { groups[k] = []; order.push(k); }
      groups[k].push(r);
    });
    const holders = {};
    recs.forEach((r) => { holders[r.user] = (holders[r.user] || 0) + 1; });
    const holderList = Object.keys(holders).sort((a, b) => holders[b] - holders[a] || a.localeCompare(b));
    const summary = holderList.length ? '<ul class="chips">' + holderList.map((u) => '<li>' + userLink(ctx, u) + '<span class="muted">' + holders[u] + ' record' + (holders[u] === 1 ? '' : 's') + '</span></li>').join('') + '</ul>' : '';
    const recBody = order.length ? order.map((k) => '<h3 class="group">' + esc(k) + ' <span class="muted small">' + groups[k].length + '</span></h3>' +
      wide(table(['Problem', 'Holder', 'num:Time'], groups[k].map((r) => '<tr><td>' + problemLink(ctx, r.path) + '</td><td>' + userLink(ctx, r.user) + '</td><td class="num mono">' + fmtMs(r.timeUs) + '</td></tr>'), { caption: k + ' records', cls: 'fixed rec' })) +
      nlist(groups[k].map((r) => nlItem(problemLink(ctx, r.path), '<span class="mono">' + fmtMs(r.timeUs) + '</span>', userLink(ctx, r.user))), k + ' records')).join('')
      : empty('No records yet', 'The fastest passing solution of each problem holds its record. A new holder needs to be at least 5% faster.');
    const champs = arr(ctx.hall.champions).filter((c) => c).slice().sort((a, b) => String(b.week).localeCompare(String(a.week)));
    const champBody = champs.length ? wide(table(['Week', 'Champion', 'num:Points gained'], champs.map((c) => '<tr><td class="week">' + esc(c.week || '-') + '</td><td>' + userList(ctx, arr(c.users)) + '</td><td class="num">' + fmtPts(c.points) + '</td></tr>'), { caption: 'Champions of the week' })) +
      nlist(champs.map((c) => nlItem('<span class="week strong">' + esc(c.week || '-') + '</span>', '+' + fmtPts(c.points) + ' <span class="muted">pts</span>', userList(ctx, arr(c.users)))), 'Champions of the week')
      : empty('No champions yet', 'The contributor with the most points gained in a week becomes its champion.');
    const potwArch = arr(ctx.weekly.archive).filter((w) => w && w.path).slice().sort((a, b) => String(b.week).localeCompare(String(a.week)));
    const solvedBy = (w) => (Array.isArray(w.solvedBy) ? (w.solvedBy.length ? userList(ctx, w.solvedBy) : 'nobody') : '<span class="muted">-</span>');
    const potwBody = potwArch.length ? wide(table(['Week', 'Problem', 'Solved that week by'], potwArch.map((w) => '<tr><td class="week">' + esc(w.week || '-') + '</td><td>' + problemLink(ctx, w.path) + '</td><td>' + solvedBy(w) + '</td></tr>'), { caption: 'Problems of the week' })) +
      nlist(potwArch.map((w) => nlItem(problemLink(ctx, w.path), '<span class="week muted">' + esc(w.week || '-') + '</span>', Array.isArray(w.solvedBy) ? (w.solvedBy.length ? 'Solved that week by ' + solvedBy(w) : 'Nobody solved it that week') : '')), 'Problems of the week')
      : empty('No problems of the week yet', 'A new problem is picked every Monday morning (IST).');
    return '<div class="page-head"><h1>Hall of fame</h1><p class="muted">Champions, records and the <a href="#/weekly">weekly summaries</a>.</p></div>' +
      '<div class="grid-2">' + card('Champion of the week', champBody) + card('Problem of the week archive', potwBody) + '</div>' +
      card('Records', summary + recBody) + weeklySection(ctx);
  }

  // Weekly summaries: a section of the Hall of fame page (#/weekly scrolls to it).
  function weeklySection(ctx) {
    const sums = arr(ctx.weekly.summaries).filter((s) => s && (s.markdown || s.week)).slice().sort((a, b) => String(b.week).localeCompare(String(a.week)));
    const head = '<h2 class="section-title" id="weekly-h">Weekly summaries</h2><p class="muted">A summary is written every Monday for the week that just ended.</p>';
    const body = !sums.length ? card('', empty('No weekly summaries yet', 'The first one appears after the first Monday run.')) : sums.map((s) => {
      const file = String(s.file || '');
      const dir = file.indexOf('/') >= 0 ? file.slice(0, file.lastIndexOf('/') + 1) : 'weekly/';
      const base = ghUrl(ctx, '', '').replace(/\/$/, '/') + dir.split('/').map(encodeURIComponent).join('/');
      const link = file ? ' <a class="small" href="' + esc(ghUrl(ctx, file)) + '" target="_blank" rel="noopener">on GitHub</a>' : '';
      const ownTitle = /^\s*#\s/.test(s.markdown || ''); // summary starts with its own "# Week ..." heading
      return '<article class="card md" id="week-' + esc(s.week) + '"><header class="card-head">' + (ownTitle ? '<span></span>' : '<h3>' + esc(s.week || 'Week') + '</h3>') + link + '</header>' + md(s.markdown || '', base, 2) + '</article>';
    }).join('');
    return '<section class="section" id="weekly" aria-labelledby="weekly-h">' + head + body + '</section>';
  }

  // Me / user dashboard
  function failureText(f) {
    if (f == null) return '';
    if (typeof f === 'string') return f;
    if (typeof f === 'object') {
      const bits = [];
      if (num(f.case) != null) bits.push('case ' + (f.case + 1) + (f.large ? ' (a large case)' : ''));
      if (f.message) bits.push(String(f.message));
      if (f.input != null) bits.push('input: ' + String(f.input).slice(0, 120));
      if (f.output != null) bits.push('yours: ' + String(f.output).slice(0, 120));
      return bits.join(' · ');
    }
    return String(f);
  }
  function suggestions(ctx, user, n) {
    const u = obj(ctx.users[user]);
    const tried = new Set(arr(u.history).map((e) => e && e.problem));
    arr(u.failing).forEach((f) => f && tried.add(f.path));
    return ctx.problems.filter((p) => p.tested && p.kind !== 'reading' && !obj(p.results)[user] && !tried.has(p.path)).slice(0, n || 6);
  }
  function badgesHtml(badges) {
    badges = arr(badges).filter((b) => b);
    if (!badges.length) return empty('No badges yet', 'First solve, solve counts, streaks, records and the problem of the week all earn badges.');
    const icon = (id) => {
      id = String(id || '');
      if (/streak/.test(id)) return '🔥';
      if (/fast|record/.test(id)) return '⚡';
      if (/potw|week/.test(id)) return '🎯';
      if (/categor|complete/.test(id)) return '🏁';
      if (/first/.test(id)) return '🌱';
      return '🏅';
    };
    return '<ul class="badges">' + badges.slice().sort((a, b) => String(a.earnedAt).localeCompare(String(b.earnedAt))).map((b) =>
      '<li class="badge"><span class="b-icon" aria-hidden="true">' + icon(b.id) + '</span><span><span class="b-name">' + esc(b.name || b.id) + '</span><span class="muted small">' + (b.earnedAt ? esc(fmtDate(b.earnedAt)) : '') + '</span></span></li>').join('') + '</ul>';
  }
  function meView(ctx, user, opts) {
    opts = opts || {};
    const isMe = !!opts.isMe;
    const u = obj(ctx.users[user]);
    const lbRow = obj(ctx.lb.find((r) => r.user === user));
    if (!ctx.users[user] && !lbRow.user) {
      return '<div class="page-head"><h1>' + esc(user) + '</h1></div>' + empty('No data for this contributor', 'They appear once they submit a solution that gets merged.');
    }
    const st = obj(u.streak || lbRow.streak);
    const points = num(u.points) != null ? u.points : lbRow.points;
    const rank = num(u.rank) != null ? u.rank : lbRow.rank;
    const solved = num(u.solved) != null ? u.solved : lbRow.solved;
    const passing = num(u.passing) != null ? u.passing : lbRow.passing;
    const failing = arr(u.failing);
    const stats = '<div class="stats">' +
      stat('Points', fmtPts(points), rank != null ? 'rank ' + rank + ' of ' + ctx.lb.length : '') +
      stat('Solved', solved != null ? solved : '-', num(ctx.meta.totalProblems) ? 'of ' + ctx.meta.totalProblems : '') +
      stat('Passing tests', passing != null ? passing : '-', failing.length ? failing.length + ' not passing' : '') +
      stat('Streak', (num(st.current) || 0) + (st.current === 1 ? ' day' : ' days'), num(st.longest) != null ? 'longest ' + st.longest : '') + '</div>';
    const hm = card('Activity', heatmap(u.heatmap, ctx.today));
    const badges = card('Badges', badgesHtml(u.badges));
    const pbs = arr(u.personalBests).filter((b) => b && b.path);
    const pbBody = table(['Problem', 'num:Best', 'Date', 'num:Now', ''], pbs.map((b) => {
      const slower = num(b.currentUs) != null && num(b.bestUs) != null && Math.max(b.currentUs, FLOOR_US) > Math.max(b.bestUs, FLOOR_US);
      return '<tr><td>' + problemLink(ctx, b.path) + '</td><td class="num mono">' + fmtMs(b.bestUs) + '</td><td class="date">' + esc(fmtDate(b.bestAt)) +
        '</td><td class="num mono">' + fmtMs(b.currentUs) + '</td><td>' + (slower ? '<span class="pill pill-warn">slower now</span>' : '') + '</td></tr>';
    }), { caption: 'Personal bests' });
    const pbItems = pbs.map((b) => {
      const slower = num(b.currentUs) != null && num(b.bestUs) != null && Math.max(b.currentUs, FLOOR_US) > Math.max(b.bestUs, FLOOR_US);
      return nlItem(problemLink(ctx, b.path), '<span class="mono">' + fmtMs(b.bestUs) + '</span>',
        '<span class="nw">set ' + esc(fmtDate(b.bestAt)) + '</span> · <span class="nw">now <span class="mono">' + fmtMs(b.currentUs) + '</span></span>' + (slower ? ' <span class="pill pill-warn">slower now</span>' : ''));
    });
    const pbAll = pbs.length ? wide(pbBody) + nlist(pbItems, 'Personal bests') : empty('No personal bests yet', 'Pass a tested problem to set one.');
    const failBody = failing.length ? '<ul class="fails">' + failing.map((f) => '<li>' + problemLink(ctx, f.path) + ' ' + statusPill(f.status) +
      (failureText(f.failure) ? '<div class="muted small mono">' + esc(failureText(f.failure)) + '</div>' : '') + '</li>').join('') + '</ul>'
      : empty('Nothing failing', isMe ? 'All your submitted solutions pass their tests.' : '');
    const sug = suggestions(ctx, user, 6);
    const sugBody = sug.length ? '<ol class="suggest">' + sug.map((p) => '<li><span>' + problemLink(ctx, p.path) + '<span class="muted small sug-meta">' + esc(catName(ctx, p)) + ' · ' + esc(p.level || '') + '</span></span></li>').join('') + '</ol>' +
      (isMe ? '<p class="muted small">Or just run <code>./dsa next</code>.</p>' : '')
      : empty('Nothing left to suggest', 'Every tested problem in the data has been tried.');
    const friends = ctx.userOrder.filter((x) => x !== user);
    const frData = friends.map((f) => {
      const fr = obj(ctx.lb.find((r) => r.user === f));
      const h = h2hPair(ctx, user, f);
      const gap = num(points) != null && num(fr.points) != null ? points - fr.points : null;
      const href = '#/h2h?a=' + encodeURIComponent(user) + '&b=' + encodeURIComponent(f);
      return {
        f, pts: fmtPts(fr.points),
        gap: '<span class="' + (gap > 0 ? 'win' : gap < 0 ? 'lose' : '') + '">' + (gap == null ? '-' : (gap > 0 ? '+' : '') + gap.toFixed(1)) + '</span>',
        h2h: h.shared ? '<a class="nw" href="' + href + '" title="Compare with ' + esc(f) + '">' + (h.aWins || 0) + 'W · ' + (h.bWins || 0) + 'L · ' + (h.ties || 0) + 'T</a> <span class="muted small nw">of ' + h.shared + '</span>'
          : '<a href="' + href + '">Compare</a> <span class="muted small">no shared yet</span>',
      };
    });
    const frBody = friends.length ? wide(table(['Friend', 'num:Points', 'num:Gap', 'Head-to-head'], frData.map((d) =>
      '<tr><td>' + userLink(ctx, d.f) + '</td><td class="num">' + d.pts + '</td><td class="num">' + d.gap + '</td><td>' + d.h2h + '</td></tr>'), { caption: 'Friends', cls: 'friends' })) +
      nlist(frData.map((d) => nlItem(userLink(ctx, d.f), d.gap, '<span class="nw">' + d.pts + ' pts</span> · ' + d.h2h)), 'Friends') : empty('No friends here yet', 'Invite a friend: they clone the repo and run <code>./dsa user &lt;github-username&gt;</code>.');
    const head = '<div class="page-head user-head">' + avatar(ctx, user, 128).replace('avatar', 'avatar avatar-lg') + '<div><h1>' + esc(user) + (isMe ? ' <span class="you">you</span>' : '') + '</h1>' +
      '<p class="muted small"><a href="' + esc(ghUrl(ctx, 'progress', encodeURIComponent(user) + '.md')) + '" target="_blank" rel="noopener">Progress page on GitHub</a></p></div></div>';
    const nothing = !solved && !failing.length && !arr(u.history).length;
    return head + stats +
      (nothing ? card('', empty('No solves yet', isMe ? 'Run <code>./dsa next</code> to open your first problem, then <code>./dsa submit</code>.' : '')) : '') +
      hm +
      '<div class="grid-2">' + card('Suggested next', sugBody) + card('Not passing', failBody) + '</div>' +
      '<div class="grid-2">' + badges + card('Friends', frBody) + '</div>' +
      card('Personal bests', pbAll) +
      card('Recent activity', activity(ctx, 10, user));
  }

  function signInView(signInHref) {
    return '<div class="page-head"><h1>Your dashboard</h1><p class="muted">Sign in with GitHub to see your streak, badges, personal bests and what to solve next.</p></div>' +
      card('', '<div class="who">' +
        (signInHref ? '<a class="btn btn-primary" href="' + esc(signInHref) + '">' + GH_ICON + ' Sign in with GitHub</a>'
          : '<p>Sign-in is not set up yet.</p>') + '</div>' +
        '<p class="muted small">Only your public GitHub username is used. Everyone\'s progress is also on the Overview page.</p>');
  }
  const GH_ICON = '<svg aria-hidden="true" width="16" height="16" viewBox="0 0 16 16" fill="currentColor"><path d="M8 0C3.58 0 0 3.58 0 8c0 3.54 2.29 6.53 5.47 7.59.4.07.55-.17.55-.38 0-.19-.01-.82-.01-1.49-2.01.37-2.53-.49-2.69-.94-.09-.23-.48-.94-.82-1.13-.28-.15-.68-.52-.01-.53.63-.01 1.08.58 1.23.82.72 1.21 1.87.87 2.33.66.07-.52.28-.87.51-1.07-1.78-.2-3.64-.89-3.64-3.95 0-.87.31-1.59.82-2.15-.08-.2-.36-1.02.08-2.12 0 0 .67-.21 2.2.82.64-.18 1.32-.27 2-.27.68 0 1.36.09 2 .27 1.53-1.04 2.2-.82 2.2-.82.44 1.1.16 1.92.08 2.12.51.56.82 1.27.82 2.15 0 3.07-1.87 3.75-3.65 3.95.29.25.54.73.54 1.48 0 1.07-.01 1.93-.01 2.2 0 .21.15.46.55.38A8.013 8.013 0 0016 8c0-4.42-3.58-8-8-8z"/></svg>';

  const api = {
    esc, md, fmtMs, fmtPts, istDay, buildCtx, categoryOf, solversOf, isSolvedBy, filterProblems, suggestions, h2hPair,
    overview, problemsView, problemRows, problemView, h2hView, hallView, weeklySection, meView, signInView,
    pointsChart, heatmap, leaderboardTable, empty, avatar, GH_ICON,
  };
  if (typeof module !== 'undefined' && module.exports) module.exports = api;
  else root.DSA = api;
})(typeof window !== 'undefined' ? window : this);

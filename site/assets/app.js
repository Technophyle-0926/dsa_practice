/* DSA Practice dashboard: browser glue (data loading, routing, identity, theme, chart hover).
 * Rendering lives in render.js (window.DSA). */
(function () {
  'use strict';
  const R = window.DSA;
  const $ = (s, el) => (el || document).querySelector(s);
  const store = {
    get(k) { try { return window.localStorage.getItem(k); } catch (e) { return null; } },
    set(k, v) { try { window.localStorage.setItem(k, v); } catch (e) { /* storage blocked: keep going */ } },
    del(k) { try { window.localStorage.removeItem(k); } catch (e) { /* ignore */ } },
  };
  const USER_RE = /^[A-Za-z0-9](?:[A-Za-z0-9-]{0,38})$/;

  // ---------- theme ----------
  function currentTheme() {
    const t = document.documentElement.getAttribute('data-theme');
    if (t === 'light' || t === 'dark') return t;
    return window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
  }
  function syncThemeButton() {
    const b = $('#theme-toggle');
    if (!b) return;
    const dark = currentTheme() === 'dark';
    b.setAttribute('aria-pressed', String(dark));
    b.setAttribute('aria-label', dark ? 'Switch to light theme' : 'Switch to dark theme');
    b.title = b.getAttribute('aria-label');
  }

  // ---------- identity ----------
  let flash = null;
  function readLoginFragment() {
    const h = location.hash || '';
    if (!/^#(login|login_error)=/.test(h)) return;
    const q = new URLSearchParams(h.slice(1));
    const login = q.get('login');
    if (login && USER_RE.test(login)) {
      store.set('dsa.user', login);
      if (q.get('sig') && /^[0-9a-f]{64}$/.test(q.get('sig'))) store.set('dsa.sig', q.get('sig'));
      flash = { kind: 'ok', text: 'Signed in as ' + login + '.' };
    } else {
      const err = q.get('login_error') || 'unknown';
      flash = { kind: 'bad', text: 'Sign-in did not work (' + err.replace(/[^a-z0-9_ -]/gi, '').slice(0, 60) + '). You can pick your name instead.' };
    }
    history.replaceState(null, '', location.pathname + location.search + (login && USER_RE.test(login) ? '#/me' : '#/'));
  }
  function me() {
    const u = store.get('dsa.user');
    return u && USER_RE.test(u) ? u : null;
  }
  function setMe(u) {
    if (u && USER_RE.test(u)) store.set('dsa.user', u);
    else { store.del('dsa.user'); store.del('dsa.sig'); }
  }
  function signInHref(config) {
    const w = String((config && config.loginWorkerUrl) || '').trim().replace(/\/+$/, '');
    if (!/^https:\/\/[^\s<>"']+$/.test(w)) return null; // unset or placeholder -> no sign-in button
    return w + '/login?return=' + encodeURIComponent(location.origin + location.pathname);
  }

  // ---------- data ----------
  async function getJson(path, required) {
    try {
      const r = await fetch('data/' + path, { cache: 'no-cache' });
      if (!r.ok) throw new Error(path + ': HTTP ' + r.status);
      return await r.json();
    } catch (e) {
      if (required) throw e;
      return null;
    }
  }
  async function load() {
    const [meta, leaderboard, problems, h2h, hall, weekly, config] = await Promise.all([
      getJson('meta.json', true), getJson('leaderboard.json', true), getJson('problems.json', true),
      getJson('h2h.json'), getJson('hall.json'), getJson('weekly.json'), getJson('config.json'),
    ]);
    const names = (Array.isArray(leaderboard) ? leaderboard : []).map((r) => r && r.user).filter((u) => typeof u === 'string' && USER_RE.test(u));
    const users = {};
    await Promise.all(names.map(async (u) => {
      const d = await getJson('users/' + encodeURIComponent(u) + '.json');
      if (d && typeof d === 'object') users[u] = d;
    }));
    return { meta, leaderboard, problems, h2h, hall, weekly, config, users };
  }

  // ---------- routing ----------
  let data = null;
  let ctx = null;
  const filters = {};
  function parseRoute() {
    let h = (location.hash || '#/').slice(1);
    if (h.charAt(0) !== '/') h = '/' + h;
    const qi = h.indexOf('?');
    const query = new URLSearchParams(qi >= 0 ? h.slice(qi + 1) : '');
    const parts = (qi >= 0 ? h.slice(0, qi) : h).split('/').filter(Boolean).map((s) => { try { return decodeURIComponent(s); } catch (e) { return s; } });
    return { name: parts[0] || 'overview', rest: parts.slice(1), query };
  }
  function render() {
    const route = parseRoute();
    ctx = R.buildCtx(data, { me: me() });
    const main = $('#main');
    let html, title, nav = route.name;
    switch (route.name) {
      case 'problems': html = R.problemsView(ctx, filters); title = 'Problems'; break;
      case 'problem': html = R.problemView(ctx, route.rest.join('/')); title = (ctx.byPath[route.rest.join('/')] || {}).title || 'Problem'; nav = 'problems'; break;
      case 'h2h': html = R.h2hView(ctx, route.query.get('a'), route.query.get('b')); title = 'Head-to-head'; break;
      case 'hall': html = R.hallView(ctx); title = 'Hall of fame'; break;
      case 'weekly': html = R.weeklyView(ctx); title = 'Weekly'; break;
      case 'me':
        title = 'Me';
        html = ctx.me ? R.meView(ctx, ctx.me, { isMe: true }) : R.pickNameView(ctx, signInHref(ctx.config));
        break;
      case 'user': {
        const u = route.rest[0] || '';
        title = u; nav = u === ctx.me ? 'me' : '';
        html = R.meView(ctx, u, { isMe: u === ctx.me });
        break;
      }
      default: html = R.overview(ctx); title = 'Overview'; nav = 'overview';
    }
    if (flash) {
      html = '<div class="flash flash-' + flash.kind + '" role="status">' + R.esc(flash.text) + '</div>' + html;
      flash = null;
    }
    main.innerHTML = html;
    document.title = title + ' · DSA Practice';
    document.querySelectorAll('.nav a').forEach((a) => {
      if (a.dataset.route === nav) a.setAttribute('aria-current', 'page'); else a.removeAttribute('aria-current');
    });
    renderIdentity();
    bindChart();
    // show the most recent weeks of the heatmap on narrow screens
    document.querySelectorAll('.heatmap-wrap').forEach((w) => { w.scrollLeft = w.scrollWidth; });
  }
  function renderIdentity() {
    const box = $('#identity');
    if (!box || !ctx) return;
    const u = ctx.me;
    if (u) {
      box.innerHTML = '<a class="chip" href="#/me" title="Your dashboard"><span class="avatar-sm">' + R.esc(u.slice(0, 2).toUpperCase()) + '</span><span class="chip-name">' + R.esc(u) + '</span></a>' +
        '<button type="button" class="btn btn-ghost" data-sign-out>Sign out</button>';
      return;
    }
    const href = signInHref(ctx.config);
    const names = ctx.lb.map((r) => r.user);
    box.innerHTML = (href ? '<a class="btn btn-primary" href="' + R.esc(href) + '">' + R.GH_ICON + '<span class="hide-sm">Sign in</span></a>' : '') +
      (names.length ? '<label class="pick-inline"><span class="sr-only">Pick your name</span><select data-pick-name><option value="">' + (href ? 'or pick name' : 'Pick your name') + '</option>' +
        names.map((n) => '<option value="' + R.esc(n) + '">' + R.esc(n) + '</option>').join('') + '</select></label>' : '');
  }

  // ---------- events ----------
  document.addEventListener('change', (e) => {
    const t = e.target;
    if (t.matches('[data-pick-name]') && t.value) { setMe(t.value); location.hash = '#/me'; render(); return; }
    if (t.closest('.h2h-form')) {
      const f = t.closest('form');
      location.hash = '#/h2h?a=' + encodeURIComponent(f.a.value) + '&b=' + encodeURIComponent(f.b.value);
      return;
    }
    if (t.closest('.filters') && t.name) { filters[t.name] = t.value; refreshProblems(); }
  });
  document.addEventListener('input', (e) => {
    const t = e.target;
    if (t.closest('.filters') && t.name === 'q') { filters.q = t.value; refreshProblems(); }
  });
  document.addEventListener('click', (e) => {
    const t = e.target.closest('[data-sign-out], #theme-toggle');
    if (!t) return;
    if (t.id === 'theme-toggle') {
      const next = currentTheme() === 'dark' ? 'light' : 'dark';
      document.documentElement.setAttribute('data-theme', next);
      store.set('dsa.theme', next);
      syncThemeButton();
      return;
    }
    setMe(null);
    render();
  });
  function refreshProblems() {
    const box = $('#problem-results');
    if (box && ctx) box.innerHTML = R.problemRows(ctx, filters);
  }

  // Chart hover: crosshair + tooltip with every contributor's points on the hovered day.
  function bindChart() {
    document.querySelectorAll('.chart[data-chart]').forEach((el) => {
      let p;
      try { p = JSON.parse(el.getAttribute('data-chart')); } catch (e) { return; }
      const svg = el.querySelector('svg');
      const cross = el.querySelector('.crosshair');
      const tip = el.querySelector('.tooltip');
      const valueAt = (pts, t) => { let v = null; for (const q of pts) { if (q[0] <= t) v = q[1]; else break; } return v; };
      const move = (clientX) => {
        const box = svg.getBoundingClientRect();
        const sx = (clientX - box.left) / box.width * p.W;
        if (sx < p.L || sx > p.W - p.R) { hide(); return; }
        const t = p.t0 + (sx - p.L) / (p.W - p.L - p.R) * (p.t1 - p.t0);
        const day = Math.round(t / 86400000) * 86400000;
        cross.setAttribute('x1', sx); cross.setAttribute('x2', sx); cross.style.display = '';
        const rows = p.series.map((s) => ({ user: s.user, c: s.c, v: valueAt(s.pts, day) })).filter((r) => r.v != null).sort((a, b) => b.v - a.v);
        tip.innerHTML = '<div class="tt-date">' + new Date(day).toISOString().slice(0, 10) + '</div>' +
          (rows.length ? rows.map((r) => '<div class="tt-row"><span class="swatch s' + r.c + '"></span><span>' + R.esc(r.user) + '</span><b>' + R.fmtPts(r.v) + '</b></div>').join('') : '<div class="muted">no points yet</div>');
        tip.hidden = false;
        const px = (clientX - box.left);
        tip.style.left = Math.min(Math.max(px + 12, 0), box.width - tip.offsetWidth) + 'px';
      };
      const hide = () => { cross.style.display = 'none'; tip.hidden = true; };
      el.addEventListener('pointermove', (e) => move(e.clientX));
      el.addEventListener('pointerleave', hide);
    });
  }

  // ---------- boot ----------
  async function boot() {
    syncThemeButton();
    if (window.matchMedia) {
      const mq = window.matchMedia('(prefers-color-scheme: dark)');
      if (mq.addEventListener) mq.addEventListener('change', syncThemeButton);
    }
    readLoginFragment();
    const main = $('#main');
    try {
      data = await load();
    } catch (e) {
      main.innerHTML = '<div class="page-head"><h1>No data yet</h1></div>' +
        R.empty('The dashboard data has not been generated', 'It is built by the Pages workflow from <code>tool/export_site.dart</code>. Locally: <code>dart run tool/export_site.dart</code>, or copy <code>site/sample-data</code> to <code>site/data</code> for a preview.');
      return;
    }
    window.addEventListener('hashchange', () => { readLoginFragment(); render(); window.scrollTo(0, 0); });
    render();
  }
  boot();
})();

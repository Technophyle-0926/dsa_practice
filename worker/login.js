// "Sign in with GitHub" for the DSA Practice dashboard (Cloudflare Worker, module syntax).
//
// GET /login?return=<dashboard URL>  -> GitHub authorize page (no scopes)
// GET /callback?code=..&state=..     -> back to the dashboard with #login=<username>&sig=<hmac>
//
// The GitHub access token is used once to read the username and then dropped: it never leaves
// this worker and nothing is stored. Secrets are never logged.
//
// Environment (Settings -> Variables and Secrets):
//   GITHUB_CLIENT_ID      OAuth app client ID (plain variable)
//   GITHUB_CLIENT_SECRET  OAuth app client secret (secret)
//   SITE_URL              e.g. https://technophyle-0926.github.io/dsa_practice/ (plain variable)

const COOKIE = 'dsa_oauth';
const COOKIE_MAX_AGE = 600; // seconds: the user has 10 minutes to finish signing in
const enc = new TextEncoder();

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (request.method !== 'GET' && request.method !== 'HEAD') return new Response('Method not allowed', { status: 405 });
    if (!env.GITHUB_CLIENT_ID || !env.GITHUB_CLIENT_SECRET || !env.SITE_URL) {
      return new Response('Worker is not configured (GITHUB_CLIENT_ID, GITHUB_CLIENT_SECRET, SITE_URL).', { status: 500 });
    }
    try {
      if (url.pathname === '/login') return await login(url, env);
      if (url.pathname === '/callback') return await callback(request, url, env);
    } catch (e) {
      // Do not log the error object: it could contain request data. A fixed message is enough.
      console.log('login worker: unexpected error');
      return redirect(withFragment(siteBase(env), { login_error: 'server_error' }), clearCookie());
    }
    return new Response('Not found', { status: 404 });
  },
};

// ---------- routes ----------
async function login(url, env) {
  const ret = allowedReturn(url.searchParams.get('return'), env) || siteBase(env);
  const state = randomHex(16);
  const payload = b64url(JSON.stringify({ s: state, r: ret, e: Date.now() + COOKIE_MAX_AGE * 1000 }));
  const sig = await hmacHex(env.GITHUB_CLIENT_SECRET, 'cookie:' + payload);
  const authorize = new URL('https://github.com/login/oauth/authorize');
  authorize.searchParams.set('client_id', env.GITHUB_CLIENT_ID);
  authorize.searchParams.set('redirect_uri', url.origin + '/callback');
  authorize.searchParams.set('state', state);
  authorize.searchParams.set('allow_signup', 'false');
  // no "scope" parameter: we only need the public username
  return redirect(authorize.toString(),
    `${COOKIE}=${payload}.${sig}; Max-Age=${COOKIE_MAX_AGE}; Path=/callback; HttpOnly; Secure; SameSite=Lax`);
}

async function callback(request, url, env) {
  const cookie = await readCookie(request, env);
  const back = (cookie && allowedReturn(cookie.r, env)) || siteBase(env);
  const fail = (code) => redirect(withFragment(back, { login_error: code }), clearCookie());

  if (!cookie) return fail('expired');
  const ghError = url.searchParams.get('error');
  if (ghError) return fail(ghError.replace(/[^a-z_]/gi, '').slice(0, 40) || 'denied');
  const code = url.searchParams.get('code');
  const state = url.searchParams.get('state');
  if (!code || !state || !safeEqual(state, cookie.s)) return fail('bad_state');

  const tokenRes = await fetch('https://github.com/login/oauth/access_token', {
    method: 'POST',
    headers: { Accept: 'application/json', 'Content-Type': 'application/json', 'User-Agent': 'dsa-practice-login' },
    body: JSON.stringify({
      client_id: env.GITHUB_CLIENT_ID,
      client_secret: env.GITHUB_CLIENT_SECRET,
      code,
      redirect_uri: url.origin + '/callback',
    }),
  });
  if (!tokenRes.ok) return fail('github_unavailable');
  const tokenJson = await tokenRes.json().catch(() => ({}));
  let token = typeof tokenJson.access_token === 'string' ? tokenJson.access_token : null;
  if (!token) return fail('bad_code');

  const userRes = await fetch('https://api.github.com/user', {
    headers: { Authorization: `Bearer ${token}`, Accept: 'application/vnd.github+json', 'User-Agent': 'dsa-practice-login' },
  });
  token = null; // discard: never stored, logged or returned
  if (!userRes.ok) return fail('github_unavailable');
  const user = await userRes.json().catch(() => ({}));
  const login = typeof user.login === 'string' && /^[A-Za-z0-9-]{1,39}$/.test(user.login) ? user.login : null;
  if (!login) return fail('no_username');

  const sig = await hmacHex(env.GITHUB_CLIENT_SECRET, login);
  return redirect(withFragment(back, { login, sig }), clearCookie());
}

// ---------- helpers ----------
function siteBase(env) {
  const u = new URL(env.SITE_URL);
  u.hash = '';
  return u.toString();
}

// Only URLs on the dashboard itself: same origin and inside SITE_URL's path.
function allowedReturn(value, env) {
  if (!value) return null;
  let u, site;
  try { u = new URL(value); site = new URL(env.SITE_URL); } catch { return null; }
  if (u.protocol !== 'https:' && !(u.protocol === 'http:' && site.protocol === 'http:')) return null;
  if (u.origin !== site.origin || u.username || u.password) return null;
  const base = site.pathname.endsWith('/') ? site.pathname : site.pathname + '/';
  if (!(u.pathname === base.slice(0, -1) || u.pathname.startsWith(base))) return null;
  u.hash = '';
  return u.toString();
}

function withFragment(target, params) {
  const u = new URL(target);
  u.hash = new URLSearchParams(params).toString();
  return u.toString();
}

function redirect(location, setCookie) {
  const headers = new Headers({ Location: location, 'Cache-Control': 'no-store', 'Referrer-Policy': 'no-referrer' });
  if (setCookie) headers.append('Set-Cookie', setCookie);
  return new Response(null, { status: 302, headers });
}

function clearCookie() {
  return `${COOKIE}=; Max-Age=0; Path=/callback; HttpOnly; Secure; SameSite=Lax`;
}

async function readCookie(request, env) {
  const header = request.headers.get('Cookie') || '';
  const raw = header.split(/;\s*/).find((c) => c.startsWith(COOKIE + '='));
  if (!raw) return null;
  const [payload, sig] = raw.slice(COOKIE.length + 1).split('.');
  if (!payload || !sig) return null;
  const expected = await hmacHex(env.GITHUB_CLIENT_SECRET, 'cookie:' + payload);
  if (!safeEqual(sig, expected)) return null;
  let data;
  try { data = JSON.parse(unb64url(payload)); } catch { return null; }
  if (!data || typeof data.s !== 'string' || typeof data.r !== 'string' || !(data.e > Date.now())) return null;
  return data;
}

async function hmacHex(secret, message) {
  const key = await crypto.subtle.importKey('raw', enc.encode(secret), { name: 'HMAC', hash: 'SHA-256' }, false, ['sign']);
  const mac = await crypto.subtle.sign('HMAC', key, enc.encode(message));
  return [...new Uint8Array(mac)].map((b) => b.toString(16).padStart(2, '0')).join('');
}

function randomHex(bytes) {
  const a = new Uint8Array(bytes);
  crypto.getRandomValues(a);
  return [...a].map((b) => b.toString(16).padStart(2, '0')).join('');
}

function safeEqual(a, b) {
  if (typeof a !== 'string' || typeof b !== 'string' || a.length !== b.length) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return diff === 0;
}

function b64url(text) {
  const bytes = enc.encode(text);
  let bin = '';
  for (const b of bytes) bin += String.fromCharCode(b);
  return btoa(bin).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
}

function unb64url(s) {
  const bin = atob(s.replace(/-/g, '+').replace(/_/g, '/') + '==='.slice((s.length + 3) % 4));
  return new TextDecoder().decode(Uint8Array.from(bin, (c) => c.charCodeAt(0)));
}

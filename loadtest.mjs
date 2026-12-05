// 50-concurrent-user load test against the STAGING site only.
// Usage: BASE=https://.../mahara-staging/ SUPABASE_URL=... ANON=... node loadtest.mjs
const BASE = (process.env.BASE || '').replace(/\/$/, '');
const SB = process.env.SUPABASE_URL || '';
const ANON = process.env.ANON || '';
if (!BASE) { console.error('need BASE'); process.exit(1); }
if (BASE.includes('kamalnjak563-ops.github.io/mahara') && !BASE.includes('mahara-staging')) { console.error('refusing: that is the production site'); process.exit(1); }
const USERS = 50, ROUNDS = 4;
const pages = [`${BASE}/`, `${BASE}/app.js`, `${BASE}/style.css`, `${BASE}/config.js`];
const times = []; let errors = 0; const errorSamples = [];
const t0 = Date.now();
async function user(n) {
  for (let r = 0; r < ROUNDS; r++) {
    const url = pages[(n + r) % pages.length];
    const s = Date.now();
    try { const res = await fetch(url, { cache: 'no-store' }); if (!res.ok) { errors++; if (errorSamples.length < 5) errorSamples.push(`${url} ${res.status}`); } await res.arrayBuffer(); }
    catch (e) { errors++; if (errorSamples.length < 5) errorSamples.push(`${url} ${e.message}`); }
    times.push(Date.now() - s);
    if (SB && ANON && r === 0) {
      const s2 = Date.now();
      try { const res = await fetch(`${SB}/rest/v1/jobs?select=id,title,skills&status=eq.open`, { headers: { apikey: ANON, Authorization: `Bearer ${ANON}` } }); if (!res.ok) errors++; await res.text(); } catch { errors++; }
      times.push(Date.now() - s2);
    }
  }
}
await Promise.all(Array.from({ length: USERS }, (_, i) => user(i)));
const dur = Date.now() - t0;
const sorted = [...times].sort((a, b) => a - b);
const pct = (p) => sorted[Math.min(sorted.length - 1, Math.floor(sorted.length * p))];
console.log(JSON.stringify({ users: USERS, rounds: ROUNDS, requests: times.length, duration_ms: dur, errors, errorSamples, p50_ms: pct(0.5), p90_ms: pct(0.9), p95_ms: pct(0.95), p99_ms: pct(0.99), max_ms: sorted[sorted.length - 1], rps: +(times.length / (dur / 1000)).toFixed(1) }, null, 1));

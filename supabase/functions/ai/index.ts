// Supabase Edge Function `ai`. Deploy:  supabase functions deploy ai
// Then set the secret:                    supabase secrets set GEMINI_API_KEY=... [GEMINI_MODEL=...]
// The gateway alone is not enough: a request carrying only the public publishable key reaches this code
// (the platform accepts it as an apikey). So the function itself refuses anyone without a signed-in user.
// The caller's own access token is checked against the project's auth service on every call.
const KEY = Deno.env.get('GEMINI_API_KEY') ?? '';
const AUTH_URL = (Deno.env.get('SUPABASE_URL') ?? '') + '/auth/v1/user';
const ANON = Deno.env.get('SUPABASE_ANON_KEY') ?? Deno.env.get('SUPABASE_PUBLISHABLE_KEY') ?? '';
const MODEL = Deno.env.get('GEMINI_MODEL') ?? 'gemini-3.5-flash-lite'; // set secret GEMINI_MODEL to change
const CORS = { 'Access-Control-Allow-Origin': '*', 'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type', 'Content-Type': 'application/json' };
const json = (o: unknown, status = 200) => new Response(JSON.stringify(o), { status, headers: CORS });

const RULES = 'You are the assistant of Mahara, a hiring platform for Egypt and the region. Rules: never state or imply a probability or guarantee of being hired; a match score is only a ranking aid based on skills, experience, title, location and salary; do not invent facts about the person or the job; no personal data requests; be brief and practical. Always answer in two languages: "en" in English and "ar" in natural Egyptian Arabic.';
const BI = { type: 'OBJECT', properties: { en: { type: 'STRING' }, ar: { type: 'STRING' } }, required: ['en', 'ar'] };
const CV = { type: 'OBJECT', properties: {
  skills: { type: 'ARRAY', items: { type: 'STRING' } }, years: { type: 'NUMBER' },
  education: { type: 'ARRAY', items: { type: 'OBJECT', properties: { degree: { type: 'STRING' }, school: { type: 'STRING' }, year: { type: 'STRING' } } } },
  experience: { type: 'ARRAY', items: { type: 'OBJECT', properties: { role: { type: 'STRING' }, company: { type: 'STRING' }, period: { type: 'STRING' }, desc: { type: 'STRING' } } } } }, required: ['skills', 'years'] };


const JOB = { type: 'OBJECT', properties: {
  title: { type: 'STRING' }, company: { type: 'STRING' }, city: { type: 'STRING' }, type: { type: 'STRING' }, mode: { type: 'STRING' },
  salaryMin: { type: 'NUMBER' }, salaryMax: { type: 'NUMBER' }, salaryNote: { type: 'STRING' }, minYears: { type: 'NUMBER' },
  skills: { type: 'ARRAY', items: { type: 'STRING' } }, description: { type: 'STRING' }, contact: { type: 'STRING' } },
  required: ['title', 'company', 'city', 'type', 'mode', 'salaryMin', 'salaryMax', 'minYears', 'skills', 'description'] };
const JOB_SYSTEM = 'You turn a pasted job post into a structured listing. Use ONLY what the text says. Never invent or infer a company, salary, city, requirement or benefit. If a field is not stated, return an empty string (or 0 for numbers). city must be exactly one of Cairo, Giza, Alexandria, Remote, Riyadh, Dubai or an empty string. type must be exactly one of full, part, contract, intern or empty. mode must be exactly one of onsite, hybrid, remote or empty. salaryMin and salaryMax only if the pay is stated in Egyptian pounds (monthly); if stated in another currency or period, leave them 0 and copy the stated pay into salaryNote. minYears is the minimum years of experience stated, else 0. skills: only skills or tools named in the text, short names, max 20. description: a clean, readable rewrite of the role, duties and requirements in the language of the post, without contact details, phone numbers, emails or hype, adding nothing new. contact: any phone, email or apply instruction in the text, else empty.';
const BLOCKED = /(^|\.)(facebook\.com|fb\.com|fb\.watch|instagram\.com|linkedin\.com|whatsapp\.com|wa\.me|t\.me)$/i;
function badHost(h: string) { return !h || h === 'localhost' || /^[0-9.]+$/.test(h) || h.includes(':') || /\.(local|internal|lan|localhost)$/i.test(h) || !h.includes('.'); }
async function fetchPublic(raw: string): Promise<string> {
  let u: URL; try { u = new URL(raw); } catch { throw new Error('bad_url'); }
  for (let hop = 0; hop < 4; hop++) {
    if (!/^https?:$/.test(u.protocol) || (u.port && u.port !== '80' && u.port !== '443') || badHost(u.hostname)) throw new Error('bad_url');
    if (BLOCKED.test(u.hostname)) throw new Error('login_wall');
    const r = await fetch(u, { redirect: 'manual', signal: AbortSignal.timeout(8000), headers: { 'User-Agent': 'Mozilla/5.0 (compatible; MaharaBot/1.0)', Accept: 'text/html,text/plain' } });
    if (r.status >= 300 && r.status < 400 && r.headers.get('location')) { u = new URL(r.headers.get('location')!, u); continue; }
    if (r.status === 401 || r.status === 403) throw new Error('login_wall');
    if (!r.ok) throw new Error('unreadable');
    const html = (await r.text()).slice(0, 600_000);
    const text = html.replace(/<(script|style|noscript|svg)[\s\S]*?<\/\1>/gi, ' ').replace(/<[^>]+>/g, ' ').replace(/&nbsp;/g, ' ').replace(/&amp;/g, '&').replace(/\s+/g, ' ').trim();
    if (text.length < 200) throw new Error('unreadable');
    if (/(log in|sign in|تسجيل الدخول)/i.test(text.slice(0, 600)) && text.length < 1500) throw new Error('login_wall');
    return text.slice(0, 12000);
  }
  throw new Error('unreadable');
}

async function gemini(parts: unknown[], schema: unknown, system: string) {
  const r = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent`, {
    method: 'POST', headers: { 'Content-Type': 'application/json', 'x-goog-api-key': KEY },
    body: JSON.stringify({ systemInstruction: { parts: [{ text: system }] }, contents: [{ role: 'user', parts }], generationConfig: { responseMimeType: 'application/json', responseSchema: schema, temperature: 0.3 } }),
  });
  if (!r.ok) throw new Error(`gemini ${r.status} ${MODEL} ${(await r.text()).slice(0, 300)}`);
  const j = await r.json(); return JSON.parse(j.candidates?.[0]?.content?.parts?.[0]?.text ?? '{}');
}

// Returns the caller's user id, or null when the caller is not a signed-in user.
// A bare publishable/anon key is not a user token and fails here, which is the point.
async function callerId(req: Request): Promise<string | null> {
  const raw = req.headers.get('authorization') ?? '';
  const token = raw.toLowerCase().startsWith('bearer ') ? raw.slice(7).trim() : '';
  if (!token) return null;
  try {
    const r = await fetch(AUTH_URL, { headers: { apikey: ANON, Authorization: `Bearer ${token}` }, signal: AbortSignal.timeout(6000) });
    if (!r.ok) return null;
    const u = await r.json().catch(() => null);
    return (u && typeof u.id === 'string' && u.id) ? u.id : null;
  } catch { return null; }
}

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: CORS });
  const uid = await callerId(req);
  if (!uid) return json({ error: 'unauthorized' }, 401);
  if (!KEY) return json({ error: 'GEMINI_API_KEY is not set' }, 503);
  try {
    const { task, payload: p } = await req.json();
    if (task === 'analyze_cv') {
      // PDF arrives as a file; DOCX arrives as plain text extracted in the browser. Nothing else is accepted,
      // so the model is never asked to guess from an unreadable upload.
      const isPdf = p.mime === 'application/pdf' && typeof p.base64 === 'string' && p.base64.length > 0 && p.base64.length <= 7_500_000;
      const isText = typeof p.text === 'string' && p.text.trim().length >= 40;
      if (!isPdf && !isText) return json({ error: 'unreadable' }, 400);
      const instr = `Extract from this CV: skills (short names, max 30), total years of professional experience (a number), education, experience. Only what the document says. If the years of experience are not stated, return 0. Desired title (context only): ${String(p.desiredTitle ?? '').slice(0, 100)}`;
      const parts = isPdf
        ? [{ inlineData: { mimeType: 'application/pdf', data: p.base64 } }, { text: instr }]
        : [{ text: 'CV text:\n' + String(p.text).slice(0, 30000) + '\n\n' + instr }];
      const out = await gemini(parts, CV, 'You extract structured data from CVs. Do not guess or add anything not in the document. Keep values in the CV language.');
      return json(out);
    }
    if (task === 'parse_job') {
      let text = String(p.text ?? '').slice(0, 12000); let source = 'pasted';
      if (!text.trim() && typeof p.url === 'string') {
        try { text = await fetchPublic(p.url.trim()); source = p.url.trim().slice(0, 300); } catch (e) { return json({ error: (e as Error).message }, 200); }
      }
      if (text.trim().length < 30) return json({ error: 'too_short' }, 200);
      const out = await gemini([{ text: 'Job post:\n' + text }], JOB, JOB_SYSTEM);
      return json({ ...out, source });
    }
    if (task === 'explain_match') {
      const out = await gemini([{ text: `${p.audience === 'employer' ? 'Explain in 2-3 short sentences why this candidate matches or does not match this job, speaking to an employer about "the candidate" (Arabic: المرشح).' : 'Explain in 2-3 short sentences why the viewer (a job seeker) matches or does not match this job, and speak to them directly as "you" (Arabic: أنت / سيرتك / مهاراتك), never as "the candidate" (المرشح).'} Give one concrete tip. The score ${Number(p.score)} is a ranking aid, not a hiring chance. Data: ${JSON.stringify(p).slice(0, 3000)}` }], BI, RULES);
      return json(out);
    }
    if (task === 'assistant') {
      const out = await gemini([{ text: `User role: ${String(p.role)}. Question: ${String(p.question).slice(0, 4000)}\nContext: ${JSON.stringify({ profile: p.profile, openJobs: p.openJobs }).slice(0, 4000)}` }], BI, RULES);
      return json(out);
    }
    return json({ error: 'unknown task' }, 400);
  } catch (e) { return json({ error: String((e as Error).message) }, 500); }
});

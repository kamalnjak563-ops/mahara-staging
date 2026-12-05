// Fill the STAGING project with synthetic data: 30 seekers with profiles, 2 companies, 30 jobs.
// Usage: SUPABASE_URL=... SUPABASE_SERVICE_ROLE=... STAGING_PW=... node seed.mjs
const URL = process.env.SUPABASE_URL || '';
const KEY = process.env.SUPABASE_SERVICE_ROLE || '';
const PW = process.env.STAGING_PW || '';
if (!URL || !KEY || !PW) { console.error('need SUPABASE_URL, SUPABASE_SERVICE_ROLE and STAGING_PW'); process.exit(1); }
if (URL.includes('nwhlxlbcsupynpishlbx')) { console.error('refusing: that is the production project'); process.exit(1); }
const H = { apikey: KEY, Authorization: `Bearer ${KEY}`, 'Content-Type': 'application/json' };
const rest = (p, o = {}) => fetch(`${URL}/rest/v1/${p}`, { ...o, headers: { ...H, ...(o.headers || {}) } }).then(async (r) => {
  const t = await r.text(); if (!r.ok) throw new Error(`${p} ${r.status} ${t.slice(0, 200)}`); return t ? JSON.parse(t) : null;
});

const FIELDS = ['accounting', 'sales', 'hr', 'teaching', 'nursing', 'logistics', 'design', 'data', 'software', 'support'];
const CITIES = ['Cairo', 'Giza', 'Alexandria', 'Mansoura', 'Tanta', 'Aswan', 'Remote'];
const SKILLS = {
  accounting: ['Accounting', 'Excel', 'Financial Reporting', 'ERP', 'Taxation'],
  sales: ['Sales', 'Negotiation', 'Communication', 'CRM', 'Excel'],
  hr: ['Recruitment', 'Interviewing', 'HR Policies', 'Communication', 'Excel'],
  teaching: ['Teaching', 'English', 'Communication', 'Leadership', 'Teamwork'],
  nursing: ['Nursing', 'First Aid', 'Patient Care', 'Communication'],
  logistics: ['Logistics', 'Shipping', 'Inventory Management', 'Purchasing', 'Excel'],
  design: ['Photoshop', 'Figma', 'Canva', 'Photography', 'Video Editing'],
  data: ['SQL', 'Excel', 'Power BI', 'Statistics', 'Data Analysis'],
  software: ['JavaScript', 'React', 'Node.js', 'SQL', 'Git'],
  support: ['Customer Support', 'Communication', 'CRM', 'Problem Solving', 'Excel'],
};
const NAMES = ['محمود', 'سارة', 'أحمد', 'منى', 'كريم', 'هدى', 'عمرو', 'ياسمين', 'حسام', 'دينا'];
const TITLES = { accounting: 'محاسب', sales: 'مندوب مبيعات', hr: 'أخصائي موارد بشرية', teaching: 'مدرس', nursing: 'ممرض', logistics: 'منسق لوجستيات', design: 'مصمم جرافيك', data: 'محلل بيانات', software: 'مطور ويب', support: 'خدمة عملاء' };

const seekers = [];
for (let i = 0; i < 30; i++) {
  const field = FIELDS[i % FIELDS.length];
  seekers.push({ i, field, city: CITIES[i % CITIES.length], name: `${NAMES[i % NAMES.length]} ${i}`, email: `staging.seeker${i}@mahara-staging.test`, years: i % 11, salary: 8000 + (i % 8) * 3000, skills: SKILLS[field], title: TITLES[field] });
}
const created = [];
for (const s of seekers) {
  const r = await fetch(`${URL}/auth/v1/admin/users`, { method: 'POST', headers: H, body: JSON.stringify({ email: s.email, password: PW, email_confirm: true, user_metadata: { name: s.name } }) });
  const u = await r.json();
  if (!r.ok) { console.error('user', s.email, r.status, JSON.stringify(u).slice(0, 160)); continue; }
  created.push({ ...s, id: u.id });
}
console.log('auth users created:', created.length);
await rest('app_users', { method: 'POST', headers: { Prefer: 'resolution=merge-duplicates' }, body: JSON.stringify(created.map((s) => ({ id: s.id, email: s.email, role: 'seeker', name: s.name }))) });
await rest('profiles', { method: 'POST', headers: { Prefer: 'resolution=merge-duplicates' }, body: JSON.stringify(created.map((s) => ({ user_id: s.id, title: s.title, city: s.city, years: s.years, skills: s.skills, salary: s.salary, mode: 'hybrid', type: 'full', data: { name: s.name, headline: { en: s.title, ar: s.title } } }))) });
console.log('profiles created:', created.length);
const cos = await rest('companies', { method: 'POST', headers: { Prefer: 'return=representation' }, body: JSON.stringify([{ name: 'شركة اختبار التوظيف', city: 'Cairo', is_sample: true }, { name: 'Staging Test Co', city: 'Alexandria', is_sample: true }]) });
const jobs = [];
for (let i = 0; i < 30; i++) {
  const field = FIELDS[i % FIELDS.length];
  jobs.push({ company_id: cos[i % cos.length].id, title: { en: `Test ${field} ${i}`, ar: `${TITLES[field]} تجريبي ${i}` }, description: { en: 'Synthetic staging job.', ar: 'وظيفة تجريبية للاختبار.' }, city: CITIES[(i + 2) % CITIES.length], mode: i % 5 === 0 ? 'remote' : 'onsite', type: 'full', min_years: i % 6, salary_min: 6000, salary_max: 12000 + (i % 6) * 4000, skills: SKILLS[field], status: 'open', is_sample: true });
}
await rest('jobs', { method: 'POST', body: JSON.stringify(jobs) });
console.log('jobs created:', jobs.length);

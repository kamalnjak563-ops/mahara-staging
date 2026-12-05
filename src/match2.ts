// Matching v2. Built so the total cannot be bought with generic skills, a nice city or a good salary.
// The shape: domain compatibility multiplies a skills+experience core; city and salary only nudge.
import { skillMatch } from './match';
import { DOMAIN_SKILLS, GENERIC_SKILLS, DOMAIN_WEIGHT, isAdjacent, Domain } from './domains';

export type Reason = { en: string; ar: string };
export type Match2 = {
  score: number; domain: Domain | null; jobDomain: Domain | null;
  parts: { domain: number; core: number; supporting: number; exp: number; place: number; pay: number };
  matched: string[]; missing: string[]; coreMissing: string[]; reasons: Reason[];
};

const inList = (list: string[], s: string) => list.some((x) => skillMatch(x, s));
const DOMAINS = Object.keys(DOMAIN_SKILLS) as Domain[];

// A job's domain comes from its title first (that is what the employer says the job is),
// then from the skills it asks for.
const TITLE_WORDS: [Domain, string[]][] = [
  ['accounting', ['accountant', 'accounting', 'محاسب', 'محاسبة', 'مالية', 'financial']],
  ['sales', ['sales', 'مبيعات', 'مندوب', 'بيع']],
  ['customer_service', ['customer service', 'customer support', 'call center', 'خدمة عملاء', 'كول سنتر']],
  ['hr', ['hr', 'human resources', 'recruiter', 'موارد بشرية', 'توظيف']],
  ['teaching', ['teacher', 'tutor', 'مدرس', 'معلم', 'تدريس']],
  ['nursing', ['nurse', 'nursing', 'ممرض', 'تمريض']],
  ['logistics', ['logistics', 'supply chain', 'warehouse', 'لوجست', 'مخازن', 'مشتريات']],
  ['design', ['designer', 'graphic', 'مصمم', 'تصميم', 'جرافيك']],
  ['data', ['data analyst', 'data scientist', 'analyst', 'محلل بيانات', 'تحليل']],
  ['software', ['developer', 'engineer', 'programmer', 'مطور', 'مبرمج', 'هندسة']],
  ['marketing', ['marketing', 'seo', 'social media', 'تسويق']],
  ['admin', ['admin', 'coordinator', 'secretary', 'منسق', 'إداري', 'سكرتير']],
  ['trades', ['technician', 'electrician', 'plumber', 'فني', 'كهربائي', 'سباك']],
  ['hospitality', ['hospitality', 'hotel', 'ضيافة', 'فندق']],
  ['retail', ['retail', 'cashier', 'store', 'كاشير', 'تجزئة', 'متجر']],
];
const textOf = (b: any) => (typeof b === 'string' ? b : b ? `${b.en || ''} ${b.ar || ''}` : '');

export function domainOfTitle(title: any): Domain | null {
  const t = textOf(title).toLowerCase();
  if (!t.trim()) return null;
  for (const [d, words] of TITLE_WORDS) if (words.some((w) => t.includes(w))) return d;
  return null;
}
export function domainOfSkills(skills: string[]): Domain | null {
  let best: Domain | null = null; let bestN = 0;
  for (const d of DOMAINS) {
    const n = (skills || []).filter((s) => !inList(GENERIC_SKILLS, s) && inList(DOMAIN_SKILLS[d], s)).length;
    if (n > bestN) { bestN = n; best = d; }
  }
  return best;
}
const jobDomainOf = (j: any) => domainOfTitle(j.title) || domainOfSkills(j.skills || []);
const candDomainOf = (c: any) => domainOfTitle(c.title) || domainOfSkills(c.skills || []);

const isGeneric = (s: string) => inList(GENERIC_SKILLS, s);
function classify(s: string, d: Domain | null): 'core' | 'supporting' | 'generic' {
  if (isGeneric(s)) return 'generic';
  if (d && inList(DOMAIN_SKILLS[d], s)) return 'core';
  return 'supporting';
}

export function matchScore2(c: any, j: any): Match2 {
  const empty: Match2 = { score: 0, domain: null, jobDomain: null, parts: { domain: 0, core: 0, supporting: 0, exp: 0, place: 0, pay: 0 }, matched: [], missing: [], coreMissing: [], reasons: [] };
  if (!c || !j) return empty;
  const jobSkills: string[] = Array.isArray(j.skills) ? j.skills : [];
  const candSkills: string[] = Array.isArray(c.skills) ? c.skills : [];
  const jobDomain = jobDomainOf(j);
  const candDomain = candDomainOf(c);
  const has = (s: string) => candSkills.some((cs) => skillMatch(cs, s));

  const core = jobSkills.filter((s) => classify(s, jobDomain) === 'core');
  const supporting = jobSkills.filter((s) => classify(s, jobDomain) === 'supporting');
  const generic = jobSkills.filter((s) => classify(s, jobDomain) === 'generic');
  const matchedCore = core.filter(has);
  const matchedSupp = supporting.filter(has);
  const matchedGeneric = generic.filter(has);
  const coreMissing = core.filter((s) => !has(s));

  // Skills: core skills carry the decision. Generic skills never add to it.
  const coreCov = core.length ? matchedCore.length / core.length : 0;
  const suppCov = supporting.length ? matchedSupp.length / supporting.length : 0;
  const skillsScore = core.length ? 0.8 * coreCov + 0.2 * suppCov : suppCov;

  // Experience is its own factor and its shortfall is reported in years.
  const minYears = Number(j.minYears || 0);
  const years = Number(c.years || 0);
  const expScore = minYears <= 0 ? 1 : Math.max(0, Math.min(1, years / minYears));
  const shortYears = Math.max(0, minYears - years);

  // Domain: a fact about the work, not a cap chosen to pass a test.
  let dWeight = DOMAIN_WEIGHT.same; let dLabel: 'same' | 'adjacent' | 'different' = 'same';
  if (jobDomain && candDomain) {
    if (jobDomain !== candDomain) {
      if (isAdjacent(jobDomain, candDomain)) { dWeight = DOMAIN_WEIGHT.adjacent; dLabel = 'adjacent'; }
      else { dWeight = DOMAIN_WEIGHT.different; dLabel = 'different'; }
    }
  }

  // City and salary: supporting only, a nudge of at most 8%.
  const jCity = String(j.city || '').toLowerCase().trim();
  const cCity = String(c.city || '').toLowerCase().trim();
  const placeFit = !jCity || j.mode === 'remote' || c.mode === 'remote' || jCity === cCity ? 1 : 0;
  const sMax = Number(j.salaryMax || 0); const want = Number(c.salary || 0);
  const payFit = !sMax || !want ? 1 : want <= sMax ? 1 : want <= sMax * 1.2 ? 0.5 : 0;
  const support = 0.92 + 0.08 * (0.5 * placeFit + 0.5 * payFit);

  // Experience is its own factor: a shortfall reduces the result in proportion to how much of the
  // required experience is missing (0.5 at no experience, 1.0 at full), instead of being one more
  // point pile that other factors can outweigh.
  const expFactor = 0.5 + 0.5 * expScore;
  const core_ = dWeight * skillsScore * expFactor;
  const score = Math.round(100 * core_ * support);

  const reasons: Reason[] = [];
  reasons.push(dLabel === 'same' ? { en: 'Same field', ar: 'المجال متوافق' } : dLabel === 'adjacent' ? { en: 'Related field, judged on transferable skills', ar: 'المجال قريب وبيتقيّم على المهارات القابلة للنقل' } : { en: 'Different field', ar: 'المجال غير متوافق' });
  if (core.length) {
    reasons.push(coreMissing.length
      ? { en: `Missing core skills: ${coreMissing.join(', ')}`, ar: `المهارات الأساسية ناقصة: ${coreMissing.join('، ')}` }
      : { en: 'Core skills covered', ar: 'المهارات الأساسية موجودة' });
  }
  if (!core.length && matchedGeneric.length) reasons.push({ en: 'Only shared general skills match; on their own they say little about this job', ar: 'المهارات المشتركة عامة ومش كافية لوحدها' });
  reasons.push(shortYears > 0
    ? { en: `Experience is short: ${years} of ${minYears} years`, ar: `الخبرة أقل من المطلوب: ${years} سنة من ${minYears}` }
    : { en: 'Experience meets the requirement', ar: 'الخبرة مناسبة' });
  reasons.push(placeFit ? { en: 'Location fits', ar: 'المدينة مناسبة' } : { en: 'Different city', ar: 'المدينة مختلفة' });
  if (sMax && want) reasons.push(payFit === 1 ? { en: 'Salary fits', ar: 'الراتب متوافق' } : { en: 'Expected salary is above the range', ar: 'الراتب المتوقع أعلى من المدى' });

  return {
    score, domain: candDomain, jobDomain,
    parts: { domain: dWeight, core: coreCov, supporting: suppCov, exp: expScore, place: placeFit, pay: payFit },
    matched: [...matchedCore, ...matchedSupp, ...matchedGeneric], missing: [...coreMissing, ...supporting.filter((s) => !has(s))], coreMissing, reasons,
  };
}

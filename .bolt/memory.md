# Project memory

## Product intent & audience

- Online course platform ("Waste Institute") selling compliance/waste-management training courses to UK businesses and practitioners.
- 17 courses across sectors: Tattoo & Piercing, Beauty, Podiatry, Healthcare. All courses fully populated: modules + 3 authored HTML lessons per module, per-sector FAQ categories (15 categories, 162 FAQs), thumbnails, SEO metadata.
- Flagship: Healthcare Waste Certificate (HTM 07-01) — 25 modules / 75 lessons, with 15 pre-existing lessons merged into matching new modules. Other courses range 8–16 modules (e.g. Tattoo Studio Setup 12/36, Hazardous Waste 14/42, Practical Segregation 16/48).
- SEO is a core concern: per-course keywords, meta descriptions, sitemap, AI/SEO index file, prerendered static pages.
- Course content is paid-gated: only enrolled (via Stripe) or admin-granted students and staff may read lesson bodies; curriculum outline stays public for marketing.

## Brand personality & voice

- Authoritative, regulatory-precise UK tone; converts dense guidance (HTM 07-01, BAC Code of Safe Practice, byelaws, BS 7320) into actionable protocols, checklists, decision trees, sorting tables, audit templates.

## Visual design & UX direction

- Vite + React SPA, Tailwind CSS, lucide-react icons only (per `.bolt/prompt`); per-sector generated hero/lesson imagery used as thumbnails.
- Course pages: pricing, module outline, audience list, FAQs; listing and course pages prerendered for SEO.
- Gated-lesson UX: padlock with "Enrol to access this lesson" for anonymous visitors; "Unlock the full course" panel for logged-in unpaid users; progress bar hidden from non-enrolled users; paying students get full lesson flow, completion tracking, certificates.

## Decisions, constraints & rationale

- **Access control is database-enforced**: RLS hides lesson content from non-entitled users via a safe public view that physically excludes the content column. Prerender verified to contain no lesson text.
- Entitlement = Stripe-webhook enrollment with status "active"/"completed"; staff/admin also access. Admin "Course Enrollments" screen handles comping off-Stripe access.
- SEO titles truncated to 60 chars by prerenderer; DB trigger auto-fills SEO fields on insert and may overwrite explicit values — set `seo_title`/meta post-insert if needed. Pattern: "Beauty Waste Management | Waste Institute".
- Build outputs: 54 prerendered routes, 50 sitemap URLs, AI index ~274 KB covering all 17 courses.
- Content QA pattern used: verification pass for malformed table tags (distinguish false alarms like valid `colspan` from real defects like stray `</li>`/`<li>`-as-`<td>`), fix, then full rebuild.
- Keep authentication/credentials only in secure storage, never in memory or code.

## Open questions & assumptions

- £87 pricing and authored lesson text assumed final; not user-confirmed.
- FAQ answers cite guidance references from user copy; not independently verified.
- Whether other sectors should follow the same template is unconfirmed (courses now vary in module count).
- Whether sector FAQ categories surface site-wide or only on course pages is unresolved.
- Legacy enrollments with statuses other than "active"/"completed" may need migration; not yet audited.
- A stray non-English word appeared in agent notes during population; DB content verified clean English.
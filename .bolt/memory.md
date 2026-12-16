# Project memory

## Product intent & audience

- Online course platform ("Waste Institute") selling compliance/waste-management training courses to UK businesses and practitioners.
- "Clinical Waste Management for Acupuncturists" (£87, discounted from £167) in an "Acupuncture" sector; course structure pattern: sector → course → 10 modules → 3 lessons (~30 lessons, 6–8 hrs), plus FAQ category with verbatim user-provided FAQs.
- SEO is a core concern: per-course keywords, meta descriptions, sitemap, llms.txt/AI index files, prerendered static course pages.
- Course content is paid-gated: only enrolled (via Stripe) or admin-granted students and staff may read lesson bodies; curriculum outline (titles/durations) stays public for marketing.

## Brand personality & voice

- Authoritative, regulatory-precise UK tone; converts dense guidance (BAC Code of Safe Practice, HTM 07-01, byelaws, BS 7320) into actionable protocols, checklists, decision trees, sorting tables, audit templates.

## Visual design & UX direction

- Vite + React SPA, Tailwind CSS, lucide-react icons only (per `.bolt/prompt`); generated hero/lesson imagery stored as featured/inline media.
- Course pages: strikethrough pricing, module outline, audience list, FAQs; listing and course pages prerendered for SEO.
- Gated-lesson UX: padlock with "Enrol to access this lesson" for anonymous visitors; "Unlock the full course" panel with Enrol button for logged-in unpaid users; progress bar hidden from non-enrolled logged-in visitors; paying students see full lesson flow, completion tracking, and certificates.

## Decisions, constraints & rationale

- **Access control is database-enforced**: lesson rows hidden from non-entitled users via RLS; a safe public view serves curriculum outline and physically excludes the content column (column-level hiding via RLS was rejected as insufficient — anonymous users could still read content). Prerender confirmed not to embed lesson text.
- Entitlement = Stripe-webhook enrollment with status "active" or "completed"; staff/admin also have access. Admin "Course Enrollments" screen is the tool for assigning/removing access (comping off-Stripe payments): enroll by student + course, status badges, progress bars, remove access.
- SEO titles truncated to 60 chars by prerenderer; DB trigger (`add_seo_auto_populate_triggers`) auto-fills SEO fields on insert and may overwrite explicit values — set `seo_title`/meta post-insert if needed. Effective pattern: "Acupuncture Clinical Waste Management | Waste Institute".
- Site has 17 courses, ~54 prerendered routes; new sectors/courses feed the SEO generator automatically.
- Keep authentication/credentials only in secure storage, never in memory or code.

## Open questions & assumptions

- £87 pricing and authored lesson text assumed final; not user-confirmed.
- FAQ answers cite guidance references from user copy; not independently verified.
- Whether other sectors should follow the same 10-module/30-lesson template is unconfirmed.
- Whether sector FAQ categories surface site-wide or only on course pages is unresolved.
- Existing enrollments with legacy statuses other than "active"/"completed" may need migration to grant access; not yet audited.
# Project memory

## Product intent & audience

- Online course platform ("Waste Institute") selling compliance/waste-management training courses to UK businesses and practitioners.
- Latest addition: "Clinical Waste Management for Acupuncturists" (£87, discounted from £167) in a new "Acupuncture" sector, aimed at acupuncture clinic owners/principals needing legal compliance (BS 7320 sharps, licensed carriers, local byelaws, HTM 07-01).
- Course structure pattern: sector → course → 10 modules → 3 lessons each (~30 lessons/course, 6–8 hrs), plus a dedicated FAQ category (e.g. "Acupuncture Waste") with verbatim user-provided FAQs.
- SEO is a core product concern: per-course keywords (primary/secondary/long-tail), meta descriptions, sitemap, llms.txt/AI index files, prerendered static course pages.

## Brand personality & voice

- Authoritative, regulatory-precise UK tone; content converts dense guidance (BAC Code of Safe Practice, HTM 07-01, byelaws) into actionable protocols, checklists, and scenario drills.
- Lessons favor practical artifacts: decision trees, numbered step sequences, sorting tables, templates, audit checklists.

## Visual design & UX direction

- Vite + React SPA with Tailwind CSS, Lucide React icons, generated hero/lesson imagery stored as course featured image and inline lesson media.
- Course pages show pricing with strikethrough original price, module outline, audience list, FAQ sections; courses listing and per-course pages prerendered for SEO.
- Certificate generation tied to course completion (referenced in course wrap-up content).

## Decisions, constraints & rationale

- SEO titles truncated to 60 chars by prerenderer; DB trigger (`add_seo_auto_populate_triggers`) auto-fills SEO fields on insert and can overwrite explicitly set values — set `seo_title`/meta post-insert if a trigger interferes.
- Effective SEO title pattern: "Acupuncture Clinical Waste Management | Waste Institute" (fits 60-char limit); full title shown on page.
- Stack constraint (per `.bolt/prompt`): Tailwind + lucide-react only; no extra UI/icon packages unless necessary.
- Site currently has 17 courses and ~54 prerendered routes; new sectors/courses feed the SEO generator automatically.
- Keep authentication/credentials only in secure storage, never in memory or code.

## Open questions & assumptions

- Assumed £87 pricing and full lesson text authored from user outline are final; not yet user-confirmed.
- FAQ answers cite guidance references — assumed accurate from user-supplied copy; no independent verification.
- Whether other sectors should follow the same 10-module/30-lesson template is unconfirmed.
- Whether "Acupuncture Waste" FAQ category should surface site-wide or only on the course page is unresolved.
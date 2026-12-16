/*
# Salons & Clinics course: SEO meta UPDATE

1. Purpose
   Sets the authored SEO metadata for the "Infection Control and Waste Compliance
   for Salons & Clinics" course. The course's title, description, duration,
   target_audience, and syllabus already exist; this migration only ensures the
   SEO fields hold the authored values rather than generic auto-populated ones.

2. Changes
   - `courses`: seo_title, seo_description, seo_keywords.
   - Statement 1 re-asserts the course-level fields (a harmless no-op refresh that
     precedes the SEO write); statement 2 sets the authored SEO fields AFTER it,
     so authored SEO values always win regardless of any auto-populate behaviour.

3. Notes
   - seo_description is the course description trimmed to ~155 characters.
   - Idempotent: re-running produces the same values.
*/

UPDATE courses SET
  duration = '3 modules, approx. 2.5 hours, self-paced',
  target_audience = 'Salon owners, clinic managers, aestheticians, hygiene leads'
WHERE slug = 'infection-control-waste-compliance-salons-clinics';

UPDATE courses SET
  seo_title = 'Salon Infection Control | Waste Institute',
  seo_description = 'Combine infection control and waste management into one practical system. Learn cleaning, disinfection, sterilisation and audit-ready hygiene policies.',
  seo_keywords = 'salon infection control course, salon waste compliance training, cleaning vs disinfecting vs sterilising salon, salon clinical waste disposal, beauty clinic infection control training, salon hygiene policy template, COSHH salon training, HTM 07-01 salon clinical waste, salon sharps disposal regulations, salon waste segregation colour codes, aesthetics clinic waste duty of care, salon audit-ready hygiene policy, EPA 1990 duty of care salon waste, Sharps Regulations 2013 beauty clinic, decontamination training salon staff'
WHERE slug = 'infection-control-waste-compliance-salons-clinics';

/*
# Update Sharps Safety (Aesthetics) course: SEO meta + 10 modules

1. Purpose
   The existing "Sharps Safety and Disposal in Aesthetic Practices" course had two
   placeholder modules with JSON-string titles and zero lessons. This migration
   installs the full 10-module structure and refreshed SEO/description/syllabus
   content supplied by the course author.

2. Changes
   - `courses`: updated title, description, duration, level, seo_title,
     seo_description, seo_keywords, target_audience, syllabus (10 titles).
   - `modules`: the two placeholder modules (JSON-string titles, no lessons) are
     soft-removed by deletion; ten new modules inserted referencing the course by
     its slug (stable), not by copied id.

3. Notes
   - Lesson content is added in follow-up migrations (3 lessons per module).
   - FAQs are added in a separate migration.
   - The old placeholder modules had no lessons and no enrollments reference them,
     so deleting them loses no user data.
*/

UPDATE courses SET
  title = 'Sharps Safety and Disposal for Aesthetic Practices: HTM 07-01 Compliance, Needlestick Protocols & Inspection Readiness',
  description = 'Master sharps safety for aesthetic clinics. HTM 07-01 colour coding, needlestick injury protocols, sharps container selection & EHO inspection readiness. Certified course.',
  duration = '10 modules, approx. 6-8 hours, self-paced',
  level = 'All Levels',
  seo_title = 'Sharps Safety for Aesthetic Practices | Waste Institute',
  seo_description = 'Master sharps safety for aesthetic clinics. HTM 07-01 colour coding, needlestick injury protocols, sharps container selection & EHO inspection readiness. Certified course.',
  seo_keywords = 'sharps safety aesthetic practices course, aesthetic sharps disposal training, HTM 07-01 sharps aesthetic, needlestick injury aesthetic clinic, aesthetic sharps container colour code, botox sharps disposal purple lid, dermal filler sharps yellow lid, sharps bin aesthetic clinic, needlestick protocol aesthetic practitioner, sharps injury RIDDOR aesthetic, aesthetic clinic sharps audit, Sharps Regulations 2013 aesthetic',
  target_audience = 'Injectable therapists and prescribers. Clinic owners and practice managers. Aesthetic nurses. Microblading and microneedling practitioners. Any practitioner using needles, blades, or other sharps in aesthetic treatments.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Legal Framework for Aesthetic Sharps: Regulations, Duties, and Liability'),
    jsonb_build_object('title', 'HTM 07-01 Colour Coding for Aesthetic Sharps: Yellow, Orange, and Purple Explained'),
    jsonb_build_object('title', 'Sharps Container Selection, Assembly, and Fill-Line Management'),
    jsonb_build_object('title', 'Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying'),
    jsonb_build_object('title', 'Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting'),
    jsonb_build_object('title', 'Pharmaceutical and Cytotoxic Sharps: Botulinum Toxin, Dermal Fillers, and Specialised Waste Streams'),
    jsonb_build_object('title', 'Storage, Collection, and Waste Transfer Documentation'),
    jsonb_build_object('title', 'Training Your Team and Building a Sharps Safety Culture'),
    jsonb_build_object('title', 'Internal Sharps Audit: Monitoring, Documentation, and Continuous Improvement'),
    jsonb_build_object('title', 'Inspection Readiness and Sustainable Sharps Practices')
  )
WHERE slug = 'sharps-safety-disposal-aesthetic-practices';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'sharps-safety-disposal-aesthetic-practices');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Legal Framework for Aesthetic Sharps: Regulations, Duties, and Liability',
   'Environmental Protection Act 1990, Controlled Waste Regulations 2012, and the Sharps Regulations 2013. Duty of Care, the recapping prohibition, employer vs worker responsibilities, and why "the clinic owner handles it" is not a defence.'),
  (2,
   'HTM 07-01 Colour Coding for Aesthetic Sharps: Yellow, Orange, and Purple Explained',
   'The three sharps streams relevant to aesthetic practice: yellow-lidded for medicinal contamination, orange-lidded for non-medicinal sharps, purple-lidded for cytotoxic (botulinum toxin). Decision rules, common confusion points, and a quick-reference guide.'),
  (3,
   'Sharps Container Selection, Assembly, and Fill-Line Management',
   'BS EN ISO 23907 standards, choosing the right size for your treatment volume, correct assembly and labelling, temporary closure, fill-line monitoring, and what to do with a damaged or overfilled container.'),
  (4,
   'Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'Why the sharps bin belongs within arm''s reach, the recapping prohibition, safe handling for needles, blades, and microneedling cartridges, and scenario drills for dropped needles and knocked-over containers.'),
  (5,
   'Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting',
   'Immediate first aid, exposure risk assessment by needle type and treatment, information gathering from source clients, RIDDOR thresholds, accident book documentation, and the Sharps Regulations 2013 follow-up requirements.'),
  (6,
   'Pharmaceutical and Cytotoxic Sharps: Botulinum Toxin, Dermal Fillers, and Specialised Waste Streams',
   'Complete waste profiles for botulinum toxin (purple stream), dermal fillers, collagen stimulators, and skin boosters (yellow stream). Container positioning, staff training, and auditing pharmaceutical streams before they contaminate.'),
  (7,
   'Storage, Collection, and Waste Transfer Documentation',
   'Secure lockable storage away from patient spaces, hazardous waste consignment notes, EWC codes, the three-year retention rule, evaluating waste contractors, and organising documentation for instant inspection access.'),
  (8,
   'Training Your Team and Building a Sharps Safety Culture',
   'Structuring a memorable sharps safety session, the downloadable training template, checking competency, and building a culture where correct disposal is the visible norm — not just an inspection-day performance.'),
  (9,
   'Internal Sharps Audit: Monitoring, Documentation, and Continuous Improvement',
   'What to check: fill levels, colour-code compliance, assembly, storage security, documentation. Monthly audit rhythm, sample checklists, feeding findings into improvement, and the most common audit failures.'),
  (10,
   'Inspection Readiness and Sustainable Sharps Practices',
   'Pre-inspection checklists, what EHOs ask and look for, right-sizing containers, evaluating reusable options, and communicating your sharps safety practices to clients as a trust signal.')
) AS m(display_order, title, description)
  ON c.slug = 'sharps-safety-disposal-aesthetic-practices'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

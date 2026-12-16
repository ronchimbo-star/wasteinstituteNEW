/*
# Update Sharps Safety (Podiatry) course: SEO meta + 10 modules

1. Purpose
   The existing "Sharps Safety and Disposal for Podiatrists" course had two
   placeholder modules with zero lessons. This migration installs the full
   10-module structure and refreshed SEO/description/syllabus content supplied
   by the course author (course_packages/sharps-safety-disposal-podiatrists.json).

2. Changes
   - `courses`: updated title, description, duration, level, seo_title,
     seo_description, seo_keywords, target_audience, syllabus (10 titles).
   - `modules`: the two placeholder modules (no lessons, no enrollments) are
     removed by deletion; ten new modules inserted referencing the course by
     its slug (stable), not by copied id.
   - A SECOND UPDATE re-sets the SEO fields (seo_title, seo_description,
     seo_keywords), because the auto-populate trigger overwrites SEO content
     during the first UPDATE. The SEO fields below are the authoritative,
     author-supplied values.

3. Notes
   - Lesson content is added in follow-up migrations (3 lessons per module).
   - FAQs are added in a separate migration (category 'Podiatry Sharps',
     slug 'podiatry-sharps', display_order 17).
   - The old placeholder modules had no lessons and no enrollments reference
     them, so deleting them loses no user data.
   - Idempotency: the module INSERT is guarded by NOT EXISTS on
     (course_id, display_order, title); the DELETE removes any remaining
     placeholder modules.
*/

UPDATE courses SET
  title = 'Sharps Safety and Disposal for Podiatrists: Scalpel Blades, Needles, Rotary Burrs and Needlestick Injury Protocols',
  description = 'Master sharps safety in podiatry. Scalpel blade disposal, needle protocols, rotary burr hazards, needlestick injury response & sharps container compliance. 10-module certified course.',
  duration = '10 modules, approx. 6-8 hours, self-paced',
  level = 'All Levels',
  seo_title = 'Sharps Safety and Disposal for Podiatrists',
  seo_description = 'Complete 10-module certified course on sharps safety for podiatrists. Scalpel blades, needles, rotary burrs, needlestick protocols, container compliance and inspection readiness.',
  seo_keywords = 'sharps safety podiatry, podiatry sharps disposal, needlestick injury podiatry, scalpel blade disposal, sharps container podiatry, podiatry clinical waste',
  target_audience = 'Podiatrists and chiropodists. Foot health practitioners. Podiatry clinic owners and practice managers. Podiatry assistants and reception staff. Anyone responsible for sharps safety in a podiatry practice.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Legal Framework for Sharps Safety in Podiatry: Regulations, Duties, and Liability'),
    jsonb_build_object('title', 'Identifying Sharps Hazards in Podiatry: Scalpel Blades, Needles, Nippers, and Rotary Burrs'),
    jsonb_build_object('title', 'Sharps Container Selection, Assembly, and Fill-Line Management'),
    jsonb_build_object('title', 'Safe Handling and Point-of-Use Disposal: Eliminating Recapping and Cross-Room Carrying'),
    jsonb_build_object('title', 'Rotary Burrs and Nail Drills: Dust, Fume, and Special Precautions'),
    jsonb_build_object('title', 'Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting'),
    jsonb_build_object('title', 'Sharps Risk Assessment: Identifying Hazards, Evaluating Risks, and Implementing Controls'),
    jsonb_build_object('title', 'Training Your Team and Building a Sharps Safety Culture'),
    jsonb_build_object('title', 'Audit, Documentation, and Inspection Readiness'),
    jsonb_build_object('title', 'Final Assessment and Certification: Demonstrating Sharps Safety Competence')
  )
WHERE slug = 'sharps-safety-disposal-podiatrists';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'sharps-safety-disposal-podiatrists');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Legal Framework for Sharps Safety in Podiatry: Regulations, Duties, and Liability',
   'Health and Safety at Work etc. Act 1974, the Sharps Regulations 2013, COSHH 2002 and RIDDOR. What the regulations require: point-of-use bins, the recapping prohibition, training, and incident documentation. The PRFHC clinical waste requirement, employer vs worker responsibilities, and why "the clinic owner handles it" is not a defence.'),
  (2,
   'Identifying Sharps Hazards in Podiatry: Scalpel Blades, Needles, Nippers, and Rotary Burrs',
   'The full range of podiatry sharps: scalpel blades, nail nippers, bone cutters, nail drills and rotary burrs, forceps, clippers and scissors. The specific hazard profile of each instrument type, percussive vs non-percussive instruments, and a sharps hazard identification checklist for your practice.'),
  (3,
   'Sharps Container Selection, Assembly, and Fill-Line Management',
   'BS EN ISO 23907-1 and -2, UN 3291 and BS7320 standards. Orange vs yellow vs purple lids for podiatry streams, correct assembly and full labelling on assembly, never storing containers on the floor, the three-quarters fill rule, and the three-month maximum period of use.'),
  (4,
   'Safe Handling and Point-of-Use Disposal: Eliminating Recapping and Cross-Room Carrying',
   'Why the sharps container belongs within arm''s reach of the treatment chair, the recapping prohibition, safe handling for blades, needles, and reusable nippers, the temporary closure mechanism, and scenario drills for dropped blades and knocked-over containers.'),
  (5,
   'Rotary Burrs and Nail Drills: Dust, Fume, and Special Precautions',
   'The inhalation hazard: dust, spores, and aerosolised particles carrying HPV and fungi. Risk assessment requirements for rotating drills and burrs, local exhaust ventilation, PPE, single-use instruments for high-risk patients, decontamination of fluted and grooved instruments, and disposal of burr dust and debris as clinical waste.'),
  (6,
   'Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting',
   'Immediate first aid: encourage bleeding under running water, wash for two minutes without scrubbing, do not suck the wound, cover with a waterproof dressing. Exposure risk assessment by needle type, information gathering from the source patient, RIDDOR thresholds, accident book documentation, and the Sharps Regulations 2013 follow-up requirements.'),
  (7,
   'Sharps Risk Assessment: Identifying Hazards, Evaluating Risks, and Implementing Controls',
   'The risk assessment process step by step: identify hazards, identify who is at risk, evaluate likelihood and severity, implement controls. The hierarchy of controls from elimination to PPE, the mandatory assessment for rotating drills and burrs, and a template you can adapt for your practice.'),
  (8,
   'Training Your Team and Building a Sharps Safety Culture',
   'Structuring a short, effective sharps safety session covering hazards, colour coding, point-of-use disposal, recapping prohibition, needlestick first aid and reporting. Training different learning styles, the downloadable session plan, competency assessment for new staff, and leadership by example.'),
  (9,
   'Audit, Documentation, and Inspection Readiness',
   'What to check: fill levels, labelling, storage security, documentation. Monthly audit rhythm for busy practices, feeding findings into continuous improvement, what EHOs and HSE inspectors ask for, a mock inspection checklist, and the most common compliance failures in podiatry practices.'),
  (10,
   'Final Assessment and Certification: Demonstrating Sharps Safety Competence',
   'Revision of all ten modules, a scenario-based final assessment drawn from real podiatry situations, your Certificate of Completion, and guidance on continuing professional development: staying updated with Sharps Regulations revisions, HSE guidance, and waste regulation changes.')
) AS m(display_order, title, description)
  ON c.slug = 'sharps-safety-disposal-podiatrists'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

-- Re-set the SEO fields: the auto-populate trigger overwrites them during the
-- first UPDATE above. These are the authoritative author-supplied values.
UPDATE courses SET
  seo_title = 'Sharps Safety for Podiatrists | Waste Institute',
  seo_description = 'Master sharps safety in podiatry. Scalpel blade disposal, needle protocols, rotary burr hazards, needlestick injury response & sharps container compliance.',
  seo_keywords = 'podiatry sharps safety course, podiatrist sharps disposal training, podiatry needlestick injury protocol, scalpel blade disposal podiatry, podiatry sharps container requirements, podiatry rotary burr safety, podiatry needle disposal, podiatry sharps injury RIDDOR, podiatry sharps risk assessment, podiatry local exhaust ventilation, podiatry nail nipper sharps, podiatry sharps container fill line, how to dispose of podiatry scalpel blades, are rotary burrs classified as sharps podiatry, podiatry sharps container colour code, needlestick injury protocol podiatrist, podiatry sharps risk assessment example'
WHERE slug = 'sharps-safety-disposal-podiatrists';

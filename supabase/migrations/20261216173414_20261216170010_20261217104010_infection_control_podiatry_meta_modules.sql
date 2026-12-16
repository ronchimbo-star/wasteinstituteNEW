/*
# Update Infection Control and Waste Compliance (Podiatry) course: SEO meta + 10 modules

1. Purpose
   The existing "Infection Control and Waste Compliance in Podiatry Practice"
   course held only placeholder modules with no lessons. This migration installs
   the full 10-module structure and refreshed SEO/description/syllabus content
   supplied by the course author.

2. Changes
   - `courses`: updated title, description, duration, level, target_audience and
     syllabus (10 titles); seo_title, seo_description and seo_keywords are re-set
     in a second statement because the add_seo_auto_populate_triggers trigger may
     overwrite SEO fields set during the main UPDATE.
   - `modules`: the placeholder modules are removed by deletion; ten new modules
     inserted referencing the course by its slug (stable), not by id.

3. Idempotency
   - Module inserts are guarded by NOT EXISTS on (course_id, display_order, title),
     so re-running the migration inserts nothing.
   - The old placeholder modules had no lessons and no enrollments reference them,
     so deleting them loses no user data.

4. Notes
   - Lesson content is added in follow-up migrations (3 lessons per module).
   - FAQs are added in a separate migration.
*/

UPDATE courses SET
  title = 'Infection Control and Waste Compliance in Podiatry Practice: Decontamination, High-Risk Foot Care & Clinical Waste Segregation',
  description = 'Master infection control and waste compliance in podiatry. Decontamination hierarchy, high-risk foot care, HPV wart protocols, sharps disposal & EHO inspection. 10-module certified course.',
  duration = '10 modules, approx. 6-8 hours, self-paced',
  level = 'All Levels',
  target_audience = 'Podiatrists and chiropodists. Foot health practitioners. Podiatry clinic owners and practice managers. Podiatry assistants and reception staff. Anyone responsible for infection control or waste management in a podiatry practice.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Infection Control Foundation: Why Decontamination and Waste Are Inseparable in Podiatry'),
    jsonb_build_object('title', 'The Decontamination Hierarchy: Single-Use, Single-Patient Use, Reusable, and Reprocessing'),
    jsonb_build_object('title', 'Cleaning, Disinfection, and Sterilisation: What to Use, When, and on What'),
    jsonb_build_object('title', 'Environmental Cleaning: Surfaces, Floors, Couches, and Treatment Areas'),
    jsonb_build_object('title', 'High-Risk Foot Care: Managing Infection Risk in Diabetic and Vascular Patients'),
    jsonb_build_object('title', 'HPV Warts and Verrucae: Special Protocols for Podiatry'),
    jsonb_build_object('title', 'Waste Segregation for Podiatry: Colour Coding, Containers, and Classification'),
    jsonb_build_object('title', 'Personal Protective Equipment and Hand Hygiene: The First Line of Defence'),
    jsonb_build_object('title', 'Documentation, Audit, and Inspection Readiness for Infection Control'),
    jsonb_build_object('title', 'Final Assessment and Certification: Demonstrating Infection Control and Waste Competence')
  )
WHERE slug = 'infection-control-waste-compliance-podiatry';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'infection-control-waste-compliance-podiatry');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Infection Control Foundation: Why Decontamination and Waste Are Inseparable in Podiatry',
   'The chain of infection and how decontamination and correct waste disposal break it, why podiatry is uniquely high-risk, Standard Infection Prevention and Control Precautions (SICPs), and mapping the chain in your own practice.'),
  (2,
   'The Decontamination Hierarchy: Single-Use, Single-Patient Use, Reusable, and Reprocessing',
   'The four levels of the decontamination hierarchy applied to podiatry instruments — scalpel blades, nippers, burrs, drills — with a decision framework for instrument selection and a decontamination decision tree.'),
  (3,
   'Cleaning, Disinfection, and Sterilisation: What to Use, When, and on What',
   'The three-level hierarchy: cleaning removes dirt, disinfection kills most microorganisms, sterilisation kills all including spores. Autoclave practice, rotary burr decontamination, a product guide, and a sterilisation log template.'),
  (4,
   'Environmental Cleaning: Surfaces, Floors, Couches, and Treatment Areas',
   'The cleaning schedule for a podiatry treatment room, between-patient routines, spillage management with 10,000 ppm available chlorine, a daily cleaning checklist, and a spillage response kit checklist.'),
  (5,
   'High-Risk Foot Care: Managing Infection Risk in Diabetic and Vascular Patients',
   'Which patients are high risk and why, enhanced infection control measures, applying the decontamination hierarchy to vulnerable patients, waste classification for high-risk patients, and a checklist plus waste guide.'),
  (6,
   'HPV Warts and Verrucae: Special Protocols for Podiatry',
   'HPV transmission and survival, treatment options and their waste implications, the no-reuse rule for instruments contacting verrucae, single-use recommendations, and a verrucae infection control checklist and waste protocol.'),
  (7,
   'Waste Segregation for Podiatry: Colour Coding, Containers, and Classification',
   'Clinical, offensive, and general streams; sharps container lid colours; item-by-item podiatry classification; professional body guidance read alongside HTM 07-01; a quick-reference guide and waste audit checklist.'),
  (8,
   'Personal Protective Equipment and Hand Hygiene: The First Line of Defence',
   'When to clean hands and when to wear gloves, aprons, and masks; the waste classification of used PPE by contamination and infection status; a hand hygiene poster and PPE waste classification guide.'),
  (9,
   'Documentation, Audit, and Inspection Readiness for Infection Control',
   'Records to keep — sterilisation logs, training records, waste transfer and consignment notes, incident reports; the internal audit process; and what to show an EHO or professional register when asked.'),
  (10,
   'Final Assessment and Certification: Demonstrating Infection Control and Waste Competence',
   'Revision of all nine core areas, a scenario-based final assessment drawn from real practice — high-risk patients, spillages, new staff, inspections — certification, and continuing professional development guidance.')
) AS m(display_order, title, description)
  ON c.slug = 'infection-control-waste-compliance-podiatry'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

-- Second statement: the add_seo_auto_populate_triggers trigger may overwrite SEO
-- fields set during the UPDATE above, so re-assert the authored SEO values here.
UPDATE courses SET
  seo_title = 'Infection Control for Podiatry | Waste Institute',
  seo_description = 'Master infection control and waste compliance in podiatry. Decontamination hierarchy, high-risk foot care, HPV wart protocols, sharps disposal & EHO inspection. 10-module certified course.',
  seo_keywords = 'infection control podiatry course, podiatry waste compliance training, podiatry decontamination training, high risk foot care infection control, podiatry instrument decontamination, podiatry autoclave waste compliance, HPV wart podiatry waste, podiatry clinical waste segregation, podiatry single use instruments, podiatry hand hygiene waste, podiatry EHO inspection infection control, chiropody infection control course, how to decontaminate podiatry instruments, what is the decontamination hierarchy podiatry, podiatry high risk foot care waste rules, can podiatry instruments be single use, podiatry infection control policy template'
WHERE slug = 'infection-control-waste-compliance-podiatry';

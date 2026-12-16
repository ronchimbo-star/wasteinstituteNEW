/*
# Update "Best Practice for Tattoo Studio Clinical Waste Setup" course: SEO meta + 12 modules

1. Purpose
   The existing "Best Practice for Tattoo Studio Clinical Waste Setup" course held
   a few placeholder modules with zero lessons. This migration installs the full
   12-module structure and refreshed SEO/description/syllabus content supplied by
   the course author.

2. Changes
   - `courses`: updated title, description, duration, level, target_audience and
     syllabus (12 titles). seo_title, seo_description and seo_keywords are set in
     a second statement at the end of this migration so the auto-populate SEO
     trigger cannot overwrite them.
   - `modules`: the placeholder modules are removed by deletion; twelve new
     modules inserted referencing the course by its slug (stable), not by copied id.

3. Idempotency
   - Modules are only inserted when a module with the same display_order + title
     does not already exist for the course.

4. Notes
   - Lesson content is added in follow-up migrations (3 lessons per module).
   - FAQs are added in a separate migration.
   - The placeholder modules had no lessons and no enrollments reference them,
     so deleting them loses no user data.
*/

UPDATE courses SET
  title = 'Best Practice for Tattoo Studio Clinical Waste Setup: HTM 07-01 Compliance, Sharps Disposal & Inspection Readiness',
  description = 'Set up your tattoo studio''s clinical waste system correctly. Sharps bins, ink disposal, yellow bags, byelaw compliance & EHO inspection. 12-module certified course.',
  duration = '12 modules, approx. 8-10 hours, self-paced',
  level = 'All Levels',
  target_audience = 'Tattoo studio owners and managers. Tattoo artists and apprentices. Piercers working within tattoo studios. Studio managers responsible for registration, byelaw compliance, and EHO inspections.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Legal Framework for Tattoo Studio Waste: Byelaws, Duty of Care, and Your Responsibilities'),
    jsonb_build_object('title', 'Waste Classification for Tattoo Studios: Clinical, Offensive, and Municipal Streams'),
    jsonb_build_object('title', 'Sharps Containers for Tattoo Studios: Selection, Positioning, and Fill-Line Management'),
    jsonb_build_object('title', 'Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Studio Carrying'),
    jsonb_build_object('title', 'Ink, Pigment, and Chemical Waste: Managing Leftover Ink and Contaminated Consumables'),
    jsonb_build_object('title', 'Gloves, Wipes, Paper Towels, and Barriers: The Contaminated Consumables Stream'),
    jsonb_build_object('title', 'Setting Up Waste Stations at Each Workstation: Practical Studio Layout'),
    jsonb_build_object('title', 'Storage, Labelling, and Collection: What Happens After the Bin is Full'),
    jsonb_build_object('title', 'Byelaw Compliance: What Local Authorities Require from Tattoo Studios'),
    jsonb_build_object('title', 'Working with Waste Carriers and Maintaining Documentation'),
    jsonb_build_object('title', 'Training Your Team and Building a Waste Safety Culture'),
    jsonb_build_object('title', 'Internal Audit, Inspection Readiness, and Continuous Improvement')
  )
WHERE slug = 'best-practice-tattoo-studio-clinical-waste-setup';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'best-practice-tattoo-studio-clinical-waste-setup');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Legal Framework for Tattoo Studio Waste: Byelaws, Duty of Care, and Your Responsibilities',
   'Environmental Protection Act 1990 Duty of Care, Controlled Waste Regulations, and local authority byelaws for tattooing — including the requirement that all waste from treatment goes into covered, washable, leak-proof receptacles, emptied at least once every working day.'),
  (2,
   'Waste Classification for Tattoo Studios: Clinical, Offensive, and Municipal Streams',
   'The three streams in tattoo practice: clinical waste (anything contaminated with blood or bodily fluids), offensive waste, and municipal waste. Correct classification at the point of production — and the cost of getting each stream wrong.'),
  (3,
   'Sharps Containers for Tattoo Studios: Selection, Positioning, and Fill-Line Management',
   'Byelaw requirements for separate, covered, leak-proof needle disposal, container standards, positioning at the point of use, fill-line discipline, and what to do with damaged or overfilled containers.'),
  (4,
   'Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Studio Carrying',
   'Why the sharps container belongs at every workstation, the recapping prohibition under the Sharps Regulations 2013, safe handling of needles and cartridges, and scenario drills for dropped needles and knocked-over containers.'),
  (5,
   'Ink, Pigment, and Chemical Waste: Managing Leftover Ink and Contaminated Consumables',
   'Leftover ink in caps as clinical waste, single-client use of ink containers, expired and contaminated stock, and how to collect and route ink and pigment waste through a licensed provider.'),
  (6,
   'Gloves, Wipes, Paper Towels, and Barriers: The Contaminated Consumables Stream',
   'Which everyday session items become clinical waste once they contact blood or ink: gloves, wipes, cotton pads, paper towels, and protective barriers — and which stay out of the clinical stream entirely.'),
  (7,
   'Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'What every workstation needs: a sharps container, a yellow clinical waste bag for contaminated consumables, and a general waste bin for non-contaminated items. Positioning, labelling, and making correct disposal the easiest option.'),
  (8,
   'Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Sealing and labelling clinical waste sacks with source and danger symbols, storing them in a locked secure area with a biohazard sign on the door, sharps containers above floor level, and daily emptying requirements under the byelaws.'),
  (9,
   'Byelaw Compliance: What Local Authorities Require from Tattoo Studios',
   'The specific byelaw provisions: covered washable leak-proof receptacles, daily emptying, liner rules, cleaning requirements, written waste procedures, and how registration and inspection work in practice.'),
  (10,
   'Working with Waste Carriers and Maintaining Documentation',
   'Choosing a registered carrier, waste transfer notes and what they must identify, the two-year retention rule for transfer notes, consignment documentation for hazardous streams, and auditing your contractor.'),
  (11,
   'Training Your Team and Building a Waste Safety Culture',
   'Delivering a short, effective waste safety session for artists, apprentices, and cleaning staff; competency checks; leadership by example; and building a culture where correct disposal is the visible norm.'),
  (12,
   'Internal Audit, Inspection Readiness, and Continuous Improvement',
   'What to audit monthly: fill levels, bag labelling, storage security, documentation. The findings log, the mock EHO inspection, common tattoo studio failures, and closing the loop on continuous improvement.')
) AS m(display_order, title, description)
  ON c.slug = 'best-practice-tattoo-studio-clinical-waste-setup'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

-- Re-set SEO fields AFTER the course UPDATE above so the auto-populate trigger
-- (which may overwrite seo_title/seo_description on course updates) does not
-- clobber the authored values.
UPDATE courses SET
  seo_title = 'Tattoo Studio Waste Setup | Waste Institute',
  seo_description = 'Set up your tattoo studio''s clinical waste system correctly. Sharps bins, ink disposal, yellow bags, byelaw compliance & EHO inspection. 12-module certified course.',
  seo_keywords = 'tattoo studio clinical waste setup, tattoo waste disposal UK course, tattoo studio sharps bins, tattoo clinical waste compliance, tattoo needle disposal sharps container, tattoo ink waste disposal, tattoo studio yellow clinical waste bags, tattoo byelaws waste requirements, tattoo studio EHO inspection, tattoo waste transfer note, tattoo studio waste carrier, tattoo contaminated gloves disposal, what bin do tattoo needles go in UK, how to dispose of tattoo ink and needles, tattoo studio clinical waste setup checklist, tattoo byelaws waste receptacle requirements, tattoo studio sharps container fill line'
WHERE slug = 'best-practice-tattoo-studio-clinical-waste-setup';

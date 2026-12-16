/*
# Update Clinical Waste Management for Podiatry course: SEO meta + 12 modules

1. Purpose
   The existing "Clinical Waste Management for Podiatry Practitioners" course held
   only placeholder modules with no lessons. This migration installs the full
   12-module structure and refreshed SEO/description/syllabus content supplied by
   the course author.

2. Changes
   - `courses`: updated title, description, duration, level, target_audience and
     syllabus (12 titles); seo_title, seo_description and seo_keywords are re-set
     in a second statement because the add_seo_auto_populate_triggers trigger may
     overwrite SEO fields set during the main UPDATE.
   - `modules`: the placeholder modules are removed by deletion; twelve new
     modules inserted referencing the course by its slug (stable), not by id.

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
  title = 'Clinical Waste Management for Podiatry Practitioners: HTM 07-01 Compliance, Sharps Safety & Domiciliary Waste Protocol',
  description = 'Master clinical waste management for podiatry practice. HTM 07-01 colour codes, sharps disposal, domiciliary waste rules & EHO inspection. 12-module certified course.',
  duration = '12 modules, approx. 8-10 hours, self-paced',
  level = 'All Levels',
  target_audience = 'Podiatrists and chiropodists. Foot health practitioners. Clinic owners and practice managers. Mobile and domiciliary practitioners. Podiatry assistants and reception staff. Anyone responsible for waste management in a podiatry practice.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Legal Framework for Podiatry Waste: Duty of Care, HTM 07-01, and Professional Standards'),
    jsonb_build_object('title', 'Waste Classification for Podiatry: Clinical, Offensive, and Municipal Streams'),
    jsonb_build_object('title', 'The HTM 07-01 Colour-Coding System for Podiatry: Orange, Yellow, Tiger, Purple, Blue, and Black'),
    jsonb_build_object('title', 'Sharps Containers for Podiatry: Selection, Positioning, and Fill-Line Management'),
    jsonb_build_object('title', 'Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying'),
    jsonb_build_object('title', 'Nail Clippings, Skin, and Tissue Waste: The Podiatry-Specific Waste Stream'),
    jsonb_build_object('title', 'Gloves, Aprons, and PPE: The Most Common Bin Confusion'),
    jsonb_build_object('title', 'Setting Up Waste Stations in Your Podiatry Practice: Practical Layout and Workflow'),
    jsonb_build_object('title', 'Domiciliary and Mobile Podiatry: Waste Management on the Move'),
    jsonb_build_object('title', 'Storage, Labelling, and Collection: What Happens After the Bin is Full'),
    jsonb_build_object('title', 'Common Mistakes and How to Avoid Them: Real-World Podiatry Scenarios'),
    jsonb_build_object('title', 'Training Your Team, Internal Audit, and Inspection Readiness')
  )
WHERE slug = 'clinical-waste-management-podiatry-practitioners';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'clinical-waste-management-podiatry-practitioners');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Legal Framework for Podiatry Waste: Duty of Care, HTM 07-01, and Professional Standards',
   'Every podiatrist is a waste producer under the Environmental Protection Act 1990 s.34. Duty of Care, HTM 07-01, Controlled Waste Regulations 2012, professional body standards, employer vs worker duties, and the consequences of non-compliance for fixed and domiciliary practice.'),
  (2,
   'Waste Classification for Podiatry: Clinical, Offensive, and Municipal Streams',
   'The three streams relevant to podiatry: clinical, offensive, and municipal waste. The infection-status decision rule, a classification decision tree, and an item-by-item guide to the twenty most common waste items in podiatry practice.'),
  (3,
   'The HTM 07-01 Colour-Coding System for Podiatry: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'Orange bags for infectious waste, yellow for medicinally contaminated, tiger-striped for offensive waste, purple lids for cytotoxic, blue for waste medicines, black for municipal. Why the orange/tiger distinction matters, and a printable colour-code quick-reference chart.'),
  (4,
   'Sharps Containers for Podiatry: Selection, Positioning, and Fill-Line Management',
   'Compliant containers for scalpel blades and needles: standards, orange vs yellow vs purple lids, correct assembly and labelling, fill-line and three-quarter rule, the three-month maximum use period, and what to do when a container is damaged.'),
  (5,
   'Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'Dispose of the sharp immediately, at the point of use, by the person who used it. Container positioning within arm''s reach, temporary closure between sessions, dropped-sharp and knocked-over-container drills, and scenario-based exercises.'),
  (6,
   'Nail Clippings, Skin, and Tissue Waste: The Podiatry-Specific Waste Stream',
   'Nail clippings and skin from non-infected patients are offensive waste (tiger bag); from infected patients they are clinical waste (orange bag). Collection technique, waste station setup, dermatophyte material, and a quick-reference guide for podiatry tissue waste.'),
  (7,
   'Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'A pair of gloves can belong in three different bins. The two-question decision rule (contamination + infection status), worked scenarios for nail cutting, scalpel work, wound dressings, aprons and masks, and the HTM 07-01 definition of offensive PPE.'),
  (8,
   'Setting Up Waste Stations in Your Podiatry Practice: Practical Layout and Workflow',
   'What every treatment area needs: sharps container, orange bag, tiger bag, and general waste bin. Positioning, pedal bins, shared-room responsibilities, shift checklists, and the portable waste kit for domiciliary work including care home authorisations.'),
  (9,
   'Domiciliary and Mobile Podiatry: Waste Management on the Move',
   'Professional register requirements for home visits and care home rounds, portable lockable sharps containers, vehicle storage and segregation, never leaving containers at patient homes, permission rules for on-site disposal, and spillage management during transport.'),
  (10,
   'Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Point-of-origin labelling with address and date, secure storage away from public access, authorised waste contractors, waste transfer notes and consignment notes retained three years, EWC codes for healthcare waste, and handling rejected collections.'),
  (11,
   'Common Mistakes and How to Avoid Them: Real-World Podiatry Scenarios',
   'The top ten podiatry waste mistakes analysed through real scenarios: the busy clinic afternoon, the new assistant, the locum, the heavy bleeder, and the domiciliary visit with no clinical waste service. The when-in-doubt decision framework and a self-audit checklist.'),
  (12,
   'Training Your Team, Internal Audit, and Inspection Readiness',
   'Training templates and learning styles, monthly internal audit of fill levels, labelling, storage and documentation, EHO mock inspection checklist, the most common podiatry compliance failures, and final assessment and certification.')
) AS m(display_order, title, description)
  ON c.slug = 'clinical-waste-management-podiatry-practitioners'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

-- Second statement: the add_seo_auto_populate_triggers trigger may overwrite SEO
-- fields set during the UPDATE above, so re-assert the authored SEO values here.
UPDATE courses SET
  seo_title = 'Podiatry Waste Management | Waste Institute',
  seo_description = 'Master clinical waste management for podiatry practice. HTM 07-01 colour codes, sharps disposal, domiciliary waste rules & EHO inspection. 12-module certified course.',
  seo_keywords = 'clinical waste management podiatry course, podiatry waste disposal training UK, HTM 07-01 podiatry compliance, podiatrist sharps disposal, podiatry clinical waste bags, podiatry sharps container BS 7320, domiciliary podiatry waste disposal, podiatry nail clippings waste, podiatry offensive waste tiger bag, podiatry EHO inspection, podiatry waste transfer note, chiropody waste regulations, what bin do podiatry nail clippings go in, how do mobile podiatrists dispose of waste, podiatry sharps bin requirements UK, can podiatrists put waste in patient''s bin, podiatry clinical waste policy template'
WHERE slug = 'clinical-waste-management-podiatry-practitioners';

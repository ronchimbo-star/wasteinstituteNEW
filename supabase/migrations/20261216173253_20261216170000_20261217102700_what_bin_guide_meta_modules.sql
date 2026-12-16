/*
# Update "What Bin Does It Go In?" course: SEO meta + 10 modules

1. Purpose
   The existing "What Bin Does It Go In? Waste Segregation Guide for Salons &
   Clinics" course held a single placeholder module with zero lessons. This
   migration installs the full 10-module structure and refreshed
   SEO/description/syllabus content supplied by the course author.

2. Changes
   - `courses`: updated title, description, duration, level, target_audience and
     syllabus (10 titles). seo_title, seo_description and seo_keywords are set in
     a second statement at the end of this migration so the auto-populate SEO
     trigger cannot overwrite them.
   - `modules`: the placeholder module is removed by deletion; ten new modules
     inserted referencing the course by its slug (stable), not by copied id.

3. Idempotency
   - Modules are only inserted when a module with the same display_order + title
     does not already exist for the course.

4. Notes
   - Lesson content is added in follow-up migrations (3 lessons per module).
   - FAQs are added in a separate migration.
   - The placeholder module had no lessons and no enrollments reference it,
     so deleting it loses no user data.
*/

UPDATE courses SET
  title = 'What Bin Does It Go In? Waste Segregation Guide for Salons & Clinics: HTM 07-01 Colour Coding, Sharps & Offensive Waste Explained',
  description = 'Stop guessing which bin. Master HTM 07-01 colour codes for salons & clinics. Gloves, wipes, needles, packaging & more. Quick-reference guide with certificate.',
  duration = '10 modules, approx. 6-8 hours, self-paced',
  level = 'All Levels',
  target_audience = 'Beauty salon owners and therapists. Clinic managers and reception staff. Aesthetic practitioners adding skincare or injectable services. Cleaning and facilities staff in salon and clinic settings. Any team that needs to stop guessing which bin an item goes in.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Colour-Coding System Explained: Why Bins Have Colours and What They Mean'),
    jsonb_build_object('title', 'Gloves, Aprons, and PPE: The Most Common Bin Confusion'),
    jsonb_build_object('title', 'Cotton Pads, Wipes, Gauze, and Dressings: Bloodied vs. Non-Bloodied'),
    jsonb_build_object('title', 'Needles, Syringes, and Sharps: Which Container for Which Sharp?'),
    jsonb_build_object('title', 'Packaging, Wrappers, and General Waste: What Can Go in the Black Bag?'),
    jsonb_build_object('title', 'Medicinal and Cytotoxic Waste: Botox, Fillers, and Unused Product'),
    jsonb_build_object('title', 'Offensive Hygiene Waste: The Tiger Bag Stream'),
    jsonb_build_object('title', 'Storage, Labelling, and Collection: What Happens After the Bin is Full'),
    jsonb_build_object('title', 'Common Mistakes and How to Avoid Them: Real-World Scenarios'),
    jsonb_build_object('title', 'Training Your Team and Building a Segregation Culture')
  )
WHERE slug = 'what-bin-does-it-go-in-guide-salons-clinics';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'what-bin-does-it-go-in-guide-salons-clinics');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Colour-Coding System Explained: Why Bins Have Colours and What They Mean',
   'The six waste streams relevant to salon and clinic practice: orange bags for infectious waste, tiger bags for offensive hygiene waste, black bags for general waste, yellow and purple sharps containers, and the medicinal streams. Why each colour represents a specific hazard and disposal route.'),
  (2,
   'Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'A pair of gloves can belong in three different bins. The two-question decision — contamination with blood or bodily fluids, and known infection status — that determines whether PPE goes in the orange bag, the tiger bag, or the black bag.'),
  (3,
   'Cotton Pads, Wipes, Gauze, and Dressings: Bloodied vs. Non-Bloodied',
   'Item-by-item guidance for the second most misclassified category: bloodied and fluid-contaminated items by infection status, and where dry, unused, and non-contaminated items belong. Includes the waxing strips question.'),
  (4,
   'Needles, Syringes, and Sharps: Which Container for Which Sharp?',
   'Sharps never go in bags. The three sharps containers relevant to salons and clinics — yellow-lidded for non-cytotoxic medicinal contamination, purple-lidded for cytotoxic (Botox), orange-lidded for phlebotomy — and the rules for acupuncture, microneedling, and dermal rollers.'),
  (5,
   'Packaging, Wrappers, and General Waste: What Can Go in the Black Bag?',
   'The general municipal stream: needle wrappers, sterile supply packaging, uncontaminated couch roll, empty product boxes, reception rubbish. The critical rule for what disqualifies an item from the black bag, and why correct general-waste discipline saves money.'),
  (6,
   'Medicinal and Cytotoxic Waste: Botox, Fillers, and Unused Product',
   'The medicinal streams in salon and clinic practice: blue-lidded containers for non-cytotoxic waste medicines, yellow-lidded sharps for filler and booster contamination, purple-lidded for cytotoxic (Botox). Managing unused and expired product.'),
  (7,
   'Offensive Hygiene Waste: The Tiger Bag Stream',
   'The middle ground between clinical and general waste: tiger bags (yellow with black stripes) for non-infectious items that may cause offence. What belongs in the stream, the sanitary waste question, and when offensive waste may go black-bagged in small quantities.'),
  (8,
   'Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Sealing, labelling, and secure storage requirements for each stream; clinical waste bags identified with source and danger symbols; sharps containers signed and dated; choosing a registered waste carrier and the documentation every collection requires.'),
  (9,
   'Common Mistakes and How to Avoid Them: Real-World Scenarios',
   'The top ten segregation mistakes in salon and clinic practice — from clean packaging in clinical bags to needles left on trolleys — with the practical fixes, the decision framework for uncertain items, and the costs of getting each one wrong.'),
  (10,
   'Training Your Team and Building a Segregation Culture',
   'Delivering a short, effective segregation training session: the colour-code chart, the decision framework, and your salon''s specific bins. Hands-on demonstrations, scenario discussions, competency checks, and the quick-reference guide for every waste station.')
) AS m(display_order, title, description)
  ON c.slug = 'what-bin-does-it-go-in-guide-salons-clinics'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

-- Re-set SEO fields AFTER the course UPDATE above so the auto-populate trigger
-- (which may overwrite seo_title/seo_description on course updates) does not
-- clobber the authored values.
UPDATE courses SET
  seo_title = 'What Bin Guide | Waste Institute',
  seo_description = 'Stop guessing which bin. Master HTM 07-01 colour codes for salons & clinics. Gloves, wipes, needles, packaging & more. Quick-reference guide with certificate.',
  seo_keywords = 'what bin does it go in salon clinic, waste segregation guide beauty salon, HTM 07-01 colour codes salon, salon clinic waste disposal guide, orange bag clinical waste salon, tiger bag offensive waste beauty, yellow sharps bin salon, purple sharps bin botox, black bag general waste salon, gloves disposal salon clinic, cotton pads wipes bin, needle disposal beauty clinic, what bin do gloves go in beauty salon, can cotton pads go in general waste salon, what colour bag for bloodied swabs clinic, where to dispose of needles beauty salon, salon waste segregation chart UK'
WHERE slug = 'what-bin-does-it-go-in-guide-salons-clinics';

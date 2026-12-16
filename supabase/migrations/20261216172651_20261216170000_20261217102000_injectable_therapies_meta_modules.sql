/*
# Update "Safe Waste Protocols for Injectable Therapies" course: SEO meta + 10 modules

1. Purpose
   The existing "Safe Waste Protocols for Injectable Therapies" course held a few
   placeholder modules with zero lessons. This migration installs the full
   10-module structure and refreshed SEO/description/syllabus content supplied by
   the course author.

2. Changes
   - `courses`: updated title, description, duration, level, target_audience and
     syllabus (10 titles). seo_title, seo_description and seo_keywords are set in
     a second statement at the end of this migration so the auto-populate SEO
     trigger cannot overwrite them.
   - `modules`: the placeholder modules are removed by deletion; ten new modules
     inserted referencing the course by its slug (stable), not by copied id.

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
  title = 'Safe Waste Protocols for Injectable Therapies: Botox, Dermal Fillers & Cytotoxic Waste Compliance',
  description = 'Master injectable waste protocols for aesthetic clinics. Botox purple-lid cytotoxic bins, filler yellow-lid disposal, consignment notes & EHO inspection readiness. Certified course.',
  duration = '10 modules, approx. 6-8 hours, self-paced',
  level = 'All Levels',
  target_audience = 'Aesthetic nurses and prescribers. Injectable therapists. Clinic owners offering Botox and fillers. Practitioners adding injectables to their service menu. Anyone responsible for waste management in a clinic performing injectable treatments.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Injectable Waste Landscape: Classification, Regulations, and Your Legal Duties'),
    jsonb_build_object('title', 'Cytotoxic Waste: Botulinum Toxin and the Purple-Lidded Stream'),
    jsonb_build_object('title', 'Medicinal Waste: Dermal Fillers, Skin Boosters, and the Yellow-Lidded Stream'),
    jsonb_build_object('title', 'Unused, Expired, and Partially Used Product: Managing Pharmaceutical Waste'),
    jsonb_build_object('title', 'Container Selection and Point-of-Use Disposal for Injectable Clinics'),
    jsonb_build_object('title', 'Storage, Collection, and Hazardous Waste Documentation'),
    jsonb_build_object('title', 'Avoiding Cross-Contamination: Keeping Purple and Yellow Streams Separate'),
    jsonb_build_object('title', 'Training Your Team and Building an Injectable Waste Safety Culture'),
    jsonb_build_object('title', 'Internal Audit: Monitoring Injectable Waste Compliance'),
    jsonb_build_object('title', 'Inspection Readiness and Sustainable Injectable Waste Practices')
  )
WHERE slug = 'safe-waste-protocols-injectable-therapies';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'safe-waste-protocols-injectable-therapies');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Injectable Waste Landscape: Classification, Regulations, and Your Legal Duties',
   'Environmental Protection Act 1990 Duty of Care, Controlled Waste Regulations 2012, and HTM 07-01. The critical distinction between cytotoxic/cytostatic waste (botulinum toxin, purple stream) and other medicinal waste (fillers and boosters, yellow stream), and why getting it wrong contaminates entire waste streams.'),
  (2,
   'Cytotoxic Waste: Botulinum Toxin and the Purple-Lidded Stream',
   'The full waste profile of a Botox appointment: needles, syringes, vials, gloves, and packaging contaminated with a cytotoxic substance. Why incineration is the only appropriate route, how many purple-lidded containers you need, and a decision tree for the ten most common Botox waste items.'),
  (3,
   'Medicinal Waste: Dermal Fillers, Skin Boosters, and the Yellow-Lidded Stream',
   'Complete disposal protocol for dermal fillers, collagen stimulators, and skin boosters — before, during, and after treatment. The filler needle versus phlebotomy needle distinction, and scenario-based classification exercises for the yellow stream.'),
  (4,
   'Unused, Expired, and Partially Used Product: Managing Pharmaceutical Waste',
   'Disposal of reconstituted Botox past its shelf life, expired filler stock, and partially used syringes. When the blue-lidded medicinal waste stream applies, and how to document pharmaceutical waste with correct EWC codes on consignment notes.'),
  (5,
   'Container Selection and Point-of-Use Disposal for Injectable Clinics',
   'Choosing compliant purple- and yellow-lidded containers, positioning them within arm''s reach, eliminating recapping under the Sharps Regulations 2013, and managing two sharps streams side by side in a single treatment room.'),
  (6,
   'Storage, Collection, and Hazardous Waste Documentation',
   'Secure lockable storage away from patient spaces, hazardous waste consignment notes with full written descriptions and EWC codes, the three-year register retention rule, evaluating waste contractors, and handling rejected collections.'),
  (7,
   'Avoiding Cross-Contamination: Keeping Purple and Yellow Streams Separate',
   'Decision rules for every item generated during combined Botox and filler appointments, the most-hazardous-component rule for mixed contamination, an item-by-item guide to the twenty most common injectable waste items, and case studies from real rejected collections.'),
  (8,
   'Training Your Team and Building an Injectable Waste Safety Culture',
   'Structuring a short, memorable training session on the purple versus yellow distinction, point-of-use disposal, and the recapping prohibition. Checking competency, leading by example, and making correct disposal the visible norm in your clinic.'),
  (9,
   'Internal Audit: Monitoring Injectable Waste Compliance',
   'What to check: stream separation, fill levels, container labelling, storage security, and documentation retention. Monthly audit rhythm, a sample injectable waste audit checklist, and a mock EHO inspection walkthrough of the most common failures.'),
  (10,
   'Inspection Readiness and Sustainable Injectable Waste Practices',
   'Pre-inspection checklists, the questions EHOs ask about injectable waste, right-sizing containers, minimising expired stock through inventory management, evaluating reusable container options, and communicating your waste practices to clients as a trust signal.')
) AS m(display_order, title, description)
  ON c.slug = 'safe-waste-protocols-injectable-therapies'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

-- Re-set SEO fields AFTER the course UPDATE above so the auto-populate trigger
-- (which may overwrite seo_title/seo_description on course updates) does not
-- clobber the authored values.
UPDATE courses SET
  seo_title = 'Injectable Waste Protocols | Waste Institute',
  seo_description = 'Master injectable waste protocols. Botox purple-lid cytotoxic bins, filler yellow-lid disposal, consignment notes & EHO inspection readiness. Certified course.',
  seo_keywords = 'injectable therapies waste management course, botox waste disposal training, dermal filler waste protocol, cytotoxic waste aesthetic clinic, purple lid sharps bin botox, yellow lid sharps filler, cytotoxic cytostatic waste aesthetics, pharmaceutical waste aesthetic clinic, botulinum toxin disposal UK, injectable waste segregation, aesthetic clinic hazardous waste consignment, unused filler disposal, what bin do botox needles go in UK, how to dispose of unused dermal filler, cytotoxic waste purple bin aesthetic clinic, botox syringe disposal protocol, injectable pharmaceutical waste segregation'
WHERE slug = 'safe-waste-protocols-injectable-therapies';

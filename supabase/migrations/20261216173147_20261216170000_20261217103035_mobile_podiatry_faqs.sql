/*
# Add "Mobile Podiatry" FAQ category and 10 FAQs (mobile podiatry course)

1. Purpose
   Adds the authored FAQ set for the Mobile Podiatry: Managing Waste Safely on the Go
   course, mirroring the pattern used for the Aesthetic Sharps course FAQs (dedicated
   category, package-provided questions and answers).

2. Changes
   - `faq_categories`: new "Mobile Podiatry" category (slug mobile-podiatry,
     display_order 14), added only if not present.
   - `faqs`: 10 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-10.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Mobile Podiatry', 'mobile-podiatry', 14
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'mobile-podiatry');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'How do mobile podiatrists dispose of sharps?',
   'Mobile podiatrists must use a portable sharps container that is puncture-resistant, leak-proof, with a temporary closure mechanism and secure locking for transport. Dispose of sharps immediately at the point of use—into the portable container. Never recap needles without a safe recapping device. Keep the container on temporary lock between uses. Never leave a sharps container at a patient''s home. Transport it back to your base and dispose of it through your licensed waste carrier.'),
  (2, 'Can I put podiatry waste in a patient''s domestic bin?',
   'Only non-contaminated general waste with permission. The PRFHC states registrants must have permission (verbal or written) from patients to dispose of their waste on-site. Clinical waste (bloodied dressings, contaminated gloves) and sharps must never go in domestic bins. They must be transported back to your base and disposed of through a licensed waste carrier. Non-contaminated general waste—clean packaging, wrappers, non-contaminated paper—may be disposed of in a patient''s domestic refuse with permission.'),
  (3, 'Do I need written authorisation from care homes to dispose of clinical waste on-site?',
   'Yes. The PRFHC states: all registrants must have authorisation in writing from care homes when wishing to dispose of clinical waste on-site. The authorisation should specify which waste streams are permitted (clinical waste, sharps, offensive waste) and which are not. Keep a copy of the written authorisation with your waste records. If a care home does not provide authorisation, you must transport all waste back to your base for disposal.'),
  (4, 'How should I store waste in my vehicle between visits?',
   'Store waste securely in your vehicle: containers should be leak-proof, secured to prevent movement, and separated from clean supplies. Sterile and soiled equipment must be stored separately. Sharps containers must be lockable for transport. Keep waste protected from damage or spillage. A vehicle spillage kit should be carried at all times.'),
  (5, 'What should I do if a sharps container is damaged during transport?',
   'Do not attempt to transfer sharps to another container. Seal the damaged container within a secondary rigid container if possible, label it clearly, and contact your waste contractor for advice. Document the incident and review your container-handling procedures to prevent recurrence.'),
  (6, 'What should I do if a spillage occurs in a patient''s home?',
   'Use your spillage kit: gloves, apron, disinfectant granules or solution, paper towels, scoop and scraper, and waste bags. Prevent access to the area. Apply disinfectant. Pick up congealed material and place in the appropriate waste bag. Clean the area thoroughly with disinfectant solution and dry. Dispose of equipment and PPE correctly. Document the incident and inform the patient.'),
  (7, 'What documentation do I need for mobile podiatry waste?',
   'You need: written authorisation from care homes where you dispose of clinical waste on-site; patient permission records for domiciliary waste disposal; a daily transport log of waste collected; waste transfer notes and consignment notes from your licensed waste carrier. Keep these records available for inspection.'),
  (8, 'What should I do if a care home does not provide authorisation for waste disposal?',
   'If a care home does not provide written authorisation, you must transport all waste back to your base for disposal. Do not dispose of any clinical waste or sharps in the care home''s waste stream without authorisation. Explain to the care home manager that you are required to transport waste back to your base and that you will dispose of it through your licensed waste carrier.'),
  (9, 'How do I manage waste when working in different care homes?',
   'Each care home may have different waste arrangements. Before disposing of waste on-site, obtain written authorisation from the care home manager. The authorisation should specify which waste streams are permitted. If a care home uses different colour codes or containers, follow their protocols. If in doubt, transport waste back to your base.'),
  (10, 'Do I need a licensed waste carrier for mobile podiatry waste?',
   'Yes. Waste collected from patients'' homes and care homes must be transported back to your base and disposed of through a licensed waste carrier. You are not a waste carrier—you are transporting waste from the point of production to your base. Your waste carrier collects from your base on a scheduled basis. You must retain waste transfer notes and make them available for inspection.')
) AS f(display_order, question, answer)
  ON fc.slug = 'mobile-podiatry'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

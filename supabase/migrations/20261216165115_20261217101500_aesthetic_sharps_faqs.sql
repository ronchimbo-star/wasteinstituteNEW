/*
# Add "Aesthetic Sharps" FAQ category and 12 FAQs

1. Purpose
   Adds the authored FAQ set for the Sharps Safety (Aesthetics) course, mirroring
   the pattern used for the Acupuncture course FAQs (dedicated category, verbatim
   user-provided questions and answers).

2. Changes
   - `faq_categories`: new "Aesthetic Sharps" category (slug aesthetic-sharps),
     added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-12.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Aesthetic Sharps', 'aesthetic-sharps', 6
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'aesthetic-sharps');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What colour sharps bin do I use for Botox needles?',
   'Botulinum toxin needles must go into a purple-lidded sharps container. Botulinum toxin is a cytotoxic substance, and HTM 07-01 requires cytotoxic and cytostatic medicine contamination to be segregated into the purple stream. Placing Botox needles in a yellow or orange bin contaminates the entire waste stream and can result in rejected collections and regulatory investigation.'),
  (2, 'What colour sharps bin do I use for dermal filler syringes?',
   'Dermal filler syringes must go into a yellow-lidded sharps container. Every dermal filler, collagen stimulator, or skin booster syringe contains pharmaceutical residue and is classified as medicinal waste requiring incineration. Yellow-lidded containers are for all sharps containing or contaminated with medicinal products and chemicals.'),
  (3, 'Can I recap a needle if I''m careful?',
   'No. The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 prohibit recapping unless a risk assessment has demonstrated it to be necessary and a safe device is used. In aesthetic practice, there is almost never a legitimate reason to recap. The sharps bin should be within arm''s reach at the point of use so the needle goes straight from the client''s skin into the bin with no recapping and no walking.'),
  (4, 'What should I do if I get a needlestick injury?',
   'Immediately encourage the wound to bleed gently under running water, wash with soap and water for two minutes without scrubbing, do not suck the wound, dry and cover with a waterproof dressing. Seek urgent medical advice because time-sensitive preventive treatment may be available. Report the incident to your employer or clinic lead and document it in your accident book. A RIDDOR report is required if the needle is known to contain blood contaminated with a bloodborne virus.'),
  (5, 'When should I change a sharps container?',
   'Change the container when it reaches the manufacturer''s fill line — typically around three-quarters full. Never wait until the container is completely full or difficult to close. Overfilled containers are a common cause of injury because needles can protrude through the aperture. The container should be sealed, labelled with the clinic name and date, and stored securely until collection.'),
  (6, 'Do I need a licensed waste carrier for sharps from my aesthetic clinic?',
   'Yes. Sharps waste is hazardous waste and must be transported by a registered waste carrier. You must retain hazardous waste consignment notes for every transfer, tracking waste from producer through collection to disposal. Records must be maintained for the mandatory three-year period. An annual waste transfer note is also required for any non-hazardous waste.'),
  (7, 'How do I store sharps containers safely in a small clinic?',
   'Sealed sharps containers must be stored in a secure, lockable area away from patient spaces. They should never be accessible to patients or visitors. For small clinics with limited space, consider a locked cabinet in a staff-only area or a secure storage bin that can be locked. Hand hygiene stations at storage areas are recommended. Containers should be stored upright and never allowed to overflow.'),
  (8, 'Is a needle used to draw up saline a "medicinal" sharp?',
   'If the needle has been used to draw up or administer a medicinal product — including saline used as a diluent for botulinum toxin or filler — it is contaminated with a pharmaceutical product and should go into the yellow-lidded stream. If the needle contacted botulinum toxin or its diluent, it belongs in the purple stream. The key question is whether the sharp has come into contact with a medicine or chemical. If the needle is used only for a blood draw (phlebotomy) without pharmaceutical contact, orange is appropriate.'),
  (9, 'What documentation do I need for sharps compliance?',
   'You need: hazardous waste consignment notes for every sharps collection (retained for three years); an annual waste transfer note for non-hazardous waste; a written sharps policy; training records for all staff who handle sharps; and incident records for any needlestick injuries or sharps-related accidents. Environmental Health Officers increasingly expect to see these documents during inspection.'),
  (10, 'Do I need to report a needlestick injury under RIDDOR?',
   'A RIDDOR report is required when a sharps injury involves a needle known to contain blood contaminated with a bloodborne virus (hepatitis B, hepatitis C, or HIV). Not every sharps injury is reportable. You should assess the circumstances and outcome against HSE''s current RIDDOR guidance. Regardless of RIDDOR reporting, all sharps injuries should be documented in your accident book and reviewed to prevent recurrence.'),
  (11, 'Can I use reusable sharps containers in my aesthetic clinic?',
   'Reusable sharps containers are used in some healthcare settings and are manufactured to BS EN ISO 23907-2. Whether they are feasible for your practice depends on your waste contractor''s offerings and your clinic''s workflow. Reusable containers require protocols for safe use and reprocessing. For most small aesthetic clinics, single-use containers are simpler and more practical, but you should discuss options with your waste contractor.'),
  (12, 'What should I do if a sharps container is damaged or overfilled?',
   'Do not attempt to transfer sharps to another container. Seal the damaged container within a secondary rigid container if possible, label it clearly, and contact your waste contractor for advice. For overfilled containers, do not press down the contents or attempt to retrieve items. Close the container using the temporary closure mechanism if possible, place it in a secondary container, and arrange collection. Document the incident and review your fill-level monitoring procedures to prevent recurrence.')
) AS f(display_order, question, answer)
  ON fc.slug = 'aesthetic-sharps'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

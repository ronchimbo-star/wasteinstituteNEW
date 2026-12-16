/*
# Add "Injectable Waste" FAQ category and 12 FAQs

1. Purpose
   Adds the authored FAQ set for the "Safe Waste Protocols for Injectable
   Therapies" course, mirroring the pattern used for the Acupuncture and
   Aesthetic Sharps course FAQs (dedicated category, package-supplied questions
   and answers). [citation:N] markers present in the source package are omitted.

2. Changes
   - `faq_categories`: new "Injectable Waste" category (slug injectable-waste),
     display_order 7, added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-12.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Injectable Waste', 'injectable-waste', 7
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'injectable-waste');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What colour bin do Botox needles go in?',
   'Botulinum toxin needles must go into a purple-lidded sharps container. Botulinum toxin is classified as a cytotoxic/cytostatic substance under HTM 07-01, and all waste contaminated with cytotoxic medicines must be segregated into the purple stream destined for incineration. Placing Botox needles in a yellow or orange bin contaminates the entire waste stream and can result in rejected collections and regulatory investigation.'),
  (2, 'What colour bin do dermal filler syringes go in?',
   'Dermal filler syringes must go into a yellow-lidded sharps container. Dermal fillers, collagen stimulators, and skin boosters contain pharmaceutical residues that are classified as medicinal waste (not cytotoxic) and require yellow-lidded containers. Yellow-lidded containers are for waste contaminated with medicinal products that are not cytotoxic or cytostatic.'),
  (3, 'What happens if I put a Botox needle in the yellow bin by mistake?',
   'Failure to segregate cytotoxic medicines from other medicinal waste means the entire medicinal waste stream must be classified as hazardous. A single Botox needle in a yellow bin can result in the entire yellow stream being reclassified as cytotoxic waste. This may cause your waste contractor to reject the collection, require re-classification, and potentially trigger a regulatory investigation. You should have clear labelling, staff training, and regular audits to prevent this.'),
  (4, 'How do I dispose of unused or expired Botox vials?',
   'Unused or expired botulinum toxin vials are cytotoxic waste and must be disposed of in a purple-lidded container. Once reconstituted, Botox has a limited shelf life. If not used within the appropriate timeframe, the remaining product should be sealed in a purple-lidded sharps container for incineration. Do not pour it down the sink or place it in general waste.'),
  (5, 'Can I put filler and Botox waste in the same container?',
   'No. Botox-contaminated waste (purple stream) and filler-contaminated waste (yellow stream) must be kept separate. If a single item is contaminated with both — for example, a glove used during a combined appointment — it must be treated as cytotoxic waste and disposed of in the purple stream, because the most hazardous component determines the disposal route. Mixing streams contaminates the entire waste stream.'),
  (6, 'What documentation do I need for injectable waste disposal?',
   'You need hazardous waste consignment notes for every transfer of hazardous waste, including a full written description of the waste with correct EWC code, segregation method, and quantities. You must keep records (known as a register) for three years at the premises that produced or stored the waste. The register must include consignment notes and consignee returns. You should also keep training records and incident records.'),
  (7, 'How long must I keep hazardous waste consignment notes?',
   'You must keep records for three years at the premises that produced or stored the waste. The register must be kept chronologically and must include consignment notes and consignee returns. The Hazardous Waste (England and Wales) Regulations 2005 require producers and holders to preserve records for three years after the date on which the waste is transferred to another person.'),
  (8, 'What is the difference between cytotoxic and medicinal waste in aesthetic practice?',
   'Cytotoxic/cytostatic waste includes botulinum toxin and anything contaminated with it. This requires purple-lidded containers and incineration. Medicinal waste includes dermal fillers, collagen stimulators, and skin boosters — pharmaceutical products that are not cytotoxic. This requires yellow-lidded containers. The distinction determines which container you use and which disposal route your waste follows.'),
  (9, 'Can I use a reusable sharps container for injectable waste?',
   'Reusable sharps containers are used in some healthcare settings and are manufactured to BS EN ISO 23907-2. Whether they are feasible for your injectable clinic depends on your waste contractor''s offerings and your clinic''s workflow. For most small aesthetic clinics, single-use containers are simpler and more practical. You should discuss options with your waste contractor and ensure any reusable containers meet the appropriate standards for cytotoxic and medicinal waste.'),
  (10, 'What should I do if my waste collection is rejected?',
   'If your collection is rejected, contact your waste contractor to understand the reason. Common reasons include cross-contamination between purple and yellow streams, overfilled containers, incorrect labelling, or missing consignment notes. You will need to correct the issue — which may involve re-classifying the waste, re-packaging it, or providing additional documentation — before collection can proceed. Document the incident and review your procedures to prevent recurrence.'),
  (11, 'Do I need to report injectable waste incidents to the Environment Agency?',
   'You must report incidents that cause or may cause pollution or harm to human health. This includes significant spills or leaks of cytotoxic or medicinal waste. For routine waste management, you must comply with your Duty of Care and maintain the required documentation. If in doubt, contact the Environment Agency for advice. The Hazardous Waste Regulations require producers to keep records and make them available for inspection.'),
  (12, 'How should I store injectable waste containers before collection?',
   'Sealed containers must be stored in a secure, lockable area away from patient spaces. Containers must never overflow. Bags should be appropriately labelled or tagged and must not be more than two-thirds full. Hand hygiene stations at storage areas are recommended. Store containers upright and ensure they are clearly labelled with the clinic name, date, and waste type.')
) AS f(display_order, question, answer)
  ON fc.slug = 'injectable-waste'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

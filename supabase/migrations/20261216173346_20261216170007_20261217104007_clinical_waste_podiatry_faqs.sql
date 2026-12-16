/*
# Add "Podiatry Waste" FAQ category and 12 FAQs

1. Purpose
   Adds the authored FAQ set for the "Clinical Waste Management for Podiatry
   Practitioners" course, mirroring the pattern used for prior course FAQs
   (dedicated category, authored questions and answers).

2. Changes
   - `faq_categories`: new "Podiatry Waste" category (slug podiatry-waste,
     display_order 15), added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-12.
   - display_order 15 is reserved for this course; other concurrent categories use
     their own reserved orders.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Podiatry Waste', 'podiatry-waste', 15
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'podiatry-waste');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What bin do podiatry nail clippings go in?',
   'It depends on the patient''s infection status. Nail clippings from patients with no confirmed or suspected infection are offensive waste and go in the tiger bag (yellow with black stripes). Nail clippings from patients with a confirmed or suspected infection are clinical waste and go in the orange bag. The Institute of Chiropodists and Podiatrists guidance states that all infectious human tissue should be placed in waste sacks for safe disposal, while non-infectious waste may be placed in normal household refuse — read alongside HTM 07-01, which specifies tiger bags for offensive waste.'),
  (2, 'What sharps container do I use for scalpel blades in podiatry?',
   'Scalpel blades must go in a rigid, puncture-resistant sharps container. Orange-lidded sharps containers are for infectious waste not contaminated with chemicals or medicines. Sharps containers must be correctly and securely assembled, not stored on the floor, and labels must be completed fully on assembly including date and source. Dispose of the container when it is no more than three-quarters full, and never use a container for more than three months.'),
  (3, 'How do mobile podiatrists dispose of waste?',
   'Mobile podiatrists must follow specific protocols. Professional registers require authorisation in writing from care homes when disposing of clinical waste on-site, and permission (verbal or written) from patients when disposing of waste at their home. You need a portable sharps container that is lockable for transportation. Sharps containers used at multiple sites should never be left at a patient''s home. Used sharps are discarded immediately into the portable container, which is then removed from the patient''s premises.'),
  (4, 'Can I put podiatry waste in a patient''s domestic bin?',
   'Only with permission and only for non-contaminated waste. Professional registers require permission (verbal or written) from patients to dispose of waste on-site. Clinical waste and sharps must never be placed in domestic bins — they must be transported back to your base and disposed of through a licensed waste carrier. Non-contaminated general waste (clean packaging, wrappers) may be disposed of in a patient''s domestic refuse with permission.'),
  (5, 'What is the difference between orange and tiger bags in podiatry?',
   'Orange bags are for infectious clinical waste — waste from patients confirmed or suspected to have an infection, or waste that may be infectious. Tiger bags (yellow with black stripes) are for offensive waste — waste from patients with no confirmed or suspected infection, which may be contaminated with body fluids. Using an orange bag for offensive waste wastes money. Using a tiger bag for infectious waste is a compliance failure.'),
  (6, 'How full should a sharps container be before I change it?',
   'Dispose of the container when it is no more than three-quarters full, shown by a fill line on each container. Ensure secure closure and locking, and ensure the label is fully completed. Avoid prolonged use of sharps containers — maximum period of use three months, even if not full. Overfilling increases the risk of sharps injuries and spillages.'),
  (7, 'Do I need a licensed waste carrier for my podiatry practice?',
   'Yes. Waste must be transferred to an authorised waste contractor for transport to an authorised waste disposal site, and you must retain copies of the waste documentation. Professional registers recommend all registrants have appropriate clinical waste and sharps removal services in place when clinically based.'),
  (8, 'What documentation must I keep for waste collection?',
   'You must retain copies of your waste documentation. Waste bags should be labelled with the address and date prior to collection by the waste contractor to ensure traceability if an incident occurs. Hazardous waste consignment notes must be retained for three years. You should also keep records of sharps container collection and any incident reports.'),
  (9, 'How should clinical waste be stored before collection?',
   'Waste must be stored safely and in a secure place away from areas of public access within the premises, and there should be no build-up of waste receptacles. Sharps containers must be stored in a safe, designated, secure area — in a locked area — and should never be placed in corridors or areas with access to the general public unless a specific risk assessment identifies the need.'),
  (10, 'What should I do if I get a needlestick injury?',
   'Immediately encourage the wound to bleed gently under running water, wash with soap and water, do not suck the wound, dry and cover with a waterproof dressing. Seek urgent medical advice. Report the incident and document it in your accident book. Review your sharps handling procedures to prevent recurrence. The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 outline the regulatory requirements for safe sharps disposal.'),
  (11, 'Do I need written procedures for waste disposal in my podiatry practice?',
   'Yes. HTM 07-01 and professional standards expect practices to have documented waste arrangements. A written waste policy demonstrates compliance and ensures all staff know what to do. It should cover segregation, container selection, storage, collection, and incident response. The Institute of Chiropodists and Podiatrists Minimum Standards require waste collection and disposal facilities to include sharps disposal.'),
  (12, 'Can I put non-contaminated packaging in the clinical waste bag?',
   'No. Non-contaminated packaging, wrappers, and general rubbish should go in the black bag (general waste). Placing them in clinical waste bags wastes money and increases unnecessary incineration. Only items that have come into contact with blood, bodily fluids, or medicines require clinical waste disposal.')
) AS f(display_order, question, answer)
  ON fc.slug = 'podiatry-waste'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

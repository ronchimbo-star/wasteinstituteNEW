/*
# Add "Tattoo Studio Waste" FAQ category and 12 FAQs

1. Purpose
   Adds the authored FAQ set for the Best Practice Tattoo Studio Clinical Waste Setup
   course, mirroring the pattern used for the Aesthetic Sharps course FAQs (dedicated
   category, verbatim package questions and answers).

2. Changes
   - `faq_categories`: new "Tattoo Studio Waste" category (slug tattoo-studio-waste,
     display_order 9), added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - Questions and answers are taken from the course package
     (best-practice-tattoo-studio-clinical-waste-setup.json) without [citation:N] markers.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Tattoo Studio Waste', 'tattoo-studio-waste', 9
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'tattoo-studio-waste');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What bin do tattoo needles go in?',
   'Tattoo needles must go in a rigid, puncture-resistant sharps container. Byelaws require needles to be placed after use in separate, covered, leak-proof boxes designed for the purpose. Never place needles in general rubbish bags or recycling bins. They should always go into a sharps bin — a puncture-resistant, sealed container designed specifically for used needles. Sharps containers should conform to BS7320:1990 and be changed when they reach the manufacturer''s fill line to prevent overfilling risks.'),
  (2, 'What happens to leftover tattoo ink?',
   'Leftover tattoo ink that has been poured into caps or come into contact with equipment is considered clinical waste. It needs to be treated with the same care as sharps and contaminated items. Waste ink should be collected in a designated clinical waste container and disposed of through a licensed waste provider. Once opened, any unused ink that cannot be stored hygienically should be treated as waste and disposed of in line with clinical waste rules.'),
  (3, 'Can I put contaminated gloves and wipes in general waste?',
   'No. Gloves, wipes, cotton pads, and paper towels that have come into contact with blood or ink are classified as clinical/infectious waste and must be kept separate from general refuse. They go in yellow clinical waste bags. Mixing them with household or business waste breaks UK waste regulations and puts cleaners, waste handlers, and the public at risk.'),
  (4, 'What do the tattoo byelaws say about waste receptacles?',
   'Local authority byelaws for tattooing require that all waste material arising from treatment is placed in suitable covered receptacles, which are washable and leak-proof, or use a leak-proof liner bag. The receptacles must be emptied, or the bags changed, at least once every working day, or more frequently as necessary. Where liners are not used, the receptacles must then be cleaned.'),
  (5, 'How should clinical waste be stored before collection?',
   'Clinical waste sacks removed from holding containers must be stored in a locked, secure, easily cleansable area while awaiting collection by a registered waste carrier. There must be a biohazard sign clearly displayed on the door of the storage area. Sharps containers must be stored above floor level and safely out of reach of children and visitors. Storage areas should be checked daily to ensure they are secure, clean, and organised.'),
  (6, 'Do I need a licensed waste carrier for my tattoo studio?',
   'Yes. Group A and B clinical waste must be transported by a registered waste carrier. Registration is covered by the Controlled Waste (Registration of Carriers and Seizure of Vehicles) Regulations 1991, and it is the duty of the licensee to ensure they appoint a suitable carrier. You must verify that your carrier is registered and that their registration is current.'),
  (7, 'What documentation must I keep for waste collection?',
   'The waste carrier must provide a waste transfer note which identifies the type of waste, type of container, quantity, time and place of transfer, and the name and address of the transferor and transferee. Transfer notes must be held on the premises for a period of two years and be available for inspection by authorised officers. You should also keep records of sharps container collection and any incident reports.'),
  (8, 'How full should a sharps container be before I change it?',
   'Some local authority guidance recommends changing sharps containers as early as one-quarter full to prevent overfilling risks, while other guidance recommends changing containers when they reach the manufacturer''s fill line. The practical rule is: never wait until the container is completely full or difficult to close. Overfilling increases the risk of sharps injuries and spillages.'),
  (9, 'What is the difference between clinical waste and offensive waste in a tattoo studio?',
   'Clinical waste includes any waste contaminated with blood or bodily fluids — used needles, bloodied gloves, contaminated wipes, and leftover ink. Offensive waste is non-infectious waste that may cause offence due to appearance or odour. In a tattoo studio, most contaminated consumables are clinical waste because they have contacted blood or ink. General waste includes non-contaminated items like needle wrappers and clean packaging.'),
  (10, 'Can I store clinical waste in my studio overnight?',
   'Yes, but it must be stored correctly. Clinical waste sacks must be stored in a locked, secure, easily cleansable area while awaiting collection. There must be a biohazard sign on the door. Receptacles must be emptied at least once every working day. If your collection is weekly, you need secure storage that complies with byelaws and prevents access by unauthorised persons.'),
  (11, 'What should I do if a sharps container is damaged or overfilled?',
   'Do not attempt to transfer sharps to another container. Seal the damaged container within a secondary rigid container if possible, label it clearly, and contact your waste contractor for advice. For overfilled containers, do not press down the contents or attempt to retrieve items. Close the container using the temporary closure mechanism if possible, place it in a secondary container, and arrange collection. Document the incident and review your fill-level monitoring procedures.'),
  (12, 'Do I need written instructions for waste disposal in my studio?',
   'Yes. Local authority inspection checklists ask whether the operator has written instructions on the safe disposal of waste, and HSE guidance for tattooing states: "Write down your procedures for dealing with clinical waste". A written waste policy demonstrates compliance and ensures all staff know what to do. It should cover segregation, container selection, storage, collection, and incident response.')
) AS f(display_order, question, answer)
  ON fc.slug = 'tattoo-studio-waste'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );
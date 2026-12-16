/*
# Add "Single-Use Equipment" FAQ category and 12 FAQs

1. Purpose
   Adds the authored FAQ set for the "Single-Use Equipment Safety for Tattoo &
   Piercing" course, mirroring the pattern used for the Aesthetic Sharps course
   FAQs (dedicated category, questions and answers from the course package, with
   [citation:N] markers stripped from display text).

2. Changes
   - `faq_categories`: new "Single-Use Equipment" category (slug
     single-use-equipment), added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order follows the source document order 1-12.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Single-Use Equipment', 'single-use-equipment', 10
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'single-use-equipment');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What bin do tattoo needles and cartridges go in?',
   'Tattoo needles and cartridges must go in a rigid, puncture-resistant sharps container. They should never go in general rubbish bags or recycling bins. Tattoo needles typically go in orange-lidded sharps bins, or yellow if contaminated with medicines. Byelaws require needles to be placed after use in separate, covered, leak-proof boxes designed for the purpose, kept out of reach of clients and the general public.'),
  (2, 'What happens to leftover tattoo ink and ink caps?',
   'Leftover tattoo ink that has been poured into caps or come into contact with equipment is considered clinical waste. Waste ink should be collected in a designated clinical waste container and disposed of through a licensed waste provider. Ink caps must be disposed of safely after use — they may have come into contact with blood or bodily fluids, so the safest option is to dispose of them with other infectious waste in a clinical waste bag. Byelaws require ink containers to be used for only one client and disposed of with any unused ink at the end of each treatment.'),
  (3, 'Are tattoo barrier films and machine covers clinical waste?',
   'Yes, if they have been used during a treatment. Plastic film wrap used to cover tattoo machines and clip cords must be renewed between clients and disposed of appropriately. Barrier film that covered work surfaces or equipment during a session has been in contact with the treatment area and may carry blood or ink — it is clinical waste. Barrier film that was never used is general waste.'),
  (4, 'Can I put contaminated gloves and wipes in general waste?',
   'No. Gloves, wipes, cotton pads, and paper towels that have come into contact with blood or ink are classified as clinical/infectious waste and must be kept separate from general refuse. The HSE is clear: blood contamination means swabs, gloves, and similar items are clinical waste and must go in a clinical waste container. They go in clinical waste bags, not general waste.'),
  (5, 'Can needle wrappers go in the clinical waste bag?',
   'No. Needle wrappers that have not been contaminated with blood, bodily fluids, or ink are general waste. Placing them in clinical waste bags wastes money and increases unnecessary incineration. HSE guidance for tattooing states: dispose of empty containers and clinical wastes safely. A needle wrapper is an empty container — it goes in general waste, provided it has not been contaminated.'),
  (6, 'How full should a sharps container be before I change it?',
   'Sharps containers should only be used until around one-quarter full to prevent overfilling risks, according to some local authority guidance. Other guidance recommends changing containers when they reach the manufacturer''s fill line. The practical rule is: never wait until the container is completely full or difficult to close. Overfilling increases the risk of sharps injuries and spillages.'),
  (7, 'Do I need a licensed waste carrier for my tattoo studio''s clinical waste?',
   'Yes. Clinical waste must be transported by a registered waste carrier. Registration is covered by the Controlled Waste (Registration of Carriers and Seizure of Vehicles) Regulations 1991, and it is the duty of the waste producer to ensure they appoint a suitable carrier. You must verify that your carrier is registered and that their registration is current.'),
  (8, 'What documentation must I keep for waste collection?',
   'The waste carrier must provide a waste transfer note which identifies the type of waste, type of container, quantity, time and place of transfer, and the name and address of the transferor and transferee. Transfer notes must be held on the premises for a period of two years and be available for inspection by authorised officers. You should also keep records of sharps container collection and any incident reports.'),
  (9, 'Can I reuse ink caps or leftover ink?',
   'No. Byelaws require that any container used to hold pigment or ink is used for only one client and disposed of together with any unused pigment or ink at the end of each treatment. Once ink has been poured into a cap, it should be treated as single-use for infection control reasons. Leftover ink cannot be stored for reuse — it must be disposed of with the cap.'),
  (10, 'How should clinical waste be stored before collection?',
   'Clinical waste sacks removed from holding containers must be stored in a locked, secure, easily cleansable area while awaiting collection by a registered waste carrier. There must be a biohazard sign clearly displayed on the door of the storage area. Sharps containers must be stored above floor level and safely out of reach of children and visitors.'),
  (11, 'What should I do if I''m not sure which bin an item goes in?',
   'Use the decision framework: Is it a sharp? (If yes, sharps container.) Is it contaminated with blood or ink? (If no, general waste.) Has it contacted a medicine or pharmaceutical? (If yes, yellow or purple stream depending on type.) If you are still unsure, ask your waste contractor or check the HTM 07-01 guidance. When in doubt, do not guess — ask.'),
  (12, 'Do I need written procedures for single-use equipment waste?',
   'Yes. HSE guidance for tattooing states: write down your procedures for dealing with clinical waste. A written waste policy demonstrates compliance and ensures all staff know what to do. It should cover segregation, container selection, storage, collection, and incident response. Local authority inspection checklists increasingly ask whether the operator has written instructions on safe disposal of waste.')
) AS f(display_order, question, answer)
  ON fc.slug = 'single-use-equipment'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

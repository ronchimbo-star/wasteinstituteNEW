/*
# Add "Waste Segregation" FAQ category and 12 FAQs

1. Purpose
   Adds the authored FAQ set for the "What Bin Does It Go In?" course, mirroring
   the pattern used for the other course FAQ sets (dedicated category,
   package-supplied questions and answers). [citation:N] markers present in the
   source package are omitted.

2. Changes
   - `faq_categories`: new "Waste Segregation" category (slug
     waste-segregation-guide), display_order 8, added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-12.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Waste Segregation', 'waste-segregation-guide', 8
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'waste-segregation-guide');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What bin do gloves go in at a beauty salon?',
   'It depends on contamination and infection status. If the gloves are contaminated with blood or bodily fluids from a client known to have an infection, they go in the orange bag (infectious clinical waste). If they are contaminated with bodily fluids but the client is not known to have an infection, they go in the tiger bag (offensive hygiene waste). If they are not contaminated with bodily fluids at all, they go in the black bag (general waste).'),
  (2, 'Can I put cotton pads in general waste?',
   'Only if they are not contaminated with blood, bodily fluids, or medicines. Dry, unused cotton pads can go in the black bag. Cotton pads used to remove makeup or clean skin before a non-invasive treatment (without blood) may go in the tiger bag if contaminated with bodily fluids, or the black bag if not. Bloodied cotton pads from a client not known to have an infection go in the tiger bag; from a client known to have an infection, they go in the orange bag.'),
  (3, 'What colour bag is for offensive waste?',
   'Offensive/hygiene waste goes in a tiger bag — a yellow bag with black stripes. Tiger bags are for waste that is not infectious but may cause offence due to its appearance, odour, or wetness. This includes non-infectious PPE, wipes, dressings, and sanitary waste.'),
  (4, 'What bin do needles go in at a salon?',
   'Needles must go in a rigid, puncture-resistant sharps container — never in a bag. The colour of the container depends on what the needle is contaminated with. Yellow-lidded sharps containers are for needles contaminated with non-cytotoxic medicines (e.g., dermal filler). Purple-lidded containers are for needles contaminated with cytotoxic/cytostatic medicines (e.g., Botox). Orange-lidded containers are for needles not contaminated with medicines (e.g., phlebotomy).'),
  (5, 'Can I put a bloodied wipe in the general waste?',
   'No. Any item contaminated with blood or bodily fluids is not general waste. If the client is not known to have an infection, it goes in the tiger bag (offensive waste). If the client is known to have an infection, it goes in the orange bag (infectious clinical waste). Only items that have not come into contact with blood or bodily fluids can go in the black bag.'),
  (6, 'What is the difference between an orange bag and a tiger bag?',
   'Orange bags are for infectious clinical waste — waste from clients known or suspected to have an infection, or waste that may be infectious. Tiger bags (yellow with black stripes) are for offensive/hygiene waste — waste from clients not known to have an infection, which is not infectious but may cause offence due to appearance, odour, or wetness. Using an orange bag for offensive waste wastes money. Using a tiger bag for infectious waste is a compliance failure.'),
  (7, 'Where do I dispose of waxing strips?',
   'Waxing strips contain identifiable human waste but can be classified as offensive waste in most instances, unless the client is known to carry an infectious disease. If the client is known to have an infection, the waxing strips become clinical waste and require handling as infectious waste (orange bag). If not, they can go in the tiger bag (offensive waste) or, in small quantities, the black bag — confirm your waste contractor''s threshold before relying on this.'),
  (8, 'How full should a sharps container be before I change it?',
   'Sharps containers must not be filled above the mark indicating they are full. Some guidance recommends changing containers when they are one-quarter full to prevent overfilling risks. The practical rule is: never wait until the container is completely full or difficult to close. Overfilling increases the risk of sharps injuries and spillages.'),
  (9, 'Can I put needle wrappers in the clinical waste bag?',
   'No. Needle wrappers that have not been contaminated with blood, bodily fluids, or medicines are general waste and should go in the black bag. Placing them in clinical waste bags wastes money and increases unnecessary incineration. Industry guidance for similar settings states that non-contaminated waste, including needle wrappings, can be disposed of as commercial or domestic waste, provided it is carefully double-bagged daily — confirm your own contractor''s position in writing.'),
  (10, 'What should I do if I''m not sure which bin an item goes in?',
   'Use the decision framework: Is it a sharp? (If yes, sharps container — colour depends on contamination.) Is it contaminated with blood or bodily fluids? (If no, black bag.) Is the client known to have an infection? (If yes, orange bag. If no, tiger bag.) Is it contaminated with a medicine? (If yes, yellow or purple stream depending on cytotoxicity.) If you are still unsure, ask your waste contractor or check the HTM 07-01 guidance. When in doubt, do not guess — ask.'),
  (11, 'Do I need a licensed waste carrier for my salon''s clinical waste?',
   'Yes. Clinical waste must be transported by a registered waste carrier. You must retain waste transfer notes and consignment notes and make them available for inspection. The course module on storage and collection covers the documentation requirements in detail.'),
  (12, 'How do I train my staff on waste segregation?',
   'Deliver a short, practical training session covering: the colour-code system, the decision framework for common items, and the specific bins used in your salon. Use visual aids (a colour-code chart), hands-on demonstrations (sorting common items into bins), and scenario-based discussions. Check understanding by asking staff to sort items and observing their practice. Display a quick-reference guide at each waste station. The final module includes a downloadable training template.')
) AS f(display_order, question, answer)
  ON fc.slug = 'waste-segregation-guide'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

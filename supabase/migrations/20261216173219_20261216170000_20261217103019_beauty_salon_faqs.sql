/*
# Add "Beauty Salon Waste" FAQ category and 12 FAQs (beauty professionals course)

1. Purpose
   Adds the authored FAQ set for the Clinical Waste Management for Beauty
   Professionals course, mirroring the pattern used for the Aesthetic Sharps course
   FAQs (dedicated category, package-provided questions and answers).

2. Changes
   - `faq_categories`: new "Beauty Salon Waste" category (slug beauty-salon-waste,
     display_order 12), added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-12.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Beauty Salon Waste', 'beauty-salon-waste', 12
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'beauty-salon-waste');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What bin do gloves go in at a beauty salon?',
   'It depends on contamination and infection status. If the gloves are contaminated with blood or bodily fluids from a client known to have an infection, they go in the orange bag (infectious clinical waste). If they are contaminated with bodily fluids but the client is not known to have an infection, they go in the tiger bag (offensive waste) or, in small quantities under 7kg, general waste. If they are not contaminated with bodily fluids at all, they go in the black bag (general waste).'),
  (2, 'Can I put cotton pads in general waste?',
   'Only if they are not contaminated with blood, bodily fluids, or chemicals. Dry, unused cotton pads can go in the black bag. Cotton pads contaminated with bodily fluids from a client not known to have an infection may go in the tiger bag (if 7kg or more) or general waste (if under 7kg). Cotton wool that has come into contact with nail liquids must be disposed of in a suitably covered receptacle. Bloodied cotton pads from a client known to have an infection go in the orange bag.'),
  (3, 'What colour bag is for offensive waste?',
   'Offensive/hygiene waste goes in a tiger bag—a yellow bag with black stripes. Tiger bags are for waste that is not infectious but may cause offence due to its appearance, odour, or wetness. This includes non-infectious PPE, wipes, dressings, and sanitary waste. Where offensive waste is generated in quantities of 7kg or more in any one collection period, it must be placed into a tiger bag. Where generated in small quantities (under 7kg), it can be placed in general waste.'),
  (4, 'What bin do needles go in at a beauty salon?',
   'Needles must go in a rigid, puncture-resistant sharps container compliant with BS 7320 and UN 3291—never in a bag. The colour of the container depends on what the needle is contaminated with. Orange-lidded sharps containers are for infectious waste not contaminated with medicines. Yellow-lidded containers are for infectious waste contaminated with medicines (not cytotoxic)—dermal filler needles. Purple-lidded containers are for cytotoxic/cytostatic waste—Botox needles.'),
  (5, 'Can I put a bloodied wipe in the general waste?',
   'No. Any item contaminated with blood or bodily fluids is not general waste. If the client is not known to have an infection, it goes in the tiger bag (offensive waste) if generated in quantities of 7kg or more, or general waste if under 7kg. If the client is known to have an infection, it goes in the orange bag (infectious clinical waste). Only items that have not come into contact with blood or bodily fluids can go in the black bag.'),
  (6, 'Where do I dispose of waxing strips?',
   'Waxing strips are classified as offensive waste. Greenwich Council specifies that used gloves, aprons, swabs, small dressings, and cotton wool contaminated with bodily fluid arising from special treatments is considered offensive waste. Where generated in quantity (7kg or more in any one collection period), they must be placed into a tiger bag. Where generated in small quantities (under 7kg), they can be placed in general waste bags.'),
  (7, 'How full should a sharps container be before I change it?',
   'Sharps containers should never be filled above the fill line. Bags and bins should only be filled to three-quarters full. Overfilling increases the risk of sharps injuries and spillages. The practical rule is: never wait until the container is completely full or difficult to close. Change the container when it reaches the fill line or three-quarters full, whichever comes first.'),
  (8, 'Do I need a licensed waste carrier for my salon''s clinical waste?',
   'Yes. Clinical waste must be collected by a licensed waste carrier. You must check with the Environment Agency that your contractor is licensed to carry and dispose of the types of waste you are producing. If you give your waste to anyone who is not licensed, you are committing an offence and can be prosecuted. You must retain waste transfer notes and make them available for inspection.'),
  (9, 'What documentation must I keep for waste collection?',
   'You must use waste transfer notes when waste leaves your site, or a ''season ticket'' WTN from your waste company. Waste transfer notes must show where the waste was disposed of, how much there was, when it was tipped, and what type of waste it was. If you dispose of your own waste, you must keep all receipts and tipping notes for at least two years. Ealing Council requires evidence of trade waste contracts, waste carrier licences, and waste transfer notes to be available at the premises for inspection at all reasonable times.'),
  (10, 'Can I put needle wrappers in the clinical waste bag?',
   'No. Needle wrappers that have not been contaminated with blood, bodily fluids, or medicines are general waste and should go in the black bag. Placing them in clinical waste bags wastes money and increases unnecessary incineration. Only items that have come into contact with blood or bodily fluids require clinical waste disposal.'),
  (11, 'What should I do if I''m not sure which bin an item goes in?',
   'Use the decision framework: Is it a sharp? (If yes, sharps container—colour depends on contamination.) Is it contaminated with blood or bodily fluids? (If no, general waste.) Is the client known to have an infection? (If yes, orange bag. If no, tiger bag if 7kg or more, general waste if under 7kg.) Has it contacted a medicine? (If yes, yellow or purple stream depending on cytotoxicity.) If you are still unsure, ask your waste contractor or check the HTM 07-01 guidance.'),
  (12, 'Do I need written procedures for waste disposal in my salon?',
   'Yes. Local authority byelaws and inspection frameworks expect premises to have documented waste arrangements. A written waste policy demonstrates compliance and ensures all staff know what to do. It should cover segregation, container selection, storage, collection, and incident response. Environmental Health Officers increasingly ask to see these documents during inspection.')
) AS f(display_order, question, answer)
  ON fc.slug = 'beauty-salon-waste'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

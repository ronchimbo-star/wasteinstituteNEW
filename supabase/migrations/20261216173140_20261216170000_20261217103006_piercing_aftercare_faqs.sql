/*
# Add "Piercing Aftercare" FAQ category and 12 FAQs (piercing aftercare course)

1. Purpose
   Adds the authored FAQ set for the Cleaning & Disinfection Protocols for Piercing
   Aftercare course, mirroring the pattern used for the Aesthetic Sharps course FAQs
   (dedicated category, package-provided questions and answers).

2. Changes
   - `faq_categories`: new "Piercing Aftercare" category (slug piercing-aftercare,
     display_order 11), added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-12.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Piercing Aftercare', 'piercing-aftercare', 11
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'piercing-aftercare');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What bin do piercing gloves go in?',
   'It depends on contamination. Gloves worn during a piercing procedure that have contacted blood or bodily fluids are clinical waste and must go in the clinical waste bag. Gloves worn for non-contaminated tasks (answering the phone, handling clean packaging) are general waste. Byelaws require all waste materials arising from treatment to be handled and disposed of as clinical waste.'),
  (2, 'What happens to aftercare cotton buds and wipes?',
   'Cotton buds and wipes used to clean a piercing site or apply aftercare that have contacted blood or bodily fluids are clinical waste. They must go in the clinical waste bag, not general waste. Byelaws require all waste materials arising from treatment to be handled and disposed of as clinical waste. Only unused, non-contaminated cotton buds and wipes can go in general waste.'),
  (3, 'How often should I clean the treatment couch?',
   'The couch must be wiped down between every client and thoroughly cleaned at the end of each working day. Byelaws require tables, couches, and seats used by clients to have a smooth impervious surface disinfected immediately after use and at the end of each working day. A disposable paper sheet must be used and changed for each client. Between clients, wipe with hot, soapy water and dry thoroughly.'),
  (4, 'What is the difference between cleaning and disinfection?',
   'Cleaning removes visible dirt and contamination—using detergent and warm water. Disinfection kills most microorganisms—using bactericides, fungicides, and viricides. Cleaning must happen before disinfection; you cannot disinfect a dirty surface. For high-risk treatment surfaces, clean first, then disinfect with bleach solution (1000 ppm available chlorine). For non-disposable equipment that contacts blood and cannot be sterilised, 70% alcohol Isopropanol (IPA) is appropriate.'),
  (5, 'How should I clean up a blood spillage in my piercing studio?',
   'Prevent access to the area. Put on apron and gloves. Apply disinfectant granules to congeal the spill, or make up disinfectant solution at 10,000 ppm available chlorine and leave for at least two minutes. Use scoop and scraper or disposable paper towels to pick up congealed material and place in appropriate waste bag. Clean area thoroughly with disinfectant solution and dry. Dispose of equipment and PPE in waste bag. Damp-mop the affected area. Do not use mops to clean up blood.'),
  (6, 'What sharps container do I use for piercing needles?',
   'Piercing needles must go in a sharps container that meets UN 3291 and BS7320 standards. Orange-lidded sharps containers are the standard for piercing needles not contaminated with medicines. Byelaws require needles to be placed after use in separate, covered, leak-proof boxes designed for the purpose. Never place sharps containers in waste bags.'),
  (7, 'How full should a clinical waste bag be before I change it?',
   'Bags and bins should only be filled to three-quarters full. Overfilling increases the risk of splitting and spillage. Waste bags should be sealed securely and marked with a point of origin label prior to disposal. They should be used in foot-operated pedal bins.'),
  (8, 'Can I put piercing jewellery packaging in general waste?',
   'Yes, if it has not been contaminated with blood or bodily fluids. Packaging from sterile jewellery that has been opened and the jewellery removed is general waste—provided the packaging itself has not contacted the piercing site or bloodied items. If packaging has been in contact with a contaminated glove or bloodied wipe, it becomes clinical waste.'),
  (9, 'Do I need a licensed waste carrier for my piercing studio?',
   'Yes. Waste should be collected on a regular basis by a licensed waste management contractor. Clinical waste must be transported by a registered waste carrier. You must retain waste transfer notes and make them available for inspection. The carrier must provide documentation identifying the type of waste, quantity, and transfer details.'),
  (10, 'How should clinical waste be stored before collection?',
   'Waste should be kept in a rigid-sided, fire retardant holder or container with a foot-operated lid, out of the reach of children and unauthorised personnel. Waste should be stored in a labelled, lockable or secure, vermin-proof storage space for collection, on a well-drained, impervious hard standing floor, with wash-down facilities. Sharps containers must never be left in areas where clients may have open access.'),
  (11, 'What should I do if a clinical waste bag splits or leaks?',
   'Waste should be double bagged where the exterior of the bag is contaminated or the original bag is split, damaged, or leaking. Do not attempt to decant waste into another bag. Place the damaged bag inside a second, intact bag, seal it securely, label it, and dispose of it through your licensed waste contractor. Document the incident and review your bag-handling procedures.'),
  (12, 'Do I need written cleaning and waste procedures for my studio?',
   'Yes. Local authority byelaws and inspection frameworks expect premises to have documented cleaning and waste arrangements. A written policy demonstrates compliance and ensures all staff know what to do. It should cover: cleaning frequency schedules, disinfection products and methods, waste segregation rules, container selection, storage requirements, and collection arrangements. Environmental Health Officers increasingly ask to see these documents during inspection.')
) AS f(display_order, question, answer)
  ON fc.slug = 'piercing-aftercare'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

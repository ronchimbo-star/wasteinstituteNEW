/*
# Add "Hazardous Waste Studios" FAQ category and 12 FAQs (tattoo & piercing studios course)

1. Purpose
   Adds the authored FAQ set for the Managing Hazardous Waste in Tattoo & Piercing
   Studios course, mirroring the pattern used for the Aesthetic Sharps course FAQs
   (dedicated category, package-provided questions and answers).

2. Changes
   - `faq_categories`: new "Hazardous Waste Studios" category (slug
     hazardous-waste-studios, display_order 13), added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-12.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Hazardous Waste Studios', 'hazardous-waste-studios', 13
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'hazardous-waste-studios');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What bin do tattoo needles go in?',
   'Tattoo needles must go in a rigid, puncture-resistant sharps container. Sharps containers must conform to UN3291 and BS7320. Any needle, razor or other sharp item used in treatment must be disposed of in a sharps container that is kept out of reach of clients and the general public. Never place needles in general rubbish bags or recycling bins. For tattoo studios, orange-lidded sharps containers are the standard for needles not contaminated with pharmaceutical products.'),
  (2, 'What happens to leftover tattoo ink?',
   'Leftover tattoo ink that has been poured into caps or come into contact with equipment is considered clinical waste. Waste ink should be collected in a designated clinical waste container and disposed of through a licensed waste provider. Tattoo ink should never be poured down sinks or drains—ink contains pigments and chemicals that can harm the environment if they enter water systems. Unopened bottles can be stored safely for future use (within expiry date). But once opened, any unused ink that can''t be stored hygienically should be treated as waste and disposed of in line with clinical waste rules.'),
  (3, 'What is the 7kg rule for offensive waste in tattoo studios?',
   'Used gloves and aprons, swabs, small dressings, and cotton wool contaminated with body fluids arising from cosmetic piercing and other body art would be considered as offensive/hygiene waste where generated in quantity (one bag of 7kg or more in any collection interval). Offensive waste should be placed into a yellow/black bag (''tiger bag'') for disposal. Only where such waste is generated in small quantities (less than 7kg in one bag in any collection period) should it be disposed in the black-bag (general waste) stream.'),
  (4, 'Can I put contaminated gloves and wipes in general waste?',
   'No. Gloves, wipes, cotton pads, and paper towels that have come into contact with blood or ink are classified as clinical/infectious waste and must be kept separate from general refuse. The HSE is clear: blood contamination means swabs, gloves etc should be treated as clinical waste. Put these in a clinical waste container and use a licensed waste contractor for removal. They go in clinical waste bags, not general waste.'),
  (5, 'Are tattoo inks hazardous waste?',
   'Tattoo ink that has been used or contaminated is clinical waste. The HSE advises: check that tattoo and micropigmentation inks are sterile—see the Safety Data Sheet (SDS). Leftover ink that has been poured into caps or contacted equipment must be collected in a designated clinical waste container and disposed of through a licensed waste provider. Never pour ink down sinks or drains.'),
  (6, 'What are the COSHH requirements for tattoo studios?',
   'COSHH requires employers to ensure exposure to hazardous substances is prevented or adequately controlled. Solvent-based products may produce harmful vapours and may be flammable. Blood-borne viruses can be transmitted if equipment is not properly sterilised. Adding chemicals to concentrates containing bleach can cause a dangerous gas. You must read the Safety Data Sheet (SDS) for every chemical product. Store products safely in a cool, dry, dark, ventilated place, in a way capable of retaining any spills. Only store the amount you need. Write down your procedures for dealing with clinical waste.'),
  (7, 'What documentation must I keep for waste collection?',
   'Container labels should clearly identify the waste type(s) present within. The container should be tagged or labelled in a manner that identifies the facility and place of origin. This is required by waste management facilities in accordance with duty of care. Waste transfer notes must identify the type of waste, type of container, quantity, time and place of transfer, and the name and address of the transferor and transferee. Transfer notes must be held on the premises for two years and be available for inspection.'),
  (8, 'Do I need a licensed waste carrier for my tattoo studio?',
   'Yes. Clinical waste must be transported by a registered waste carrier. You must check with the Environment Agency that your contractor is licensed to carry and dispose of the types of waste you are producing. If you give your waste to anyone who is not licensed, you are committing an offence and can be prosecuted. The HSE states: blood contamination means swabs, gloves etc should be treated as clinical waste. Put these in a clinical waste container and use a licensed waste contractor for removal.'),
  (9, 'How should chemical waste be stored in a tattoo studio?',
   'Store products safely in a cool, dry, dark, ventilated place, in a way capable of retaining any spills. Only store the amount you need. Never decant product into an unlabelled container. Never re-use a container. Dispose of it safely or return it to your supplier. Dispose of hazardous waste safely in a labelled, lidded bin. Put caps back on containers immediately after use and wipe the outside clean.'),
  (10, 'What should I do if a chemical spillage occurs?',
   'Deal with spills immediately—absorb liquid spills with granules and decontaminate the area (ask your product supplier or follow the instructions provided on the SDS). Clean up blood spills immediately. Mop up with swabs or tissues, put these in the clinical waste bin, and then disinfect the surface. Practise how to do this.'),
  (11, 'Can I put non-contaminated packaging in the clinical waste bag?',
   'No. Non-contaminated packaging, wrappers, and general rubbish should go in the black bag (general waste). Placing them in clinical waste bags wastes money and increases unnecessary incineration. Only items that have come into contact with blood, bodily fluids, or medicines require clinical waste disposal. Soft waste from body-piercing or tattooing practice can normally be assumed to present no risk of infection, unless an indication to the contrary is provided by a healthcare professional.'),
  (12, 'Do I need written procedures for hazardous waste in my studio?',
   'Yes. The HSE states: write down your procedures for dealing with clinical waste. A written waste policy demonstrates compliance and ensures all staff know what to do. It should cover segregation, container selection, storage, collection, chemical handling, and incident response. Local authority inspection checklists increasingly ask whether the operator has written instructions on safe disposal of waste.')
) AS f(display_order, question, answer)
  ON fc.slug = 'hazardous-waste-studios'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

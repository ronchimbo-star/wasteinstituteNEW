/*
# Add "Podiatry Infection Control" FAQ category and 10 FAQs

1. Purpose
   Adds the authored FAQ set for the "Infection Control and Waste Compliance in
   Podiatry Practice" course, mirroring the pattern used for prior course FAQs
   (dedicated category, authored questions and answers).

2. Changes
   - `faq_categories`: new "Podiatry Infection Control" category (slug
     podiatry-infection-control, display_order 16), added only if not present.
   - `faqs`: 10 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-10.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Podiatry Infection Control', 'podiatry-infection-control', 16
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'podiatry-infection-control');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What is the decontamination hierarchy in podiatry?',
   'The decontamination hierarchy has four levels: single-use instruments (used once and discarded), single patient use instruments (used once on one patient only and discarded), reusable instruments (decontaminated after each use), and re-processing of reusable instruments (cleaning, disinfection, sterilisation). The choice depends on the instrument''s design, the procedure being performed, the patient''s infection risk, and the practicalities of reprocessing.'),
  (2, 'How should podiatry instruments be decontaminated?',
   'Reusable podiatry instruments must be cleaned and sterilised between patients. Cleaning removes visible dirt and contamination. Sterilisation kills all microorganisms, including spores — typically using an autoclave. Instruments that penetrate the skin or contact blood must be sterile before use. Instruments that contact intact skin must be cleaned and disinfected. Rotary burrs and nail drills are particularly difficult to clean because of their design — flutes, grooves, and textured surfaces can retain debris and microorganisms — and require specific cleaning and sterilisation protocols.'),
  (3, 'How should verrucae (plantar warts) be managed for infection control?',
   'Verrucae should not routinely be treated in people with diabetes, peripheral arterial disease, peripheral neuropathy, or the immunocompromised. Instruments that contact verrucae (sharps, rotating drills and burrs, files, clippers) should not be reused. All instruments used on patients with verrucae should be disposed of as hazardous waste — clinical waste stream. Single-use instruments are recommended for verrucae treatment. Skin, tissue, and instruments contaminated with HPV are clinical waste and must go in the appropriate clinical waste stream.'),
  (4, 'What PPE should podiatrists wear and how should it be disposed of?',
   'You should wear gloves when the patient is bleeding profusely, when blood or body fluid spillage must be cleaned up, when the patient has open lesions or a known contagious disease, and when handling blood-soiled items or surfaces exposed to them. You should wear an apron for all patient contact. Gloves and aprons worn during podiatry procedures are clinical waste if contaminated with blood or bodily fluids from patients known to have an infection. They are offensive waste (tiger bag) if contaminated with bodily fluids from patients not known to have an infection, and general waste if not contaminated.'),
  (5, 'How should podiatry waste be segregated?',
   'Clinical waste (orange or yellow bags depending on composition) for infectious waste from patients known or suspected to have an infection. Offensive waste (tiger bags) for non-infectious waste contaminated with bodily fluids from patients not known to have an infection. General waste (black bags) for non-contaminated packaging and wrappers. Sharps containers: orange-lidded for infectious waste not contaminated with medicines, yellow-lidded for waste contaminated with medicines, purple-lidded for cytotoxic/cytostatic waste. The Institute of Chiropodists and Podiatrists guidance states: all infectious human tissue, and all related infectious swabs and dressings, should be placed in waste sacks for safe disposal — read alongside HTM 07-01 for the current stream coding.'),
  (6, 'What is the correct protocol for cleaning up a blood spillage in a podiatry treatment room?',
   'Prevent access to the area. Put on apron and gloves. Apply disinfectant granules to congeal the spill, or make up disinfectant solution at 10,000 ppm available chlorine and leave for at least two minutes. Use scoop and scraper or disposable paper towels to pick up congealed material and place in appropriate waste bag. Clean area thoroughly with disinfectant solution and dry. Dispose of equipment and PPE in waste bag. Damp-mop the affected area. Do not use mops to clean up blood.'),
  (7, 'How often should podiatry treatment surfaces be cleaned?',
   'High-risk treatment surfaces (couch, work surfaces) should be cleaned and disinfected between every patient. Non-high-risk surfaces (floors, walls) should be cleaned at least daily with general-purpose detergent. Hand wash basins and sinks should be cleaned daily. Floors should be cleaned daily. All surfaces should be cleaned immediately if contaminated.'),
  (8, 'What records should a podiatry practice keep for infection control and waste?',
   'You should keep: sterilisation logs (for autoclave cycles, including date, time, temperature, and contents), training records (for all staff on infection control and waste), waste transfer notes and consignment notes (consignment notes retained three years), and incident reports. These records should be available for inspection by EHOs, professional registers, and insurers.'),
  (9, 'What should I do if an EHO inspection asks about my infection control and waste arrangements?',
   'Be prepared to show: your infection control policy, your waste policy, your training records, your sterilisation logs, your waste transfer notes and consignment notes, and your audit records. If you have conducted regular audits and documented your findings, you will be able to demonstrate compliance and continuous improvement. The key is to have your documentation organised and accessible.'),
  (10, 'What is the difference between cleaning, disinfection, and sterilisation?',
   'Cleaning removes visible dirt and contamination — using detergent and warm water. Disinfection kills most microorganisms — using disinfectant solutions. Sterilisation kills all microorganisms, including spores — using an autoclave or other validated method. Cleaning must happen before disinfection or sterilisation; you cannot disinfect or sterilise a dirty surface. In podiatry, instruments that penetrate the skin must be sterile before use. Instruments that contact intact skin must be cleaned and disinfected. Surfaces must be cleaned and disinfected between patients.')
) AS f(display_order, question, answer)
  ON fc.slug = 'podiatry-infection-control'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

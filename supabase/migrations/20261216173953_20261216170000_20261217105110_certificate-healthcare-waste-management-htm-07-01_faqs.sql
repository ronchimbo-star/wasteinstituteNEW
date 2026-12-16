/*
# Add "Healthcare Waste Certificate" FAQ category and 12 FAQs

1. Purpose
   Adds the authored FAQ set for the flagship "Certificate in Healthcare Waste
   Management" course, mirroring the pattern used for the Acupuncture and Aesthetic
   Sharps course FAQs (dedicated category, package-provided questions and answers).

2. Changes
   - `faq_categories`: new "Healthcare Waste Certificate" category (slug
     healthcare-waste-certificate), added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-12.
   - [citation:N] markers from the source package are intentionally stripped.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Healthcare Waste Certificate', 'healthcare-waste-certificate', 18
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'healthcare-waste-certificate');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What is HTM 07-01 and who does it apply to?',
   'HTM 07-01 is the regulatory waste management guidance for all health and care settings in England and Wales, covering waste classification, segregation, storage, packaging, transport, treatment, and disposal. It applies to all healthcare waste producers — NHS trusts, private hospitals, dental practices, care homes, veterinary clinics, community healthcare providers, and any other organisation generating healthcare waste. The 2023 version replaced the 2013 edition and details the environmental benefits of safe management and disposal.'),
  (2, 'What is the 20:20:60 target and why does it matter?',
   'The 20:20:60 target is the NHS Clinical Waste Strategy segregation ratio: 20% or less of healthcare waste to high-temperature incineration, 20% or less to alternative treatment, and 60% or more to energy-from-waste or offensive waste. Achieving this target requires rigorous segregation of offensive waste away from clinical streams. It matters because it reduces costs, reduces carbon emissions, and is a key performance indicator for NHS providers.'),
  (3, 'What colour bag is for offensive waste?',
   'Offensive/hygiene waste goes in a tiger bag — a yellow bag with a black stripe. Offensive waste is waste that is not clinical waste, contains body fluids, secretions, or excretions, and falls within specific List of Waste codes. Energy from waste (municipal waste incineration) or landfill are acceptable disposal methods for carefully segregated offensive hygiene wastes.'),
  (4, 'What is the difference between yellow and orange clinical waste bags?',
   'Yellow bags are for infectious waste requiring incineration: anatomical waste, diagnostic specimens, reagent or test vials containing chemicals, and waste contaminated with cytotoxic/cytostatic medicines. Orange bags are for infectious waste suitable for alternative treatment: waste that must not contain anatomical waste, chemicals, or medicines. Yellow stream waste must be incinerated. Orange stream waste may be treated by chemical or heat-based disinfection as an alternative to incineration.'),
  (5, 'What sharps container colour should I use?',
   'Yellow-lidded containers are for sharps contaminated with or containing medicines or chemicals, including needles used for injections and syringes containing pharmaceutical residues. Orange-lidded containers are for sharps not contaminated with medical products but often with an infection hazard, such as phlebotomy needles and blood sample collection equipment. Purple-lidded containers are reserved exclusively for sharps contaminated with cytotoxic/cytostatic medicines. A yellow container with a radioactive trefoil is for any sharps waste that may be contaminated by radiation.'),
  (6, 'How full should a sharps container be before I change it?',
   'Sharps containers must be disposed of when the manufacturer''s fill line is reached. Never wait until the container is completely full or difficult to close. Overfilling increases the risk of sharps injuries and spillages. The container must be securely closed, signed, and dated, and placed in a secondary container — not in a bag.'),
  (7, 'What documentation must I keep for healthcare waste?',
   'You must retain waste transfer notes and consignment notes. Consignment notes must include a full written description of the waste including correct EWC code, segregation method, and quantities. Hazardous waste requires consignment notes tracking waste from producer through collection to disposal. Records must be maintained for the mandatory period (typically three years for hazardous waste). Container labels should clearly identify the waste type(s) present within, and the container should be tagged or labelled in a manner that identifies the facility and place of origin.'),
  (8, 'Do I need a pre-acceptance audit for my healthcare waste?',
   'Yes. Before waste arrives at a treatment facility, the operator must get a representative waste pre-acceptance audit report from the waste producer. The audit report must include a comparison of practice with the requirements of HTM 07-01 and WM3 — for example, the medical practice should have an acceptable and working definition of cytotoxic and cytostatic waste where applicable, and an offensive waste stream for healthcare waste rather than municipal wastes from lavatories. Audit frequency depends on waste volume: every 12 months for producers of 5 tonnes or more per year; every 2 years for veterinary practices, dental practices, and laboratories producing less than 5 tonnes; every 5 years for other healthcare producers.'),
  (9, 'What happens if I fail to segregate cytotoxic waste correctly?',
   'Failure to segregate cytotoxic and/or cytostatic medicines from other medicines will mean that the entire medicinal waste stream needs to be classified as hazardous. This has significant cost and compliance implications — a single cytotoxic item in a blue or yellow container contaminates the entire stream. Wastes containing cytotoxic or cytostatic medicines require high temperature incineration (at temperatures greater than 1,000°C). The entire stream would need to be reclassified and sent for specialist disposal.'),
  (10, 'What is the waste hierarchy and how does it apply to healthcare?',
   'The waste hierarchy — reduce, reuse, recycle, recover, dispose — is central to HTM 07-01, which outlines the Principles of Sustainable Waste Management describing the core components of the Waste Hierarchy. The guidance aims to transform the management of clinical waste by eliminating unnecessary waste, finding innovative ways to reuse waste, and ensuring waste is processed in the most cost-effective, efficient, and sustainable way. The NHS Clinical Waste Strategy includes a target for 55% of non-clinical waste to be reused, recycled, or composted by 2031.'),
  (11, 'How should I manage a blood spillage in a healthcare setting?',
   'Prevent access to the area. Put on apron and gloves. Apply disinfectant granules to congeal the spill, or make up disinfectant solution at 10,000 ppm available chlorine and leave for at least two minutes. Use a scoop and scraper or disposable paper towels to pick up congealed material and place it in the appropriate waste bag. Clean the area thoroughly with disinfectant solution and dry. Dispose of equipment and PPE in the waste bag. Damp-mop the affected area. Do not use mops to clean up blood.'),
  (12, 'What is the difference between clinical waste and hazardous waste?',
   'Clinical waste is defined as waste from a healthcare activity that contains viable microorganisms or their toxins known or reliably believed to cause disease, contains or is contaminated with a medicine containing a biologically active pharmaceutical agent, or is a sharp or body fluid contaminated with a dangerous substance. Hazardous waste is waste that is harmful to human health or the natural environment; the Hazardous Waste Regulations specifically list items that are considered hazardous waste. In line with HTM 07-01, clinical waste should always be considered as hazardous waste, except for certain exceptions such as segregated non-cytotoxic medicines and non-hazardous sharps.')
) AS f(display_order, question, answer)
  ON fc.slug = 'healthcare-waste-certificate'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );
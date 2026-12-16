/*
# Update Single-Use Equipment Safety (Tattoo & Piercing) course: meta + 10 modules

1. Purpose
   The existing "Single-Use Equipment Safety: Needles, Inks, and Barriers" course
   had two placeholder modules with JSON-string titles and zero lessons. This
   migration installs the full 10-module structure and refreshed SEO/description/
   syllabus content supplied by the course package
   (course_packages/single-use-equipment-safety-needles-inks-barriers.json).

2. Changes
   - `courses`: updated title, description, duration, level, target_audience,
     syllabus (10 module titles), and SEO fields.
   - `modules`: the two placeholder modules (JSON-string titles, no lessons, no
     enrollments) are removed by deletion; ten new modules inserted referencing
     the course by its slug (stable), not by copied id.

3. Notes
   - Lesson content is added in follow-up migrations (3 lessons per module).
   - FAQs are added in a separate migration.
   - Because an auto-populate trigger exists on `courses`, seo_title,
     seo_description and seo_keywords are re-asserted in a SECOND statement below
     so the authored values always win.
   - [citation:N] markers from the source package are stripped from display text.
*/

UPDATE courses SET
  title = 'Single-Use Equipment Safety for Tattoo & Piercing: Needles, Inks, Barriers and Contaminated Waste Disposal',
  description = 'Master single-use equipment safety in tattoo studios. Needle disposal, ink cap waste, barrier film, contaminated gloves & HTM 07-01 compliance. 10-module certified course.',
  duration = '10 modules, approx. 6-8 hours, self-paced',
  level = 'All Levels',
  target_audience = 'Tattoo artists and apprentices. Piercing professionals. Studio owners and managers. Studio receptionists and front-of-house staff. Anyone responsible for waste management in a tattoo or piercing studio.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Single-Use Principle: Why Disposable Equipment is Mandatory and What Happens After Use'),
    jsonb_build_object('title', 'Needles, Cartridges, and Sharps: The Highest-Risk Waste Stream'),
    jsonb_build_object('title', 'Ink Caps, Leftover Ink, and Pigment Waste: The Clinical Waste Stream'),
    jsonb_build_object('title', 'Barrier Film, Protective Covers, and Plastic Wrap: Contaminated vs. Clean'),
    jsonb_build_object('title', 'Gloves, Wipes, Paper Towels, and Cotton: The Contaminated Consumables Stream'),
    jsonb_build_object('title', 'Needle Wrappers, Packaging, and General Waste: What Stays Out of the Clinical Stream'),
    jsonb_build_object('title', 'Setting Up Disposal Points at Each Workstation: Practical Studio Layout'),
    jsonb_build_object('title', 'Storage, Labelling, and Collection: What Happens After the Bin is Full'),
    jsonb_build_object('title', 'Common Mistakes and How to Avoid Them: Real-World Scenarios'),
    jsonb_build_object('title', 'Training Your Team and Building a Single-Use Safety Culture')
  )
WHERE slug = 'single-use-equipment-safety-needles-inks-barriers';

UPDATE courses SET
  seo_title = 'Single-Use Equipment Safety | Waste Institute',
  seo_description = 'Master single-use equipment safety in tattoo studios. Needle disposal, ink cap waste, barrier film, contaminated gloves & HTM 07-01 compliance. Certified course.',
  seo_keywords = 'single-use equipment tattoo safety course, tattoo needle disposal training, tattoo ink waste disposal, tattoo studio contaminated waste, tattoo cartridge disposal sharps bin, tattoo ink cap waste disposal, tattoo barrier film disposal, contaminated gloves tattoo studio, tattoo needle wrapper general waste, single-use tattoo equipment regulations, tattoo studio clinical waste segregation, tattoo ink leftover disposal UK, what bin do tattoo needles and cartridges go in, how to dispose of tattoo ink caps and leftover ink, are tattoo barrier films clinical waste, tattoo studio single-use equipment waste rules, can tattoo ink wrappers go in general waste'
WHERE slug = 'single-use-equipment-safety-needles-inks-barriers';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'single-use-equipment-safety-needles-inks-barriers');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Single-Use Principle: Why Disposable Equipment is Mandatory and What Happens After Use',
   'Single-use equipment is not optional in tattoo and piercing practice. It is a legal requirement and a fundamental infection control measure. But the single-use principle does not end when the procedure ends — it extends to how you dispose of every item that has contacted blood, ink, or bodily fluids.' || chr(10) || chr(10) ||
   'This module establishes the foundation for everything that follows. You will learn why single-use equipment is mandatory: the risk of cross-infection, the legal requirements under local authority byelaws, and the professional standards that clients expect. Byelaws for tattooing require that any needle, razor, or other sharp item used in treatment is disposed of in a sharps container kept out of reach of clients and the general public. Reusable equipment must be cleaned and sterilised before use on another client, but single-use items must never be reprocessed.' || chr(10) || chr(10) ||
   'The module then introduces the waste streams generated by single-use equipment. Needles and cartridges are sharps waste. Ink caps and leftover ink are clinical waste. Barrier film and gloves contaminated with blood or ink are clinical waste. Non-contaminated packaging and wrappers are general waste. Each stream has a specific container and disposal route.' || chr(10) || chr(10) ||
   'You will learn the critical distinction between contaminated and non-contaminated single-use items. A glove worn during a tattoo session is clinical waste. A glove worn to answer the phone is general waste. A barrier film covering the tattoo machine is clinical waste. A barrier film that was never used is general waste. This distinction determines which bin each item belongs in.' || chr(10) || chr(10) ||
   'The module concludes with a practical exercise: listing every single-use item you use in a typical tattoo or piercing session and identifying which waste stream each item belongs in.'),
  (2,
   'Needles, Cartridges, and Sharps: The Highest-Risk Waste Stream',
   'Tattoo needles and cartridges are sharps waste. They carry one of the highest risks in the studio — bloodborne pathogens like hepatitis B or HIV can be transmitted through a needlestick injury. The regulations governing their disposal are specific, mandatory, and non-negotiable.' || chr(10) || chr(10) ||
   'This module covers the complete lifecycle of sharps containers in a tattoo studio. You will learn the standards that containers must meet. Byelaws require needles to be placed after use in separate, covered, leak-proof boxes designed for the purpose. Barnet Council guidance specifies sharps containers conforming to BS7320:1990 and recommends containers should only be used until one-quarter full to prevent overfilling risks.' || chr(10) || chr(10) ||
   'You will learn which sharps bin to use. Tattoo needles typically go in orange-lidded sharps bins, or yellow if contaminated with medicines. For tattoo studios, orange-lidded containers are the standard for needles not contaminated with pharmaceutical products. If you also offer piercing with pharmaceutical aftercare products, you may need yellow-lidded containers for those specific items.' || chr(10) || chr(10) ||
   'The module covers positioning: containers should be at each workstation, within arm''s reach, stable, and at a safe height. Used sharps must never be carried across the studio for disposal. Fill-line management is critical — overfilling increases the risk of sharps injuries and spillages. You will learn how to monitor fill levels, when to change containers, and how to train artists to recognise the signs that a container needs replacing.' || chr(10) || chr(10) ||
   'The module concludes with a sharps container audit checklist you can use to check your studio''s compliance.'),
  (3,
   'Ink Caps, Leftover Ink, and Pigment Waste: The Clinical Waste Stream',
   'Tattoo ink is not just a colouring agent — it is a potential waste stream with specific disposal requirements. Leftover ink that has been poured into caps or come into contact with equipment is considered clinical waste and needs to be treated with the same care as sharps and contaminated items.' || chr(10) || chr(10) ||
   'This module focuses on the ink and pigment waste stream. You will learn what counts as ink waste: leftover ink in caps, ink that has been contaminated by contact with equipment, expired or unused ink that cannot be stored hygienically, and ink-soaked wipes or paper towels. Waste ink should be collected in a designated clinical waste container and disposed of through a licensed waste provider.' || chr(10) || chr(10) ||
   'The module covers ink caps specifically. Ink caps must be disposed of safely after use. While they are made from plastic and can be cleaned, they may come into contact with the client''s blood or bodily fluids. This may be infectious, so the safest option is to dispose of tattoo ink caps with any other infectious waste in a clinically infectious waste bag. Byelaws for tattooing require that any container used to hold pigment or ink is used for only one client and disposed of together with any unused pigment or ink at the end of each treatment.' || chr(10) || chr(10) ||
   'The module covers the practical management of ink in a busy studio. How many ink caps do you use per session? What happens to the leftover ink? Can it be stored for reuse? (No — once poured into caps, ink should be treated as single-use for infection control reasons, and byelaws require disposal with the container after each client.) You will learn how to minimise ink waste through better pouring and preparation practices.' || chr(10) || chr(10) ||
   'The module includes an ink waste decision tree and a guide to minimising ink waste without compromising infection control.'),
  (4,
   'Barrier Film, Protective Covers, and Plastic Wrap: Contaminated vs. Clean',
   'Barrier film and protective covers are essential for infection control in tattoo studios. They protect equipment surfaces from blood and ink contamination. But once they have been used, they become clinical waste — and many artists dispose of them incorrectly.' || chr(10) || chr(10) ||
   'This module covers the barrier film and protective cover waste stream. You will learn which items are clinical waste: plastic film wrap used to cover tattoo machines and clip cords, barrier film covering work surfaces, and any protective covering that has contacted blood or ink. Byelaws require that tattoo machines and clip cords are covered with plastic which is renewed between clients and is disposed of appropriately.' || chr(10) || chr(10) ||
   'The module explains the critical distinction between contaminated and non-contaminated barrier film. A barrier film that covered the tattoo machine during a session is clinical waste — it has been in contact with the treatment area and may carry blood or ink. A barrier film that was never used, or that was removed before the client arrived, is general waste.' || chr(10) || chr(10) ||
   'You will learn the practical setup for barrier film disposal. Each workstation should have a clinical waste bag or container for used barrier film. The film should be removed carefully to avoid spreading contamination, and disposed of immediately after the client leaves. The module covers the common mistake of placing used barrier film in general waste — this contaminates the general waste stream and is a compliance failure.' || chr(10) || chr(10) ||
   'The module includes a quick-reference guide for barrier film and protective cover disposal.'),
  (5,
   'Gloves, Wipes, Paper Towels, and Cotton: The Contaminated Consumables Stream',
   'Everyday items used during a tattoo session — gloves, wipes, cotton pads, paper towels — can all become contaminated once they have come into contact with blood or ink. Because of this, they are classified as clinical/infectious waste and must be kept separate from general refuse.' || chr(10) || chr(10) ||
   'This module covers the contaminated consumables stream. You will learn which items go in the clinical waste bag: gloves worn during tattooing, wipes used to clean skin, paper towels used to absorb blood, cotton pads used to remove excess ink, and any other disposable item that has contacted blood or ink. The HSE is clear: blood contamination means swabs, gloves, and similar items are clinical waste and must go in a clinical waste container.' || chr(10) || chr(10) ||
   'The module explains the critical distinction between contaminated and non-contaminated consumables. A glove worn during a tattoo session is clinical waste. A glove worn to answer the phone is general waste. A wipe used to clean ink from skin is clinical waste. A wipe used to clean a surface before the client arrives may be general waste. You will learn the decision rules for each scenario.' || chr(10) || chr(10) ||
   'The module covers the byelaw requirement that all waste material arising from treatment is placed in suitable covered receptacles, emptied at least once every working day. You will learn how to set up waste stations at each workstation so that contaminated consumables go directly into the correct bag without cross-contamination.' || chr(10) || chr(10) ||
   'The module includes a quick-reference guide for the ten most common consumables in a tattoo studio and their correct bin.'),
  (6,
   'Needle Wrappers, Packaging, and General Waste: What Stays Out of the Clinical Stream',
   'Not everything in a tattoo studio is clinical waste. A significant proportion of your waste stream is general municipal waste — items that have never been contaminated with blood, bodily fluids, or ink. Getting these items out of the clinical stream saves money and reduces unnecessary incineration.' || chr(10) || chr(10) ||
   'This module covers the general waste stream. Needle wrappers. Packaging from sterile supplies. Empty ink bottles. General rubbish from reception. All of these go in the general waste bin.' || chr(10) || chr(10) ||
   'The module explains the critical rule: if an item has not come into contact with blood, bodily fluids, or ink, it is not clinical waste. HSE guidance for tattooing is clear: dispose of empty containers and clinical wastes safely. A needle wrapper that has been opened and the needle removed is general waste — provided the wrapper itself has not been contaminated. An empty ink bottle is general waste — provided it has been emptied and not contaminated with blood.' || chr(10) || chr(10) ||
   'However, the module also covers the exceptions. Packaging that has been in direct contact with a contaminated glove or a bloodied wipe is not general waste — it has become contaminated and must go in the clinical stream. A wrapper that has been dropped on a contaminated surface is not general waste. You will learn the decision rules for packaging and general waste.' || chr(10) || chr(10) ||
   'The module includes a decision tree for packaging and general waste, and a list of the ten most common items that are incorrectly placed in clinical waste bags in tattoo studios.'),
  (7,
   'Setting Up Disposal Points at Each Workstation: Practical Studio Layout',
   'A compliant waste system is more than a sharps bin in the corner. It requires the right containers in the right places, at every workstation, so that correct disposal is the easiest option for every artist.' || chr(10) || chr(10) ||
   'This module guides you through the practical setup of waste stations in a tattoo studio. You will learn what each workstation needs: a sharps container for needles and cartridges; a clinical waste bag for contaminated gloves, wipes, ink caps, and barrier film; and a general waste bin for non-contaminated packaging and wrappers.' || chr(10) || chr(10) ||
   'The module covers positioning. Sharps containers should be within arm''s reach, stable, and at a safe height. Clinical waste bags should be in a holder that keeps them upright and secure. General waste bins should be accessible but separate from clinical waste to avoid cross-contamination.' || chr(10) || chr(10) ||
   'The module addresses the realities of shared studios. If multiple artists use the same workstation, who checks the sharps container fill level? Who changes the clinical waste bag? Who ensures the station is stocked with the right containers? You will learn how to assign responsibilities and create a checklist that artists can follow at the start and end of each shift.' || chr(10) || chr(10) ||
   'The module also covers mobile tattoo artists and guest artists. If you travel to clients or work as a guest in another studio, you need a portable waste system: a portable sharps container, clinical waste bags, and a plan for disposing of waste at the end of the session. You will learn how to set up a mobile waste kit and how to ensure compliance wherever you work.' || chr(10) || chr(10) ||
   'The module includes a workstation setup diagram and a daily waste station checklist.'),
  (8,
   'Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Correct segregation at the point of production is only half the battle. Once a bag or container is full, it must be sealed, labelled, stored securely, and collected by a licensed carrier. This module covers the complete post-disposal process.' || chr(10) || chr(10) ||
   'You will learn the labelling requirements. Clinical waste sacks must be clearly identified with the source (your studio name) and the appropriate danger symbol. Sharps containers must be labelled with the source business name and address. Bags should be labelled with the operator''s name in accordance with the Duty of Care.' || chr(10) || chr(10) ||
   'Storage requirements are specific. Clinical waste sacks removed from holding containers must be stored in a locked, secure, easily cleansable area while awaiting collection by a registered waste carrier. There must be a biohazard sign clearly displayed on the door of the storage area. Sharps containers must be stored above floor level and safely out of reach of children and visitors.' || chr(10) || chr(10) ||
   'The module covers collection contracts. Group A and B clinical waste must be transported by a registered waste carrier. The carrier must provide a waste transfer note identifying the type of waste, type of container, quantity, time and place of transfer, and the name and address of the transferor and transferee. Transfer notes must be held on the premises for a period of two years and be available for inspection by authorised officers.' || chr(10) || chr(10) ||
   'You will learn how to evaluate waste contractors, what questions to ask before signing, and how to right-size your collection schedule. The module includes a storage and collection checklist you can use to audit your own studio.'),
  (9,
   'Common Mistakes and How to Avoid Them: Real-World Scenarios',
   'Even trained artists make mistakes. A glove in the wrong bin. An ink cap in general waste. A needle wrapper in the clinical bag. This module addresses the most common single-use equipment disposal errors in tattoo and piercing practice and provides practical solutions to prevent them.' || chr(10) || chr(10) ||
   'You will learn the top ten disposal mistakes. Placing non-contaminated packaging in clinical waste bags (wastes money). Placing contaminated gloves in general waste (compliance failure). Putting ink caps in general waste (contaminates the stream). Leaving needles on workstations (injury risk). Overfilling sharps containers (injury risk). Not labelling clinical waste bags (inspection failure). Storing waste in client-accessible areas (compliance failure). Not training new staff (systemic failure). Not auditing (systemic failure).' || chr(10) || chr(10) ||
   'The module uses real-world scenarios to illustrate each mistake. A busy Saturday afternoon. A new apprentice. A guest artist. A client who bleeds more than expected. Each scenario is analysed: what went wrong, what should have happened, and how to prevent it.' || chr(10) || chr(10) ||
   'The module also covers the "when in doubt" rule. If you are unsure which bin an item belongs in, what should you do? The module provides a decision framework: Is it a sharp? (If yes, sharps container.) Is it contaminated with blood or ink? (If no, general waste.) Has it contacted a medicine or pharmaceutical? (If yes, yellow or purple stream depending on type.) If you are still unsure, ask your waste contractor or check the HTM 07-01 guidance.' || chr(10) || chr(10) ||
   'The module concludes with a self-audit checklist you can use to check your own studio''s segregation compliance.'),
  (10,
   'Training Your Team and Building a Single-Use Safety Culture',
   'Segregation is only as good as the people doing it. If your team does not know which bin to use — or does not care — your waste stream will be contaminated. This module shows you how to train your team and build a culture where correct disposal is automatic.' || chr(10) || chr(10) ||
   'You will learn how to deliver a short, effective training session on single-use equipment waste. The module includes a training template and a quick-reference guide you can display at each workstation. You will learn techniques for training different learning styles: visual aids (colour-code charts), hands-on demonstrations (showing which bin for which item), and scenario-based discussions (what would you do with this?).' || chr(10) || chr(10) ||
   'The module covers how to check understanding. Ask a team member to sort a set of common items into the correct bins. Observe their disposal practice during a treatment session. Audit their documentation. Provide positive feedback when they get it right, and corrective feedback when they get it wrong.' || chr(10) || chr(10) ||
   'Beyond formal training, you will learn how to build a culture of safety. This means leadership by example: the studio owner visibly using the correct container, the manager checking fill levels, the senior artist correcting a colleague who misclassifies an item. It means making single-use equipment safety a normal, expected part of every working day — not a topic that only comes up during inspections.' || chr(10) || chr(10) ||
   'The module concludes with a final assessment and certification. On successful completion, you receive your Certificate of Completion in Single-Use Equipment Safety for Tattoo & Piercing.')
) AS m(display_order, title, description)
  ON c.slug = 'single-use-equipment-safety-needles-inks-barriers'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

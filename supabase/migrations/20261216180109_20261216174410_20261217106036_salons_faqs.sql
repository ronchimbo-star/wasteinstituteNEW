/*
# Add "Salon Infection Control" FAQ category and 10 FAQs

1. Purpose
   Adds the authored FAQ set for the "Infection Control and Waste Compliance for
   Salons & Clinics" course, mirroring the pattern used for the other course FAQ
   sets (dedicated category, sensible salon infection-control and waste questions
   grounded in COSHH 2002, HTM 07-01, EPA 1990 s.34, and the Sharps Regulations
   2013).

2. Changes
   - `faq_categories`: new "Salon Infection Control" category (slug
     salon-infection-control), added only if not present.
   - `faqs`: 10 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order 1-10 in authoring order.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Salon Infection Control', 'salon-infection-control', 21
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'salon-infection-control');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'What is the difference between cleaning, disinfecting, and sterilising in a salon?',
   'Cleaning removes visible dirt, product residue, and most micro-organisms physically — it does not reliably kill pathogens. Disinfecting reduces micro-organisms to a safe level on surfaces and non-penetrating items, but never destroys all spores. Sterilising destroys all micro-organisms including spores, and is only achieved by validated autoclaving or manufacturer-sterilised single-use items. The rule: anything that breaks or enters skin must be sterilised or single-use; items touching intact skin only are cleaned and disinfected between clients.'),
  (2, 'Which waste stream do bloodied wipes, gloves, and cotton pads go in?',
   'Blood contamination makes swabs, gloves, cotton pads, and similar items clinical waste — they must go in a clinical waste bag, not general waste. This follows from COSHH 2002, which treats blood and tissue-contaminated materials as a health risk requiring control, and from your Duty of Care under Section 34 of the Environmental Protection Act 1990. Non-infectious hygiene waste from intact-skin treatments can often go in the offensive (tiger-striped) stream, which your waste contractor can confirm in writing.'),
  (3, 'Do I need a sharps bin in my salon or clinic?',
   'Yes, if any of your services use needles or blades that break skin — skin needling, microblading, plasma-style treatments, or injection-based services. The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 require a closable, puncture-resistant sharps container at the point of use, prohibit recapping, and require staff training and a documented injury protocol. Orange-lidded containers suit blood-contaminated sharps with no medicine contact; yellow-lidded containers apply where sharps have contacted medicines — confirm your streams with your waste contractor.'),
  (4, 'Can I recap a needle or blade before disposing of it?',
   'No. The Sharps Regulations 2013 prohibit recapping unless a risk assessment has demonstrated it necessary and a safe device is used — in salon and clinic practice there is effectively never a legitimate reason. Used needles and blades travel directly from the treatment site into the sharps container, which should be within arm''s reach. Carrying used sharps across the room to a distant bin is the most common cause of sharps injuries.'),
  (5, 'How full should a sharps container be before I change it?',
   'Change the container when contents reach the manufacturer''s fill line — typically around three-quarters full — and never force items in or wait until it is difficult to close. Overfilled containers are a leading cause of sharps injuries because items protrude through the aperture. When the container reaches the line, lock the lid, label it with your business name and the assembly date, and store it securely above floor level until collection.'),
  (6, 'Where should I store clinical waste before collection?',
   'Clinical waste sacks and sealed sharps containers must be stored in a locked, secure, easily cleansable area with a biohazard sign displayed on the door — never in corridors, shared bin stores, or anywhere clients or the public can reach. Bags must be labelled with your salon''s name and the appropriate hazard marking, and covered receptacles in treatment areas must be emptied at least once every working day. Sharps containers are stored upright and above floor level.'),
  (7, 'What documentation do I need for my salon''s waste compliance?',
   'You need: a waste transfer note for every collection, identifying the waste type, container type, quantity, time and place of transfer, and both parties — retained on the premises for two years (three years where hazardous waste consignment notes apply); evidence that your waste carrier is registered, re-checked annually; a written waste map covering every item your treatments produce; and your written hygiene and waste policy with training records. All of it should be retrievable within five minutes of being asked.'),
  (8, 'Do I need a registered waste carrier for salon clinical waste?',
   'Yes. Clinical waste and sharps from your salon must be transported by a registered waste carrier under your Duty of Care. Verify the carrier''s registration on the public register yourself before the first collection and re-check it annually, keeping the evidence on file. Every collection should be accompanied by a correctly completed transfer note — the document that proves your waste reached a lawful disposal route.'),
  (9, 'How does COSHH apply to my salon''s cleaning products?',
   'COSHH 2002 applies twice: to the biological hazards (blood and tissue from treatments) and to the chemicals themselves. For chemicals, you must keep data sheets for every disinfectant and cleaning product, follow the manufacturer''s dilution and contact times (a disinfectant wiped dry before its contact time has cleaned, not disinfected), store chemicals safely, and train staff. Expired or contaminated disinfectant and sterilant solutions follow manufacturer and contractor guidance for disposal — not the general bin and not the drain by default.'),
  (10, 'What should I do if a staff member suffers a sharps injury in the salon?',
   'Immediately encourage gentle bleeding under running water, wash with soap and water without scrubbing, do not suck the wound, then dry and cover with a waterproof dressing. Seek urgent medical advice the same day, because time-sensitive post-exposure assessment may be available. Record the injury in your accident book, complete your exposure assessment, and follow your written sharps injury protocol. Assess the incident against HSE RIDDOR guidance for reportability — and regardless of reporting, review the disposal step that failed to prevent recurrence.')
) AS f(display_order, question, answer)
  ON fc.slug = 'salon-infection-control'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

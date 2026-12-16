/*
# Add "Podiatry Sharps" FAQ category and 10 FAQs

1. Purpose
   Adds the authored FAQ set for the Sharps Safety (Podiatry) course, mirroring
   the pattern used for the Acupuncture and Aesthetic Sharps course FAQs
   (dedicated category, verbatim user-provided questions and answers).

2. Changes
   - `faq_categories`: new "Podiatry Sharps" category (slug podiatry-sharps),
     display_order 17, added only if not present.
   - `faqs`: 10 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-10.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Podiatry Sharps', 'podiatry-sharps', 17
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'podiatry-sharps');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'How should podiatrists dispose of scalpel blades?',
   'Scalpel blades must go in a rigid, puncture-resistant sharps container. Orange-lidded sharps containers are the standard for podiatry sharps — for infectious waste not contaminated with medicines. Dispose of the blade immediately after use, at the point of use. Never recap or manipulate by hand. Sharps containers must be disposed of when no more than three-quarters full, and never used for more than three months even if not full.'),
  (2, 'Are rotary burrs and nail drills classified as sharps in podiatry?',
   'Rotary burrs and nail drills are a distinct hazard. They produce dust, spores, and particles that can be inhaled. A risk assessment must be undertaken when using rotating drills and burrs. Reusable instruments must be cleaned and sterilised before use on another client. Local exhaust ventilation is recommended to reduce dust and fume inhalation. While not conventional sharps like blades or needles, they require specific precautions and their dust and debris may be contaminated with blood, skin, and microorganisms — and should be treated as clinical waste.'),
  (3, 'What sharps container should podiatrists use?',
   'Orange-lidded sharps containers are the standard for podiatry sharps — for infectious waste not contaminated with medicines. Yellow-lidded containers are for infectious waste contaminated with medicines (not cytotoxic). Purple-lidded containers are for cytotoxic/cytostatic waste. Containers must comply with UN 3291 and BS7320 standards. They must be correctly and securely assembled, not stored on the floor, and labelled fully on assembly including date and source.'),
  (4, 'What is the protocol for a needlestick injury in podiatry?',
   'Immediately encourage the wound to bleed gently under running water, wash with soap and water for two minutes without scrubbing, do not suck the wound, dry and cover with a waterproof dressing. Seek urgent medical advice because time-sensitive preventive treatment may be available. Report the incident to your employer or clinic lead and document it in your accident book. A RIDDOR report is required if the needle is known to contain blood contaminated with a bloodborne virus.'),
  (5, 'How full should a sharps container be before I change it?',
   'Dispose of the container when it is no more than three-quarters full, shown by a fill line on each container. Ensure secure closure and locking, and ensure the label is fully completed. Avoid prolonged use of sharps containers — maximum period of use three months, even if not full. Overfilling increases the risk of sharps injuries and spillages.'),
  (6, 'Do I need a sharps risk assessment for my podiatry practice?',
   'Yes. A sharps risk assessment identifies where sharps injuries can happen, evaluates the likelihood and severity, and implements controls to prevent them. The Sharps Regulations 2013 specifically require a risk assessment when using rotating drills and burrs, and when considering recapping. The risk assessment should cover all sharps used in your practice — scalpel blades, needles, nippers, rotary burrs — and all settings — treatment room, mobile practice, care homes.'),
  (7, 'What is local exhaust ventilation and why is it recommended for rotary burrs?',
   'Local exhaust ventilation (LEV) is a system that captures dust, fume, and aerosolised particles at the source before they can be inhaled. It is recommended for rotary burrs and nail drills because these instruments produce dust, spores, and particles that can be inhaled. LEV reduces the risk of inhaling aerosolised microorganisms, including HPV and fungi. If LEV is not available, enhanced PPE and adequate room ventilation should be used.'),
  (8, 'What records should a podiatry practice keep for sharps safety?',
   'You should keep: sharps risk assessments, training records for all staff, sharps container audit records, needlestick injury reports, and waste transfer notes and consignment notes. These records should be available for inspection by EHOs, the HSE, insurers, and professional registers.'),
  (9, 'What should I do if I drop a scalpel blade during a treatment session?',
   'Do not attempt to pick it up with your hands. Use tongs or forceps to retrieve the blade, or carefully use a piece of cardboard or paper to scoop it up. Place it directly into the sharps container. Do not attempt to recap or manipulate the blade. If the blade is contaminated, treat it as a contamination event and clean the area thoroughly with disinfectant.'),
  (10, 'What should I do if a sharps container is damaged or overfilled?',
   'Do not attempt to transfer sharps to another container. Seal the damaged container within a secondary rigid container if possible, label it clearly, and contact your waste contractor for advice. For overfilled containers, do not press down the contents or attempt to retrieve items. Close the container using the temporary closure mechanism if possible, place it in a secondary container, and arrange collection. Document the incident and review your fill-level monitoring procedures.')
) AS f(display_order, question, answer)
  ON fc.slug = 'podiatry-sharps'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

/*
# Add "Segregation Training" FAQ category and 10 FAQs

1. Purpose
   Adds the authored FAQ set for the "Practical Waste Segregation and Staff
   Training" course (course_packages/practical-waste-segregation-staff-training.json),
   mirroring the pattern used for the Aesthetics Sharps and Acupuncture course FAQs
   (dedicated category, verbatim user-provided questions and answers).

2. Changes
   - `faq_categories`: new "Segregation Training" category (slug
     segregation-training, display_order 20), added only if not present.
   - `faqs`: 10 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-10.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Segregation Training', 'segregation-training', 20
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'segregation-training');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'How do I train staff on clinical waste segregation effectively?',
   'Deliver short, practical sessions (15 minutes) covering: the colour-code system, the decision framework for common items, and the specific bins used in your setting. Use real items from the setting—a bloodied swab, a needle wrapper, a used glove—and ask staff to make the bin decision. Check understanding by observing their practice during a session and auditing their documentation. Make training ongoing, not one-off: regular reminders, feedback, and refreshers. Display a quick-reference guide at each waste station.'),
  (2, 'What is the 7kg rule for offensive waste?',
   'Soft waste from body-piercing or tattooing practice—swabs, small dressings, cotton wool contaminated with body fluids—is classed as offensive/hygiene waste where generated in quantities of 7kg or more. Offensive waste should be placed into a yellow/black bag (''tiger bag'') for disposal. Only where such waste is generated in small quantities (less than 7kg in one bag in any collection period) should it be disposed in the black-bag (general waste) stream.'),
  (3, 'What colour bin should I use for injectable waste in a beauty clinic?',
   'Botulinum toxin is cytotoxic/cytostatic waste—purple-lidded sharps containers and purple/yellow striped bags. Dermal fillers are medicinal waste—yellow-lidded sharps containers and yellow bags. Mixing these streams contaminates the entire waste stream. If a single item is contaminated with both—for example, a glove used during a combined appointment—it must be treated as cytotoxic waste and disposed of in the purple stream.'),
  (4, 'How do care homes achieve the 20:20:60 target?',
   'The 20:20:60 target requires 20% or less of healthcare waste to high-temperature incineration, 20% or less to alternative treatment, and 60% or more to energy-from-waste or offensive waste. Care homes can achieve high levels of offensive waste segregation by training staff to recognise offensive waste: nappies, incontinence pads, sanitary waste, non-infectious PPE, and soft waste contaminated with bodily fluids from residents not known to have an infection. These go in tiger bags, not clinical waste bags.'),
  (5, 'What waste does a dental practice generate and how should it be segregated?',
   'Dental practices generate amalgam waste (requires specialist disposal with mercury suppressant containers), sharps (dental needles, scalpel blades, endodontic files), infectious waste (bloodied gauze, suction tubing, gloves), and offensive waste (non-infectious PPE, wipes). Amalgam waste must never go in clinical waste bags. Sharps go in sharps containers. Infectious waste from patients known to have an infection goes in clinical waste bags. Non-infectious contaminated waste goes in tiger bags.'),
  (6, 'How should acupuncture clinics manage waste?',
   'Acupuncture needles are sharps waste—orange-lidded sharps container if not contaminated with medicines. Bloodied cotton wool and swabs from patients known to have an infection go in clinical waste bags. Non-infectious couch roll, wipes, and soft waste contaminated with bodily fluids from patients not known to have an infection go in tiger bags (if 7kg or more) or general waste (if under 7kg). Many acupuncture practitioners work alone or in small clinics—portable sharps containers and compact waste stations are practical solutions.'),
  (7, 'What waste does a tattoo studio generate and how should it be segregated?',
   'Tattoo studios generate sharps (tattoo needles, cartridges, piercing needles—orange-lidded sharps container), clinical waste (contaminated gloves, wipes, paper towels, leftover ink that has contacted equipment), offensive waste (non-infectious soft waste contaminated with body fluids from clients not known to have an infection—where generated in quantities of 7kg or more), and chemical waste (solvents, disinfectants). Chemical waste requires COSHH assessment and specialist disposal.'),
  (8, 'How should podiatry practices manage waste?',
   'Podiatry practices generate sharps (scalpel blades, needles, nail nippers—orange-lidded sharps container), clinical waste (bloodied dressings, swabs, and any item contaminated with blood from a patient known to have an infection), offensive waste (nail clippings, skin, and soft waste contaminated with bodily fluids from patients not known to have an infection), and municipal waste (clean packaging, wrappers). Mobile and domiciliary practitioners need portable waste systems and must have permission from patients or care homes when disposing of waste on-site.'),
  (9, 'How often should I audit my waste segregation?',
   'Monthly checks are recommended for busy settings. The Environment Agency requires healthcare practices producing waste to make sure they rigorously segregate their wastes at source and check and confirm through an audit that they are doing this on an ongoing basis. Waste audits should be conducted regularly—monthly for busy practices—to ensure segregation remains correct and data remains accurate. Audit findings should feed into continuous improvement and training.'),
  (10, 'How do I build a culture of waste safety in my organisation?',
   'Lead by example: the manager visibly using the correct bin. Communicate clearly: regular reminders, feedback, and recognition. Engage staff: involve them in problem-solving and improvement. Give feedback that reinforces good practice and corrects errors without blame. Make waste safety a normal, expected part of every working day—not a topic that only comes up during inspections. Use posters, team meetings, and one-to-one conversations to keep waste safety visible.')
) AS f(display_order, question, answer)
  ON fc.slug = 'segregation-training'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );

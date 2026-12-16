/*
# Practical Waste Segregation course: SEO meta + 16 modules

1. Purpose
   The "Practical Waste Segregation and Staff Training for Healthcare Environments"
   course currently holds five placeholder modules (zero lessons anywhere in the
   database). This migration installs the full 16-module structure and refreshed
   SEO/description/syllabus content supplied by the course author
   (course_packages/practical-waste-segregation-staff-training.json).

2. Changes
   - `courses`: updated title, description, duration, level, target_audience,
     syllabus (16 module titles), seo_title, seo_description, seo_keywords.
   - `modules`: the five placeholder modules are removed by deletion; sixteen new
     modules inserted, referenced by the course slug (stable) not copied id.
   - A second UPDATE statement re-sets the SEO fields, because the courses
     auto-populate trigger derives SEO from title/description and would overwrite
     the values set in the first UPDATE.

3. Notes
   - Lesson content is added in follow-up migrations (3 lessons per module,
     48 lessons total).
   - FAQs are added in a separate migration (category 'Segregation Training').
   - The placeholder modules had no lessons and no enrollments reference them,
     so deleting them loses no user data.
*/

UPDATE courses SET
  title = 'Practical Waste Segregation and Staff Training for Healthcare Environments: Sector-Specific Protocols for Clinics, Care Homes & Practices',
  description = 'Master practical waste segregation and staff training across healthcare settings. Sector-specific protocols for beauty clinics, care homes, dental practices, acupuncture clinics & more. 16-module certified course.',
  duration = '16 modules, approx. 10-12 hours, self-paced',
  level = 'All Levels',
  target_audience = 'Clinic managers and practice owners. Lead nurses and infection control leads. Care home managers and senior carers. Dental practice managers. Aesthetic clinic owners. Anyone responsible for training staff on waste management in a healthcare setting.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Business Case for Waste Segregation: Cost, Carbon, and Compliance'),
    jsonb_build_object('title', 'The HTM 07-01 Colour-Coding System: Every Stream, Every Container'),
    jsonb_build_object('title', 'The Decision Framework: How to Make the Right Bin Decision Every Time'),
    jsonb_build_object('title', 'Sharps Safety and Disposal: Containers, Handling, and Needlestick Protocols'),
    jsonb_build_object('title', 'Waste Station Setup: Practical Layout for Every Setting'),
    jsonb_build_object('title', 'Train the Trainer: Delivering Effective 15-Minute Waste Safety Sessions'),
    jsonb_build_object('title', 'Sector Focus: Beauty & Aesthetics Clinics'),
    jsonb_build_object('title', 'Sector Focus: Care Homes and Residential Settings'),
    jsonb_build_object('title', 'Sector Focus: Dental Practices'),
    jsonb_build_object('title', 'Sector Focus: Acupuncture and Complementary Therapies'),
    jsonb_build_object('title', 'Sector Focus: Tattoo and Piercing Studios'),
    jsonb_build_object('title', 'Sector Focus: Podiatry and Chiropody Practices'),
    jsonb_build_object('title', 'Sector Focus: Veterinary Practices and Other Healthcare Settings'),
    jsonb_build_object('title', 'Monitoring, Audit, and Continuous Improvement'),
    jsonb_build_object('title', 'Building a Waste Safety Culture: Leadership, Communication, and Engagement'),
    jsonb_build_object('title', 'Final Assessment and Certification: Demonstrating Waste Segregation Competence')
  )
WHERE slug = 'practical-waste-segregation-staff-training';

UPDATE courses SET
  seo_title = 'Waste Segregation Training | Waste Institute',
  seo_description = 'Master practical waste segregation and staff training across healthcare settings. Sector-specific protocols for beauty clinics, care homes & dental practices.',
  seo_keywords = 'practical waste segregation training healthcare, clinical waste staff training course, healthcare waste segregation protocols, sector-specific waste training UK, beauty clinic waste training, care home clinical waste segregation, dental practice waste training, acupuncture clinic waste protocol, tattoo studio waste segregation training, podiatry waste training, veterinary practice waste training, healthcare waste train the trainer, how to train staff on clinical waste segregation, sector specific clinical waste examples, care home offensive waste training, dental amalgam waste training, beauty salon clinical waste staff training'
WHERE slug = 'practical-waste-segregation-staff-training';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'practical-waste-segregation-staff-training');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Business Case for Waste Segregation: Cost, Carbon, and Compliance',
   'Waste segregation is often seen as a compliance burden, but the organisations that get it right discover it saves money, reduces carbon emissions, and makes operations more efficient. The three drivers: cost (offensive waste is cheaper than clinical waste, general cheaper still), carbon (the NHS 20:20:60 target), and compliance (the Environment Agency requirement to rigorously segregate at source and audit on an ongoing basis). Includes a practical exercise calculating potential savings in your own organisation.'),
  (2,
   'The HTM 07-01 Colour-Coding System: Every Stream, Every Container',
   'The HTM 07-01 colour-coding system is the UK standard for healthcare waste segregation. Every stream and container: yellow bags (infectious waste requiring incineration), orange bags (infectious waste suitable for alternative treatment), tiger bags (offensive/hygiene waste), purple containers (cytotoxic/cytostatic), blue containers (non-hazardous medicines), red containers (anatomical waste), black bags (domestic), and sharps container lid colours. Includes a comprehensive quick-reference chart suitable for display in any setting.'),
  (3,
   'The Decision Framework: How to Make the Right Bin Decision Every Time',
   'Every waste item requires a decision. This module teaches the sequence of questions that leads staff to the correct bin instinctively: is it a sharp? Is it contaminated with blood or bodily fluids? Is the patient known to have an infection? Is it contaminated with a medicine or chemical? Covers the critical distinction between clinical and offensive waste, the 7kg rule for offensive waste, and a scenario-based exercise applying the framework to twenty common waste items.'),
  (4,
   'Sharps Safety and Disposal: Containers, Handling, and Needlestick Protocols',
   'Sharps are the highest-risk waste stream in any healthcare setting. The complete sharps lifecycle: container colour codes (yellow, orange, and purple lids), container requirements (handles, temporary closure, fill lines, labelling), safe handling protocols (dispose at point of use, never recap, never retrieve), and needlestick injury response including the documentation and follow-up requirements of the Sharps Regulations 2013. Includes a sharps container audit checklist and a needlestick response protocol.'),
  (5,
   'Waste Station Setup: Practical Layout for Every Setting',
   'A compliant waste system requires the right containers in the right places at every point of use, so correct disposal is the easiest option. What each station needs, positioning rules (sharps containers within arm''s reach, never on the floor; clinical waste bags in foot-operated pedal bins), managing shared workspaces, and assigning responsibilities. Includes setup diagrams and daily checklists for treatment rooms, care home bedrooms, dental surgeries, and mobile practice.'),
  (6,
   'Train the Trainer: Delivering Effective 15-Minute Waste Safety Sessions',
   'Training is not a one-off event, but finding time in busy settings is a challenge. How to structure a 15-minute session: a clear learning objective, three key messages, a practical demonstration, and a check for understanding. Techniques for different learning styles, using real items from your setting, and checking competency through observation and documentation audits. Includes a downloadable training template and an adaptable session plan.'),
  (7,
   'Sector Focus: Beauty & Aesthetics Clinics',
   'Beauty and aesthetics clinics generate clinical, offensive, and municipal waste — often in the same treatment session. Specific streams: bloodied cotton pads and contaminated gloves from injectables (clinical), non-infectious contaminated soft waste (offensive, subject to the 7kg rule), clean packaging (municipal). Injectable waste: botulinum toxin is cytotoxic (purple), dermal fillers are medicinal (yellow). Includes a beauty clinic waste station setup and sector-specific quick-reference guide.'),
  (8,
   'Sector Focus: Care Homes and Residential Settings',
   'Care homes generate large volumes of offensive waste alongside clinical waste from nursing care. Specific streams: nappies, incontinence pads, sanitary waste and non-infectious PPE (offensive); wound dressings, catheter bags, stoma bags and waste from residents with infections (clinical); injection needles and glucose lancets (sharps). Managing high staff turnover and agency staff, and waste in residents'' rooms, communal bathrooms, and treatment rooms. Includes a care home training template and quick-reference guide.'),
  (9,
   'Sector Focus: Dental Practices',
   'Dental practices generate a unique mix: amalgam, sharps, infectious waste, and offensive waste. Amalgam waste contains mercury and requires specialist disposal with mercury suppressant containers. Specific streams: amalgam capsules and extracted teeth with amalgam restorations; dental needles, scalpel blades and endodontic files (sharps); bloodied gauze and suction tubing (infectious); non-infectious PPE (offensive). Audit requirements for practices producing less than 5 tonnes per year. Includes a dental waste station setup and quick-reference guide.'),
  (10,
   'Sector Focus: Acupuncture and Complementary Therapies',
   'Acupuncture and complementary therapy clinics generate sharps (needles), clinical waste (bloodied swabs), and offensive waste (non-infectious couch roll, wipes). A relatively simple waste profile requiring consistent application. Practical realities for small practices and solo practitioners: portable sharps containers, compact waste stations, and collection arrangements with licensed carriers. Includes an acupuncture clinic waste station setup and quick-reference guide.'),
  (11,
   'Sector Focus: Tattoo and Piercing Studios',
   'Tattoo and piercing studios generate sharps, clinical waste, offensive waste, and hazardous chemical waste. Specific streams: tattoo needles, cartridges and piercing needles (orange-lidded sharps); contaminated gloves, wipes and ink-contacting waste (clinical); non-infectious soft waste subject to the 7kg rule (offensive); solvents and disinfectants requiring COSHH assessment (chemical). Includes a tattoo studio waste station setup and quick-reference guide.'),
  (12,
   'Sector Focus: Podiatry and Chiropody Practices',
   'Podiatry practices generate sharps (scalpel blades, needles, nail nippers), clinical waste (bloodied dressings), offensive waste (nail clippings, skin), and municipal waste (packaging). Practical realities for mobile and domiciliary practitioners: portable waste systems, written authorisation from care homes when disposing of clinical waste on-site, and permission from patients when disposing of waste at their home. Includes a podiatry waste station setup and quick-reference guide.'),
  (13,
   'Sector Focus: Veterinary Practices and Other Healthcare Settings',
   'Veterinary practices, laboratories, and other healthcare settings generate unique waste streams. Veterinary practices produce anatomical waste, infectious waste, sharps, and offensive waste — the same categories as human healthcare with different patient types. Laboratories produce infectious, chemical, and sharps waste. Audit requirements for settings producing less than 5 tonnes per year. Includes a veterinary waste station setup and a quick-reference guide for other settings.'),
  (14,
   'Monitoring, Audit, and Continuous Improvement',
   'Compliance is a continuous process of monitoring, documenting, and improving. What to check: sharps container fill levels, clinical waste bag labelling, storage security, and documentation retention. Audit frequency and methodology (monthly for busy settings), documenting findings, and feeding them into improvement. Using audit data to track segregation rates, identify contamination hotspots, and target training. Includes a comprehensive audit checklist and template audit report.'),
  (15,
   'Building a Waste Safety Culture: Leadership, Communication, and Engagement',
   'Waste safety is about culture — the shared values and behaviours that determine what people do when no one is watching. The elements of a waste safety culture: leadership by example, clear communication, and staff engagement. How leaders set the tone, how to communicate through meetings, posters, and conversations, and how to give feedback that reinforces good practice without blame. Includes a culture assessment tool.'),
  (16,
   'Final Assessment and Certification: Demonstrating Waste Segregation Competence',
   'The final module brings everything together. Revision of the core principles from all sixteen modules, a comprehensive scenario-based assessment testing segregation decisions and training techniques across real healthcare situations, and your Certificate of Completion. Concludes with guidance on continuing professional development: staying updated with HTM 07-01 revisions, NHS Clinical Waste Strategy updates, and changes to waste regulations.')
) AS m(display_order, title, description)
  ON c.slug = 'practical-waste-segregation-staff-training'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

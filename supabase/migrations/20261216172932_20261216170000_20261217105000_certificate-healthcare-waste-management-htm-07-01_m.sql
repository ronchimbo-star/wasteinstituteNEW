/*
# Certificate in Healthcare Waste Management (HTM 07-01): SEO meta + 25-module structure

1. Purpose
   The flagship "Certificate in Healthcare Waste Management: HTM 07-01 Compliance,
   Auditing & Sustainable Practice Across Healthcare Sectors" course previously held
   a 5-module structure with 15 authored lessons. This migration installs the full
   25-module structure supplied by the course author while preserving all existing
   authored content.

2. Changes
   - `modules`: the five existing modules are renamed/re-ordered to the package
     titles and descriptions where they map onto the new outline (display orders
     1, 2, 10, 13, 19). Their 15 authored lessons remain attached. Twenty new
     modules are inserted for the remaining package outline positions.
   - `courses`: updated title, description, duration, level, target_audience and
     syllabus (25 titles, in order).

3. Notes
   - Lesson content for the 20 new modules is added in follow-up migrations
     (3 lessons per module); the 5 preserved modules keep their existing lessons.
   - FAQs are added in a separate migration.
   - SEO fields are set in a second UPDATE at the end of this migration because an
     automatic populate trigger may otherwise overwrite seo_title/seo_description.
   - Reference the course by its slug (stable), never by copied id.
*/

-- 1. Re-title and re-position the five existing modules that map onto the new outline
UPDATE modules
SET title = 'The Legal Framework for Healthcare Waste: Duty of Care, HTM 07-01, and the Regulatory Landscape',
    description = 'Every healthcare waste producer in the UK operates within a complex regulatory framework that determines how waste must be classified, segregated, stored, transported, and disposed of. This module establishes the legal foundation for everything that follows: the Environmental Protection Act 1990 and your Duty of Care, the Controlled Waste Regulations, the Hazardous Waste Regulations (England and Wales) or Special Waste Regulations (Scotland), and HTM 07-01 — the regulatory waste management guidance for all health and care settings in England and Wales. You will learn the roles of the Environment Agency and Environmental Health Officers, and the consequences of non-compliance: enforcement action, fines, prosecution, and reputational damage.',
    display_order = 1
WHERE course_id = (SELECT id FROM courses WHERE slug = 'certificate-healthcare-waste-management-htm-07-01')
  AND title = 'The Legal Landscape of Healthcare Waste';

UPDATE modules
SET title = 'Waste Classification Under HTM 07-01 and WM3: Clinical, Hazardous, Offensive, and Municipal',
    description = 'Correct classification at the point of production is the single most important determinant of whether your waste is handled, treated, and disposed of legally. This module teaches the HTM 07-01 and WM3 classification framework: infectious, highly infectious, sharps, pharmaceutical, cytotoxic and cytostatic, and offensive waste. You will learn the clinical waste definition, the offensive waste distinction, and the critical rule that failure to segregate cytotoxic and/or cytostatic medicines from other medicines means the entire medicinal waste stream must be classified as hazardous. Includes a classification decision tree and an item-by-item guide.',
    display_order = 2
WHERE course_id = (SELECT id FROM courses WHERE slug = 'certificate-healthcare-waste-management-htm-07-01')
  AND title = 'Demystifying HTM 07-01';

UPDATE modules
SET title = 'The Waste Hierarchy and Sustainable Healthcare Waste Management',
    description = 'HTM 07-01 is not just about compliance — it is about sustainability. The waste hierarchy — reduce, reuse, recycle, recover, dispose — is central to the guidance, and the NHS Clinical Waste Strategy sets ambitious targets for reducing carbon emissions and improving resource efficiency. This module covers the hierarchy in practice, the 55% non-clinical reuse/recycling target, and the Net Zero commitments, together with practical strategies for applying the hierarchy in your setting. Includes a waste hierarchy assessment tool.',
    display_order = 10
WHERE course_id = (SELECT id FROM courses WHERE slug = 'certificate-healthcare-waste-management-htm-07-01')
  AND title = 'The Waste Hierarchy in Practice';

UPDATE modules
SET title = 'Waste Audits: Internal Monitoring and Pre-Acceptance Audit Requirements',
    description = 'Waste audits are not optional. The Environment Agency requires healthcare waste producers to conduct internal audits, and waste treatment facilities require pre-acceptance audit reports before accepting waste. This module covers both types: what to check, how to document findings, audit frequency and methodology, and the key performance indicators regulators expect. The audit report must compare your practice with the requirements of HTM 07-01 and WM3. Includes a comprehensive audit checklist and a template audit report.',
    display_order = 13
WHERE course_id = (SELECT id FROM courses WHERE slug = 'certificate-healthcare-waste-management-htm-07-01')
  AND title = 'Mastering the Internal Waste Audit';

UPDATE modules
SET title = 'Inspection Readiness: Preparing for EHO and Environment Agency Inspections',
    description = 'Inspections are not something to fear — they are an opportunity to demonstrate compliance. But they require preparation. This module covers what Environmental Health Officers and Environment Agency officers typically ask for, the most common compliance failures found in healthcare settings, the role of the pre-acceptance audit in inspection, and how to prepare: organising documentation, ensuring containers are correctly labelled, checking storage areas, and briefing staff. Includes a mock inspection checklist and a preparation timeline.',
    display_order = 19
WHERE course_id = (SELECT id FROM courses WHERE slug = 'certificate-healthcare-waste-management-htm-07-01')
  AND title = 'Preparing for External Inspection';

-- 2. Insert the twenty new modules for the remaining outline positions
INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (3,
   'The HTM 07-01 Colour-Coding System: Every Stream, Every Container, Every Rule',
   'The HTM 07-01 colour-coding system is the UK standard for healthcare waste segregation. It is not optional — it is the framework that determines whether your waste is treated correctly or rejected at the waste facility. This module teaches every stream and its colour code: yellow bags for infectious waste requiring incineration, orange bags for infectious waste suitable for alternative treatment, tiger bags for offensive/hygiene waste, purple for cytotoxic and cytostatic waste, blue for non-hazardous medicines, red for anatomical waste, and black for domestic/municipal waste. Concludes with a comprehensive quick-reference chart suitable for display in any healthcare setting.'),
  (4,
   'Sharps Waste Management: Containers, Colour Codes, and Safe Disposal Protocols',
   'Sharps are the highest-risk waste stream in any healthcare setting, carrying the risk of needlestick injury and bloodborne virus transmission. This module covers the complete sharps lifecycle: yellow-lidded containers for sharps contaminated with medicines or chemicals, orange-lidded for sharps not contaminated with medical products, purple-lidded exclusively for cytotoxic/cytostatic contamination. Includes container standards, fill-line management, safe handling protocols, a sharps container audit checklist, and a needlestick injury response protocol.'),
  (5,
   'Infectious Waste: The Yellow and Orange Streams Explained',
   'Infectious waste is the largest and most complex waste stream in healthcare, requiring segregation into either the yellow stream (for incineration) or the orange stream (for alternative treatment). This module explains the distinction, the treatment options for each stream, and the cost and environmental implications of stream choice. You will learn practical decision rules for common items — dressings, swabs, PPE, tubing and bags — plus a decision tree for yellow versus orange selection and how correct segregation contributes to the NHS 20:20:60 target.'),
  (6,
   'Offensive/Hygiene Waste: The Tiger Bag Stream and the 20:20:60 Target',
   'Offensive/hygiene waste is the middle ground between clinical and general waste: non-infectious waste that may cause offence due to its appearance, odour, or wetness. In England it goes into yellow bags with a black stripe — tiger bags — and may be sent to energy-from-waste or landfill, which is significantly cheaper and less carbon-intensive than incineration. This module covers the NHS 20:20:60 target, practical decision rules for used PPE, sanitary waste, nappies and couch roll, and includes a 20:20:60 compliance checklist.'),
  (7,
   'Cytotoxic and Cytostatic Waste: The Purple Stream and High-Temperature Incineration',
   'Cytotoxic and cytostatic medicines are classified as hazardous waste and require specialist disposal. Every item contaminated with these substances must be segregated into the purple stream and sent for high-temperature incineration. This module covers the hazard properties that define the stream (HP6, HP7, HP10, HP11 and potentially HP5), the purple and yellow striped bags for contaminated items, purple-topped sharps bins, and practical protocols for identifying, segregating and routing cytotoxic waste. Includes a cytotoxic waste decision tree.'),
  (8,
   'Medicinal Waste: Blue Containers, Non-Hazardous Medicines, and Pharmaceutical Segregation',
   'Medicinal waste ranges from expired pharmaceuticals to partially used syringes, and correct segregation — distinguishing cytotoxic from non-cytotoxic — is essential for compliance and cost control. This module covers blue containers for non-hazardous pharmaceuticals, yellow containers for infectious waste contaminated with non-hazardous pharmaceuticals, and purple for cytotoxic medicines. You will learn the mirror hazardous category, and how to manage expired stock, surplus medicines, and patient-returned medicines. Includes a medicinal waste decision tree.'),
  (9,
   'Anatomical Waste: Red Containers and Recognisable Human Tissue',
   'Anatomical waste is the most heavily regulated waste stream in healthcare. Recognisable human tissue requires specialist disposal through incineration only, in dedicated red-lidded UN approved containers. This module covers what constitutes anatomical waste, the distinction between infectious and non-infectious anatomical waste, and the specific storage, transport and documentation requirements for each. Includes an anatomical waste protocol template.'),
  (11,
   'Waste Minimisation, Segregation, and Storage: Practical Implementation',
   'Correct classification and colour coding are meaningless without practical implementation at the point of care. This module covers the operational realities of waste minimisation, segregation, and storage: eliminating waste at source, right-sizing containers, disposing of waste immediately and as close to the point of use as possible into UN 3291 approved containers, closing bags with a swan-neck ratchet tag, and storing all waste in a designated, safe, lockable area while awaiting uplift. Includes a waste station setup guide and a daily storage compliance checklist.'),
  (12,
   'Container Selection, Labelling, and Packaging: UN 3291 and Beyond',
   'The right container in the right place with the right label is the foundation of compliant healthcare waste management. This module covers UN 3291 approved bags and containers, sharps container standards for puncture resistance and closure, labelling requirements identifying the waste type and point of origin, and dating of sharps containers at assembly and disposal. Includes practical steps for assembling containers, completing labels, and sealing bags using the swan-neck technique, plus a container selection guide and labelling compliance checklist.'),
  (14,
   'Consignment Notes, Transfer Notes, and Waste Documentation',
   'Documentation is what proves your compliance. Every waste transfer must be accompanied by the correct paperwork, and every producer must retain records for the required period. This module covers consignment notes with full written descriptions including correct EWC codes, multi-coded wastes and List of Waste codes, and record retention — typically three years for hazardous waste consignment notes. Includes a documentation checklist and a template record-keeping system organised for instant production during an inspection.'),
  (15,
   'Working with Waste Carriers and Treatment Facilities',
   'Your waste carrier and treatment facility are critical partners in your compliance. If they are not licensed, or the waste is not suitable for their permit, you are liable. This module covers checking carrier registration with the Environment Agency, waste pre-acceptance requirements and audit reports, how treatment facilities assess waste suitability against their permit conditions, and what to do if a collection is rejected. Includes a waste carrier audit checklist.'),
  (16,
   'Healthcare Waste Policy: Developing and Implementing a Compliant Framework',
   'A written waste policy is the foundation of compliance — and the first thing an inspector will ask to see. This module covers the development of a healthcare waste policy covering classification and segregation procedures, container selection and labelling, storage, collection arrangements, training and competency, audit and monitoring, and incident response. You will learn how to implement the policy and keep it under review. Includes a template waste policy and a policy implementation checklist.'),
  (17,
   'Staff Training and Competency: Building a Waste Safety Culture',
   'Waste compliance is only as good as the people doing it. This module covers how to deliver effective waste training — short, practical sessions covering colour codes, segregation rules, container selection, and incident response — and how to check understanding through observation and questioning. It addresses the challenges of staff turnover, agency staff, and locum workers. Includes a training session template, a competency assessment checklist, and a quick-reference guide for waste stations.'),
  (18,
   'Infection Prevention and Control: The Link Between Waste and Infection Risk',
   'Waste management and infection prevention are inseparable. This module covers the chain of infection and how correct waste disposal breaks it, the Standard Infection Prevention and Control Precautions that apply to waste, and the specific infection risks of different streams — sharps and bloodborne viruses, infectious waste cross-contamination, and the role of correct segregation. Includes spillage management for blood and body fluids and a spillage response kit checklist.'),
  (20,
   'Healthcare Waste in Community and Domiciliary Settings',
   'Healthcare waste management is not confined to hospitals and clinics. Community healthcare providers, domiciliary care workers, and mobile practitioners generate waste that must be managed safely wherever care is delivered. This module covers portable UN 3291 containers, small community sharps boxes, safe transport, secure storage between sessions, and end-of-session disposal plans. Includes a community waste kit checklist and a domiciliary waste protocol template.'),
  (21,
   'Healthcare Waste in Dental Practices, Care Homes, and Veterinary Settings',
   'Different healthcare settings generate different waste profiles. Dental practices produce amalgam waste requiring specialist disposal with mercury suppressant containers. Care homes produce large volumes of offensive waste — nappies and incontinence pads — requiring careful segregation. Veterinary practices generate anatomical, infectious, and sharps waste under the same HTM 07-01 compliance obligations. This module covers sector-specific requirements and audit frequencies, with waste guides and audit checklists for each setting.'),
  (22,
   'Confidential Waste and Secure Document Destruction in Healthcare',
   'Healthcare organisations handle some of the most sensitive information imaginable. When records are no longer needed they cannot simply be thrown into general waste. This module covers confidential waste — any material identifying a patient, employee, or business-sensitive information — and its secure handling up to final destruction: shredding, pulping, or incineration, GDPR and BS EN15713 compliance, secure storage and transportation, audit trails, and certificates of destruction. Includes a confidential waste audit checklist and a destruction certificate template.'),
  (23,
   'Waste Data, Reporting, and Continuous Improvement',
   'Compliance is not a destination — it is a journey, and continuous improvement requires data. This module covers what to measure: waste volumes by stream, segregation compliance rates, costs per collection, and carbon emissions, alongside the NHS Clinical Waste Strategy key performance indicators. You will learn how to use data to identify contamination hotspots, target training, and right-size collection schedules, and how to present waste data to senior management, commissioners, and regulators. Includes a waste data tracking template and a quarterly reporting dashboard.'),
  (24,
   'Incident Management: Needlestick Injuries, Spillages, and Reporting',
   'Even with the best systems, incidents happen. How you respond determines whether a minor incident becomes a compliance failure or a demonstration of professional competence. This module covers the needlestick injury protocol, spillage management for blood and body fluids, RIDDOR reporting thresholds and process, and the documentation and follow-up required by the Health and Safety (Sharp Instruments in Healthcare) Regulations 2013. Includes an incident report template and a root cause analysis framework.'),
  (25,
   'Final Assessment and Certification: Demonstrating HTM 07-01 Competence',
   'The final module brings everything together. You will review the key concepts from all twenty-five modules — the legal framework, waste classification, colour coding, every waste stream, audits, documentation, and inspection readiness — then complete a comprehensive scenario-based assessment testing your ability to apply HTM 07-01 to real healthcare waste situations across hospitals, clinics, dental practices, care homes, and community settings. On successful completion you receive your Certificate of Completion, plus guidance on continuing professional development.')
) AS m(display_order, title, description)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

-- 3. Update course meta (title, description, duration, level, audience, syllabus)
UPDATE courses SET
  title = 'Certificate in Healthcare Waste Management: HTM 07-01 Compliance, Auditing & Sustainable Practice Across Healthcare Sectors',
  description = 'The complete UK certification in healthcare waste management. Master HTM 07-01 colour coding for every stream, waste classification under WM3, sharps and infectious waste protocols, offensive waste and the 20:20:60 target, internal and pre-acceptance audits, consignment notes, and EHO inspection readiness — across hospitals, clinics, dental practices, care homes, veterinary settings and community care. A 25-module certified course with practical tools, checklists and templates you can put to work immediately.',
  duration = '25 modules, approx. 16-20 hours, self-paced',
  level = 'All Levels',
  target_audience = 'NHS trusts and private hospital waste leads. Practice and operations managers. Dental practices, care homes, and veterinary clinics. Community and domiciliary healthcare providers. Infection prevention and control teams. Anyone responsible for healthcare waste compliance, audits, or inspection readiness in a health or care setting.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Legal Framework for Healthcare Waste: Duty of Care, HTM 07-01, and the Regulatory Landscape'),
    jsonb_build_object('title', 'Waste Classification Under HTM 07-01 and WM3: Clinical, Hazardous, Offensive, and Municipal'),
    jsonb_build_object('title', 'The HTM 07-01 Colour-Coding System: Every Stream, Every Container, Every Rule'),
    jsonb_build_object('title', 'Sharps Waste Management: Containers, Colour Codes, and Safe Disposal Protocols'),
    jsonb_build_object('title', 'Infectious Waste: The Yellow and Orange Streams Explained'),
    jsonb_build_object('title', 'Offensive/Hygiene Waste: The Tiger Bag Stream and the 20:20:60 Target'),
    jsonb_build_object('title', 'Cytotoxic and Cytostatic Waste: The Purple Stream and High-Temperature Incineration'),
    jsonb_build_object('title', 'Medicinal Waste: Blue Containers, Non-Hazardous Medicines, and Pharmaceutical Segregation'),
    jsonb_build_object('title', 'Anatomical Waste: Red Containers and Recognisable Human Tissue'),
    jsonb_build_object('title', 'The Waste Hierarchy and Sustainable Healthcare Waste Management'),
    jsonb_build_object('title', 'Waste Minimisation, Segregation, and Storage: Practical Implementation'),
    jsonb_build_object('title', 'Container Selection, Labelling, and Packaging: UN 3291 and Beyond'),
    jsonb_build_object('title', 'Waste Audits: Internal Monitoring and Pre-Acceptance Audit Requirements'),
    jsonb_build_object('title', 'Consignment Notes, Transfer Notes, and Waste Documentation'),
    jsonb_build_object('title', 'Working with Waste Carriers and Treatment Facilities'),
    jsonb_build_object('title', 'Healthcare Waste Policy: Developing and Implementing a Compliant Framework'),
    jsonb_build_object('title', 'Staff Training and Competency: Building a Waste Safety Culture'),
    jsonb_build_object('title', 'Infection Prevention and Control: The Link Between Waste and Infection Risk'),
    jsonb_build_object('title', 'Inspection Readiness: Preparing for EHO and Environment Agency Inspections'),
    jsonb_build_object('title', 'Healthcare Waste in Community and Domiciliary Settings'),
    jsonb_build_object('title', 'Healthcare Waste in Dental Practices, Care Homes, and Veterinary Settings'),
    jsonb_build_object('title', 'Confidential Waste and Secure Document Destruction in Healthcare'),
    jsonb_build_object('title', 'Waste Data, Reporting, and Continuous Improvement'),
    jsonb_build_object('title', 'Incident Management: Needlestick Injuries, Spillages, and Reporting'),
    jsonb_build_object('title', 'Final Assessment and Certification: Demonstrating HTM 07-01 Competence')
  )
WHERE slug = 'certificate-healthcare-waste-management-htm-07-01';

-- 4. Re-assert SEO fields (run after the trigger-fired populate so these values win)
UPDATE courses SET
  seo_title = 'Healthcare Waste Certificate | Waste Institute',
  seo_description = 'Comprehensive HTM 07-01 certificate course. Colour coding, waste hierarchy, audits, consignment notes, 20:20:60 targets & EHO inspection. 25-module certified training.',
  seo_keywords = 'HTM 07-01 healthcare waste management course, healthcare waste certificate UK, clinical waste management training, HTM 07-01 compliance course, healthcare waste colour coding chart, clinical waste segregation training, healthcare waste audit course, consignment note healthcare waste, offensive waste tiger bag training, 20:20:60 waste segregation target, healthcare waste duty of care, EHO healthcare waste inspection, what is HTM 07-01 healthcare waste guidance, how to segregate clinical waste UK healthcare, healthcare waste consignment note requirements, NHS 20:20:60 waste target explained, healthcare waste pre-acceptance audit'
WHERE slug = 'certificate-healthcare-waste-management-htm-07-01';
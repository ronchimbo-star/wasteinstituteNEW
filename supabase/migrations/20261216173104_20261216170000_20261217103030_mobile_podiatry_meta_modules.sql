/*
# Update Mobile Podiatry: Managing Waste Safely on the Go course: SEO meta + 8 modules

1. Purpose
   The "Mobile Podiatry: Managing Waste Safely on the Go — Domiciliary, Care Home &
   Community Waste Protocol" course held placeholder modules with no lessons. This
   migration installs the full 8-module structure and refreshed
   SEO/description/syllabus content supplied by the course author.

2. Changes
   - `courses`: updated title, description, duration, level, target_audience,
     syllabus (8 titles), and SEO fields (re-set in a second UPDATE at the end of
     the migration so the auto-populate trigger cannot overwrite authored values).
   - `modules`: placeholder modules (no lessons, no enrollments) deleted; 8 real
     modules inserted referencing the course by its slug (stable), not by copied id.

3. Notes
   - Lesson content is added in follow-up migrations (3 lessons per module).
   - FAQs are added in a separate migration.
   - Re-running is safe: module inserts are guarded with NOT EXISTS on
     (course_id, display_order, title).
*/

UPDATE courses SET
  title = 'Mobile Podiatry: Managing Waste Safely on the Go — Domiciliary, Care Home & Community Waste Protocol',
  description = 'Master mobile podiatry waste management. Portable sharps containers, care home authorisation, vehicle storage & domiciliary disposal rules. 8-module certified course.',
  duration = '8 modules, approx. 5-6 hours, self-paced',
  level = 'All Levels',
  target_audience = 'Mobile and domiciliary podiatrists. Foot health practitioners visiting clients at home. Podiatrists working in care homes and residential settings. Community podiatry teams. Anyone practising podiatry outside a fixed clinic.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Regulatory Framework for Mobile Podiatry Waste: PRFHC Requirements and Domiciliary Rules'),
    jsonb_build_object('title', 'Setting Up Your Portable Waste Kit: Bins, Bags, and Containers for Mobile Work'),
    jsonb_build_object('title', 'Sharps Management on the Move: Portable Containers and Safe Handling'),
    jsonb_build_object('title', 'Care Home Authorisation: Getting Permission and Documenting Compliance'),
    jsonb_build_object('title', 'Patient Permission: Domiciliary Waste Disposal and the Domestic Bin Rule'),
    jsonb_build_object('title', 'Transport and Vehicle Storage: Keeping Waste Safe Between Visits'),
    jsonb_build_object('title', 'End-of-Day Disposal: Returning to Base and Transferring to Your Waste Carrier'),
    jsonb_build_object('title', 'Incident Management and Inspection Readiness for Mobile Practice')
  )
WHERE slug = 'mobile-podiatry-managing-waste-safely';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'mobile-podiatry-managing-waste-safely');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Regulatory Framework for Mobile Podiatry Waste: PRFHC Requirements and Domiciliary Rules',
   'Mobile podiatry operates under the same waste regulations as clinic-based practice, but with additional requirements specific to domiciliary and community settings. This module establishes the legal and professional framework for mobile waste management. You will learn the PRFHC requirements for mobile practice. All PRFHC registrants must have authorisation in writing from care homes when wishing to dispose of clinical waste on-site. All registrants must follow the correct guidelines when disposing of clinical waste when working domiciliary and have permission (verbal or written) from patients to dispose of their waste on-site. It is the responsibility of all registrants to have appropriate sharps removal services set in place. The module explains the PRFHC position: the register takes no responsibility nor provides any support for any registrant who fails to follow clinical waste or sharps disposal guidelines or recommendations. You will learn the difference between working in a patient''s home and working in a care home. In a patient''s home, you need permission to dispose of waste on-site—and clinical waste and sharps must never go in domestic bins. In a care home, you need written authorisation before disposing of clinical waste on-site. The module concludes with a practical exercise: identifying which permissions you need for each setting where you work, and documenting them in a format you can retain for inspection.'),
  (2,
   'Setting Up Your Portable Waste Kit: Bins, Bags, and Containers for Mobile Work',
   'A mobile podiatrist needs a portable waste system that is compliant, practical, and easy to use in any setting. This module guides you through the setup of your mobile waste kit. You will learn what your portable kit needs: a portable sharps container that is lockable for transportation; clinical waste bags for contaminated items; offensive waste bags (tiger) for non-infectious soft waste; and general waste bags for non-contaminated packaging. You also need a secure container or bag to transport waste safely in your vehicle. The module covers portable sharps container selection. Community sharps containers must meet the same standards as clinic containers—puncture-resistant, leak-proof, with a temporary closure mechanism and secure locking for transport. Small community boxes do not require a handle, but must still be labelled with point of origin and date of assembly. You will learn how to position your portable waste kit in your vehicle: where to place containers, how to secure them, and how to maintain separation between clean supplies and waste. Sterile and soiled equipment must be stored separately. The module includes a mobile waste kit checklist you can use to set up your own kit.'),
  (3,
   'Sharps Management on the Move: Portable Containers and Safe Handling',
   'Sharps are the highest-risk waste stream for mobile podiatrists. You cannot simply drop a used scalpel blade into a bin and walk away—you must contain it, transport it, and dispose of it safely at the end of the day. This module covers sharps management for mobile practice. You will learn which portable sharps container to use: puncture-resistant, leak-proof, with a temporary closure mechanism and secure locking for transport. The container must be labelled with point of origin and date of assembly. You will learn safe handling protocols for mobile work. Dispose of sharps immediately at the point of use—into the portable container. Never recap needles without a safe recapping device. Keep the container on temporary lock between uses. Never leave a sharps container at a patient''s home. The module covers what to do if a sharps container is dropped or damaged during transport. Seal the damaged container within a secondary rigid container if possible, label it clearly, and contact your waste contractor for advice. The module includes a mobile sharps handling protocol and a needlestick injury response plan for community settings.'),
  (4,
   'Care Home Authorisation: Getting Permission and Documenting Compliance',
   'Care homes are a major setting for mobile podiatry. But before you dispose of any clinical waste on-site, you need written authorisation. The PRFHC is explicit: all registrants must have authorisation in writing from care homes when wishing to dispose of clinical waste on-site. This module covers the care home authorisation process. You will learn what authorisation looks like: a written agreement from the care home manager confirming that you may dispose of clinical waste in their waste stream. The agreement should specify which waste streams are permitted (clinical waste, sharps, offensive waste) and which are not. You will learn how to approach care homes: explain your waste protocols, show your portable waste kit, and provide assurance that you will comply with their waste management arrangements. Many care homes welcome mobile podiatrists who can demonstrate professional waste management. The module covers the documentation you need: keep a copy of the written authorisation with your waste records. If a care home does not provide authorisation, you must transport all waste back to your base for disposal. The module includes a care home authorisation letter template and a documentation checklist.'),
  (5,
   'Patient Permission: Domiciliary Waste Disposal and the Domestic Bin Rule',
   'Working in a patient''s home is different from working in a care home. You need permission to dispose of waste on-site—and clinical waste and sharps must never go in domestic bins. This module covers patient permission for domiciliary waste disposal. The PRFHC states: all registrants must follow the correct guidelines when disposing of clinical waste when working domiciliary and have permission (verbal or written) from patients to dispose of their waste on-site. You will learn what can and cannot go in a patient''s domestic bin. Non-contaminated general waste—clean packaging, wrappers, non-contaminated paper—may be disposed of in a patient''s domestic refuse with permission. Clinical waste (bloodied dressings, contaminated gloves) and sharps must never go in domestic bins. They must be transported back to your base and disposed of through a licensed waste carrier. The module covers the practical conversation with patients: explaining what you will take away, what can go in their bin with permission, and why clinical waste cannot. Most patients are understanding when the reasons are explained. The module includes a patient permission record template and a domiciliary waste protocol.'),
  (6,
   'Transport and Vehicle Storage: Keeping Waste Safe Between Visits',
   'Your vehicle is a mobile waste storage unit. Between visits, you may be carrying sharps, clinical waste, and offensive waste. The way you store and transport this waste determines whether you are compliant or at risk. This module covers vehicle storage and transport requirements. You will learn how to store waste safely in your vehicle: secure containers, separation from clean supplies, and protection from damage or spillage. Sterile and soiled equipment must be stored separately. The module covers the legal requirements for transporting waste. Clinical waste must be transported by a registered waste carrier—but as a mobile practitioner, you are transporting waste from the point of production to your base, not to a treatment facility. You must ensure your vehicle is suitable for the waste you carry: secure storage, leak-proof containers, and protection from unauthorised access. You will learn what to do if a spillage occurs during transport: contain the spillage, clean up using a spillage kit, and dispose of contaminated materials correctly. The module includes a vehicle spillage response protocol. The module includes a vehicle waste storage checklist and a daily transport log template.'),
  (7,
   'End-of-Day Disposal: Returning to Base and Transferring to Your Waste Carrier',
   'At the end of the day, the waste you have collected must be disposed of correctly. This module covers the end-of-day disposal process for mobile podiatrists. You will learn how to transfer waste from your mobile kit to your base storage. Clinical waste bags go into your clinical waste storage area. Sharps containers go into your sharps storage area. Offensive waste goes into your offensive waste storage area. General waste goes into your general waste bin. The module covers the documentation requirements. You must record the waste you have collected—quantity, type, and date. This documentation feeds into your waste transfer notes and consignment notes. You must retain records and make them available for inspection. You will learn how to work with your waste carrier. Your carrier collects from your base on a scheduled basis. You must ensure containers are ready for collection: sealed, labelled, and within the fill line. The module covers what to do if you have more waste than your storage can accommodate. You may need to arrange additional collections or adjust your schedule. The module includes an end-of-day disposal checklist and a waste transfer note template.'),
  (8,
   'Incident Management and Inspection Readiness for Mobile Practice',
   'Even with the best protocols, incidents happen. A needlestick injury. A spillage in a patient''s home. A sharps container damaged in transit. How you respond determines whether a minor incident becomes a compliance failure or a demonstration of professional competence. This module covers incident management for mobile podiatry. You will learn the needlestick injury protocol: encourage bleeding, wash with soap and water, seek urgent medical advice, report and document. The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 require documentation and follow-up. The module covers spillage management in a patient''s home. You need a spillage kit in your mobile waste kit: gloves, apron, disinfectant granules or solution, paper towels, scoop and scraper, and waste bags. The protocol is the same as in a clinic: prevent access, apply disinfectant, pick up congealed material, clean with disinfectant solution, and dispose of equipment and PPE correctly. The module explains inspection readiness. If an Environmental Health Officer or care home manager asks about your waste arrangements, you should be able to show: your portable waste kit, your written authorisations, your waste documentation, and your incident records. The module concludes with a final assessment and certification. On successful completion, you receive your Certificate of Completion in Mobile Podiatry Waste Management.')
) AS m(display_order, title, description)
  ON c.slug = 'mobile-podiatry-managing-waste-safely'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

/*
# Re-assert SEO fields after the auto-populate trigger
   The add_seo_auto_populate_triggers trigger may overwrite seo_title and
   seo_description when a course row is updated. This final statement re-sets
   the authored SEO values so they win.
*/

UPDATE courses SET
  seo_title = 'Mobile Podiatry Waste | Waste Institute',
  seo_description = 'Master mobile podiatry waste management. Portable sharps containers, care home authorisation, vehicle storage & domiciliary disposal rules. 8-module certified course.',
  seo_keywords = 'mobile podiatry waste management course, domiciliary podiatry waste disposal, mobile podiatrist sharps container, podiatry home visit waste protocol, portable sharps container podiatry, care home clinical waste authorisation podiatry, podiatry vehicle waste storage, mobile podiatry clinical waste bags, domiciliary podiatry infection control, podiatry waste transport requirements, community podiatry waste disposal, mobile foot health practitioner waste, how do mobile podiatrists dispose of sharps, can a podiatrist put waste in a patient''s bin, portable sharps container for home visits podiatry, care home waste disposal podiatrist permission, domiciliary podiatry waste policy template'
WHERE slug = 'mobile-podiatry-managing-waste-safely';

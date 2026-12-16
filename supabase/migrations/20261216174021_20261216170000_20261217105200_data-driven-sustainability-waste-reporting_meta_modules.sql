/*
# Data-Driven Sustainability course: SEO meta + 12 modules

1. Purpose
   The existing "Data-Driven Sustainability" course held five placeholder modules
   with zero lessons. This migration installs the full 12-module structure and
   refreshed SEO/description/syllabus content supplied by the course author.

2. Changes
   - `courses`: updated title, description, duration, level, seo_title,
     seo_description, seo_keywords, target_audience, syllabus (12 titles).
   - `modules`: the five placeholder modules are removed by deletion; twelve new
     modules inserted referencing the course by its slug (stable), not by copied id.

3. Notes
   - The old placeholder modules had no lessons and no enrollments reference them,
     so deleting them loses no user data.
   - Lesson content is added in follow-up migrations (3 lessons per module).
   - FAQs are added in a separate migration.
   - SEO fields are re-asserted in a second UPDATE at the end of this migration
     because an automatic populate trigger may otherwise overwrite them.
*/

UPDATE courses SET
  title = 'Data-Driven Sustainability: Optimising Waste Reporting, ESG Metrics & Resource Efficiency for Healthcare Businesses',
  description = 'Turn your waste data into business value. Learn to collect and audit the waste data you already hold, measure your segregation performance against the NHS 20:20:60 target, calculate carbon emissions per stream, respond credibly to customer and lender ESG requests, and produce a professional sustainability report with GreenRegistry.org. A 12-module certified course for healthcare businesses that want reporting to pay for itself.',
  duration = '12 modules, approx. 8-10 hours, self-paced',
  level = 'All Levels',
  target_audience = 'Healthcare SME owners and directors. Practice and operations managers. Sustainability and ESG leads. Operations and quality managers who must answer customer, tender, or lender sustainability data requests across clinics, dental practices, care homes, and aesthetic businesses.',
  syllabus = jsonb_build_array(
    jsonb_build_object('title', 'The Sustainability Reporting Landscape: UK SRS, SECR, and What Applies to Your Business'),
    jsonb_build_object('title', 'Waste Data Fundamentals: What You Already Have and Where to Find It'),
    jsonb_build_object('title', 'The NHS 20:20:60 Target: Measuring and Reporting Segregation Performance'),
    jsonb_build_object('title', 'Waste Carbon Footprint: Calculating Emissions from Your Waste Streams'),
    jsonb_build_object('title', 'Responding to Supply Chain Data Requests: What Customers and Lenders Are Asking'),
    jsonb_build_object('title', 'Using GreenRegistry.org to Generate Your First ESG Report'),
    jsonb_build_object('title', 'From Data to Action: Identifying Waste Reduction and Cost Saving Opportunities'),
    jsonb_build_object('title', 'Documentation and Audit Trails: Proving Your Data is Credible'),
    jsonb_build_object('title', 'Communicating Your Sustainability Story: Marketing, Tenders, and Client Trust'),
    jsonb_build_object('title', 'Scope 3 and Supply Chain: Engaging Your Own Suppliers for Better Data'),
    jsonb_build_object('title', 'Continuous Improvement: Setting Targets, Monitoring Progress, and Re-Auditing'),
    jsonb_build_object('title', 'Final Assessment and Certification: Demonstrating Data-Driven Sustainability Competence')
  )
WHERE slug = 'data-driven-sustainability-waste-reporting';

DELETE FROM modules
WHERE course_id = (SELECT id FROM courses WHERE slug = 'data-driven-sustainability-waste-reporting');

INSERT INTO modules (course_id, title, description, display_order)
SELECT c.id, m.title, m.description, m.display_order
FROM courses c
JOIN (VALUES
  (1,
   'The Sustainability Reporting Landscape: UK SRS, SECR, and What Applies to Your Business',
   'Sustainability reporting is evolving rapidly. The UK Sustainability Reporting Standards (UK SRS S1 and S2) were published in final form on 25 February 2026, based on the ISSB''s global IFRS S1 and S2 standards, and are currently voluntary — with mandatory reporting being developed in stages. This module establishes the landscape: what UK SRS requires, why SMEs should pay attention (supply chain questionnaires, tenders, and finance applications arrive first), and how existing requirements like SECR and TCFD-aligned reporting interact with UK SRS.'),
  (2,
   'Waste Data Fundamentals: What You Already Have and Where to Find It',
   'Most healthcare waste producers already hold more sustainability data than they realise: waste invoices, consignment notes, transfer notes, collection schedules, supplier contracts. This module teaches you to identify and organise the data you have — supplier name, waste treatment method, hazardous status, waste type or EWC code, and weight or emissions — into a simple, usable format, with a waste data collection template.'),
  (3,
   'The NHS 20:20:60 Target: Measuring and Reporting Segregation Performance',
   'The NHS Clinical Waste Strategy sets the 20:20:60 segregation target: 20% or less of healthcare waste to high-temperature incineration, 20% or less to alternative treatment, and 60% or more to energy-from-waste or offensive waste. This module explains the target, the key performance indicators (kg per patient per stream, offensive-waste arrangements, 95% documentation accuracy), how to calculate your own segregation ratio, and why the target matters beyond compliance.'),
  (4,
   'Waste Carbon Footprint: Calculating Emissions from Your Waste Streams',
   'Every tonne of clinical waste incinerated, every collection journey, every kilogram to landfill has a carbon cost. This module teaches the basic methodology — activity data multiplied by emission factors — the relative carbon intensity of the three main treatment routes (incineration highest, alternative treatment moderate, energy-from-waste and offensive lowest), and how to identify your carbon hotspots. Includes a waste carbon calculator template.'),
  (5,
   'Responding to Supply Chain Data Requests: What Customers and Lenders Are Asking',
   'Large corporates and financial institutions increasingly ask their suppliers for sustainability data — UK SRS arriving indirectly through questionnaires, tenders, and finance applications. This module prepares you to respond: what customers typically request (Scope 1 and 2 at minimum, often Scope 3), the common formats including the CDP SME questionnaire, and the "write once, read many" approach that turns one data pack into many responses.'),
  (6,
   'Using GreenRegistry.org to Generate Your First ESG Report',
   'GreenRegistry.org is an AI-powered ESG reporting tool designed to help businesses measure, track, and report their environmental impact. This module provides a step-by-step guide: setting up your account, inputting waste and resource data, generating your report, interpreting the baseline assessment and recommendations, and using the report in marketing and client communications.'),
  (7,
   'From Data to Action: Identifying Waste Reduction and Cost Saving Opportunities',
   'Data is only valuable if it drives action. This module teaches you to analyse waste data for patterns and anomalies — volume spikes, overfilled streams, over-frequent collections — and convert them into actions across the waste hierarchy, with the financial case spelled out: offensive waste is cheaper than incineration, right-sized collections save money, and improved segregation delivers significant financial and environmental savings.'),
  (8,
   'Documentation and Audit Trails: Proving Your Data is Credible',
   'Sustainability data is only useful if it is credible. This module covers the records that support your reporting — waste invoices, consignment and transfer notes, collection schedules, and your calculations — how to organise them for instant production during audits and data requests, what assurance-ready data looks like, and why your sustainability numbers must stay consistent with your pre-acceptance audit and what your waste contractor holds on file.'),
  (9,
   'Communicating Your Sustainability Story: Marketing, Tenders, and Client Trust',
   'Sustainability performance is a competitive advantage — but only if communicated credibly. Greenwashing damages trust and attracts regulatory scrutiny. This module teaches credible communication to clients, commissioners, lenders, and staff: specific quantified claims, clear boundaries, honest acknowledgement of improvement areas, and using your GreenRegistry.org report as the basis for tenders and proposals.'),
  (10,
   'Scope 3 and Supply Chain: Engaging Your Own Suppliers for Better Data',
   'Your sustainability footprint extends beyond your own operations. Scope 3 emissions — purchased goods and services, waste, business travel — often far exceed your direct emissions. This module covers supplier engagement: which suppliers to prioritise, the "write once, read many" approach CDP promotes, how to request data, and the reciprocity of sharing your own data when you ask for others''.'),
  (11,
   'Continuous Improvement: Setting Targets, Monitoring Progress, and Re-Auditing',
   'Sustainability is a journey, not a destination. This module teaches you to set specific, measurable, time-bound targets (segregation ratio, volume reduction, recycling rates, emissions), establish a practical monitoring rhythm of monthly data collection, quarterly reviews, and annual reporting, and use regular re-auditing to keep segregation correct and data accurate while surfacing new opportunities.'),
  (12,
   'Final Assessment and Certification: Demonstrating Data-Driven Sustainability Competence',
   'The final module brings everything together. You will review the core concepts from all twelve modules — from the reporting landscape through waste data, 20:20:60 measurement, carbon calculation, supply chain responses, GreenRegistry.org, data-to-action, documentation, communication, Scope 3 engagement, and continuous improvement — then complete a scenario-based assessment drawn from clinics, dental practices, care homes, and aesthetic businesses. On successful completion you receive your Certificate of Completion, plus CPD guidance.')
) AS m(display_order, title, description)
  ON c.slug = 'data-driven-sustainability-waste-reporting'
  AND NOT EXISTS (
    SELECT 1 FROM modules existing
    WHERE existing.course_id = c.id AND existing.display_order = m.display_order
      AND existing.title = m.title
  );

-- Re-assert SEO fields (run after the trigger-fired populate so these values win)
UPDATE courses SET
  seo_title = 'Waste Data & ESG | Waste Institute',
  seo_description = 'Turn waste data into business value. ESG reporting, Scope 3 emissions, NHS 20:20:60 targets, GreenRegistry.org & supply chain data requests. 12-module certified course.',
  seo_keywords = 'data-driven sustainability waste reporting course, healthcare waste ESG reporting training, waste data reporting sustainability UK, clinical waste carbon footprint course, NHS 20:20:60 waste target reporting, Scope 3 waste emissions healthcare, ESG data supply chain requests SME, waste consignment note data reporting, GreenRegistry ESG report tool, healthcare waste KPIs sustainability, waste reporting SECR compliance, sustainability reporting SME healthcare, how to report clinical waste data UK, what is the NHS 20:20:60 waste target, how to calculate waste carbon footprint healthcare, ESG reporting requirements for small healthcare businesses, how to respond to customer sustainability data requests'
WHERE slug = 'data-driven-sustainability-waste-reporting';
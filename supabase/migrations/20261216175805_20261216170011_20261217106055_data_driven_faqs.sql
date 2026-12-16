/*
# Add "Waste Data & ESG" FAQ category and 12 FAQs

1. Purpose
   Adds the authored FAQ set for the "Data-Driven Sustainability in Waste Reporting"
   course, mirroring the pattern used for the Aesthetic Sharps and Acupuncture
   course FAQs (dedicated category, questions and answers from the course package).

2. Changes
   - `faq_categories`: new "Waste Data & ESG" category (slug waste-data-esg,
     display_order 19), added only if not present.
   - `faqs`: 12 published rows in the new category, each inserted only when its
     question does not already exist in that category.

3. Notes
   - display_order values follow the source document order 1-12.
   - Source text carried [citation:N] markers; these are internal editorial
     references and are stripped from the published answers.
*/

INSERT INTO faq_categories (name, slug, display_order)
SELECT 'Waste Data & ESG', 'waste-data-esg', 19
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'waste-data-esg');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  (1, 'Do UK Sustainability Reporting Standards apply to my small healthcare business?',
   'Not directly in most cases. UK SRS S1 and S2 are currently voluntary, and proposed mandatory reporting is expected to focus on listed companies first. However, SMEs may still be asked for sustainability data by large customers, banks, or investors. For many SMEs, UK SRS will arrive indirectly through supply chain questionnaires, tender requirements, and finance applications before any direct reporting duty appears.'),
  (2, 'What is the NHS 20:20:60 target and does it apply to me?',
   'The 20:20:60 target is the NHS Clinical Waste Strategy segregation ratio: 20% or less of healthcare waste to high-temperature incineration, 20% or less to alternative treatment, and 60% or more to energy-from-waste or offensive waste. It applies to NHS providers and trusts. If you supply the NHS or work under NHS contracts, you may be asked to demonstrate progress towards this target. Even if not, the principle — reducing unnecessary incineration through better segregation — saves money and reduces carbon emissions.'),
  (3, 'What waste data do I need to collect for sustainability reporting?',
   'The key data fields for waste generated in operations (Scope 3, Category 5) include: supplier name, waste treatment method, hazardous status, waste type, EWC code, and weight or emissions. You only need to provide waste type OR EWC code — not both. Most of this data is already on your waste invoices and consignment notes. A simple spreadsheet with date, waste stream, quantity, disposal route, and cost is enough to start.'),
  (4, 'How do I calculate the carbon footprint of my waste?',
   'Multiply your waste quantity (by stream) by the appropriate emission factor for that disposal route. Emission factors for different waste treatment methods are available from public databases. High-temperature incineration has the highest carbon intensity; alternative treatment is moderate; energy-from-waste and offensive waste have the lowest. For most healthcare businesses, clinical waste incineration is the largest waste-related emission source — reducing unnecessary incineration through better segregation is the single most impactful action.'),
  (5, 'What do customers typically ask for in sustainability data requests?',
   'Customers typically ask for greenhouse gas emissions (Scope 1 and 2 at minimum, often Scope 3), waste data, energy use, and sustainability governance information. Lenders may ask similar questions as part of climate risk assessment, refinancing, or sustainability-linked finance. CDP questionnaires (which have a dedicated SME version with fewer data points and simplified formats) are a common format.'),
  (6, 'What is GreenRegistry.org and how does it help with ESG reporting?',
   'GreenRegistry.org is an AI-powered ESG reporting tool designed to help businesses measure, track, and report their environmental impact. You input your waste and resource data (waste volumes by stream, disposal routes, energy consumption), and the platform generates a professional ESG report. The report includes a baseline assessment, performance metrics, comparison against relevant targets, and recommendations for improvement. It can be used in marketing, client communications, and tender responses.'),
  (7, 'How do I respond to a supply chain sustainability data request?',
   'Prepare a standard data pack that can be adapted for different requests. Use the "write once, read many" approach — prepare data once and reuse it across multiple requests. Gather your waste invoices, consignment notes, and any calculated emissions data. Use your GreenRegistry.org report as the basis for responses. Be specific and quantified in your claims — avoid vague assertions that could be seen as greenwashing.'),
  (8, 'What documentation do I need to support my sustainability claims?',
   'Keep waste invoices, consignment notes, transfer notes, collection schedules, and any calculations you have made from this data. These are the same records you need for waste compliance — sustainability reporting builds on existing compliance documentation. Organise them so they can be produced instantly during an audit or data request. Your sustainability data should be consistent with what your waste contractor has on file, including pre-acceptance audit reports.'),
  (9, 'What is the difference between Scope 1, 2, and 3 emissions?',
   'Scope 1 emissions are direct emissions from sources you own or control (e.g., company vehicles, on-site fuel combustion). Scope 2 emissions are indirect emissions from purchased electricity, heat, or steam. Scope 3 emissions are all other indirect emissions in your value chain — including waste generated in operations (Category 5), purchased goods and services, business travel, and employee commuting. For many businesses, Scope 3 emissions are far greater than Scope 1 and 2 combined.'),
  (10, 'How often should I review and update my sustainability data?',
   'Monthly data collection, quarterly progress reviews, and annual reporting is a practical rhythm for most SMEs. Waste audits should be conducted regularly — monthly for busy practices — to ensure segregation remains correct and data remains accurate. Re-auditing also identifies new opportunities for improvement. Review your targets annually and adjust as performance improves or business circumstances change.'),
  (11, 'Can I use my waste compliance documentation for sustainability reporting?',
   'Yes. Waste invoices, consignment notes, and transfer notes contain the core data you need for waste-related sustainability reporting: waste type, quantity, disposal route, and cost. The same records that prove compliance also prove your sustainability performance. This is why organising your compliance documentation properly — so it can be produced instantly — serves both purposes.'),
  (12, 'What is greenwashing and how do I avoid it?',
   'Greenwashing is making unsubstantiated or misleading environmental claims. To avoid it: use specific, quantified claims (not vague assertions like "eco-friendly"); clearly state what is included and excluded from your claims; acknowledge areas for improvement honestly; and ensure your claims are backed by data and documentation. Your GreenRegistry.org report provides a credible, data-backed basis for any sustainability statement you make.')
) AS f(display_order, question, answer)
  ON fc.slug = 'waste-data-esg'
  AND NOT EXISTS (
    SELECT 1 FROM faqs existing
    WHERE existing.category_id = fc.id AND existing.question = f.question
  );
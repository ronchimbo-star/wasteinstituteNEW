/*
# Populate lessons for Data-Driven Sustainability course modules 1-2

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 1 and 2 of the
   "Data-Driven Sustainability" course, matching the established lesson HTML
   conventions (h2/h3/h4, tables, ul/ol, callout-info / callout-warning /
   callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('The Sustainability Reporting Landscape: UK SRS, SECR, and What Applies to Your Business',
   'The New Rules of Sustainability Reporting', 20, 1,
'<h2>The Landscape Has Moved</h2>
<p>Sustainability reporting is evolving rapidly, and the UK has just reset its foundation. The UK Sustainability Reporting Standards — UK SRS S1 and S2 — were published in final form on 25 February 2026, based on the ISSB''s global IFRS S1 and S2 standards. They are currently voluntary, but mandatory reporting is being developed in stages, with listed companies likely first in scope.</p>

<div class="callout callout-info">
<h3>Why This Matters to You Now</h3>
<p>For many SMEs, UK SRS will arrive <strong>indirectly</strong> — through supply chain questionnaires, tender requirements, and finance applications — long before any direct reporting duty appears. Banks and investors increasingly need better data on the businesses they lend to or invest in. The question is not whether you will be asked; it is whether you will be ready when you are.</p>
</div>

<h3>What UK SRS S1 and S2 Require</h3>
<table>
<thead>
<tr><th>Standard</th><th>Focus</th><th>Core Content</th></tr>
</thead>
<tbody>
<tr><td>UK SRS S1</td><td>General sustainability-related financial disclosures</td><td>Governance, strategy, risk management, metrics and targets</td></tr>
<tr><td>UK SRS S2</td><td>Climate-related risks and opportunities</td><td>Climate governance and strategy, including greenhouse gas emissions</td></tr>
</tbody>
</table>
<p>The four-pillar structure — <strong>governance, strategy, risk management, metrics and targets</strong> — is the architecture every modern sustainability framework shares. Learn it once and you can read any questionnaire.</p>

<h3>How Existing Requirements Fit</h3>
<p>UK SRS does not erase the current rules. Existing requirements — such as SECR (Streamlined Energy and Carbon Reporting) for companies that meet its thresholds, and TCFD-aligned disclosures — still need to be considered where they apply. But UK SRS are now the main foundation for the UK''s future sustainability disclosure regime, so building your data habits around them is the safe bet.</p>

<h3>The Voluntary-Now, Mandatory-Later Pattern</h3>
<p>The pattern is predictable across sustainability regulation:</p>
<ol>
<li><strong>Framework published</strong> (voluntary, sophisticated adopters engage)</li>
<li><strong>Large organisations required</strong> (listed companies, large private companies)</li>
<li><strong>Data flows down the supply chain</strong> (large organisations ask their suppliers — that means you)</li>
<li><strong>Broader mandates follow</strong> for medium and smaller entities in stages</li>
</ol>
<p>Step 3 is where healthcare SMEs live today. Your NHS-linked customers, corporate clients, and lenders are already filling their own reporting pipelines — with data requested from you.</p>

<div class="callout callout-warning">
<h3>The Cost of Waiting</h3>
<p>SMEs that first encounter a sustainability data request at tender deadline produce rushed, weak responses — or exclude themselves from the tender. SMEs that prepared a standard data pack answer in days and win credibility. The difference is a few weeks of groundwork, done once.</p>
</div>'),

  ('The Sustainability Reporting Landscape: UK SRS, SECR, and What Applies to Your Business',
   'Mapping What Applies to You', 15, 2,
'<h2>The Applicability Audit</h2>
<p>Not every framework applies to every business. Work through this decision process to map your obligations and your likely data requests.</p>

<h3>Direct Obligations (Check Whether You Meet Thresholds)</h3>
<table>
<thead>
<tr><th>Regime</th><th>Typical Trigger</th><th>Your Action</th></tr>
</thead>
<tbody>
<tr><td>SECR</td><td>Companies meeting size thresholds (large companies and quoted companies)</td><td>Check current thresholds against your accounts; if in scope, energy and carbon reporting is mandatory in your directors'' report</td></tr>
<tr><td>UK SRS</td><td>Voluntary now; mandatory in stages, listed companies likely first</td><td>No immediate obligation — build compatible data habits anyway</td></tr>
<tr><td>ESOS (energy)</td><td>Large undertakings meeting employee/turnover thresholds</td><td>Check thresholds; compliance cycles are periodic</td></tr>
<tr><td>Environmental permits/waste law</td><td>Every waste producer, regardless of size</td><td>Always applies — Duty of Care documentation (Module 8)</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Thresholds Change</h3>
<p>Size thresholds and phase-in dates are exactly the details that get updated. Check the current published thresholds for SECR and related regimes against your latest accounts rather than relying on remembered figures — or ask your accountant to confirm your status in writing.</p>
</div>

<h3>Indirect Obligations (The Requests That Find You)</h3>
<ol>
<li><strong>Customer questionnaires:</strong> corporates with their own reporting duties collect supplier data — energy, emissions, waste</li>
<li><strong>Tender criteria:</strong> public sector and corporate contracts increasingly score sustainability evidence</li>
<li><strong>Lender and investor requests:</strong> climate risk assessment, refinancing, sustainability-linked finance</li>
<li><strong>Certification schemes and industry bodies:</strong> membership standards that include environmental data</li>
</ol>

<h3>Worked Example: The Three Triggers</h3>
<p>A dental service organisation with 40 staff, one corporate client, and an expanding bank facility:</p>
<ul>
<li><strong>Direct:</strong> likely below SECR thresholds — confirm with the accountant, revisit annually</li>
<li><strong>Indirect (customer):</strong> the corporate client sends an annual supplier ESG questionnaire — waste data and emissions are always in it</li>
<li><strong>Indirect (lender):</strong> the bank''s refinancing pack now includes a short climate section — qualitative answers supported by data score best</li>
</ul>
<p>Three triggers, one data set. That is the central insight of this whole course.</p>

<h3>Your 12–24 Month Radar</h3>
<ul>
<li>Which of your top five customers has published ESG or net-zero commitments? (Their supplier requests follow within a year or two)</li>
<li>Which tenders you plan to bid on include sustainability weighting?</li>
<li>Is any refinancing, sale, or investment on your horizon?</li>
</ul>
<p>Document your answers — this list is your readiness plan, and it determines which data you collect first.</p>'),

  ('The Sustainability Reporting Landscape: UK SRS, SECR, and What Applies to Your Business',
   'Your Reporting Readiness Checklist', 15, 3,
'<h2>From Landscape to Plan</h2>
<p>This lesson converts the module into a one-page readiness assessment you can complete in an afternoon and revisit annually.</p>

<h3>Readiness Checklist</h3>
<ol>
<li><strong>Direct obligations identified:</strong> SECR/ESOS status checked against current thresholds and documented (yes/no + date checked)</li>
<li><strong>Request map built:</strong> every sustainability data request received in the last 24 months listed — who, what, when, format</li>
<li><strong>12–24 month radar written:</strong> customers with ESG commitments, planned tenders, financing events</li>
<li><strong>Framework literacy:</strong> the four SRS pillars (governance, strategy, risk, metrics/targets) understood and noted against your own business</li>
<li><strong>Owner named:</strong> one person accountable for sustainability data — even in a five-person business, name them</li>
<li><strong>Data home chosen:</strong> where the master data set will live (Module 2 builds it)</li>
</ol>

<h3>Exercise: Draft Your One-Line Position</h3>
<p>Write a single sentence you could say to a customer or lender today: <em>"We [have/are building] structured waste and emissions data, aligned with [UK SRS-pillar language / GHG Protocol Scopes], available on request."</em> If you cannot yet say it truthfully, the gap list is your action plan. Revisit the sentence at the end of the course — it should have changed.</p>

<div class="callout callout-info">
<h3>The Four Pillars, Self-Assessed</h3>
<table>
<thead>
<tr><th>Pillar</th><th>Question for Your Business</th></tr>
</thead>
<tbody>
<tr><td>Governance</td><td>Who owns environmental performance, and does the board/owner see it regularly?</td></tr>
<tr><td>Strategy</td><td>Do climate/waste issues affect any business decision (costs, contracts, finance)?</td></tr>
<tr><td>Risk management</td><td>Could rising waste costs or a failed data request disrupt the business?</td></tr>
<tr><td>Metrics and targets</td><td>Do you measure anything environmental, numerically, on a schedule?</td></tr>
</tbody>
</table>
<p>Weak answers here are normal for SMEs — they are also exactly what the rest of this course fixes, starting with waste data in Module 2.</p>
</div>

<h3>Anti-Goals Worth Recording</h3>
<p>Note explicitly what you are <em>not</em> doing yet: no formal assurance, no full Scope 3 inventory beyond waste, no science-based targets. Recorded anti-goals prevent accidental greenwashing (Module 9) and make your roadmap honest.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You can now read the reporting landscape: what UK SRS is, why SECR still matters, and — most importantly — which indirect requests will find your business first. Module 2 builds the data that answers them.</p>
</div>'),

  ('Waste Data Fundamentals: What You Already Have and Where to Find It',
   'Your Hidden Data Estate', 20, 1,
'<h2>You Already Own Most of Your Data</h2>
<p>Most healthcare waste producers already have more sustainability data than they realise. Waste invoices. Consignment notes. Transfer notes. Collection schedules. Supplier contracts. The challenge is not generating data — it is organising it. This module turns scattered documents into a structured data set.</p>

<div class="callout callout-info">
<h3>The Reframe</h3>
<p>Every document your compliance obligations already force you to keep (Module 14 of the Healthcare Waste Certificate covers them) is also a sustainability data source. You are not starting from zero; you are re-indexing documents you already own.</p>
</div>

<h3>The Data Sources Inventory</h3>
<table>
<thead>
<tr><th>Source</th><th>What It Contains</th><th>Sustainability Use</th></tr>
</thead>
<tbody>
<tr><td>Waste collection invoices</td><td>Waste type, quantity, collection frequency, cost</td><td>Volumes per stream, costs, trends</td></tr>
<tr><td>Hazardous waste consignment notes</td><td>EWC codes, quantities, disposal routes</td><td>Stream-level weights, treatment routes for carbon factors</td></tr>
<tr><td>Waste transfer notes</td><td>Non-hazardous stream descriptions and quantities</td><td>Municipal/offensive stream data</td></tr>
<tr><td>Collection schedules</td><td>Frequency per stream per site</td><td>Service alignment analysis (Module 7)</td></tr>
<tr><td>Supplier contracts</td><td>Service specifications, conversion methods</td><td>Consistent estimation methods</td></tr>
<tr><td>Supplier sustainability questionnaires</td><td>Requests you have already received</td><td>Defines the exact fields you need</td></tr>
</tbody>
</table>

<h3>The Key Data Fields</h3>
<p>For waste generated in operations (Scope 3, Category 5 in GHG Protocol terms), the relevant data fields are:</p>
<ul>
<li>Supplier (waste contractor) name</li>
<li>Waste treatment method (incineration, alternative treatment, energy-from-waste, landfill, recycling)</li>
<li>Hazardous status</li>
<li>Waste type</li>
<li>EWC code</li>
<li>Weight, or emissions where already provided</li>
</ul>
<p>You only need to provide <strong>waste type OR EWC code — not both</strong>. Most requests accept either; the code is more precise, the type is more readable. Capture both once, report whichever is asked.</p>

<h3>The Starter Spreadsheet</h3>
<p>A simple spreadsheet is enough to start — one row per stream per collection period:</p>
<table>
<thead>
<tr><th>Column</th><th>Example Entry</th></tr>
</thead>
<tbody>
<tr><td>Date / period</td><td>2026-Q1</td></tr>
<tr><td>Site / department</td><td>Main clinic</td></tr>
<tr><td>Waste stream</td><td>Clinical waste (yellow/orange)</td></tr>
<tr><td>EWC code</td><td>18 01 xx as per consignment note</td></tr>
<tr><td>Treatment route</td><td>Incineration</td></tr>
<tr><td>Quantity (kg)</td><td>From invoice/consignment note</td></tr>
<tr><td>Cost (£)</td><td>From invoice</td></tr>
<tr><td>Hazardous?</td><td>Yes/No</td></tr>
<tr><td>Source document</td><td>Consignment note ref / invoice ref</td></tr>
</tbody>
</table>
<p>The <strong>source document</strong> column is the credibility anchor: every figure traces to a document you can produce (Module 8).</p>'),

  ('Waste Data Fundamentals: What You Already Have and Where to Find It',
   'Extraction Drills and Data-Quality Rules', 15, 2,
'<h2>From Documents to Rows</h2>
<p>The skill of this module is extraction: reading the documents you already hold and converting them into structured rows. These drills build the habit.</p>

<h3>Drill 1: The Twelve-Month Pull</h3>
<ol>
<li>Gather your last 12 months of waste invoices and every consignment/transfer note for the period</li>
<li>Sort documents chronologically; group by stream</li>
<li>Extract into the starter spreadsheet: period, stream, route, quantity, cost, source ref</li>
<li>Mark gaps: any month or stream with missing documents becomes a data-quality action</li>
</ol>

<h3>Drill 2: The Consignment Note Read</h3>
<p>Take one consignment note and extract every usable field: description, EWC code(s), quantity, treatment destination, collection date. Then ask: does my invoice for that period agree with the note? <strong>Invoice-note agreement is your first data-quality test</strong> — discrepancies mean either the estimate method changed or a document is missing.</p>

<h3>Worked Example: Reconciling a Quarter</h3>
<p>Q1 invoices show three clinical waste collections at 190kg, 205kg, and 185kg. Consignment notes for the same period show 190kg, 205kg, 185kg — agreement. The offensive waste invoice line reads "offensive waste, 8 bags" with no weight; your contract''s documented conversion (e.g. a stated kg-per-bag method) converts it. <strong>Record the conversion method in the spreadsheet header</strong> — an estimate with a stated method is defensible (Module 8); an unstated one is not.</p>

<div class="callout callout-warning">
<h3>Three Data-Quality Rules</h3>
<ol>
<li><strong>Consistency beats precision:</strong> a steady estimation method applied for three years outperforms three "accurate" one-offs using different methods</li>
<li><strong>Traceability is mandatory:</strong> every number links to a source document reference</li>
<li><strong>Gaps are findings, not embarrassments:</strong> mark them, fix the process, note the fix — auditors respect documented improvement</li>
</ol>
</div>

<h3>Drill 3: The Request Reverse-Engineer</h3>
<p>Take any sustainability questionnaire you have received (or a typical one from a customer). List its waste-related questions. Now check: can each be answered from your spreadsheet? The unmatched questions define exactly what extra data you need — usually nothing, because the standard fields cover most requests.</p>

<h3>Where the Numbers Live When Weights Are Absent</h3>
<ul>
<li><strong>Contract conversion:</strong> most contractors document a kg-per-bag or kg-per-container method — use it, and cite it</li>
<li><strong>Weight tickets:</strong> ask your contractor whether weights are available on request — many provide them for the asking</li>
<li><strong>Container counts:</strong> a consistent count series is a valid trend measure even if absolute kg are estimated</li>
</ul>'),

  ('Waste Data Fundamentals: What You Already Have and Where to Find It',
   'The Data Collection Template and Monthly Routine', 15, 3,
'<h2>Build Once, Run Monthly</h2>
<p>This lesson packages the module into a template and a routine that takes fifteen minutes a month once established.</p>

<h3>The Waste Data Collection Template (Full Version)</h3>
<table>
<thead>
<tr><th>Column Group</th><th>Columns</th></tr>
</thead>
<tbody>
<tr><td>Identity</td><td>Period, site/department, stream name</td></tr>
<tr><td>Classification</td><td>EWC code, waste type, hazardous? (Y/N)</td></tr>
<tr><td>Quantity</td><td>kg (measured/estimated), units (bags/bins), conversion method if estimated</td></tr>
<tr><td>Route</td><td>Treatment method (HTI / AT / EfW / landfill / recycling)</td></tr>
<tr><td>Money</td><td>Cost, cost per kg (calculated)</td></tr>
<tr><td>Provenance</td><td>Source document type + reference, entered-by, date entered</td></tr>
</tbody>
</table>

<h3>The Monthly Routine (15 Minutes)</h3>
<ol>
<li>Collect this month''s invoice(s) and any consignment/transfer notes</li>
<li>Add one row per stream: quantity, cost, route, source refs</li>
<li>Reconcile: invoice totals vs note totals; flag any mismatch</li>
<li>Glance at the trend: any stream moving unusually? Note why or investigate</li>
<li>File the source documents (Module 8''s structure)</li>
</ol>

<div class="callout callout-info">
<h3>The Quarterly Upgrade</h3>
<p>Each quarter, add two calculated columns to your review: <strong>kg per activity unit</strong> (per patient, per appointment — whichever measures your activity) and <strong>percentage by stream</strong>. Those two columns are the seeds of the 20:20:60 analysis in Module 3 and the dashboard in Module 11.</p>
</div>

<h3>Exercise: Complete Your First Month</h3>
<p>Using the drills from Lesson 2, complete one full month of data now — every stream, every column. Then answer three questions in writing:</p>
<ol>
<li>Which stream dominates by weight? (Predictable: usually offensive or general — and that is a cost opportunity, Module 7)</li>
<li>Which stream dominates by cost? (Almost always the incinerated streams)</li>
<li>Which source documents were missing or hard to find? (Your Module 8 to-do list)</li>
</ol>

<h3>Common Template Mistakes</h3>
<ul>
<li><strong>Merging streams into "clinical waste"</strong> — the single biggest data error; yellow, orange, and tiger are different routes with different carbon factors</li>
<li><strong>No conversion method recorded</strong> — the estimate becomes indefensible later</li>
<li><strong>No source references</strong> — data becomes unverifiable at exactly the moment someone checks</li>
<li><strong>Monthly rows skipped "because nothing changed"</strong> — the trend is the data; gaps destroy it</li>
</ul>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now inventory your data sources, extract them into a structured template with traceable provenance, and run a fifteen-minute monthly routine. Module 3 turns the data into your segregation performance score: the 20:20:60 ratio.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'data-driven-sustainability-waste-reporting'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
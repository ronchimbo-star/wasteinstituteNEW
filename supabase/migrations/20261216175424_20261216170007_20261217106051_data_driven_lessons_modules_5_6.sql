/*
# Populate lessons for Data-Driven Sustainability in Waste Reporting, modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
   the "Data-Driven Sustainability in Waste Reporting" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Module 5 covers responding to supply chain data requests; module 6 covers
     generating a first ESG report with GreenRegistry.org.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Responding to Supply Chain Data Requests: What Customers and Lenders Are Asking',
   'Why You Are Being Asked: The Supply Chain Ratchet', 20, 1,
'<h2>The Requests Start Without Warning</h2>
<p>A customer''s procurement portal sends a questionnaire. A bank asks for sustainability data as part of a refinancing. A principal contractor adds environmental questions to a tender. None of these organisations is regulating you directly — but each is passing down requirements from its own reporting obligations. This is the <strong>supply chain ratchet</strong>: large organisations must report their emissions and sustainability performance, they cannot do it without supplier data, so the requirement flows down contract by contract.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>You are being asked for data — most commonly <strong>Scope 1 and 2 emissions at minimum, often Scope 3, plus waste data, energy use, and governance information</strong> — because someone above you in the chain needs it for their own reporting. Understanding the ask''s origin tells you exactly what form of answer will satisfy it.</p>
</div>

<h3>Who Asks, and Why</h3>
<table>
<thead>
<tr><th>Requester</th><th>Typical Trigger</th><th>What They Usually Want</th></tr>
</thead>
<tbody>
<tr><td>Large customers / principal contractors</td><td>Their own ESG or CSRD-style reporting; contract sustainability clauses</td><td>Scope 1-3 emissions, waste tonnages and treatments, policy statements</td></tr>
<tr><td>Banks and lenders</td><td>Climate risk assessment, refinancing, sustainability-linked finance</td><td>Energy, waste, and emissions data; governance and target statements</td></tr>
<tr><td>Investors / insurers</td><td>ESG due diligence</td><td>Quantified data with provenance, targets, evidence of systems</td></tr>
<tr><td>Public sector (incl. NHS-linked chains)</td><td>Procurement sustainability standards; ever net-zero supply chain commitments</td><td>Carbon reduction plans, waste segregation data, action plans</td></tr>
<tr><td>CDP-style questionnaires</td><td>Customer or investor requests channelled through disclosure platforms</td><td>Standardised climate data — an SME version exists with fewer data points</td></tr>
</tbody>
</table>

<h3>The Common Shape of the Ask</h3>
<p>Whatever the portal or form, the questions cluster into five groups:</p>
<ol>
<li><strong>Greenhouse gas emissions</strong> — Scope 1 and 2 always; Scope 3 increasingly, with waste (Category 5) the most commonly requested Scope 3 category for waste-heavy businesses</li>
<li><strong>Waste</strong> — tonnage by stream, treatment routes, recycling rates, sometimes segregation ratios</li>
<li><strong>Energy</strong> — electricity and fuel consumption, renewable share</li>
<li><strong>Governance</strong> — who owns sustainability, whether a policy exists, targets set</li>
<li><strong>Plans</strong> — reduction commitments, timelines, evidence of action</li>
</ol>

<h3>The Cost of an Unprepared Response</h3>
<ul>
<li><strong>Lost time</strong> — a request that arrives unprepared consumes days of scrambling through invoices; prepared, it takes under an hour</li>
<li><strong>Lost scoring</strong> — tender and procurement evaluations score completeness; "data not available" scores zero whether or not you have a good excuse</li>
<li><strong>Lost credibility</strong> — a vague or estimated answer invites deeper scrutiny of every other answer you give</li>
<li><strong>Lost business</strong> — suppliers who repeatedly fail data requests are quietly deprioritised in supply chains that report on supplier coverage</li>
</ul>

<div class="callout callout-warning">
<h3>The Greenwashing Boundary</h3>
<p>The same request that rewards good data punishes inflated claims. Vague assertions — "we are committed to sustainability", "eco-friendly waste management" — without numbers and provenance read as greenwashing to trained assessors. Specific, quantified, honestly-caveated data scores higher than enthusiastic prose with no evidence.</p>
</div>

<h3>Practical Exercise</h3>
<p>Inventory your exposure: list every customer, contract, lender, and tender you have engaged in the last 12 months, and mark which have asked — or could ask — for sustainability data. For each, note the deadline-driven or recurring nature of the ask. This list becomes the demand forecast your data pack (next lesson) is built to serve.</p>'),

  ('Responding to Supply Chain Data Requests: What Customers and Lenders Are Asking',
   'Building Your Reusable Data Pack', 15, 2,
'<h2>Write Once, Read Many</h2>
<p>The efficient response to supply chain requests is not answering each from scratch — it is building <strong>one standard data pack</strong> and adapting it per request. Prepared once and refreshed quarterly, the pack turns any questionnaire into an assembly job.</p>

<h3>The Data Pack Contents</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Source</th></tr>
</thead>
<tbody>
<tr><td>1. Waste data</td><td>Weights per stream per period; treatment routes; segregation ratio; Scope 3 Category 5 CO2e with factor source and year</td><td>Invoices and contractor reports (Modules 3-4)</td></tr>
<tr><td>2. Emissions summary</td><td>Scope 1 (own vehicles, fuel), Scope 2 (purchased electricity), Scope 3 waste figures clearly separated</td><td>Utility bills, mileage or fleet fuel records, waste CO2e calculation</td></tr>
<tr><td>3. Governance</td><td>Named owner of sustainability data; policy documents; target statement with baseline year</td><td>Your internal system (Modules 3-4 targets)</td></tr>
<tr><td>4. Actions</td><td>Documented reduction actions with dates and measured effects — e.g. segregation correction and its CO2e impact</td><td>Your action log</td></tr>
<tr><td>5. Provenance note</th><td>What is measured vs estimated; factor set used; periods covered; data owner contact</td><td>Your documentation system</td></tr>
</tbody>
</table>

<h3>Adapting the Pack to Each Request</h3>
<ul>
<li><strong>Map question to section</strong> — most questionnaire items lift directly from a pack section; where a question needs a subset, extract it rather than re-writing</li>
<li><strong>Match the period they specify</strong> — requests often demand a specific reporting year; your pack stores data by period so extraction is trivial</li>
<li><strong>Match their units and scopes</strong> — if they want CO2e in tonnes, convert once and label the conversion; if they want "waste diverted from landfill", state your recycling and energy-from-waste shares against their definition</li>
<li><strong>Answer the question asked</strong> — padded answers that avoid missing data are scored as non-answers; better to give the data you have with a clear caveat</li>
</ul>

<div class="callout callout-info">
<h3>The Caveat Library</h3>
<p>Keep standard caveat sentences for recurring situations: "Figures cover [period] and are based on contractor-reported weights reconciled to invoices." "Emission factors from [source], [year] edition." "Scope 3 currently covers Category 5 (waste); remaining categories under development." A consistent caveat library reads as discipline, not weakness.</p>
</div>

<h3>Worked Example: The Tender Question</h3>
<p>A tender asks: "State your total waste arisings and treatment routes for the last reporting year, and your Scope 3 waste emissions." From the pack, the response assembles in minutes:</p>
<ol>
<li>Total arisings: X tonnes across four streams (table lifted from Section 1)</li>
<li>Treatment routes: incineration (medicinal), alternative treatment (infectious), energy-from-waste (offensive), recycling (packaging) — with percentages</li>
<li>Scope 3 Category 5: Y kg CO2e, factor set named and dated, provenance stated</li>
<li>Action context: segregation improvement reduced alternative-treatment share from A% to B%, cutting cost and carbon (from Section 4)</li>
</ol>
<p>The same four elements answer the bank''s questionnaire, the customer''s portal, and the CDP-style SME form — with different emphasis, not different data.</p>

<h3>Your Data Pack Checklist</h3>
<ol>
<li>All five sections populated for the most recent complete period</li>
<li>Refresh calendar set (quarterly, aligned to invoice cycles)</li>
<li>Caveat library written and version-controlled</li>
<li>Named data owner stated in Section 3</li>
<li>Every figure traceable to a source document in your filing</li>
</ol>'),

  ('Responding to Supply Chain Data Requests: What Customers and Lenders Are Asking',
   'Delivering the Response: Quality, Deadlines, and Follow-Up', 15, 3,
'<h2>The Response Process</h2>
<p>A request arrives. With the data pack ready, the process is disciplined rather than frantic:</p>
<ol>
<li><strong>Log the request</strong> — requester, date received, deadline, format (portal, email, form), and what it asks for, mapped to data pack sections</li>
<li><strong>Identify gaps</strong> — anything requested that the pack cannot supply; decide per gap: obtain it, estimate it with a stated method, or declare it unavailable</li>
<li><strong>Assemble</strong> — extract from the pack; adapt units, periods, and scope labels to the request</li>
<li><strong>Review</strong> — a second pair of eyes checks figures against sources and caveats against reality; no number leaves without traceability</li>
<li><strong>Submit</strong> — before the deadline, in the requested format, with the data owner named as contact</li>
<li><strong>File and follow up</strong> — archive the submitted response with the request; log any feedback or follow-up questions received</li>
</ol>

<h3>Handling Gaps Honestly</h3>
<table>
<thead>
<tr><th>Gap Situation</th><th>Response Approach</th></tr>
</thead>
<tbody>
<tr><td>Data exists but is not yet compiled</td><td>Compile it — the pack refresh cycle prevents this becoming chronic</td></tr>
<tr><td>Data is genuinely estimated (e.g. contractor volume estimates)</td><td>Provide the estimate with the estimation method stated; log it as an estimated period in your trend</td></tr>
<tr><td>Data does not exist and cannot be obtained this cycle</td><td>State clearly what is unavailable and when it will be available; never substitute a qualitative claim for a quantitative ask</td></tr>
<tr><td>The request exceeds your business''s materiality</td><td>Ask the requester for guidance; most assessors accept proportionate responses from SMEs when scope is clarified — check with your waste contractor or the requester where unclear</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Deadline Discipline</h3>
<p>Late data is often treated as missing data in procurement scoring, regardless of quality. Work back from the deadline: gap identification at receipt, assembly mid-window, internal review, submission with margin. The organisations that score best on supplier sustainability are rarely those with the best data — they are those whose data always arrives, complete and on time.</p>
</div>

<h3>Turning Responses into Relationships</h3>
<ul>
<li><strong>Ask for feedback</strong> — after submission, ask the requester''s contact how your data scored against their criteria; the answer shapes your next pack refresh</li>
<li><strong>Watch for scope creep</strong> — each year''s questionnaire asks for more; your refresh cycle should anticipate next year''s likely additions (more Scope 3 categories, waste reduction targets, biodiversity or social questions)</li>
<li><strong>Use your own data outward</strong> — the same pack sections become your tender submissions, your website claims (with provenance), and your marketing (Module 9)</li>
<li><strong>Close the loop internally</strong> — requests you could not fully meet become requirements on your own data system; the ratchet that pushes you also builds your capability</li>
</ul>

<h3>Your Response Checklist</h3>
<ul>
<li>Request log current, with deadlines tracked</li>
<li>Data pack refreshed within the last quarter</li>
<li>Every submitted figure traceable to a source document</li>
<li>Gaps handled by the honest-gap table, never by padding</li>
<li>Submitted responses archived and feedback logged</li>
</ul>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You understand why supply chain data requests arrive, what they ask for, and how to answer them from a reusable, provenance-backed data pack — on time and without greenwashing. Module 6 shows how a reporting platform turns this same data into a formal ESG report using GreenRegistry.org.</p>
</div>'),

  ('Using GreenRegistry.org to Generate Your First ESG Report',
   'What the Platform Does — and What You Must Feed It', 20, 1,
'<h2>The Platform''s Role</h2>
<p>GreenRegistry.org is an AI-powered ESG reporting tool designed to help businesses measure, track, and report their environmental impact. You input your waste and resource data — waste volumes by stream, disposal routes, energy consumption — and the platform generates a professional ESG report containing a baseline assessment, performance metrics, comparison against relevant targets, and recommendations for improvement. The report can be used in marketing, client communications, and tender responses.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The platform automates <strong>assembly, calculation, and formatting</strong>. It does not manufacture data quality. A report generated from reconciled invoice-based weights is credible; the same tool fed with guesses produces a professional-looking document containing guesses. The disciplined data habits from Modules 3-5 are what make the output worth using.</p>
</div>

<h3>What You Need Before You Start</h3>
<table>
<thead>
<tr><th>Input</th><th>Prepared From</th><th>Ready When</th></tr>
</thead>
<tbody>
<tr><td>Waste weights per stream</td><td>Invoices and contractor reports (Module 3)</td><td>At least one full reporting period, reconciled</td></tr>
<tr><td>Disposal routes per stream</td><td>Consignment notes and contract schedule</td><td>Each stream''s actual treatment destination confirmed</td></tr>
<tr><td>Energy consumption</td><td>Electricity bills, fuel records</td><td>One full period, units consistent</td></tr>
<tr><td>Business context</td><td>Premises, headcount, activity measures</td><td>Stable description matching the reporting period</td></tr>
<tr><td>Existing figures</td><td>Your CO2e calculation (Module 4)</td><td>Available to cross-check platform outputs</td></tr>
</tbody>
</table>

<h3>The First-Report Workflow</h3>
<ol>
<li><strong>Gather</strong> — assemble the input table above for your chosen reporting period</li>
<li><strong>Input</strong> — enter data by stream and route; enter energy by source</li>
<li><strong>Generate</strong> — produce the baseline report</li>
<li><strong>Cross-check</strong> — compare the platform''s waste CO2e against your own Module 4 calculation; investigate discrepancies before trusting either</li>
<li><strong>Review</strong> — read the recommendations section critically: adopt what your data supports, note what needs better data first</li>
<li><strong>File</strong> — archive the report with its input data and period; the report is only as auditable as the data behind it</li>
</ol>

<h3>Why Cross-Check Matters</h3>
<p>Your independent CO2e calculation from Module 4 is not redundant once a platform exists — it is the <strong>control</strong>. If the platform''s figure and yours diverge, the usual causes are: wrong treatment route assigned to a stream, a missing stream, a different factor set vintage, or a data-entry transposition. Each is exactly the kind of error that would otherwise flow silently into a customer-facing document.</p>

<div class="callout callout-warning">
<h3>Garbage In, Glossy Out</h3>
<p>The risk of automated reporting is not error — it is <strong>confidence</strong>. A polished PDF feels finished, and finished documents get sent. Treat every generated report as a draft until you have verified: stream coverage complete, routes correct, period correct, provenance stated. If a platform output cannot be reconciled to your source data, check with your waste contractor before the report goes anywhere.</p>
</div>

<h3>Practical Exercise</h3>
<p>List the five inputs from the table and mark each ready / partial / missing for your most recent complete quarter. Any "missing" becomes a data task with an owner and a date — you cannot generate a credible first report until every row reaches "ready".</p>'),

  ('Using GreenRegistry.org to Generate Your First ESG Report',
   'Generating, Reviewing, and Strengthening the Report', 15, 2,
'<h2>Reading Your Baseline Report</h2>
<p>A first generated report typically contains four sections. Read each with a specific question in mind:</p>
<table>
<thead>
<tr><th>Section</th><th>What It Contains</th><th>Your Review Question</th></tr>
</thead>
<tbody>
<tr><td>Baseline assessment</td><td>Your starting position across waste, energy, and emissions</td><td>Does the baseline period match the data period I entered — no partial quarters presented as full?</td></tr>
<tr><td>Performance metrics</td><td>Quantified indicators — total CO2e, waste tonnage by stream, intensity measures</td><td>Do the numbers reconcile to my source data and my Module 4 calculation?</td></tr>
<tr><td>Target comparison</td><td>Your performance against relevant targets and benchmarks</td><td>Are the comparison targets the right ones for my sector and size — or generic benchmarks that misrepresent me?</td></tr>
<tr><td>Recommendations</td><td>Suggested improvement actions</td><td>Which recommendations does my data actually support, and which need better data first?</td></tr>
</tbody>
</table>

<h3>Strengthening the Report Over Time</h3>
<ul>
<li><strong>Period on period</strong> — each quarter''s refreshed inputs produce a trended report; trends are what customers and lenders actually read</li>
<li><strong>Widen coverage</strong> — start with waste and energy; add remaining data as your systems capture it, so each report version is more complete than the last</li>
<li><strong>Annotate actions</strong> — when a segregation correction or container change moves your metrics, the report trend plus your action log explains the movement</li>
<li><strong>Version control</strong> — keep each generated report with its input data snapshot; a report that cannot be tied to its inputs cannot be defended</li>
</ul>

<div class="callout callout-info">
<h3>The Recommendation Triage</h3>
<p>Sort every recommendation into three boxes: <strong>act now</strong> (supported by your data, low cost — typically segregation corrections), <strong>act after better data</strong> (plausible but unproven with current measurement), and <strong>not applicable</strong> (recommendations that do not fit your operations). Acting on the first box and documenting the triage demonstrates exactly the data-driven judgement the report is meant to showcase.</p>
</div>

<h3>Where the Report Can Be Used</h3>
<ul>
<li><strong>Supply chain responses</strong> — as the backing document for the data pack (Module 5): attach or reference it when questionnaires ask for a report</li>
<li><strong>Tenders</strong> — sustainability sections frequently ask for "a recent environmental report"; the GreenRegistry report satisfies this directly</li>
<li><strong>Client communications</strong> — a credible, data-backed summary for customers who ask about your environmental performance</li>
<li><strong>Marketing</strong> — with the greenwashing guardrails of Module 9: specific claims, provenance stated, exclusions acknowledged</li>
</ul>

<h3>Your Report Review Checklist</h3>
<ol>
<li>Period coverage verified against input data</li>
<li>Waste figures reconciled to invoices and to your independent CO2e calculation</li>
<li>Factor set and vintage identifiable from the report or your records</li>
<li>Target comparisons sanity-checked for sector and size relevance</li>
<li>Recommendations triaged: act now / better data first / not applicable</li>
<li>Report archived with its input snapshot and version date</li>
</ol>'),

  ('Using GreenRegistry.org to Generate Your First ESG Report',
   'Making the Report a Standing Routine', 15, 3,
'<h2>From One-Off to Operating Rhythm</h2>
<p>The first report proves you can. The value, though, is in the <strong>standing rhythm</strong>: a quarterly input cycle feeding a periodically refreshed report that always reflects your most recent complete period. The rhythm reuses every routine you have already built.</p>

<h3>The Quarterly Cycle</h3>
<table>
<thead>
<tr><th>Week</th><th>Action</th><th>Depends On</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Capture the quarter''s waste weights per stream; reconcile to invoices</td><td>Weekly documentation routine (Module 3 habits)</td></tr>
<tr><td>2</td><td>Capture energy data; update business context if changed</td><td>Utility bill cycle</td></tr>
<tr><td>3</td><td>Update platform inputs; generate refreshed outputs; cross-check against your independent calculation</td><td>Module 4 calculation discipline</td></tr>
<tr><td>4</td><td>Archive the refreshed report with its input snapshot; note metric movements and their causes in the action log</td><td>Documentation filing system</td></tr>
</tbody>
</table>

<h3>The Annual artefact Set</h3>
<p>Once the quarterly rhythm runs, each year produces a compact, defensible set:</p>
<ol>
<li><strong>Four quarterly input snapshots</strong> — reconciled data with provenance</li>
<li><strong>The current generated report</strong> — trended across the year''s quarters</li>
<li><strong>The action log</strong> — what you did, when, with measured effects</li>
<li><strong>The caveat library</strong> — what is measured, what is estimated, what is out of scope</li>
</ol>
<p>This set answers supply chain requests (Module 5), fills tender sustainability sections, backs your marketing claims, and — importantly — makes any future assurance, audit, or lender due diligence a retrieval exercise rather than a reconstruction.</p>

<div class="callout callout-info">
<h3>Scale the Rhythm, Not the Effort</h3>
<p>Each quarterly cycle should take less time than the last. The first full cycle is heavy — data gathering from scratch. By the third, inputs arrive as a by-product of the documentation routine you already run, and report generation becomes an hour''s work. If a cycle is getting harder rather than easier, the fault is in the upstream data routines, not the platform.</p>
</div>

<h3>Signals Your Reporting Is Maturing</h3>
<ul>
<li>Requests are answered from the pack without new data gathering</li>
<li>Metric movements are explainable by named actions in the log</li>
<li>Customer follow-up questions are answered in hours, not weeks</li>
<li>Your figures are stable across platforms — the platform output and your independent calculation agree</li>
<li>You can state your baseline, your trend, and your next target from memory</li>
</ul>

<h3>Your Standing Rhythm Checklist</h3>
<ul>
<li>Quarterly cycle calendared for the next four quarters</li>
<li>Input responsibilities named (who captures waste, energy, context)</li>
<li>Cross-check against independent calculation performed every cycle</li>
<li>Every report archived with its input snapshot</li>
<li>Annual artefact set assembled and stored with your compliance documentation</li>
</ul>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can feed a reporting platform with disciplined data, cross-check its outputs against your own calculations, triage its recommendations, and run the quarterly rhythm that keeps your ESG report permanently current. Module 7 turns data into action: identifying waste reduction and cost saving opportunities.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'data-driven-sustainability-waste-reporting'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
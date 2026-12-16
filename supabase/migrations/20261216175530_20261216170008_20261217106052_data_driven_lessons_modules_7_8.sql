/*
# Populate lessons for Data-Driven Sustainability in Waste Reporting, modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
   the "Data-Driven Sustainability in Waste Reporting" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Module 7 covers turning data into reduction and cost-saving action; module 8
     covers documentation, audit trails, and proving data credibility.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('From Data to Action: Identifying Waste Reduction and Cost Saving Opportunities',
   'Reading Your Data for Opportunity', 20, 1,
'<h2>Data Is a Map, Not a Score</h2>
<p>Everything you have built — stream weights, segregation ratios, CO2e figures, cost per disposal — is not just reporting material. Read together, those numbers point at specific, ranked opportunities to reduce waste and cost. This module teaches the reading.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The four lenses — <strong>tonnage, cost, carbon, and compliance</strong> — rarely point at the same opportunity by accident. When the same stream dominates all four, you have found your first action with near-certainty. In most waste-producing organisations, that stream is mis-classified clinical or incineration-destined waste.</p>
</div>

<h3>The Four-Lens Analysis</h3>
<table>
<thead>
<tr><th>Lens</th><th>Question Asked</th><th>Data Used</th><th>Typical Finding</th></tr>
</thead>
<tbody>
<tr><td>Tonnage</td><td>Where does the mass sit?</td><td>Weights per stream per period</td><td>One or two streams dominate; seasonal drift visible</td></tr>
<tr><td>Cost</td><td>Where does the money sit?</td><td>Spend per stream; cost per disposal KPI</td><td>The costliest per-kg stream may be the smallest by tonnage</td></tr>
<tr><td>Carbon</td><td>Where do the emissions sit?</td><td>CO2e per stream (Module 4)</td><td>Incineration-destined kg dominate CO2e far beyond their mass share</td></tr>
<tr><td>Compliance</td><td>Where are the description risks?</td><td>Contamination events, code mismatches, audit findings</td><td>Streams whose actual contents differ from their documented contents</td></tr>
</tbody>
</table>

<h3>Worked Example: The Four Lenses on One Clinic</h3>
<table>
<thead>
<tr><th>Stream</th><th>Tonnage Share</th><th>Cost Share</th><th>CO2e Share</th><th>Compliance Note</th></tr>
</thead>
<tbody>
<tr><td>Offensive / hygiene</td><td>62%</td><td>25%</td><td>28%</td><td>Clean</td></tr>
<tr><td>Infectious (orange)</td><td>27%</td><td>35%</td><td>38%</td><td>Audit suggests a share is clean consumables</td></tr>
<tr><td>Medicinal + cytotoxic</td><td>9%</td><td>38%</td><td>32%</td><td>Genuinely incineration-only</td></tr>
<tr><td>Recycling</td><td>2%</td><td>2%</td><td>2%</td><td>Capture looks low — packaging still in general waste</td></tr>
</tbody>
</table>
<p>Reading: the orange stream is over-weighted on all four lenses simultaneously — high cost share, high carbon share, and a compliance question about its contents. The recycling stream is under-captured. Those are the two actions; everything else is optimisation. The medicinal stream, though small, is correctly routed and should be left alone.</p>

<h3>The Opportunity Inventory</h3>
<p>From the lens analysis, list candidate opportunities with their expected effects:</p>
<ul>
<li><strong>Segregation correction</strong> — move mis-classified kg between streams; affects cost, carbon, and ratio at once</li>
<li><strong>Source reduction</strong> — use fewer consumables per treatment; affects all streams'' tonnage</li>
<li><strong>Recycling capture</strong> — pull clean packaging and paper out of residual; affects cost and carbon</li>
<li><strong>Collection optimisation</strong> — right-size frequency and containers; affects cost and collection emissions</li>
<li><strong>Contract restructuring</strong> — better rates per stream, better reporting, treatment route choice; affects cost structurally</li>
</ul>

<h3>Practical Exercise</h3>
<p>Build the four-lens table for your own organisation using your Modules 3-4 data. Mark the stream that dominates each lens, then identify any stream that dominates two or more. Write down the top two candidate opportunities — do not act yet; the next lesson sizes and sequences them.</p>'),

  ('From Data to Action: Identifying Waste Reduction and Cost Saving Opportunities',
   'Sizing, Sequencing, and Running the Actions', 15, 2,
'<h2>Size Before You Act</h2>
<p>Every candidate opportunity gets a quick size estimate before it earns effort. The estimate uses data you already hold:</p>

<table>
<thead>
<tr><th>Opportunity</th><th>How to Size It</th><th>Example Sizing</th></tr>
</thead>
<tbody>
<tr><td>Segregation correction (orange → offensive)</td><td>kg believed mis-classified × (cost per kg difference) × months</td><td>70 kg/mo × £1.20/kg gap ≈ £84/mo + CO2e reduction</td></tr>
<tr><td>Source reduction (consumables per treatment)</td><td>items per treatment × treatments per month × unit cost</td><td>3 pads saved × 400 treatments × £0.02 ≈ £24/mo + tonnage reduction</td></tr>
<tr><td>Recycling capture (packaging out of residual)</td><td>kg observed in residual that is clean packaging × recycling cost gap</td><td>40 kg/mo × £0.30/kg ≈ £12/mo + carbon credit effect</td></tr>
<tr><td>Collection frequency</td><td>missed-fill weeks × per-lift cost; overflow risk weighed against per-lift saving</td><td>Fortnightly → weekly where store fills early: cost up, risk down — a compliance buy</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Sizing Standard</h3>
<p>Estimates are fine at sizing stage — label them as estimates. The discipline is that <strong>every action carries an expected effect written down before it starts</strong>, so the after-measurement means something. An action without a predicted effect cannot be evaluated, and unevaluated actions teach you nothing for the next round.</p>
</div>

<h3>Sequencing: Effect vs Effort</h3>
<p>Rank candidates on two axes — expected effect and implementation effort — and run them in this order:</p>
<ol>
<li><strong>High effect, low effort</strong> — segregation corrections, relabelling, bin repositioning. These usually pay for themselves in the first month and build team credibility for harder changes</li>
<li><strong>High effect, higher effort</strong> — contract restructuring, treatment route changes. Start the conversation early; these take a quarter to land</li>
<li><strong>Low effect, low effort</strong> — quick wins that keep momentum while bigger items mature</li>
<li><strong>Low effect, high effort</strong> — decline these explicitly and record why</li>
</ol>

<h3>The Action Record</h3>
<p>Each action gets a one-line entry in your action log: what, expected effect (with the sizing maths), start date, owner. When the measurement period closes, add the observed effect beside the expectation. Over a year, this log becomes the most persuasive page of your sustainability story — evidence of a data-driven cycle, not a poster campaign.</p>

<table>
<thead>
<tr><th>Action</th><th>Expected</th><th>Observed</th><th>Learning</th></tr>
</thead>
<tbody>
<tr><td>Orange-stream correction (relabelling + training)</td><td>70 kg/mo out of orange; ~£84/mo saving</td><td>62 kg/mo; ~£75/mo</td><td>Two rooms still mis-sorting — targeted refresh needed</td></tr>
<tr><td>Recycling capture for packaging</td><td>40 kg/mo captured</td><td>18 kg/mo</td><td>Bin position wrong for the mail-open area — reposition</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Measurement Lag Trap</h3>
<p>Waste data arrives in arrears — this month''s invoices describe last month''s bins. Teams that expect instant feedback lose momentum. Set the measurement window at <strong>two full invoicing cycles</strong> before judging any action, and say so when you announce the change. Patience with the lag is the difference between a improvement programme and a series of false starts.</p>
</div>

<h3>Drill: The Monthly Opportunity Review</h3>
<ol>
<li>Update the four-lens table with the latest period</li>
<li>Check running actions: observed vs expected, and why any gap</li>
<li>Size any new candidates the data has revealed</li>
<li>Confirm next actions and owners; log everything</li>
</ol>'),

  ('From Data to Action: Identifying Waste Reduction and Cost Saving Opportunities',
   'Locking In the Gains', 15, 3,
'<h2>Why Improvements Decay</h2>
<p>Waste improvements decay by default: staff turnover erodes training, new products re-introduce old habits, and bins drift from their positions. The final lesson of this module is about <strong>institutionalising</strong> gains so the data trend holds without permanent heroics.</p>

<h3>The Lock-In Mechanisms</h3>
<table>
<thead>
<tr><th>Mechanism</th><th>What It Does</th><th>Cadence</th></tr>
</thead>
<tbody>
<tr><td>Updated standard labels and positions</td><td>Makes the improved state the physical default</td><td>At action implementation</td></tr>
<tr><td>Updated written procedures</td><td>Makes the improved state the documented default</td><td>At action implementation</td></tr>
<tr><td>Training refresh on changed rules</td><td>Makes the improved state the trained default</td><td>At change + annual refresher</td></tr>
<tr><td>Stream audit on the affected stream</td><td>Detects decay within weeks, not quarters</td><td>Monthly for two quarters after any action</td></tr>
<tr><td>Trend annotation</td><td>Records which actions caused which movement, so decay is visible against the cause</td><td>Every reporting period</td></tr>
</tbody>
</table>

<h3>The Decay Drill</h3>
<p>Three months after any major action, run a focused check:</p>
<ol>
<li>Re-measure the affected stream''s kg and cost</li>
<li>Compare against the action''s observed-effect record</li>
<li>If the gain has slipped: audit the bins and observe disposal, find the cause, and apply a targeted fix rather than re-running the whole action</li>
</ol>

<div class="callout callout-info">
<h3>Compounding Effects</h3>
<p>Locked-in gains compound. A segregation correction that holds for a year delivers twelve months of cost and carbon benefit, raises every subsequent report''s baseline credibility, and shifts the organisation''s default behaviour — so the <em>next</em> action starts from a better place. Unlocked gains deliver one good quarter and then quietly revert, taking your trend line with them.</p>
</div>

<h3>Feeding the Cycle Forward</h3>
<ul>
<li><strong>To Module 8</strong> — every action and its record becomes part of the audit trail that proves your data tells a true story</li>
<li><strong>To Module 11</strong> — the trend of locked-in actions becomes your target-setting evidence for the continuous improvement cycle</li>
<li><strong>To Module 9</strong> — measured, explained improvements are the raw material of credible external communication</li>
</ul>

<h3>Your Lock-In Checklist</h3>
<ul>
<li>Every implemented action reflected in labels, positions, procedures, and training</li>
<li>Action log current: expected vs observed for all running actions</li>
<li>Decay drill scheduled three months after each major action</li>
<li>Monthly opportunity review calendared</li>
<li>Trend annotations updated every period</li>
</ul>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>You can read your data through four lenses to find opportunities, size and sequence actions, measure their effects honestly against the invoicing lag, and lock in gains so the trend holds. Module 8 turns to the discipline that makes every number you have produced defensible: documentation and audit trails.</p>
</div>'),

  ('Documentation and Audit Trails: Proving Your Data is Credible',
   'The Audit Trail Concept: Every Number Has a Paper Path', 20, 1,
'<h2>What an Audit Trail Is</h2>
<p>An audit trail is the complete, unbroken path from <strong>every reported figure back to its source documents</strong>. When a customer, auditor, lender, or regulator asks "where does this number come from?", the audit trail is the answer: which invoices, which consignment notes, which calculations, which factor set, which version. The absence of that path does not merely weaken a figure — it invalidates the entire dataset it belongs to.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Sustainability data is credible for the same reason compliance data is: <strong>it can be produced instantly and traced completely</strong>. The habits from the compliance side of your waste management — filing, checking, retaining — are precisely the habits sustainability reporting requires. One documentation system serves both.</p>
</div>

<h3>The Trail for Each Figure Type</h3>
<table>
<thead>
<tr><th>Reported Figure</th><th>Source Documents</th><th>Transformations to Record</th></tr>
</thead>
<tbody>
<tr><td>Waste weight per stream</td><td>Invoices, contractor weight reports, consignment notes</td><td>Aggregation into monthly totals; any reconciliation adjustments</td></tr>
<tr><td>Segregation ratio</td><td>Stream weights</td><td>The division and the period covered</td></tr>
<tr><td>Waste CO2e</td><td>Stream weights + emission factor set</td><td>Factor source, factor year, per-stream multiplication</td></tr>
<tr><td>Energy figures</td><td>Utility bills, meter readings</td><td>Unit conversions (kWh, litres), period alignment</td></tr>
<tr><td>Platform-generated figures</td><td>The platform''s input snapshot</td><td>Input data version, generation date, cross-check result</td></tr>
</tbody>
</table>

<h3>The Three Properties of a Working Trail</h3>
<ol>
<li><strong>Complete</strong> — every reported figure has a documented source; no exceptions, no "everyone knows where that came from"</li>
<li><strong>Current</strong> — the trail is built as data enters the system, not reconstructed when a request arrives; reconstruction under deadline is where errors are born</li>
<li><strong>Retrievable</strong> — any figure''s path can be produced in minutes; the five-minute test from compliance applies to sustainability data too</li>
</ol>

<h3>What Breaks Audit Trails</h3>
<ul>
<li><strong>Oral adjustments</strong> — "John said the weighbridge figure was out, so I knocked 10% off" — undocumented adjustments are the most common trail-breaker; if an adjustment is made, the reason and the method are written down</li>
<li><strong>Mixed factor vintages</strong> — figures calculated with different factor sets inside one reporting period, with no note</li>
<li><strong>Lost inputs</strong> — the platform report survives but the input snapshot is gone; the report is now unverifiable</li>
<li><strong>Period blurring</strong> — figures that mix partial periods, or span a period change without a break marker</li>
<li><strong>Undocumented estimates</strong> — estimated figures presented without the estimation method</li>
</ul>

<div class="callout callout-warning">
<h3>The Consistency Requirement</h3>
<p>Your sustainability data must be consistent with what your waste contractor holds — their records of weights, streams, and treatments, including any pre-acceptance audit reports on file. A material mismatch between your reported figures and your contractor''s records undermines both. Reconcile periodically, and where a mismatch appears, resolve it with the contractor before either dataset travels.</p>
</div>

<h3>Practical Exercise</h3>
<p>Take the last reported figure you sent to anyone — a ratio, a CO2e number, a tonnage. Trace it fully: name every source document and every transformation. Time yourself. If the trace took more than five minutes or stalled anywhere, that figure''s trail is your first documentation fix.</p>'),

  ('Documentation and Audit Trails: Proving Your Data is Credible',
   'Building the Filing System That Supports Reporting', 15, 2,
'<h2>One System, Two Purposes</h2>
<p>You do not need a second filing system for sustainability data. The waste compliance file — invoices, consignment notes, transfer notes, collection schedules — already contains the core inputs. Sustainability reporting adds three layers on top: <strong>calculations, snapshots, and the report archive</strong>.</p>

<h3>The Extended Filing Structure</h3>
<table>
<thead>
<tr><th>Layer</th><th>Contents</th><th>Retention</th></tr>
</thead>
<tbody>
<tr><td>1. Compliance core</td><td>Invoices, consignment notes (3 years), transfer notes, contract, carrier verification</td><td>As per Module 13 requirements</td></tr>
<tr><td>2. Data captures</td><td>Monthly stream weight tables, energy captures, with reconciliation notes</td><td>5 years recommended</td></tr>
<tr><td>3. Calculations</td><td>CO2e workings, factor set name and year, ratio calculations, sizing estimates from actions</td><td>5 years recommended</td></tr>
<tr><td>4. Snapshots</td><td>Platform input snapshots, generated reports with version dates</td><td>Life of the claim + period</td></tr>
<tr><td>5. Actions and claims</td><td>Action log, external responses submitted, marketing claims made</td><td>Life of the claim + period</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Retention Beyond the Minimum</h3>
<p>Hazardous waste consignment notes must be retained three years — that is the legal floor. Sustainability claims, however, are relied upon for longer: a customer may publish your figure in their report, or a tender submission may be referenced years later. Five years of data captures and calculations keeps every published claim defensible for its working life.</p>
</div>

<h3>Filing Discipline Rules</h3>
<ul>
<li><strong>File at the point of creation</strong> — a calculation is filed the day it is made, with its inputs; a report snapshot is filed the day it is generated</li>
<li><strong>Name by period and content</strong> — "2026-Q2 waste weights reconciled", "CO2e calc 2026-Q2 factor-set-name year" — so retrieval needs no memory</li>
<li><strong>One version of truth</strong> — superseded figures are marked superseded with a pointer to the replacement, never deleted</li>
<li><strong>Digital and physical parity</strong> — scanned consignment notes count as filed only if findable; a scan buried in a downloads folder is not a record</li>
<li><strong>Access survives people</strong> — a named deputy can reach everything if the data owner is absent; single-person filing is a single point of failure</li>
</ul>

<h3>The Monthly Documentation Routine</h3>
<ol>
<li>File the period''s invoices and notes, checked as received (compliance routine)</li>
<li>Complete the monthly stream weight capture with its reconciliation note</li>
<li>Update the CO2e calculation; file it with factor source and year</li>
<li>Snapshot any platform inputs; file any generated report with its date</li>
<li>Update the action log; annotate the trend</li>
</ol>
<p>Fifteen to twenty minutes a month sustains the entire structure. The routine is the audit trail — built continuously, so it never has to be rebuilt under pressure.</p>'),

  ('Documentation and Audit Trails: Proving Your Data is Credible',
   'Surviving Scrutiny: Audits, Assurance, and Data Requests', 15, 3,
'<h2>The Three Scrutiny Events</h2>
<p>Your data will face scrutiny in three forms, each with a different shape:</p>
<table>
<thead>
<tr><th>Event</th><th>Who</th><th>What They Examine</th><th>What "Passing" Looks Like</th></tr>
</thead>
<tbody>
<tr><td>Pre-acceptance / composition audit</td><td>Contractor or treatment facility assessor</td><td>Whether your waste composition matches what you describe</td><td>Actual bin contents match documented streams</td></tr>
<tr><td>Customer or lender due diligence</td><td>Procurement, sustainability, or finance teams</td><td>Figures, provenance, consistency across submissions</td><td>Same figures everywhere, sources produced quickly</td></tr>
<tr><td>Formal assurance or verification</td><td>Third-party verifier (as frameworks mature)</td><td>Full audit trail: sources, methods, factor vintages, controls</td><td>Every figure traceable end to end, controls evidenced</td></tr>
</tbody>
</table>

<h3>Preparing for Each</h3>
<ul>
<li><strong>Pre-acceptance audits</strong> — your segregation data and stream documentation are the preparation; keep bin-level practice consistent with your documented streams, because the audit compares reality to paper. If asked for one and unsure of scope or format, check with your waste contractor</li>
<li><strong>Due diligence</strong> — the data pack (Module 5) plus the filing system (previous lesson) is the entire preparation; the test is retrieval speed and consistency between what you said last year and this year</li>
<li><strong>Assurance</strong> — the trail properties from lesson one (complete, current, retrievable) plus your routine evidence: monthly captures, filed calculations, annotated trends. Assurers verify systems, not just numbers</li>
</ul>

<div class="callout callout-danger">
<h3>The Fatal Pattern: Two Versions of the Truth</h3>
<p>The single most damaging audit finding is discovering that your organisation has <strong>two inconsistent versions of the same figure</strong> — one submitted to a customer, another in an internal deck, both current, neither reconciled. Prevent it structurally: one filing location per figure type, one version-of-truth rule, and superseded figures marked as such with pointers.</p>
</div>

<h3>The Scrutiny Simulation</h3>
<p>Once a year, run a self-audit that simulates the harshest event:</p>
<ol>
<li>Pick three figures you reported externally last year</li>
<li>Trace each to source documents, timing yourself</li>
<li>Check consistency: does each figure match what appears in every other document it appears in?</li>
<li>Check the factor discipline: source and year recorded for every CO2e figure?</li>
<li>Check the estimates: is every estimated figure labelled with its method?</li>
<li>Write up gaps found, fix them, and file the simulation record — it is itself evidence of a self-critical system</li>
</ol>

<h3>Your Credibility Checklist</h3>
<ul>
<li>Every external figure has a complete, timed-retrievable trail</li>
<li>Filing layers 1-5 current, with a named deputy for access</li>
<li>Factor vintages recorded on every CO2e figure</li>
<li>Estimates labelled with methods, everywhere they appear</li>
<li>Annual scrutiny simulation run and filed</li>
<li>Your data reconciles with your contractor''s records, including pre-acceptance audit reports where held</li>
</ul>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>You can maintain an audit trail for every reported figure, run the filing system that supports both compliance and reporting, and survive pre-acceptance audits, due diligence, and formal assurance. Module 9 turns to telling the story externally: marketing, tenders, and client trust.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'data-driven-sustainability-waste-reporting'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
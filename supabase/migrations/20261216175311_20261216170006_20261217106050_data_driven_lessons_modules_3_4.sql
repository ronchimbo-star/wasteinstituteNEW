/*
# Populate lessons for Data-Driven Sustainability in Waste Reporting, modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
   the "Data-Driven Sustainability in Waste Reporting" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Modules 1-2 already carry 6 lessons; this migration covers module 3 (the NHS
     20:20:60 segregation target) and module 4 (waste carbon footprint and CO2e
     calculation) only.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('The NHS 20:20:60 Target: Measuring and Reporting Segregation Performance',
   'What the 20:20:60 Target Actually Measures', 20, 1,
'<h2>The Target Defined</h2>
<p>The NHS Clinical Waste Strategy established the <strong>20:20:60</strong> segregation target: no more than <strong>20%</strong> of healthcare waste sent to high-temperature incineration, no more than <strong>20%</strong> to alternative treatment, and at least <strong>60%</strong> to energy-from-waste or the offensive waste stream. The target exists because incineration is the most expensive and most carbon-intensive treatment route, and because a large share of waste historically sent for incineration did not need it.</p>

<div class="callout callout-info">
<h3>Who It Applies To — and Who Feels It Anyway</h3>
<p>20:20:60 formally applies to NHS providers and trusts. If you supply the NHS, hold an NHS contract, or sit in a supply chain that reports into one, the target reaches you through contract clauses, questionnaires, and supplier sustainability requests. Even outside NHS supply, the underlying principle — minimise unnecessary incineration through correct segregation — cuts cost and carbon for any waste-producing organisation.</p>
</div>

<h3>The Treatment Hierarchy Behind the Numbers</h3>
<table>
<thead>
<tr><th>Treatment Route</th><th>Target Share</th><th>Typical Streams</th><th>Relative Cost</th><th>Relative Carbon</th></tr>
</thead>
<tbody>
<tr><td>High-temperature incineration</td><td>≤ 20%</td><td>Medicinal, cytotoxic, genuinely hazardous clinical waste</td><td>Highest</td><td>Highest</td></tr>
<tr><td>Alternative treatment</td><td>≤ 20%</td><td>Infectious soft waste and sharps that do not require incineration</td><td>High-moderate</td><td>Moderate</td></tr>
<tr><td>Energy-from-waste / offensive</td><td>≥ 60%</td><td>Offensive / hygiene waste, general residual</td><td>Lowest of the clinical routes</td><td>Lowest</td></tr>
</tbody>
</table>

<h3>Why Segregation Drives the Ratio</h3>
<p>The ratio is not changed by treatment technology — it is changed <strong>upstream, at the bin</strong>. Every kilogram that belongs in the offensive or hygiene stream but is placed in an orange clinical bag moves a kilogram into alternative treatment or incineration. Common drivers of a poor ratio:</p>
<ul>
<li>"Everything orange" defaults — clean gloves, packaging, and couch roll entering the infectious stream</li>
<li>Unlabelled or distant bins that make the wrong stream the easy stream</li>
<li>Outdated internal policies that pre-date modern alternative treatment routes</li>
<li>Contractors who offer only one clinical collection route and default everything into it</li>
</ul>

<h3>Reading Your Own Ratio</h3>
<p>Your waste invoices and consignment notes already contain what you need: weights (or volumes) per stream per collection. Divide each stream''s weight by the total to get your percentage split. A first calculation is usually revealing — most organisations that have never measured find their incineration share far above 20%, driven entirely by segregation habits rather than genuinely hazardous waste.</p>

<div class="callout callout-warning">
<h3>The Data Gap Warning</h3>
<p>Some contractors report in bag counts or container lifts rather than kilograms. Percentages built on inconsistent units are not reportable data. If your invoices do not show weights per stream, request weight-based reporting from your contractor — this is a standard ask and the foundation of everything in the rest of this course. If you are unsure what your contractor can provide, check with your waste contractor.</p>
</div>

<h3>Practical Exercise</h3>
<p>Pull your last three months of waste invoices and build a simple table: month, stream, weight (kg). Calculate your percentage split across incineration-destined, alternative-treatment-destined, and offensive / energy-from-waste streams. You have just produced your baseline segregation ratio — the number every later improvement in this course is measured against.</p>'),

  ('The NHS 20:20:60 Target: Measuring and Reporting Segregation Performance',
   'Calculating and Tracking Your Segregation Ratio', 15, 2,
'<h2>The Calculation, Step by Step</h2>
<p>The segregation ratio is a share-of-total calculation across treatment destinations. Worked example for a clinic''s monthly data:</p>

<table>
<thead>
<tr><th>Stream</th><th>Destination Treatment</th><th>Monthly Weight (kg)</th><th>Share</th></tr>
</thead>
<tbody>
<tr><td>Medicinal waste (yellow, EWC 18-01-09)</td><td>Incineration</td><td>60</td><td>10%</td></tr>
<tr><td>Cytotoxic waste (purple, EWC 18-01-08*)</td><td>Incineration</td><td>5</td><td>1%</td></tr>
<tr><td>Infectious soft waste (orange, EWC 18-01-03*)</td><td>Alternative treatment</td><td>150</td><td>24%</td></tr>
<tr><td>Infectious sharps (orange, EWC 18-01-03*)</td><td>Alternative treatment</td><td>25</td><td>4%</td></tr>
<tr><td>Offensive / hygiene waste (tiger, EWC 18-01-04)</td><td>Energy-from-waste</td><td>400</td><td>64%</td></tr>
<tr><td>General residual (EWC 20-03-01)</td><td>Energy-from-waste / landfill diversion</td><td>(excluded or reported separately)</td><td>—</td></tr>
</tbody>
</table>

<p>Reading the example against 20:20:60: incineration share is 11% (target ≤ 20% — met), alternative treatment is 28% (target ≤ 20% — missed), energy-from-waste / offensive is 64% (target ≥ 60% — met). The action plan therefore focuses on the orange stream: how much of that 175 kg is genuinely infectious, and how much is clean consumables that belong in the offensive stream?</p>

<h3>Worked Example: Moving the Ratio</h3>
<p>The same clinic re-trains staff and re-labels bins. Clean gloves, packaging, and uncontaminated couch roll move from orange to tiger-stripe. Next month:</p>
<ul>
<li>Orange stream falls from 175 kg to 105 kg — the 70 kg removed was never infectious</li>
<li>Alternative treatment share falls from 28% to 17% (target now met)</li>
<li>Offensive / energy-from-waste share rises to 72%</li>
<li>Disposal cost falls — alternative treatment costs substantially more per kilogram than offensive-waste routes</li>
<li>Reported carbon falls, as the next module quantifies</li>
</ul>

<div class="callout callout-info">
<h3>The Compliance Question First</h3>
<p>Never move waste downstream in the interest of the ratio at the expense of safety. The rule is always correct classification first: only genuinely non-infectious waste leaves the orange stream. When uncertain whether a stream qualifies as offensive rather than infectious, check with your waste contractor — misdescription of infectious waste is a compliance failure that no ratio improvement justifies.</p>
</div>

<h3>Tracking Cadence and Presentation</h3>
<ul>
<li><strong>Monthly</strong> data collection per stream, in kilograms, from invoices or contractor reports</li>
<li><strong>Quarterly</strong> ratio calculation with a trend line — the direction of travel matters as much as the level</li>
<li><strong>Simple visual</strong> — a stacked bar per quarter showing the three shares against the 20/20/60 lines communicates more than any spreadsheet</li>
<li><strong>Annotate changes</strong> — training events, bin relabelling, or service changes appear on the trend so cause and effect stay visible</li>
</ul>

<h3>Pre-Acceptance Audits and Data Credibility</h3>
<p>Where your waste feeds into NHS-linked treatment routes, <strong>pre-acceptance audits</strong> may be required: an assessment of your waste composition confirming that what you describe matches what you actually produce. Accurate stream data from your invoices is exactly what makes a pre-acceptance audit painless. If you are asked for a pre-acceptance audit and are unsure of its scope or format, check with your waste contractor.</p>'),

  ('The NHS 20:20:60 Target: Measuring and Reporting Segregation Performance',
   'Reporting Segregation Performance to Boards and Customers', 15, 3,
'<h2>From Spreadsheet to Story</h2>
<p>Segregation data becomes valuable when it moves: to your board or leadership team, to customers who ask sustainability questions, and to contractors who verify your compliance. Each audience needs the same numbers presented differently.</p>

<h3>Board Reporting: One Page, Three Numbers</h3>
<p>Leadership needs trend, cost, and risk — not methodology. The one-page segregation report:</p>
<table>
<thead>
<tr><th>Element</th><th>Content</th><th>Why the Board Cares</th></tr>
</thead>
<tbody>
<tr><td>Segregation ratio trend</td><td>Three shares per quarter, trended, against 20/20/60 reference lines</td><td>Shows operational discipline and direction of travel</td></tr>
<tr><td>Cost per stream</td><td>Monthly spend by stream, trended</td><td>Incineration reduction shows directly as cost reduction</td></tr>
<tr><td>Risk note</th><td>Any compliance exposure: contamination events, documentation gaps, data gaps</td><td>Duty of Care accountability sits with the organisation</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The KPI Pair That Drives Action</h3>
<p>Report segregation performance alongside <strong>cost per disposal</strong> (total waste spend divided by total kilograms) and, where useful, <strong>cost per stream</strong>. When the board can see that every percentage point moved out of incineration is money saved, segregation training stops being a hygiene topic and becomes a finance topic.</p>
</div>

<h3>Customer and Supply Chain Reporting</h3>
<p>When a customer or principal contractor asks for waste data, the segregation ratio is usually requested alongside total waste and carbon figures. Respond with:</p>
<ul>
<li><strong>Weights per stream</strong> per reporting period, in kilograms</li>
<li><strong>Treatment destinations</strong> per stream — incineration, alternative treatment, energy-from-waste, recycling</li>
<li><strong>Your ratio</strong> against the 20:20:60 pattern where relevant, with the caveat that the target formally applies to NHS providers — you are reporting your alignment, not claiming NHS compliance</li>
<li><strong>Data provenance</strong> — invoice-based, contractor-reported, reconciled over which period</li>
</ul>

<h3>Contractor Data Quality: The Weak Link</h3>
<p>Your segregation report is only as good as the contractor data beneath it. Assess and manage that quality deliberately:</p>
<ul>
<li><strong>Units</strong> — kilograms per stream per period, not bag counts; request weight-based reporting where missing</li>
<li><strong>Coverage</strong> — every stream you produce appears on every report; gaps are data defects, not zeroes</li>
<li><strong>Consistency</strong> — the same EWC codes appear every period; unexplained code changes are queried</li>
<li><strong>Reconciliation</strong> — periodic cross-check of reported weights against invoice charges (weights drive most disposal pricing, so gross mismatches show quickly)</li>
<li><strong>Estimates flagged</strong> — where a contractor estimates rather than weighs, the report should say so; estimated months are annotated in your trend</li>
</ul>

<div class="callout callout-warning">
<h3>Do Not Report What You Cannot Support</h3>
<p>A segregation ratio built on estimated weights or missing streams will not survive an audit trail review in Module 8. Report the periods you can evidence, annotate the estimates, and fix the data feed with your contractor. Credible partial data beats polished guesses — in customer reporting, in board packs, and in any future pre-acceptance audit.</p>
</div>

<h3>Your Reporting Checklist</h3>
<ol>
<li>Monthly weights per stream captured and reconciled to invoices</li>
<li>Quarterly ratio calculated and trended against 20/20/60</li>
<li>One-page board pack: ratio trend, cost per stream, risk note</li>
<li>Standard supply-chain response pack with provenance stated</li>
<li>Contractor data quality log: units, coverage, consistency, estimates</li>
</ol>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can define the 20:20:60 target, calculate your own segregation ratio from invoice data, and report it credibly to boards and customers — with contractor data quality managed deliberately. Module 4 converts those same kilograms into carbon: CO2e calculation for your waste streams.</p>
</div>'),

  ('Waste Carbon Footprint: Calculating Emissions from Your Waste Streams',
   'How Waste Becomes Carbon: The Conversion Logic', 20, 1,
'<h2>The Basic Equation</h2>
<p>Waste emissions are calculated with one repeated operation: <strong>kilograms of waste in a stream × emission factor for that stream''s treatment route = kilograms of CO2 equivalent (CO2e)</strong>. Everything else — scopes, reporting frameworks, board charts — is organisation layered on top of this multiplication.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The emission factor does the work. It encodes the average greenhouse gas intensity of a treatment route — incineration, alternative treatment, energy-from-waste, landfill, recycling — per unit of waste. Your job is to get the <strong>kilograms</strong> right and pair them with the <strong>right factor for the actual destination</strong>.</p>
</div>

<h3>Where Factors Come From</h3>
<ul>
<li><strong>Public emission factor databases</strong> publish factors for waste treatment routes — most UK reporters use recognised national factor sets (such as the UK Government GHG conversion factors) or the factor sets their reporting framework or customer specifies</li>
<li><strong>Your contractor</strong> may provide factors or even calculated CO2e figures for your streams — always record which factor set and which version any figure used</li>
<li><strong>Reporting platforms</strong> (including GreenRegistry.org, covered in Module 6) apply factors automatically — you still need to understand the logic to check the outputs</li>
</ul>
<p>Factor sets are updated periodically. Always record the <strong>vintage</strong> of the factor set you used; a CO2e figure without its factor source cannot be verified and will not survive the audit trail review in Module 8.</p>

<h3>Relative Intensity by Route</h3>
<table>
<thead>
<tr><th>Treatment Route</th><th>Carbon Intensity</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>High-temperature incineration</td><td>Highest</td><td>Fuel-intensive process; fossil-derived offsets where energy recovery is absent</td></tr>
<tr><td>Alternative treatment</td><td>Moderate</td><td>Lower energy demand than incineration</td></tr>
<tr><td>Energy-from-waste</td><td>Lower</td><td>Energy recovery partially offsets grid emissions</td></tr>
<tr><td>Offensive waste routes</td><td>Low</td><td>Minimal processing before energy recovery</td></tr>
<tr><td>Recycling</td><td>Often lowest (sometimes credited as negative)</td><td>Displaced virgin material production may be credited, depending on the factor method</td></tr>
<tr><td>Landfill</td><td>High for degradable waste (methane)</td><td>Methane has far greater warming potential than CO2</td></tr>
</tbody>
</table>

<h3>Worked Example</h3>
<p>A clinic with the stream weights from Module 3 applies illustrative relative factors (shown as index numbers here — substitute the actual factors from your chosen, current factor set):</p>
<table>
<thead>
<tr><th>Stream</th><th>Weight (kg)</th><th>Route</th><th>Relative Factor Index</th><th>Relative CO2e Index</th></tr>
</thead>
<tbody>
<tr><td>Medicinal + cytotoxic</td><td>65</td><td>Incineration</td><td>10</td><td>650</td></tr>
<tr><td>Infectious soft waste + sharps</td><td>175</td><td>Alternative treatment</td><td>5</td><td>875</td></tr>
<tr><td>Offensive / hygiene</td><td>400</td><td>Energy-from-waste</td><td>2</td><td>800</td></tr>
</tbody>
</table>
<p>The insight lands immediately: <strong>the 65 kg of incinerated medicinal waste carries a carbon weight far beyond its 9% share of tonnage.</strong> Moving wrongly-classified kilograms out of incineration is the single highest-leverage carbon action available to most waste producers — the same action that improves the 20:20:60 ratio and cuts cost. Cost, ratio, and carbon all point at the same behaviour.</p>

<h3>Practical Exercise</h3>
<p>Take your stream table from Module 3. Add a column for the treatment destination of each stream, then look up the current emission factors for those routes from a recognised public factor set (or request them from your contractor). Record: factor value, factor source, and factor year. You have assembled the inputs for your first CO2e calculation, performed in the next lesson.</p>'),

  ('Waste Carbon Footprint: Calculating Emissions from Your Waste Streams',
   'Calculating Your Waste CO2e: Worked Examples', 15, 2,
'<h2>The Full Calculation</h2>
<p>Using real structure (factors shown as placeholders — insert your factor set''s actual values):</p>

<table>
<thead>
<tr><th>Step</th><th>Action</th><th>Example</th></tr>
</thead>
<tbody>
<tr><td>1. List streams</td><td>One row per stream, from invoices</td><td>Medicinal 60 kg; cytotoxic 5 kg; infectious 175 kg; offensive 400 kg</td></tr>
<tr><td>2. Assign routes</td><td>The actual treatment destination per stream</td><td>Incineration; incineration; alternative treatment; energy-from-waste</td></tr>
<tr><td>3. Pair factors</td><td>Emission factor per route, with source and year recorded</td><td>Factor set X (year Y), per-route values</td></tr>
<tr><td>4. Multiply</td><td>kg × factor = kg CO2e per stream</td><td>60 × F1; 5 × F1; 175 × F2; 400 × F3</td></tr>
<tr><td>5. Sum</td><td>Total waste CO2e for the period</td><td>Sum of the four products</td></tr>
<tr><td>6. Sense-check</td><td>Does the incinerated fraction dominate? It should</td><td>Compare stream shares of kg vs shares of CO2e</td></tr>
</tbody>
</table>

<h3>Worked Example 1: The Mis-Classification Penalty</h3>
<p>A clinic discovers 70 kg per month of clean consumables sits in the infectious (alternative treatment) stream that belongs in offensive / energy-from-waste. With alternative treatment roughly 2–3 times the carbon intensity of offensive routes, correcting the segregation removes roughly <strong>150–200 kg CO2e per month</strong> — from a classification fix that cost nothing. Carbon, cost, and the 20:20:60 ratio improve together.</p>

<h3>Worked Example 2: The Incineration FOCUS</h3>
<p>A dental-adjacent practice reports total waste CO2e of 1,400 kg per month. Stream analysis shows 900 kg CO2e — nearly two-thirds — comes from 90 kg of waste sent to incineration. Review finds a large share is non-medicinal infectious waste that an alternative treatment route could lawfully accept. Moving it drops total CO2e by roughly half. The lesson generalises: <strong>your biggest CO2e line is usually your smallest tonnage line</strong>. Always report stream tonnage and stream CO2e side by side.</p>

<h3>Scope 3 Category 5: Where Waste Sits</h3>
<p>In the GHG Protocol framework, waste generated in operations is <strong>Scope 3, Category 5</strong>. You do not own the treatment plants, so the emissions are indirect — but they occur because of your waste, so they belong in your inventory:</p>
<ul>
<li><strong>Scope 1</strong> — direct emissions from sources you control (company vehicles, on-site fuel)</li>
<li><strong>Scope 2</strong> — purchased electricity, heat, steam</li>
<li><strong>Scope 3</strong> — everything else in your value chain; waste is Category 5</li>
</ul>
<p>When a customer asks for "your Scope 3 waste emissions", they are asking for exactly the calculation in this lesson. Label your outputs accordingly — a waste CO2e figure presented as "Scope 3, Category 5" is immediately usable in supply chain questionnaires.</p>

<div class="callout callout-warning">
<h3>Factor Discipline</h3>
<p>Three rules keep calculations defensible: <strong>one factor set per reporting period</strong> (no mixing sources mid-year); <strong>source and year recorded</strong> on every figure; <strong>restate nothing silently</strong> — if a factor set changes, note the change when comparing periods. When you are unsure which factor set a customer or framework expects, check with your waste contractor or ask the requester to specify.</p>
</div>

<h3>Your Calculation Checklist</h3>
<ol>
<li>Weights per stream, per period, reconciled to invoices</li>
<li>Treatment route per stream confirmed (not assumed)</li>
<li>Current emission factors from one named factor set, source and year recorded</li>
<li>Per-stream CO2e and total CO2e calculated</li>
<li>Tonnage share vs CO2e share compared — the dominance check</li>
<li>Outputs labelled "Scope 3, Category 5" for external use</li>
</ol>'),

  ('Waste Carbon Footprint: Calculating Emissions from Your Waste Streams',
   'Using Your Carbon Numbers: Targets, Reporting, and Reduction Drills', 15, 3,
'<h2>A Number Is Only Useful If It Moves</h2>
<p>Your waste CO2e baseline exists to anchor three things: a reduction target, a recurring report, and a set of reduction actions with measured effects. This lesson builds all three.</p>

<h3>Setting the Target</h3>
<ul>
<li><strong>Baseline first</strong> — your first 12 months of calculated CO2e (or a shorter period, clearly labelled) is the baseline every target references</li>
<li><strong>Anchor targets to actions, not aspiration</strong> — "reduce waste CO2e 15% by [year], primarily by eliminating mis-classified incineration" beats an unanchored percentage</li>
<li><strong>Restate honestly</strong> — if a factor set update changes the baseline, restate both periods and note it; silent restatement destroys trend credibility</li>
</ul>

<h3>The Reduction Playbook, Ranked by Leverage</h3>
<table>
<thead>
<tr><th>Rank</th><th>Action</th><th>Typical Effect</th><th>Cost</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Correct mis-classified incineration / alternative-treatment waste into offensive routes</td><td>Largest single CO2e and cost reduction available</td><td>Nil — training and labelling</td></tr>
<tr><td>2</td><td>Reduce waste generation at source (right-sizing consumables, washable alternatives where clinically appropriate)</td><td>Sustained reduction across all streams</td><td>Low</td></tr>
<tr><td>3</td><td>Improve recycling capture (packaging, paper, clean plastics)</td><td>Displaces high-intensity residual routes</td><td>Low</td></tr>
<tr><td>4</td><td>Optimise collection frequency and container sizes</td><td>Reduces collection emissions and cost</td><td>Nil</td></tr>
<tr><td>5</td><td>Contractor route choice — where the contractor offers treatment options, choose the lower-carbon lawful route</td><td>Structural improvement, negotiated at renewal</td><td>Negotiation time</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Compliance Guardrail</h3>
<p>Every carbon action in the playbook is subject to the same rule: <strong>correct classification first, always</strong>. Carbon never justifies describing infectious waste as offensive. Where the lawful route for a stream is genuinely uncertain, check with your waste contractor before moving it.</p>
</div>

<h3>Reporting the Numbers</h3>
<ul>
<li><strong>Internally</strong> — quarterly: CO2e total and per-stream, trended against baseline, with the tonnage share beside the CO2e share, and cost per stream on the same page (the board pair from Module 3 extends naturally)</li>
<li><strong>Externally</strong> — supply chain requests: total waste CO2e labelled Scope 3 Category 5, with factor source and year, period covered, and data provenance (weighed vs estimated)</li>
<li><strong>Annotate</strong> — every action you take (segregation training, container changes) appears on the trend, so reduction is explainable rather than coincidental</li>
</ul>

<h3>The Monthly Carbon Drill</h3>
<ol>
<li>Capture weights per stream; reconcile to invoices</li>
<li>Multiply by the recorded factors; update the trend</li>
<li>Check the dominance line: does the smallest tonnage still carry the largest CO2e? If yes, is there a lawful route change available?</li>
<li>Log any classification correction made and its estimated CO2e effect</li>
<li>File the calculation with its factor source and year</li>
</ol>

<h3>Your Module Checklist</h3>
<ul>
<li>Baseline CO2e calculated, factor source and year recorded</li>
<li>Target set, anchored to named actions</li>
<li>Quarterly internal report pairing CO2e, tonnage, and cost</li>
<li>External response pack labelled Scope 3 Category 5 with provenance</li>
<li>Monthly carbon drill running, corrections logged</li>
</ul>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>You can convert waste kilograms into CO2e with disciplined factors, identify the incineration dominance that drives most waste carbon, set an anchored reduction target, and report internally and externally with full provenance. Module 5 turns to the requests that ask for these numbers: supply chain data requests.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'data-driven-sustainability-waste-reporting'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
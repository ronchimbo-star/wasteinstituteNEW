/*
# Populate lessons for Data-Driven Sustainability in Waste Reporting, modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "Data-Driven Sustainability in Waste Reporting" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Module 9 covers external communication of sustainability performance;
     module 10 covers Scope 3 and engaging suppliers for better data.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Communicating Your Sustainability Story: Marketing, Tenders, and Client Trust',
   'What You Can Claim — and What You Cannot', 20, 1,
'<h2>The Credibility Line</h2>
<p>You have done the work: measured streams, calculated CO2e, corrected segregation, and documented everything. The temptation now is to tell the world in the strongest possible terms. The discipline of this module is the opposite: <strong>claims must be specific, quantified, and evidenced — or they are not made</strong>. Overstated claims are not just poor marketing; they are greenwashing, and they carry regulatory, commercial, and reputational cost.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>A defensible claim has three parts: <strong>a specific, quantified statement</strong> ("we reduced clinical waste going to incineration by X% between year A and year B"), <strong>the scope</strong> (what is included and excluded), and <strong>the evidence</strong> (data, period, method). Remove any part and the claim weakens into assertion.</p>
</div>

<h3>Claim Anatomy: Weak vs Strong</h3>
<table>
<thead>
<tr><th>Weak Claim</th><th>Strong Claim</th><th>What Was Added</th></tr>
</thead>
<tbody>
<tr><td>"We are eco-friendly"</td><td>"We send 64% of our healthcare waste to energy recovery, up from 51% two years ago"</td><td>Quantity, stream, period, trend</td></tr>
<tr><td>"We care about the planet"</td><td>"Our waste CO2e fell 18% in 2026 after segregation retraining; figures are invoice-based, factors from [named set], [year]"</td><td>Quantified change, cause, provenance</td></tr>
<tr><td>"Zero waste to landfill"</td><td>"No stream in our reported waste goes to landfill; residual is diverted to energy-from-waste (see scope note)"</td><td>Precision about what is claimed, with scope</td></tr>
<tr><td>"Sustainable waste management"</td><td>"Segregation against the 20:20:60 pattern improved from X/Y/Z to A/B/C across three years"</td><td>A defined measure, trended</td></tr>
</tbody>
</table>

<h3>The Greenwashing Traps</h3>
<ul>
<li><strong>Vagueness</strong> — "green", "eco", "sustainable" with no measure attached; unverifiable and increasingly a regulatory target</li>
<li><strong>Selection</strong> — advertising the one improved metric while hiding the deteriorated one; assessors and journalists check whole datasets</li>
<li><strong>Omission of scope</strong> — "carbon neutral" claims that exclude material emissions categories; the exclusions are the story</li>
<li><strong>Forward claims as present facts</strong> — "we will be net zero" stated in a way that reads as an achievement rather than a target</li>
<li><strong>Borrowed virtue</strong> — implying contractor achievements (their energy-from-waste technology) as your own operational virtue</li>
</ul>

<div class="callout callout-warning">
<h3>The Reputation Asymmetry</h3>
<p>An understated true claim can be strengthened later; an overstated claim, once challenged, contaminates every other statement you make. Regulators across the UK increasingly scrutinise environmental claims in commercial communication. When a claim''s wording feels like it needs a lawyer''s asterisk to survive, rewrite it smaller — or hold it until the data supports it.</p>
</div>

<h3>Your Claim Register</h3>
<p>Before any external use, every claim goes into a register: the claim text, the figure behind it, the source document, the period, and where it is published. The register is the antidote to claim drift — statements that quietly grow stronger each time they are retyped. Review the register annually against your current data; retire any claim the latest period no longer supports.</p>

<h3>Practical Exercise</h3>
<p>Collect every environmental statement your organisation currently publishes — website, tenders, social media, email signatures. Test each against the three-part anatomy. Mark each: defensible / needs scope or figures / retire. The "retire" column is usually the longest on a first pass — that is normal, and fixing it costs nothing.</p>'),

  ('Communicating Your Sustainability Story: Marketing, Tenders, and Client Trust',
   'Channels: Website, Tenders, and Client Conversations', 15, 2,
'<h2>Match the Story to the Channel</h2>
<p>The same data serves three very different channels. Each has its own depth, format, and audience expectations.</p>

<h3>Website and Marketing</h3>
<ul>
<li><strong>Lead with the specific</strong> — one quantified headline claim with its period, not a wall of adjectives</li>
<li><strong>Publish the scope</strong> — a short "about our figures" note: what is measured, what is excluded, the factor set used. This single paragraph does more for credibility than any adjective</li>
<li><strong>Show the trend</strong> — a simple chart of waste CO2e or segregation ratio over your measured periods communicates a working system</li>
<li><strong>Link the evidence</strong> — reference your GreenRegistry report or data pack availability; a claim a reader can verify in one click outperforms one they must take on faith</li>
<li><strong>Say what is next</strong> — an honest "our Scope 3 coverage is currently Category 5 (waste); we are extending it" reads as maturity, not weakness</li>
</ul>

<h3>Tenders and Bids</h3>
<table>
<thead>
<tr><th>Tender Section</th><th>What Scores</th><th>From Your System</th></tr>
</thead>
<tbody>
<tr><td>Environmental management</td><td>Policies, named responsibility, evidence of operation</td><td>Policy documents, data owner, audit records</td></tr>
<tr><td>Carbon / emissions</td><td>Quantified baseline and reduction trajectory (carbon reduction plans are standard asks)</td><td>CO2e figures with factor provenance (Modules 4, 8)</td></tr>
<tr><td>Waste management</td><td>Streams, treatment routes, segregation performance, compliance evidence</td><td>Stream tables, ratios, consignment documentation</td></tr>
<tr><td>Continuous improvement</td><td>Evidence of measured actions — expected vs observed</td><td>Action log (Module 7)</td></tr>
</tbody>
</table>
<p>Tender scoring rewards <strong>numbers with provenance over prose</strong>. A single trended table with a scope note typically outscores a page of commitment language.</p>

<h3>Client Conversations</h3>
<ul>
<li><strong>Answer with the number</strong> — when a client asks "are you sustainable?", the strong answer is one quantified fact plus the offer of the full report</li>
<li><strong>Use their language</strong> — mirror the metric they asked about (CO2e, recycling rate, landfill diversion) rather than switching to your favourite</li>
<li><strong>Never oversell in person</strong> — verbal claims travel into emails and decisions; keep the same register discipline in conversation as in print</li>
</ul>

<div class="callout callout-info">
<h3>Client Trust Is Built on the Boring Parts</h3>
<p>What actually persuades clients is not the headline claim — it is the visible machinery behind it: named data owner, consistent figures across documents, quick answers to follow-up questions, and honest scope statements. The trust comes from the audit trail, surfacing.</p>
</div>

<h3>Channel Checklist</h3>
<ol>
<li>Every published claim appears in the claim register with its evidence</li>
<li>Scope note published wherever figures appear</li>
<li>Tender environmental sections draw directly from the data pack, not fresh prose</li>
<li>Follow-up questions answerable within one working day from the filing system</li>
</ol>'),

  ('Communicating Your Sustainability Story: Marketing, Tenders, and Client Trust',
   'The Story Arc: From Compliance Chore to Competitive Asset', 15, 3,
'<h2>The Narrative Your Data Tells</h2>
<p>Numbers alone do not persuade. The story that lands with clients, lenders, and assessors is an arc: <strong>we measured, we found, we acted, we verified, we improved</strong>. Every element of that arc already exists in your system — this lesson assembles it into communication.</p>

<h3>The Arc, Element by Element</h3>
<table>
<thead>
<tr><th>Element</th><th>Your Evidence</th><th>Example Line</th></tr>
</thead>
<tbody>
<tr><td>We measured</td><td>Data captures, provenance notes</td><td>"Since 2025 we have reconciled every waste invoice to per-stream weights"</td></tr>
<tr><td>We found</td><td>Four-lens analysis (Module 7)</td><td>"Analysis showed 70 kg/month of clean consumables in the infectious stream"</td></tr>
<tr><td>We acted</td><td>Action log with expected effects</td><td>"We retrained, relabelled, and repositioned bins in two rooms"</td></tr>
<tr><td>We verified</td><td>Observed vs expected, audit trail</td><td>"The change cut the infectious stream by 62 kg/month, confirmed over two invoicing cycles"</td></tr>
<tr><td>We improved</td><td>Trended CO2e, ratio, cost</td><td>"Segregation now stands at A/B/C against the 20:20:60 pattern; waste CO2e is down 18%"</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why the Arc Persuades Assessors</h3>
<p>A single good number could be luck. An arc — measured, found, acted, verified, improved — is a <strong>system</strong>, and systems predict future performance. Procurement assessors, lenders, and clients are all implicitly asking the same question: "will this supplier still be performing in three years?" The arc is the strongest available answer.</p>
</div>

<h3>Adapting the Arc</h3>
<ul>
<li><strong>One page for clients</strong> — the arc in five sentences with one chart</li>
<li><strong>Full version for tenders</strong> — the arc with tables, figures, provenance, and the report reference</li>
<li><strong>Verbal version</strong> — thirty seconds: the found-acted-verified spine with the headline number</li>
<li><strong>Internal version</strong> — the same arc for your own team, because staff who can tell the story become its most credible messengers</li>
</ul>

<h3>Keeping the Story True as It Grows</h3>
<ol>
<li>Every new claim enters the claim register with evidence before publication</li>
<li>The scope note is updated whenever measurement coverage changes</li>
<li>Retired claims are retired everywhere simultaneously — website, tender library, sales materials</li>
<li>Annual review: does every published statement still match the latest period?</li>
</ol>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You can construct defensible three-part claims, match your story to each channel, and tell the measured-found-acted-verified-improved arc that turns compliance data into competitive asset — without ever crossing into greenwashing. Module 10 extends your data discipline upstream: Scope 3 and engaging your own suppliers.</p>
</div>'),

  ('Scope 3 and Supply Chain: Engaging Your Own Suppliers for Better Data',
   'Your Upstream Scope 3: What You Are Now Accountable For', 20, 1,
'<h2>The Ratchet Turns Upward</h2>
<p>Module 5 covered the requests flowing down to you from customers. The same logic now flows up: as your own reporting matures, <strong>your suppliers become your data gap</strong>. Scope 3 is defined as all indirect emissions in your value chain — and while you started with waste (Category 5), the categories above it — purchased goods and services, business travel, employee commuting, upstream energy — are where most organisations find their largest Scope 3 totals. For many businesses, Scope 3 is far greater than Scope 1 and 2 combined.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Scope 3 accounting is <strong>materiality-driven</strong>, not exhaustive. You estimate which categories are significant for your business, measure those with the best available method, and state clearly what is included. The scope statement you already publish (Module 9) is what makes partial Scope 3 coverage credible rather than deceptive.</p>
</div>

<h3>The Scope 3 Categories That Matter Most to Service Businesses</h3>
<table>
<thead>
<tr><th>Category</th><th>What It Covers</th><th>Typical Data Source</th><th>Priority for Most SMEs</th></tr>
</thead>
<tbody>
<tr><td>Category 1: Purchased goods and services</td><td>Everything you buy — consumables, products, subcontracted services</td><td>Spend-based factors as a start; supplier data as it matures</td><td>Usually the largest — first priority</td></tr>
<tr><td>Category 4: Upstream transport</td><td>Delivery of goods to you</td><td>Supplier delivery data, spend proxies</td><td>Moderate</td></tr>
<tr><td>Category 5: Waste generated in operations</td><td>Your waste (already measured in Modules 3-4)</td><td>Invoices, contractor reports</td><td>Done — your foundation</td></tr>
<tr><td>Category 6: Business travel</td><td>Staff travel for work</td><td>Mileage logs, rail tickets, fuel cards</td><td>Often material and easy to measure</td></tr>
<tr><td>Category 7: Employee commuting</td><td>Staff journeys to work</td><td>Staff survey with distance and mode</td><td>Moderate; survey-based</td></tr>
</tbody>
</table>

<h3>Estimation Is a Legitimate Start</h3>
<p>Scope 3 practice, even among large reporters, begins with estimation:</p>
<ul>
<li><strong>Spend-based</strong> — apply emission factors to purchase spend by category; crude but complete, and a recognised starting method</li>
<li><strong>Activity-based</strong> — count activities (deliveries, kilometres, units bought) and apply per-unit factors; better where you have operational data</li>
<li><strong>Supplier-specific</strong> — actual figures from suppliers; the gold standard, obtained through exactly the engagement this module teaches</li>
</ul>
<p>The method used is recorded per category and stated in your scope note. Progression from spend-based to supplier-specific over successive years <strong>is itself the improvement story</strong> — and each method change is documented, never silently swapped.</p>

<div class="callout callout-warning">
<h3>The Double-Counting Caution</h3>
<p>When your supplier also reports their emissions to their own customers, coordinate definitions: whose inventory carries the emissions from the freight leg, whose from the production process? Material mismatches between overlapping inventories are a known assurance finding. Where boundaries are unclear, ask the supplier to state theirs, and align yours to it explicitly — check with your waste contractor or supplier where the boundary is ambiguous.</p>
</div>

<h3>Practical Exercise</h3>
<p>Rank the Scope 3 categories for your business: list each, estimate its likely materiality (high / medium / low) from your spend and activity profile, and mark your current measurement status (none / spend-based / activity-based / supplier data). The highest-materiality unmeasured category is your engagement target for the next lesson.</p>'),

  ('Scope 3 and Supply Chain: Engaging Your Own Suppliers for Better Data',
   'The Supplier Engagement Playbook', 15, 2,
'<h2>Asking Suppliers for Data Works — When Asked Well</h2>
<p>You know exactly how it feels to receive a sustainability data request, because Module 5 taught you to answer them. That empathy is the playbook: ask for <strong>what suppliers can realistically provide</strong>, in <strong>a format they can reuse</strong>, with <strong>a reason that helps them</strong>.</p>

<h3>The Engagement Sequence</h3>
<ol>
<li><strong>Prioritise</strong> — top suppliers by spend and materiality; you cannot engage everyone, and the top ten usually cover most of the footprint</li>
<li><strong>Ask simply</strong> — one email, three questions: do you measure your emissions; can you share figures for the products or services you supply us (and for what period); what method and factor set produced them</li>
<li><strong>Offer the reuse</strong> — tell suppliers their answer will serve multiple future years without re-asking; "write once, read many" works upstream exactly as it does downstream</li>
<li><strong>Accept the ladder</strong> — a supplier with no data yet is not a failed engagement; record their position and revisit at the next cycle</li>
<li><strong>Record everything</strong> — responses, methods, factor vintages, refusals and reasons — in the same filing structure as your own data (Module 8)</li>
</ol>

<h3>What to Do With Responses at Each Rung</h3>
<table>
<thead>
<tr><th>Supplier Response Level</th><th>How You Use It</th><th>Scope Note Language</th></tr>
</thead>
<tbody>
<tr><td>Full product- or service-level data</td><td>Use directly for that spend category</td><td>"Supplier-specific data covers X% of category 1 spend"</td></tr>
<tr><td>Company-level data</td><td>Allocate to your relationship by spend share, method stated</td><td>"Company-level figures allocated by spend for X% of spend"</td></tr>
<tr><td>Estimates only</td><td>Use with the estimation method recorded</td><td>"Estimated figures, method stated, for X% of spend"</td></tr>
<tr><td>No data</td><td>Fallback to spend-based factors</td><td>"Spend-based estimation covers remaining spend"</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Coverage Percentage Is the KPI</h3>
<p>Track supplier data coverage — the percentage of material spend covered by supplier-specific or company-level data rather than spend-based estimates. Coverage moving from, say, 15% to 40% over two years is a measurable, reportable improvement in data quality that assessors treat as seriously as an emissions reduction, because it makes every future figure more defensible.</p>
</div>

<h3>Worked Example: The Consumables Supplier</h3>
<p>A clinic buys most consumables from one distributor. The engagement email goes out; the distributor replies with company-level emissions and their reporting method. The clinic allocates by spend share, records the method and factor vintage, and moves that spend category from spend-based estimation to company-level data. Next cycle, the distributor, prompted by their own customers'' requests, provides product-level figures for the main lines. Coverage for that category: 0% → 60% → 90% across two years — each step recorded, each scope note updated, each step a story element for Module 9''s arc.</p>

<h3>Your Engagement Checklist</h3>
<ul>
<li>Supplier priority list built from spend and materiality</li>
<li>Standard request email saved and reusable</li>
<li>Response ladder recorded per supplier, per cycle</li>
<li>Coverage percentage tracked and reported</li>
<li>Methods and factor vintages filed with every supplier figure</li>
</ul>'),

  ('Scope 3 and Supply Chain: Engaging Your Own Suppliers for Better Data',
   'Integrating Supplier Data Into Your Reporting', 15, 3,
'<h2>From Collected Data to Reported Figures</h2>
<p>Supplier data arrives in fragments — different periods, methods, and units. Integration is the discipline of turning fragments into figures that survive Module 8-level scrutiny.</p>

<h3>The Integration Rules</h3>
<ol>
<li><strong>Align periods</strong> — map each supplier figure to your reporting period; where a supplier''s year differs, note the offset in the record rather than silently blending</li>
<li><strong>Align units</strong> — convert once, record the conversion</li>
<li><strong>Preserve methods</strong> — each figure carries its method (supplier-specific, company-level allocated, spend-based) into the calculation, never averaged away</li>
<li><strong>Recalculate transparently</strong> — when a supplier upgrades from estimate to real data, the category total changes; restate the affected period with a note, per the restatement discipline from Module 4</li>
<li><strong>Report coverage alongside totals</strong> — every Scope 3 figure is published with its coverage percentage and method mix; a total without its method mix is unverifiable</li>
</ol>

<h3>Worked Integration Example</h3>
<table>
<thead>
<tr><th>Category 1 Spend Segment</th><th>Data Level</th><th>Treatment in Calculation</th></tr>
</thead>
<tbody>
<tr><td>Consumables distributor (top supplier)</td><td>Company-level, allocated by spend</td><td>Direct allocation, method recorded</td></tr>
<tr><td>Two specialist suppliers</td><td>Estimates with method stated</td><td>Used as provided, method recorded</td></tr>
<tr><td>Remaining long tail</td><td>No data</td><td>Spend-based factors, stated as such</td></tr>
</tbody>
</table>
<p>The category total is the sum — with a footnote structure that shows exactly which part rests on which data level. An assessor can drill into any segment; a customer sees an honest coverage statement; and next cycle''s improvement (upgrading the long tail or the specialists) is visible as a coverage gain.</p>

<div class="callout callout-warning">
<h3>The Restatement Temptation</h3>
<p>When supplier data reveals that earlier estimates under-counted a category, the temptation is to quietly swap in better numbers. Resist: <strong>restate both periods openly with a note</strong>, exactly as with factor-set changes. Silent restatements are the Scope 3 equivalent of the two-versions-of-the-truth finding from Module 8 — the most damaging pattern an audit can surface.</p>
</div>

<h3>The Annual Supplier Data Review</h3>
<ol>
<li>Update coverage percentage and method mix per category</li>
<li>Re-prioritise suppliers as spend shifts</li>
<li>Re-engage the ladder: suppliers one rung below data-sharing get the ask again</li>
<li>Restate affected figures with notes; archive the restatement records</li>
<li>Update the scope note and refresh the GreenRegistry report inputs with the new coverage</li>
</ol>

<h3>Your Integration Checklist</h3>
<ul>
<li>Every supplier figure carries period, method, and vintage</li>
<li>Coverage percentage reported beside every Scope 3 total</li>
<li>Restatements open and noted, never silent</li>
<li>Annual supplier data review calendared</li>
<li>Scope note updated each cycle</li>
</ul>

<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>You can map your upstream Scope 3 materiality, run a supplier engagement playbook that climbs the data ladder, and integrate fragments into figures that survive scrutiny — with coverage as your tracked KPI. Module 11 closes the loop: continuous improvement, targets, and re-auditing.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'data-driven-sustainability-waste-reporting'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
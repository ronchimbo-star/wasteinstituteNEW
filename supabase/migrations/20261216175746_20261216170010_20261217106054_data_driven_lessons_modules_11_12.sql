/*
# Populate lessons for Data-Driven Sustainability in Waste Reporting, modules 11-12

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 11 and 12 of
   the "Data-Driven Sustainability in Waste Reporting" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Module 11 covers continuous improvement, targets, and re-auditing; module 12
     is the final assessment and certification module.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Continuous Improvement: Setting Targets, Monitoring Progress, and Re-Auditing',
   'The Improvement Cycle', 20, 1,
'<h2>The Cycle Defined</h2>
<p>Everything so far in this course has been building one loop: <strong>measure, analyse, act, verify, re-measure</strong>. Continuous improvement is not a new activity — it is the loop running on a calendar, with targets to aim at and re-audits to confirm the gains hold. Organisations that run the loop compound their gains; organisations that measure without the loop produce ever more accurate reports of a static situation.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>A target is only useful if it is <strong>anchored</strong> — tied to a baseline, a date, and the actions expected to deliver it. "We aim to be greener" is a mood. "Reduce waste CO2e 15% from our 2026 baseline by end-2027, primarily by eliminating mis-classified incineration" is a target that can be monitored, missed, explained, and reset.</p>
</div>

<h3>Anatomy of a Working Target</h3>
<table>
<thead>
<tr><th>Component</th><th>Requirement</th><th>Example</th></tr>
</thead>
<tbody>
<tr><td>Metric</td><td>One of your measured KPIs — never an unmeasured aspiration</td><td>Waste CO2e (Scope 3 Category 5)</td></tr>
<tr><td>Baseline</td><td>A named period with recorded data</td><td>2026 full-year, invoice-based</td></tr>
<tr><td>Magnitude and direction</td><td>Realistic, sized from your action inventory</td><td>-15%</td></tr>
<tr><td>Deadline</td><td>A date inside your planning horizon</td><td>End-2027</td></tr>
<tr><td>Mechanism</td><td>The actions expected to deliver it</td><td>Segregation correction; recycling capture</td></tr>
<tr><td>Caveats</td><td>Restatement rules stated up front</td><td>"Factor set changes trigger restated baselines, noted"</td></tr>
</tbody>
</table>

<h3>Choosing Your Target Portfolio</h3>
<p>Most organisations run two or three targets — enough to drive action, few enough to monitor honestly:</p>
<ul>
<li><strong>One carbon target</strong> — waste CO2e against baseline (Module 4 gives the measurement)</li>
<li><strong>One segregation or waste target</strong> — ratio against the 20:20:60 pattern, or total kg against baseline (Module 3)</li>
<li><strong>One data-quality target</strong> — supplier coverage percentage or estimated-figure share (Modules 10, 8) — the target that improves every other target''s credibility</li>
</ul>

<h3>The Monitoring Rhythm</h3>
<table>
<thead>
<tr><th>Cadence</th><th>Activity</th><th>Output</th></tr>
</thead>
<tbody>
<tr><td>Monthly</td><td>Data capture, KPI update, action log review</td><td>Updated trend</td></tr>
<tr><td>Quarterly</td><td>Progress vs target assessment; opportunity review (Module 7)</td><td>Quarterly report page; re-forecast if needed</td></tr>
<tr><td>Annually</td><td>Target review and reset; baseline restatement where rules require; full re-audit (next lesson)</td><td>Restated baseline, new targets, audit record</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Missing-Target Conversation</h3>
<p>Targets sometimes get missed — new services, contractor changes, or a data correction move the numbers. A missed target handled well <strong>builds</strong> credibility: quantify the variance, explain the cause from your annotated trend, re-forecast openly, and state what changes in the action plan. A missed target hidden by scope adjustments or metric swaps destroys the credibility of every number you publish. Your scope note and restatement rules exist precisely to make honest misses survivable.</p>
</div>

<h3>Practical Exercise</h3>
<p>Draft your target portfolio using the anatomy table: one carbon, one waste, one data-quality target, each with metric, baseline period, magnitude, deadline, and mechanism. Mark any component you cannot yet fill — those blanks are the measurement tasks that precede the target, not the target itself.</p>'),

  ('Continuous Improvement: Setting Targets, Monitoring Progress, and Re-Auditing',
   'Re-Auditing: Proving the Gains Held', 15, 2,
'<h2>Why Re-Audit</h2>
<p>Actions decay (Module 7''s lock-in lesson) and data systems drift. The re-audit is the formal check that both the <strong>operational gains</strong> and the <strong>data discipline</strong> are still real. It closes the loop: without it, your improvement cycle has no verification step, and unverified improvement is just a good quarter.</p>

<h3>The Two-Part Re-Audit</h3>
<table>
<thead>
<tr><th>Part</th><th>What Is Checked</th><th>Method</th></tr>
</thead>
<tbody>
<tr><td>Operational re-audit</td><td>Streams still correctly sorted; bins still positioned and labelled; actions from the log still in force</td><td>Bin-level checks at each station; walk-through against the action log</td></tr>
<tr><td>Data re-audit</td><td>Captures current; calculations reproducible; trail retrievable; scope notes accurate</td><td>The scrutiny simulation from Module 8, run against the last reported period</td></tr>
</tbody>
</table>

<h3>The Operational Re-Audit, Step by Step</h3>
<ol>
<li><strong>Pick the audited actions</strong> — every action logged in the last twelve months, plus any stream that carries a target</li>
<li><strong>Check the physical state</strong> — labels, positions, procedures, training records for each; the Module 7 decay drill formalised</li>
<li><strong>Check the numbers</strong> — the affected streams'' kg and cost against the action''s observed-effect record</li>
<li><strong>Classify each</strong> — held / slipped / failed, with causes for anything not held</li>
<li><strong>Fix and log</strong> — targeted fixes (not full re-runs) for slips; system redesign for failures; all recorded</li>
</ol>

<h3>The Data Re-Audit, Step by Step</h3>
<ol>
<li>Pull the last three externally reported figures</li>
<li>Trace each to source within five minutes; log any stall</li>
<li>Reproduce one CO2e calculation independently and compare to the filed version</li>
<li>Check scope notes and claim register against the latest period</li>
<li>Check the factor vintages and restatement notes are complete</li>
</ol>

<div class="callout callout-info">
<h3>The Re-Audit Record Is Evidence</h3>
<p>File each re-audit with date, scope, findings, and fixes. A series of re-audit records — including ones that found problems — is the strongest available evidence that your figures come from a working, self-correcting system. Assessors, lenders, and customers read an unbroken re-audit history as the mark of a mature reporter.</p>
</div>

<h3>Feeding the Loop Forward</h3>
<ul>
<li><strong>Re-audit findings become next cycle''s actions</strong> — the opportunity review (Module 7) starts from the re-audit, not from scratch</li>
<li><strong>Re-audit results inform targets</strong> — a slipped action resets the mechanism line of its target; a held action supports a more ambitious reset</li>
<li><strong>Re-audit history feeds the story arc</strong> — "we verified" is a claim with dates attached</li>
</ul>

<h3>Your Re-Audit Schedule</h3>
<ul>
<li>Operational re-audit: annually, plus three-month decay drills after major actions</li>
<li>Data re-audit: annually, aligned to the target reset</li>
<li>Both filed with findings and fixes</li>
<li>Next cycle''s opportunity review seeded from the findings</li>
</ul>'),

  ('Continuous Improvement: Setting Targets, Monitoring Progress, and Re-Auditing',
   'The Annual Review and the Standing System', 15, 3,
'<h2>The Annual Review Agenda</h2>
<p>Once a year, the whole system comes together in one structured review. Run it as a meeting with an agenda and a written outcome — the annual review record becomes next year''s operating plan:</p>
<ol>
<li><strong>Results</strong> — each target: met, missed (with explained variance), or restated (with rules followed)</li>
<li><strong>Re-audit summary</strong> — held / slipped / failed actions; data trail findings</li>
<li><strong>Data quality</strong> — coverage percentages, estimate share, factor vintage changes</li>
<li><strong>External commitments</strong> — claim register review; scope notes updated; report refreshed</li>
<li><strong>Next year</strong> — target portfolio reset; action inventory rebuilt from the opportunity review; calendar set</li>
</ol>

<h3>The Standing System Map</h3>
<table>
<thead>
<tr><th>Component</th><th>Rhythm</th><th>Owner</th><th>Evidence</th></tr>
</thead>
<tbody>
<tr><td>Monthly data capture and reconciliation</td><td>Monthly</td><td>Named</td><td>Captures with reconciliation notes</td></tr>
<tr><td>Quarterly platform refresh and cross-check</td><td>Quarterly</td><td>Named</td><td>Snapshots and reports with dates</td></tr>
<tr><td>Opportunity review and action log</td><td>Monthly / quarterly</td><td>Named</td><td>Action log with expected vs observed</td></tr>
<tr><td>Supplier engagement cycle</td><td>Annual + onboarding</td><td>Named</td><td>Response ladder records, coverage KPI</td></tr>
<tr><td>Claim register and scope notes</td><td>On publication + annual review</td><td>Named</td><td>Register, scope note versions</td></tr>
<tr><td>Re-audits</td><td>Annual + decay drills</td><td>Named</td><td>Re-audit records</td></tr>
<tr><td>Annual review</td><td>Annual</td><td>Named</td><td>Review record and next-year plan</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>The Owner Requirement</h3>
<p>Every row in that table needs a named owner and a named deputy. The most common failure mode of a mature system is <strong>succession drift</strong>: the person who built it leaves, and no one owns the rhythm. The system survives owners; it does not survive absence of ownership. Names in the table, deputies beside them, calendar invites recurring.</p>
</div>

<h3>Compounding: What the System Delivers by Year Three</h3>
<ul>
<li><strong>Year one</strong> — baseline, first actions, first report, first honest caveats</li>
<li><strong>Year two</strong> — trended performance, supplier coverage rising, targets anchored and monitored</li>
<li><strong>Year three</strong> — a story arc with verification, coverage as a KPI, re-audit history, and figures that answer any request in hours</li>
</ul>
<p>None of those years requires heroic effort. Each requires the loop to keep running — which is what the standing system, the calendar, and the named owners guarantee.</p>

<h3>Your Standing System Checklist</h3>
<ul>
<li>System map complete, every row owned with a deputy</li>
<li>Calendar set for the year ahead, recurring</li>
<li>Annual review record written and filed</li>
<li>Target portfolio reset and published internally</li>
<li>Claim register and scope notes current</li>
</ul>

<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>You can set anchored targets, run the monitoring rhythm, re-audit both operations and data, and hold the annual review that resets the loop. Module 12 is the final assessment: demonstrating data-driven sustainability competence.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Data-Driven Sustainability Competence',
   'The Competence Map: What You Now Know', 20, 1,
'<h2>What This Course Has Built</h2>
<p>Across eleven modules you have assembled a complete, working sustainability data system — not a theory, but infrastructure: routines, records, calculations, and claims that survive scrutiny. This lesson maps that competence explicitly, so you can see the whole and identify any module worth revisiting before the final assessment.</p>

<h3>The Competence Map</h3>
<table>
<thead>
<tr><th>Competence</th><th>You Can…</th><th>Built In</th></tr>
</thead>
<tbody>
<tr><td>Reporting landscape literacy</td><td>Explain UK SRS, SECR, and supply chain drivers — and what applies to a business of your size</td><td>Module 1</td></tr>
<tr><td>Data fundamentals</td><td>Locate and reconcile waste data from invoices, notes, and contractor reports</td><td>Module 2</td></tr>
<tr><td>Segregation measurement</td><td>Calculate and report segregation ratios against the 20:20:60 pattern</td><td>Module 3</td></tr>
<tr><td>Carbon accounting</td><td>Convert stream weights to CO2e with disciplined factor provenance</td><td>Module 4</td></tr>
<tr><td>Supply chain response</td><td>Answer customer and lender data requests from a reusable, provenance-backed pack</td><td>Module 5</td></tr>
<tr><td>Platform reporting</td><td>Feed and cross-check GreenRegistry.org ESG reports on a quarterly rhythm</td><td>Module 6</td></tr>
<tr><td>Action analytics</td><td>Read data through four lenses, size and sequence improvements, verify effects</td><td>Module 7</td></tr>
<tr><td>Audit trails</td><td>Maintain figures that trace to source in minutes and survive assurance</td><td>Module 8</td></tr>
<tr><td>Credible communication</td><td>Construct three-part claims and tell the measured-found-acted-verified-improved arc</td><td>Module 9</td></tr>
<tr><td>Scope 3 engagement</td><td>Run supplier engagement and integrate fragments into defensible figures</td><td>Module 10</td></tr>
<tr><td>Continuous improvement</td><td>Set anchored targets, re-audit operations and data, and hold the annual review</td><td>Module 11</td></tr>
</tbody>
</table>

<h3>The Self-Diagnostic</h3>
<p>For each row, apply the evidence test: <strong>can you point to the artefact</strong> — the capture, the calculation, the report, the log — <strong>that proves you have done it</strong>? Competence in this field is demonstrated by artefacts, not memory. Rows without artefacts are the revision list.</p>

<ul>
<li>Segregation ratio trend → your quarterly table</li>
<li>CO2e with provenance → your filed calculation with factor source and year</li>
<li>Answered data request → your archived submission</li>
<li>ESG report → your GreenRegistry output with input snapshot</li>
<li>Action with verified effect → your action log entry</li>
<li>Target with monitoring → your anchored target and trend</li>
</ul>

<div class="callout callout-info">
<h3>The Artefact Portfolio</h3>
<p>Everything this course has asked you to build constitutes a portfolio. Assembled in one place — captures, calculations, reports, logs, re-audits, claims register — it is simultaneously your revision material, your certification evidence, and the system you will run next quarter. Nothing in it is theoretical.</p>
</div>

<h3>Preparing for Assessment</h3>
<ol>
<li>Complete the self-diagnostic; list artefact gaps</li>
<li>Close the gaps — most take under an hour each because the routines already produced the material</li>
<li>Re-run any module''s practical exercise whose artefact is missing</li>
<li>Assemble the portfolio in filing order (Module 8 structure)</li>
</ol>'),

  ('Final Assessment and Certification: Demonstrating Data-Driven Sustainability Competence',
   'The Final Assessment', 15, 2,
'<h2>How the Assessment Works</h2>
<p>The final assessment tests applied competence through the scenario questions below. Work each one against your own organisation''s data — the assessment is designed so that a working system produces the answers directly. Answer fully, citing your artefacts where the question asks for evidence.</p>

<h3>Section 1: Measurement and Calculation</h3>
<ol>
<li><strong>From your last three months of invoices, produce your stream weight table and segregation ratio.</strong> State which streams map to which treatment destinations and how each maps against the 20:20:60 pattern.</li>
<li><strong>Calculate waste CO2e for the same period.</strong> Name the factor set and year, show the per-stream multiplication, and identify which stream carries the largest CO2e share and whether that matches its tonnage share.</li>
<li><strong>State your cost-per-disposal KPI</strong> (total waste spend ÷ total kg) for the period, and explain what movement in it would mean.</li>
</ol>

<h3>Section 2: Response and Reporting</h3>
<ol>
<li><strong>Answer this request from your data pack:</strong> "Provide total waste arisings by treatment route and your Scope 3 waste emissions for the last reporting year, with methodology." Produce the response as you would submit it, including scope caveats.</li>
<li><strong>Describe your quarterly platform rhythm:</strong> what inputs go into your ESG report, how do you cross-check the platform''s CO2e output, and what triggers a restatement note?</li>
</ol>

<h3>Section 3: Action and Verification</h3>
<ol>
<li><strong>Run the four-lens analysis on your current data.</strong> Identify the dominant opportunity and size it: expected kg, cost, and CO2e effect, with the estimation method stated.</li>
<li><strong>Take one action you have already implemented and verify it:</strong> expected vs observed effect, decay check result, and the lock-in mechanisms in place.</li>
</ol>

<h3>Section 4: Audit Trail and Claims</h3>
<ol>
<li><strong>Trace one externally reported figure to source.</strong> List every document and transformation, and time the retrieval.</li>
<li><strong>Audit one of your published or drafted claims</strong> against the three-part anatomy (specific, scoped, evidenced). Rewrite it if it fails any part.</li>
</ol>

<h3>Section 5: Targets and Systems</h3>
<ol>
<li><strong>Present your target portfolio</strong> with every anatomy component, and your monitoring rhythm for each.</li>
<li><strong>Describe your supplier data coverage</strong> for your most material Scope 3 category, the method mix behind the current figure, and your next engagement action.</li>
</ol>

<div class="callout callout-info">
<h3>Self-Marking Guidance</h3>
<p>Score each answer on three axes: <strong>complete</strong> (all parts addressed), <strong>evidenced</strong> (artefact cited or attached), and <strong>honest</strong> (estimates and gaps labelled as such). Answers that are complete and evidenced pass; complete but unevidenced answers indicate knowledge without system — close the artefact gap and re-answer. Honest labelling of limitations is a pass criterion, not a penalty: in this field, unlabelled certainty is the error.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Data-Driven Sustainability Competence',
   'Certification and Your Continuing Practice', 15, 3,
'<h2>Completing Certification</h2>
<p>Certification for this course rests on the final assessment completed against your own organisation''s data, with your artefact portfolio as the evidence base. Submit or retain your completed assessment per your training provider''s process; the certificate evidences that you can operate a data-driven waste sustainability system — measured, not memorised.</p>

<h3>The Certification Standard You Now Hold</h3>
<table>
<thead>
<tr><th>Capability</th><th>Standard Demonstrated</th></tr>
</thead>
<tbody>
<tr><td>Measurement</td><td>Stream weights, ratios, CO2e — reconciled, factor-disciplined, provenance-stamped</td></tr>
<tr><td>Response</td><td>Supply chain and lender requests answered from a reusable pack, on time, without greenwashing</td></tr>
<tr><td>Reporting</td><td>Platform-generated ESG reports cross-checked against independent calculations, on a quarterly rhythm</td></tr>
<tr><td>Improvement</td><td>Data-read actions, sized and verified against expected effects, locked in and re-audited</td></tr>
<tr><td>Governance</td><td>Targets anchored, systems owned, audit trails retrievable in minutes, claims registered</td></tr>
</tbody>
</table>

<h3>Your Continuing Practice</h3>
<p>The course ends; the loop continues. Your standing calendar, already built in Module 11, carries the system forward:</p>
<ul>
<li><strong>Monthly</strong> — capture and reconcile stream data; update CO2e; review the action log</li>
<li><strong>Quarterly</strong> — refresh platform inputs and report; cross-check; update coverage and targets</li>
<li><strong>Annually</strong> — re-audit operations and data; hold the annual review; reset targets; refresh training</li>
</ul>

<div class="callout callout-warning">
<h3>Keep the Provenance Habit Permanent</h3>
<p>If one habit survives everything else, make it this: <strong>every figure carries its source, period, and method</strong>. Practices, regulations, factor sets, and frameworks will all change over your reporting life — factor sets are updated periodically and reporting expectations continue to evolve. Verify current requirements with your waste contractor, your customers, and official guidance at each annual review. The provenance habit is what lets your figures adapt to every change without losing credibility.</p>
</div>

<h3>Where This Leaves You</h3>
<p>You began with waste invoices; you end with a reporting system that answers any customer, lender, or auditor in hours; turns data into ranked, verified improvements; tells a story that survives scrutiny; and improves measurably every year. That capability — data-driven sustainability competence — is increasingly what supply chains, financiers, and clients test for. You have it, evidenced, in your own artefacts.</p>

<div class="callout callout-info">
<h3>Module 12 Complete — Course Complete</h3>
<p>You have completed the Data-Driven Sustainability in Waste Reporting course: every stream measured, every figure provenanced, every claim evidenced, every target anchored, and every system owned. Keep the calendar running, keep the loop honest, and your reporting will remain permanently audit-ready.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'data-driven-sustainability-waste-reporting'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
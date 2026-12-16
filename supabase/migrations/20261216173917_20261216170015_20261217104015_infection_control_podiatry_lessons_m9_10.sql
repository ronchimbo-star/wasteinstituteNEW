/*
# Populate lessons for Infection Control (Podiatry) course modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "Infection Control and Waste Compliance in Podiatry Practice" course,
   matching the established lesson HTML conventions (h2/h3/h4, tables, ul/ol,
   callout-info / callout-warning / callout-danger).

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
  ('Documentation, Audit, and Inspection Readiness for Infection Control',
   'The Records That Prove Your Practice', 20, 1,
'<h2>If It Is Not Recorded, It Did Not Happen</h2>
<p>Compliance is not a one-time achievement. It is a continuous process of documenting, monitoring, and improving. Environmental Health Officers and professional registers increasingly expect podiatry practices to demonstrate documented compliance — audit trails, training records, and evidence that procedures are actually followed. This lesson defines the record set.</p>

<h3>The Core Record Set</h3>
<table>
<thead>
<tr><th>Record</th><th>Contents</th><th>Retention Guidance</th></tr>
</thead>
<tbody>
<tr><td><strong>Sterilisation logs</strong></td><td>Per autoclave cycle: date, time, temperature/cycle type, contents, indicator results, operator, release decision</td><td>Life of machine practice; minimum 2–3 years</td></tr>
<tr><td><strong>Maintenance/validation certificates</strong></td><td>Autoclave servicing, annual revalidation</td><td>While current plus historical set</td></tr>
<tr><td><strong>Training records</strong></td><td>Per staff member: induction, annual refreshers, observed sign-offs, topics and dates</td><td>Duration of employment + period</td></tr>
<tr><td><strong>Waste transfer notes</strong></td><td>Non-hazardous streams: per-collection or annual schedules</td><td>Minimum 2 years (3 for consistency)</td></tr>
<tr><td><strong>Waste consignment notes</strong></td><td>Hazardous waste movements: producer, EWC codes, quantities, carrier, destination</td><td><strong>3 years (statutory)</strong></td></tr>
<tr><td><strong>Incident reports</strong></td><td>Sharps injuries, spillages, exposures, waste rejections: event, response, follow-up, corrective action</td><td>Minimum 3 years; longer per insurer guidance</td></tr>
<tr><td><strong>Audit records</strong></td><td>Completed checklists (waste, environment, instrument lifecycle) with findings and actions</td><td>Rolling 2–3 years</td></tr>
<tr><td><strong>Policies</strong></td><td>Infection control policy and waste policy, dated, versioned, reviewed annually</td><td>Current + previous versions</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Three-Year Anchor</h3>
<p>Hazardous waste consignment notes carry a statutory <strong>three-year</strong> retention. Build the file around that anchor: chronological, indexed, and never dependent on your contractor holding copies for you.</p>
</div>

<h3>Organising the File</h3>
<p>One infection control and waste file — physical, digital, or hybrid — with fixed sections:</p>
<ol>
<li>Policies (IPC + waste, versioned)</li>
<li>Risk assessments (including sharps and burr/drill assessments)</li>
<li>Training records</li>
<li>Sterilisation logs and machine records</li>
<li>Waste documentation (indexed chronologically)</li>
<li>Audit checklists</li>
<li>Incident log</li>
</ol>
<p>Rule: any document an inspector could ask for is retrievable <strong>within five minutes</strong>. Test yourself quarterly.</p>

<h3>Who Owns What</h3>
<ul>
<li><strong>Practice owner/manager:</strong> policies, contracts, training programme, audit programme</li>
<li><strong>Named deputies:</strong> daily logs (sterilisation, cleaning checklists), waste paperwork filing</li>
<li><strong>Everyone:</strong> incident reporting — reporting is a duty, not a discretion</li>
</ul>

<h3>Practical Exercise</h3>
<p>Run the five-minute test today on three items: last month''s sterilisation log pages, your most recent consignment note, and every staff member''s training record. Any miss is this module''s first fix.</p>'),

  ('Documentation, Audit, and Inspection Readiness for Infection Control',
   'The Internal Audit Programme', 15, 2,
'<h2>Auditing What You Document</h2>
<p>Records tell you what happened; audits tell you whether it keeps happening. This lesson assembles the course''s checklists into a monthly programme.</p>

<h3>The Monthly Audit Programme</h3>
<table>
<thead>
<tr><th>Area</th><th>Check</th><th>Pass Condition</th></tr>
</thead>
<tbody>
<tr><td>Instruments</td><td>Hierarchy followed; single-use rules respected; no reprocessing of single-use items</td><td>Inventory matches observed practice</td></tr>
<tr><td>Decontamination</td><td>Sterilisation logs complete; release decisions recorded; quarantine rule applied to failures</td><td>No blank days; releases signed</td></tr>
<tr><td>Environment</td><td>Daily cleaning checklist complete; spillage kit stocked; product contact times posted</td><td>Every working day initialled</td></tr>
<tr><td>Waste segregation</td><td>Bag tops sampled; flags vs streams; no sharps outside containers; charts displayed</td><td>Zero stream violations in sample</td></tr>
<tr><td>Sharps safety</td><td>Containers in spec: lids, dates, fill lines, positioning, temporary closures</td><td>Every container passes</td></tr>
<tr><td>PPE and hygiene</td><td>Supplies stocked; observed technique current; posters in place</td><td>Sign-offs within 12 months</td></tr>
<tr><td>Documentation</td><td>Consignment/transfer notes filed; training records current; incident log complete</td><td>Five-minute retrieval test passes</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Rhythm and Rotation</h3>
<p>Monthly for most practices; more often during expansion, new procedures, or after findings. Rotate the auditor in teams; in solo practice, compare against last month''s photographs. Every completed checklist goes in the file — the audit trail is the deliverable.</p>
</div>

<h3>From Findings to Improvement</h3>
<p>Each finding records three things: <strong>root cause</strong> (knowledge, design, habit, supply), <strong>corrective action</strong> (the smallest systemic fix), and <strong>re-check date</strong>. The audit loop closes when the re-check verifies the fix — a closed loop written down is exactly what "continuous improvement" means to an inspector.</p>

<h3>Common Audit Findings in Podiatry</h3>
<ul>
<li><strong>Sterilisation log gaps</strong> on quiet days — the machine ran, the log did not</li>
<li><strong>Consignment notes unfiled</strong> despite perfect waste handling</li>
<li><strong>Training records stale</strong> — annual refreshers drifted past twelve months</li>
<li><strong>Chart decay</strong> — wall charts faded or removed during cleaning, never replaced</li>
<li><strong>Burr inventory drift</strong> — new burr types introduced without a hierarchy decision recorded</li>
</ul>

<h3>The Quarterly Deep-Dive</h3>
<p>Once a quarter, replace one routine audit with a deeper check: pull one day''s full record trail (booking → notes flag → instruments → sterilisation log → waste bags → documentation) and trace it end-to-end. The trace shows breaks that item-by-item audits miss.</p>'),

  ('Documentation, Audit, and Inspection Readiness for Infection Control',
   'The EHO Visit and Your Inspection File', 15, 3,
'<h2>When the Inspector Calls</h2>
<p>If an Environmental Health Officer or professional register asks about your infection control and waste arrangements, you should be able to show — quickly and confidently — the complete picture. Preparation converts the visit from an ordeal into a walkthrough.</p>

<h3>What You Should Be Able to Show</h3>
<ol>
<li>Your <strong>infection control policy</strong> — versioned, dated, reviewed within 12 months</li>
<li>Your <strong>waste policy</strong> — same standard</li>
<li>Your <strong>training records</strong> — every staff member, induction plus annual refresher, observed sign-offs included</li>
<li>Your <strong>sterilisation logs</strong> and machine validation certificates</li>
<li>Your <strong>waste transfer notes and consignment notes</strong> — indexed, retained, retrievable in five minutes</li>
<li>Your <strong>audit records</strong> — the monthly programme with closed-loop findings</li>
<li>Your <strong>incident log</strong> — complete, with corrective actions closed</li>
</ol>

<h3>The Visit, Predicted</h3>
<table>
<thead>
<tr><th>Stage</th><th>Officer Does</th><th>You Do</th></tr>
</thead>
<tbody>
<tr><td>Arrival</td><td>States purpose</td><td>File on the desk; offer the tour</td></tr>
<tr><td>Room walk</td><td>Checks containers, bins, charts, couch, decon area</td><td>Narrate the system calmly</td></tr>
<tr><td>Questions</td><td>Tests staff knowledge ("which bin does this go in?")</td><td>Let staff answer — trained staff answering is the best evidence</td></tr>
<tr><td>Documentation</td><td>Requests records</td><td>Produce sections in order; five-minute standard</td></tr>
<tr><td>Findings</td><td>Advice / improvement notice / none</td><td>Record findings, agree actions and dates, thank them</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Never Improve on the Day</h3>
<p>Do not rearrange, relabel, or deep-clean when the officer arrives — inspectors see through inspection-day cosmetics, and an inconsistent system does more damage than a maintained imperfect one. What they reward is a system that looks the same as your audit photographs from last month.</p>
</div>

<h3>Professional Register Expectations</h3>
<p>Beyond EHOs, professional registers may request evidence of IPC and waste compliance for registration or on complaint. The same file serves both — which is why the file, not the memory, is the compliance artefact.</p>

<h3>Your Inspection Readiness Check</h3>
<ol>
<li>Five-minute retrieval test passed this month?</li>
<li>Policies reviewed within twelve months?</li>
<li>Every staff member''s training current?</li>
<li>Last three months of consignment notes filed and indexed?</li>
<li>Audit loop closed on all open findings?</li>
</ol>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>Your practice now documents, audits, and can demonstrate compliance on demand. Module 10 consolidates everything into the final assessment and your certification.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Infection Control and Waste Competence',
   'Revision: The Ten Core Principles', 20, 1,
'<h2>The Course in Ten Principles</h2>
<p>Before the assessment, revise the core principles from all ten modules. Each principle is one sentence — if you cannot explain any of them aloud with an example, revisit that module.</p>

<h3>The Principles</h3>
<ol>
<li><strong>The chain of infection is broken at six links</strong> — and waste disposal is the exit-point control that completes your decontamination work (Module 1)</li>
<li><strong>Every instrument has a hierarchy level</strong> — single-use, single-patient use, reusable, reprocessed — with a defined after-use route (Module 2)</li>
<li><strong>Cleaning precedes disinfection and sterilisation, always</strong> — organic matter shields organisms from every agent (Module 3)</li>
<li><strong>The environment is a reservoir with a schedule</strong> — between-patient resets, daily cleaning, and the spillage protocol with 10,000 ppm chlorine (Module 4)</li>
<li><strong>High-risk patients get intensified everything</strong> — single-use bias, verified sterile stock, full resets, and status-driven waste streams (Module 5)</li>
<li><strong>Nothing that touches a verruca is reused</strong> — HPV contamination sends instruments, tissue, and PPE to the clinical stream (Module 6)</li>
<li><strong>Two questions classify every item</strong> — fluids? infection? — with sharps always overriding to rigid containers (Module 7)</li>
<li><strong>Hand hygiene is the single most effective measure</strong> — five moments plus after-waste and after-cleaning; gloves never substitute (Module 8)</li>
<li><strong>Records prove compliance</strong> — sterilisation logs, training records, three-year consignment notes, incident and audit trails (Module 9)</li>
<li><strong>Inspection rewards maintained systems</strong> — the file that looks like last month''s audit photographs is the goal (Module 9)</li>
</ol>

<h3>Self-Test Questions</h3>
<p>Answer aloud before proceeding:</p>
<ol>
<li>A reusable nipper used on a suspected infected nail — its fate after use?</li>
<li>The contact concentration and minimum time for a blood spill solution?</li>
<li>The two questions and their three bin outcomes?</li>
<li>The four patient categories for whom verrucae are not routinely treated?</li>
<li>The statutory retention period for hazardous waste consignment notes?</li>
<li>The five moments of hand hygiene plus this course''s two additions?</li>
</ol>

<div class="callout callout-info">
<h3>Revision Strategy</h3>
<p>Any hesitation maps to a module. Reread that module''s lessons — the assessment draws directly from the scenarios and checklists you have already met.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Infection Control and Waste Competence',
   'The Scenario Assessment: Applying Everything', 15, 2,
'<h2>Scenarios From Real Practice</h2>
<p>The final assessment presents scenarios drawn from real podiatry practice. Work through these preparation scenarios — the assessment uses the same reasoning patterns.</p>

<h3>Scenario 1: The High-Risk Patient With a Verruca</h3>
<p>A patient with insulin-managed diabetes and peripheral neuropathy has a plantar verruca and requests treatment.</p>
<p><strong>The correct handling:</strong> verrucae should not routinely be treated in people with diabetes, peripheral arterial disease, peripheral neuropathy, or the immunocompromised — discuss, refer or manage per local policy. If (per local policy) conservative management proceeds: single-use instruments only, HPV clinical-stream waste for all contact items, full reset, and the risk flag documented.</p>

<h3>Scenario 2: The Spillage Mid-Session</h3>
<p>During debridement, blood pools on the floor. The next patient is waiting.</p>
<p><strong>The correct handling:</strong> the next patient waits. Prevent access; PPE on; granules or 10,000 ppm chlorine, two minutes; scoop with tools — never hands, never a mop; waste into the correct stream by status; disinfect and dry; PPE into the stream; hand hygiene; log the event; restock the kit. The schedule absorbs the delay — the protocol does not compress.</p>

<h3>Scenario 3: The New Assistant''s First Week</h3>
<p>A new assistant offers to "sort the bins out" at the end of a busy day.</p>
<p><strong>The correct handling:</strong> assistants handle general waste only until waste induction is complete; clinical and offensive bags move only by trained, named staff; the induction template (read the policy, tour, hands-on sort, container drill, PPE drill, scenarios, signature) runs before any unsupervised waste handling.</p>

<h3>Scenario 4: The EHO Question</h3>
<p>"Show me how you decide what goes in which bin."</p>
<p><strong>The correct handling:</strong> show the wall chart, walk the two questions, point to the audit records that verify staff answer them correctly — and produce a staff member to answer live. Documentation plus demonstrated knowledge is the full answer.</p>

<h3>Scenario 5: The Sterilisation Log Gap</h3>
<p>Your audit finds two days last week with no sterilisation log entries, but the autoclave was clearly used.</p>
<p><strong>The correct handling:</strong> treat as a documentation failure and a release-control failure — instruments processed on those days cannot be shown released. Root cause (habit gap on quiet days), corrective action (log-first rule, cycle counter check), re-check date. The finding goes in the file closed-loop — which is precisely what turns a failure into evidence of a managed system.</p>

<div class="callout callout-warning">
<h3>The Assessment Standard</h3>
<p>The assessment tests application, not recall: given the scenario, choose the correct instruments, streams, protocols, and documentation — and say why. Every answer traces to a module''s checklist.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Infection Control and Waste Competence',
   'Your Certificate and Your CPD Path', 15, 3,
'<h2>Certification</h2>
<p>On successful completion of the assessment, you receive your <strong>Certificate of Completion in Infection Control and Waste Compliance for Podiatry Practice</strong>. It demonstrates your competence to employers, EHOs, insurers, and professional registers — and it belongs in your compliance file as well as on the wall.</p>

<h3>What the Certificate Signals</h3>
<ul>
<li>You operate the decontamination hierarchy and validated sterilisation with logged release</li>
<li>You segregate podiatry waste correctly, including HPV and high-risk nuances</li>
<li>You run documented audit and training programmes</li>
<li>You can demonstrate compliance on demand to any inspector or register</li>
</ul>

<h3>Keeping the Certificate Alive</h3>
<p>A certificate records competence at a date; systems keep it true:</p>
<ul>
<li><strong>Annual policy review:</strong> infection control and waste policies, versioned</li>
<li><strong>Annual training refreshers:</strong> observed sign-offs repeated</li>
<li><strong>Monthly audit programme:</strong> the loop keeps closing</li>
<li><strong>Guideline watch:</strong> HTM 07-01 revisions, infection control guideline updates, waste regulation changes — review sources annually and after announcements</li>
</ul>

<h3>Continuing Professional Development</h3>
<p>Natural next steps build on this course:</p>
<table>
<thead>
<tr><th>CPD Direction</th><th>Builds On</th></tr>
</thead>
<tbody>
<tr><td>Sharps safety deep-dive: needlestick protocols, RIDDOR, burr hazards</td><td>Modules 1, 2, 7</td></tr>
<tr><td>Clinical waste management full system: domiciliary, storage, documentation</td><td>Modules 7, 9</td></tr>
<tr><td>Decontamination advanced practice: validation, washer-disinfectors</td><td>Modules 3, 9</td></tr>
</tbody>
</table>

<h3>Your Final Competence Checklist</h3>
<ol>
<li>Chain of infection mapped and broken at every link in your practice</li>
<li>Every instrument inventoried at its hierarchy level with an after-use route</li>
<li>Sterilisation logged, released, and validated</li>
<li>Environment scheduled; spillage protocol drilled</li>
<li>High-risk and verruca protocols installed and flagged</li>
<li>Waste streams classified by two questions; charts displayed; staff signed off</li>
<li>Hygiene and PPE observed and current</li>
<li>Documentation file passes the five-minute test</li>
<li>Audit loop closed on all findings</li>
<li>Certificate filed — and earned</li>
</ol>

<div class="callout callout-info">
<h3>Module 10 Complete — Course Finished</h3>
<p>You have built an integrated infection control and waste compliance system: the chain broken at every link, instruments governed by the hierarchy, the environment scheduled, high-risk and HPV protocols installed, segregation charted and audited, hygiene verified, and the whole thing documented for any inspector. Display your certificate with confidence — you have earned it.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'infection-control-waste-compliance-podiatry'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

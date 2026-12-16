/*
# Populate lessons for Managing Hazardous Waste (Tattoo & Piercing Studios) modules 13-14

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 13 and 14 of
   the "Managing Hazardous Waste in Tattoo & Piercing Studios" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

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
  ('Common Mistakes and How to Avoid Them: Real-World Tattoo Studio Scenarios',
   'The Twelve Most Common Studio Waste Mistakes', 20, 1,
'<h2>Learning From Other Studios'' Failures</h2>
<p>Every mistake below is drawn from patterns that recur in real studios — inspection findings, trace-backs, rejected collections, and injuries. Each is avoidable with systems you have already built in this course; this module assembles them into a diagnostic you can run against your own studio.</p>

<h3>The Twelve Mistakes</h3>
<table>
<thead>
<tr><th>#</th><th>Mistake</th><th>Where It Starts</th><th>The Fix You Already Own</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Clinical items in black bags</td><td>Closest-bin layout; grey zones undecided</td><td>Separate bins; written three-lane rules (Module 6)</td></tr>
<tr><td>2</td><td>Ink or chemicals down the drain</td><td>Cap-rinsing habit; no waste ink route</td><td>Three nevers; gauze capture; waste ink container (Module 5)</td></tr>
<tr><td>3</td><td>Expired ink in any bag</td><td>Cupboard never reviewed</td><td>Chemical route; quarterly cupboard review (Module 5)</td></tr>
<tr><td>4</td><td>Recapping needles</td><td>Container not in reach</td><td>Point-of-use positioning; five-step routine (Module 9)</td></tr>
<tr><td>5</td><td>Overfilled sharps containers</td><td>No daily fill-line check</td><td>Closing routine; right-sized containers (Module 4)</td></tr>
<tr><td>6</td><td>Bags unlabelled at collection</td><td>Labelling left to collection time</td><td>Label at sealing, markers at stations (Module 11)</td></tr>
<tr><td>7</td><td>Storage door propped or unlocked</td><td>Busy-day habit</td><td>Self-closer, coded lock; daily storage check (Module 11)</td></tr>
<tr><td>8</td><td>Transfer/consignment notes unfiled</td><td>No same-day filing routine</td><td>Filing routine; monthly reconciliation (Module 12)</td></tr>
<tr><td>9</td><td>No COSHH assessments or SDS</td><td>Inventory never built</td><td>Inventory; SDS file; assessments (Module 8)</td></tr>
<tr><td>10</td><td>Chemicals sharing storage space (bleach + acid)</td><td>Under-sink defaults</td><td>Storage segregation table; SDS Section 7 (Module 8)</td></tr>
<tr><td>11</td><td>Tiger bags adulterated with clinical items</td><td>Tiger bin too close to stations</td><td>Placement rule; monthly purity scan (Module 7)</td></tr>
<tr><td>12</td><td>Guest artists never inducted</td><td>Experience assumed</td><td>Induction gate in guest agreements (Module 9-10)</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Pattern Behind All Twelve</h3>
<p>None of these mistakes comes from not caring — every one comes from a <strong>system gap</strong>: a missing routine, an undecided rule, a bad layout, or an unowned task. That is good news, because systems are fixable in an afternoon once you can see them.</p>
</div>

<h3>Self-Diagnosis: Score Your Studio</h3>
<p>Walk the studio and answer honestly for each of the twelve: <strong>compliant / partially / failing</strong>. Partial scores are the interesting ones — they mean the rule exists but drifts, which is exactly how findings reach inspection reports.</p>

<h3>Practical Exercise</h3>
<p>Score your studio against all twelve today. Every "partial" or "failing" becomes an audit action: owner, fix, date. Bring the list to the next lesson, where we rehearse the inspections these mistakes attract.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Studio Scenarios',
   'Scenario Walkthroughs: What Went Wrong and Why', 15, 2,
'<h2>Five Real-World Scenarios</h2>
<p>Work each scenario before reading the analysis — the point is to practise the diagnostic, not to memorise answers.</p>

<h3>Scenario 1: The Rejected Collection</h3>
<p>A carrier refuses three yellow bags: they are labelled but the driver notes a leaking bag and an unlabelled chemical drum mixed among them.</p>
<p><strong>What went wrong:</strong> the leaking bag means sealing at three-quarters was missed or the liner failed — closing routine drift; the chemical drum in the clinical pile means the chemical route was never separated at the sealing point.</p>
<p><strong>The fix:</strong> re-brief the closing routine; chemical containers get a dedicated labelled spot with their own collection trigger; log the rejection and the fixes.</p>

<h3>Scenario 2: The Trace-Back Letter</h3>
<p>The studio receives an Environment Agency letter: bags identifiable as theirs were fly-tipped two towns over.</p>
<p><strong>What went wrong:</strong> possibly nothing — the producer is interviewed precisely to test whether their documentation is complete. The studio that produces consignment/transfer notes, the contract, verification records, and the log closes the matter in one meeting. The studio that cannot becomes part of the investigation.</p>
<p><strong>The fix:</strong> this is why the documentation system (Module 12) exists. Rehearse the five-minute document pull.</p>

<h3>Scenario 3: The Apprentice''s Needlestick</h3>
<p>An apprentice sustains a needlestick from a client''s used cartridge — they had laid the cartridge on the bench during a break, then grabbed it with gauze while tidying.</p>
<p><strong>What went wrong:</strong> the benching (step 2 of the five-step routine skipped), plus no recovery tool protocol — fingers/gauze on a contaminated sharp.</p>
<p><strong>The fix:</strong> first aid and medical assessment for the apprentice; RIDDOR assessment; accident book; full re-brief; the station layout reviewed — the container was out of reach during the break, which is a positioning failure, not a personal one.</p>

<h3>Scenario 4: The EHO Finding</h3>
<p>An inspection finds: no written waste procedures, sharps container two-thirds past the fill line, and an unlocked storage room with a missing biohazard sign.</p>
<p><strong>What went wrong:</strong> three separate system gaps — no policy ever written, no closing routine, no storage discipline. Each converts an otherwise good studio into an enforcement conversation.</p>
<p><strong>The fix:</strong> the full compliance file built in this course, the closing routine, the storage standard — all implemented within a week, with before/after photos logged as corrective evidence.</p>

<h3>Scenario 5: The Pigment in the Pipes</h3>
<p>The water company contacts the landlord about pigment discharges in the drain network traced to the studio''s unit.</p>
<p><strong>What went wrong:</strong> cap-rinsing at the washroom sink — the habit Module 5''s three nevers exists to break.</p>
<p><strong>The fix:</strong> gauze-capture routine, waste ink container where the contractor supplies one, the written drain rule, and a logged re-brief of every artist.</p>

<div class="callout callout-warning">
<h3>The Common Thread</h3>
<p>In every scenario, the failure was <strong>preceded by a system gap someone could have closed quietly</strong> — a routine, a layout fix, a written rule. The lesson: your monthly audit is not bureaucracy; it is the quiet closing of gaps before they become letters, findings, or injuries.</p>
</div>

<h3>Practical Exercise</h3>
<p>Pick the scenario closest to your current weak spot. Write its fix as a dated audit action with an owner. Then run the five-minute document pull (Scenario 2''s rehearsal) this week.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Studio Scenarios',
   'Building Mistake-Proofing Into Your Studio', 15, 3,
'<h2>From Mistakes to Defences</h2>
<p>Each common mistake has a <strong>system-level defence</strong> that makes it hard to commit, not just easy to remember not to:</p>
<table>
<thead>
<tr><th>Mistake</th><th>Mistake-Proofing Defence</th></tr>
</thead>
<tbody>
<tr><td>Clinical in black bags</td><td>Black bins physically out of the disposal zone; only correct-coloured bags stocked at stations</td></tr>
<tr><td>Ink down the drain</td><td>No sinks in treatment rooms; gauze capture stocked at the washroom</td></tr>
<tr><td>Recapping</td><td>Container mounted in reach at every station; notice displayed</td></tr>
<tr><td>Overfilling</td><td>Right-sized containers; fill line visible; closing check</td></tr>
<tr><td>Unlabelled bags</td><td>Markers at stations; labelling step inside the sealing routine</td></tr>
<tr><td>Propped storage door</td><td>Self-closer or coded lock</td></tr>
<tr><td>Unfiled notes</td><td>File lives at handover point; filing is part of the collection routine</td></tr>
<tr><td>Chemical co-storage</td><td>Bunded trays per product group; SDS section 7 checked at purchase</td></tr>
<tr><td>Adulterated tiger bags</td><td>Tiger bins sited away from stations; monthly purity scan</td></tr>
<tr><td>Uninducted guests</td><td>Induction clause in the guest agreement; no record, no session</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Design Question</h3>
<p>For every rule in your studio, ask: <strong>"what makes the wrong action physically harder than the right one?"</strong> A reminder fades by October; a moved bin lasts forever. Audit each defence annually — layouts change, and defences drift with them.</p>
</div>

<h3>Your Mistake-Proofing Review</h3>
<ol>
<li>List your studio''s three most likely mistakes (from Module 13''s self-diagnosis)</li>
<li>For each, identify the system defence — not the reminder — that would make it hard to commit</li>
<li>Implement what you can this week; schedule the rest with owners and dates</li>
<li>Re-check the defences at the quarterly audit</li>
</ol>

<div class="callout callout-info">
<h3>Module 13 Complete</h3>
<p>You can now diagnose your studio against the twelve common failures, work real scenarios to their root causes, and build mistake-proofing defences into the layout itself. Module 14 — the final module — closes the loop with the audit system, inspection readiness, and the compliance calendar that keeps everything running.</p>
</div>'),

  ('Internal Audit, Inspection Readiness, and Continuous Improvement',
   'The Internal Waste Audit: Monthly and Quarterly', 20, 1,
'<h2>Compliance Is a Process, Not an Achievement</h2>
<p>Environmental Health Officers and the Environment Agency increasingly expect documented compliance — audit trails, training records, evidence procedures are followed. The internal audit is the machine that produces that evidence, tuned for a four-stream hazardous-capable studio.</p>

<h3>The Monthly Audit (15 Minutes)</h3>
<ol>
<li><strong>Sharps containers:</strong> fill lines respected? Closures engaged? Labels legible?</li>
<li><strong>Clinical bags:</strong> correct colour, sealed at three-quarters, labelled at sealing?</li>
<li><strong>Tiger bags:</strong> pure? (spot-check one)</li>
<li><strong>Bins:</strong> pedals working; no clinical items in black bags</li>
<li><strong>Chemical storage:</strong> sealed, labelled, bunded, incompatible-separated?</li>
<li><strong>Stations:</strong> notices displayed, caddies stocked, recovery tool present?</li>
<li><strong>Storage:</strong> locked, signed, clean, bags contained, sharps elevated?</li>
<li><strong>Paperwork:</strong> both note tracks filed same day? Log reconciled?</li>
</ol>
<p>Record findings with date and checker initials. An audit with no findings is fine; an audit with no <em>record</em> is a gap.</p>

<h3>The Quarterly Audit (60 Minutes)</h3>
<ul>
<li><strong>Full mock inspection:</strong> end to end, including the five-minute document pull across both note tracks</li>
<li><strong>Spill drills:</strong> blood and chemical, timed and logged</li>
<li><strong>COSHH review:</strong> inventory vs SDS file; assessments current; storage photos</li>
<li><strong>Volume review:</strong> actual per-stream counts vs collection frequencies</li>
<li><strong>Training check:</strong> inductions, refreshers, guest records complete</li>
<li><strong>Mistake-proofing review:</strong> Module 13''s defences still in place after layout changes</li>
</ul>

<h3>Scoring and Tracking Findings</h3>
<table>
<thead>
<tr><th>Finding</th><th>Owner</th><th>Due</th><th>Closed When</th></tr>
</thead>
<tbody>
<tr><td>Label missing on sealed bag</td><td>Station owner</td><td>Same week</td><td>Fixed + routine updated</td></tr>
<tr><td>Chemical tray shared by two products</td><td>Studio lead</td><td>Same day</td><td>Separated + photo</td></tr>
<tr><td>Quiz revealed drift on cleaning wipes</td><td>Lead + contractor</td><td>This month</td><td>Rule re-decided, team briefed</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Open-Findings Rule</h3>
<p>Findings stay open until <strong>closed with evidence</strong> — a photo, an updated document, a logged briefing. An audit system that finds problems but never closes them documents that problems were known and ignored — the worst possible position in an inspection.</p>
</div>

<h3>Practical Exercise</h3>
<p>Build your monthly audit sheet from the eight-point list. Run the first one this week. File it — audit number one is the hardest and the most important.</p>'),

  ('Internal Audit, Inspection Readiness, and Continuous Improvement',
   'Inspection Readiness: The Multi-Agency Visit Playbook', 15, 2,
'<h2>Before the Visit: Permanent Readiness</h2>
<p>The hazardous-capable studio can face EHO visits, Environment Agency audits, HSE involvement after incidents, and water company queries. Permanent readiness covers all of them:</p>
<ul>
<li>The <strong>hazardous waste file</strong> at reception: policy, codes and grey-zone decisions, both note tracks, carrier verification, COSHH file, training records, audits, incident log</li>
<li>The <strong>one-page system summary</strong> for inspectors — streams, containers, carrier, frequencies, storage</li>
<li>Stations, storage, and signage inspection-ready every closing day</li>
<li>The <strong>waste map</strong> and chemical storage layout posted in the staff area</li>
</ul>

<h3>On the Day: The Visit Playbook</h3>
<ol>
<li><strong>Greet and orient:</strong> hand over the one-page summary; offer the route (stations → washroom → chemical storage → waste storage)</li>
<li><strong>Answer precisely:</strong> answer what is asked; produce requested documents immediately</li>
<li><strong>Narrate the system:</strong> "Four streams, colour-coded, sealed and labelled daily, stored here, collected by [carrier] on this schedule, consignment notes retained three years"</li>
<li><strong>Note every finding</strong> verbatim</li>
<li><strong>Close professionally:</strong> thank them, request the written report, confirm timescales</li>
</ol>

<h3>What Different Inspectors Look For</h3>
<table>
<thead>
<tr><th>Inspector</th><th>Core Questions</th><th>Your Evidence</th></tr>
</thead>
<tbody>
<tr><td>EHO</td><td>Byelaws, receptacles, daily change, written procedures, registration conditions</td><td>Policy, station kit, closing checklists, storage standard</td></tr>
<tr><td>Environment Agency</td><td>Coding, consignment notes, carrier registration, retention</td><td>Both note tracks, verification records, the log</td></tr>
<tr><td>HSE / local authority EHO (safety hat)</td><td>COSHH assessments, SDS, risk assessments, incident management</td><td>COSHH file, drills, accident book, RIDDOR records</td></tr>
<tr><td>Water company</td><td>Drain discharges — pigments, solvents</td><td>Three nevers, gauze capture, written drain rule</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>After the Visit</h3>
<p>Findings become open audit items with owners and dates — closed with evidence, then briefed to the team. Disagreements go in writing after the fix, not instead of it. Corrective actions that are documented, dated, and visibly completed are what follow-up inspections reward.</p>
</div>

<h3>Practical Exercise</h3>
<p>Rehearse the five-minute document pull this month: someone calls "inspection", and you produce policy, both note tracks'' recent entries, carrier verification, COSHH file, and the incident log from the reception file. Over five minutes means the file needs reorganising, not that you need to hurry.</p>'),

  ('Internal Audit, Inspection Readiness, and Continuous Improvement',
   'Continuous Improvement and Your Compliance Calendar', 15, 3,
'<h2>The Improvement Loop</h2>
<ol>
<li><strong>Detect</strong> — monthly/quarterly audits, spot-checks, team reports, inspector comments</li>
<li><strong>Record</strong> — every finding logged with date and owner, however small</li>
<li><strong>Fix the system</strong> — never "who slipped?" but "what made slipping easy?"</li>
<li><strong>Brief</strong> — the team hears the change within the week</li>
<li><strong>Verify</strong> — the next audit confirms the fix held; only then does the finding close</li>
</ol>

<h3>Using Audit Data</h3>
<table>
<thead>
<tr><th>Pattern</th><th>Signal</th><th>Response</th></tr>
</thead>
<tbody>
<tr><td>Same finding two months running</td><td>Fix addressed the symptom</td><td>Redesign the system element with the whole team</td></tr>
<tr><td>Findings cluster on one station</td><td>Layout or equipment problem</td><td>Station rebuild, not reminders</td></tr>
<tr><td>Findings cluster after guest weeks</td><td>Induction gap</td><td>Guest induction as a hard gate</td></tr>
<tr><td>No findings for six months</td><td>Audit drifting shallow</td><td>Refresh the checklist; different person runs the next one</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Compliance Calendar</h3>
<p>One page, one year, everything scheduled with named owners: monthly audit and quiz; quarterly audit and drills (blood, chemical, dropped sharp); annual refresher; annual policy review; annual carrier verification; annual chain review; COSHH review on product changes plus annual; quarterly ink cupboard expiry check; monthly purity scan for tiger bags. When the calendar is followed, inspection readiness stops being an event and becomes a by-product.</p>
</div>

<h3>Your Continuous Improvement Statement</h3>
<p>Write one paragraph for the front of the hazardous waste file, in your own words: what the waste system covers (all four streams plus chemicals), that it is audited monthly and reviewed annually, that findings are tracked to closure with evidence, and who owns it. Sign and date it. Backed by the filed evidence behind it, this is what "documented compliance" looks like in practice.</p>

<h3>The Complete System, Recapped</h3>
<ol>
<li><strong>Legal foundation:</strong> EPA 1990 Duty of Care, Hazardous Waste Regulations 2005, COSHH 2002, byelaws, RIDDOR 2013</li>
<li><strong>Classification:</strong> four streams; contact history decides; EWC codes and grey zones in writing</li>
<li><strong>Colour coding:</strong> HTM 07-01 colours mapped to your contractor''s scheme</li>
<li><strong>Sharps system:</strong> compliant containers, point-of-use positioning, fill-line lifecycle</li>
<li><strong>Ink and chemicals:</strong> three nevers, COSHH storage, contractor chemical routes</li>
<li><strong>Consumables:</strong> three-lane system, daily sealed and labelled bags, spill response</li>
<li><strong>Tiger stream:</strong> defined tasks, purity scans, weight limits</li>
<li><strong>Chemical discipline:</strong> inventory, SDS, storage segregation, exposure response</li>
<li><strong>Behaviour:</strong> five-step routine, no recapping, no carrying, injury and exposure response</li>
<li><strong>Layout:</strong> full station kit, one waste route, secure signed storage</li>
<li><strong>Handover:</strong> registered carrier, both note tracks, same-day filing, annual verification</li>
<li><strong>Improvement:</strong> audits closed with evidence, mistake-proofing, the compliance calendar</li>
</ol>

<div class="callout callout-info">
<h3>Module 14 Complete — Course Complete</h3>
<p>You now operate a complete, documented, audited hazardous waste system — every stream from the needle leaving the skin to the carrier''s signature and the three-year-retained paperwork behind it. Keep the calendar running, keep the file current, and every future inspection becomes a formality. Your studio, your team, your clients, and everyone downstream of your waste are protected by the system you have built.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'managing-hazardous-waste-tattoo-piercing-studios'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
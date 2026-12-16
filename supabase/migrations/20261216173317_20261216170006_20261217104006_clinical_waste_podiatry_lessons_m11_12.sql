/*
# Populate lessons for Clinical Waste (Podiatry) course modules 11-12

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 11 and 12 of
   the "Clinical Waste Management for Podiatry Practitioners" course, matching the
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
  ('Common Mistakes and How to Avoid Them: Real-World Podiatry Scenarios',
   'The Top Ten Mistakes — and What Each One Really Costs', 20, 1,
'<h2>Everyone Makes Them; the Good Fix the System</h2>
<p>Even trained practitioners make mistakes. A glove in the wrong bin. A nail clipping in general waste. A scalpel blade left on a trolley. A clinical waste bag overfilled and split. The purpose of this module is not blame — it is pattern recognition: the same ten mistakes recur across podiatry practice, and each has a systemic fix.</p>

<h3>The Top Ten</h3>
<table>
<thead>
<tr><th>#</th><th>Mistake</th><th>Primary Risk</th><th>Root Cause</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Non-contaminated packaging in clinical waste bags</td><td>Cost</td><td>Black bin too far away; habit</td></tr>
<tr><td>2</td><td>Contaminated gloves in general waste</td><td>Compliance</td><td>Two-question rule not trained</td></tr>
<tr><td>3</td><td>Nail clippings from an infected patient in general/tiger waste</td><td>Compliance + infection risk</td><td>Infection status not flagged in notes</td></tr>
<tr><td>4</td><td>Sharps left on trolleys</td><td>Injury</td><td>Container not at point of use</td></tr>
<tr><td>5</td><td>Overfilled sharps containers</td><td>Injury</td><td>No fill-level check in room reset</td></tr>
<tr><td>6</td><td>Unlabelled clinical waste bags</td><td>Inspection failure</td><td>Labelling not part of session close</td></tr>
<tr><td>7</td><td>Waste stored in patient-accessible areas</td><td>Compliance + public risk</td><td>No designated secure store</td></tr>
<tr><td>8</td><td>New staff not trained on waste</td><td>Systemic</td><td>Induction does not include waste</td></tr>
<tr><td>9</td><td>No internal audit</td><td>Systemic</td><td>Compliance assumed rather than verified</td></tr>
<tr><td>10</td><td>Transfer/consignment notes not kept</td><td>Legal</td><td>No filing habit on collection day</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Pattern Behind the Ten</h3>
<p>Only two of the ten are knowledge failures (2 and 3). The other eight are <strong>design and habit failures</strong> — container placement, checklists, filing routines, induction content. That is good news: systems are easier to fix than people.</p>
</div>

<h3>Costing Each Mistake</h3>
<p>Every mistake has three price tags: the immediate cost, the compliance cost, and the liability cost.</p>
<ul>
<li><strong>Mistake 1</strong> (packaging in clinical waste): you pay incineration prices for rubbish, every day, invisibly — often hundreds of pounds a year for a solo practice</li>
<li><strong>Mistake 5</strong> (overfilled container): one needlestick from a protruding blade means first aid, occupational health, potential bloodborne virus testing, a RIDDOR assessment, an incident investigation, and a civil claim exposure</li>
<li><strong>Mistake 10</strong> (missing notes): when the Environment Agency or an EHO asks for three years of documentation and it does not exist, the burden of proof reverses — you must prove compliance you cannot evidence</li>
</ul>

<h3>From Mistake to Fix</h3>
<table>
<thead>
<tr><th>Mistake</th><th>Systemic Fix</th><th>Where Covered</th></tr>
</thead>
<tbody>
<tr><td>Packaging in clinical waste</td><td>Black bin at the couch; wall chart</td><td>Module 8</td></tr>
<tr><td>Gloves misclassified</td><td>Two-question poster; observed doffing</td><td>Module 7</td></tr>
<tr><td>Infected clippings misstreamed</td><td>Status flag in notes; one-patient-one-pad</td><td>Module 6</td></tr>
<tr><td>Sharps on trolleys</td><td>Arm''s-reach container; one-motion test</td><td>Module 5</td></tr>
<tr><td>Overfilled containers</td><td>Fill check in room reset; right-sized containers</td><td>Module 4</td></tr>
<tr><td>Unlabelled bags</td><td>Label step in session close sequence</td><td>Module 10</td></tr>
<tr><td>Inaccessible storage</td><td>Designated locked store; storage log</td><td>Module 10</td></tr>
<tr><td>Untrained staff</td><td>Waste in induction + annual observed competency</td><td>Module 12</td></tr>
<tr><td>No audit</td><td>Monthly checklist, rotating owner</td><td>Module 12</td></tr>
<tr><td>Missing notes</td><td>"File waste paperwork" on every collection day</td><td>Module 10</td></tr>
</tbody>
</table>

<h3>The When-in-Doubt Framework</h3>
<p>When a staff member is unsure which bin an item belongs in, they need a sequence, not a person to ask. Print this four-question framework:</p>
<ol>
<li><strong>Is it a sharp?</strong> If yes → sharps container (orange lid unless medicinal → yellow)</li>
<li><strong>Has it contacted blood or bodily fluids?</strong> If no → black bag</li>
<li><strong>Is the patient confirmed or suspected to have an infection?</strong> If yes → orange bag. If no → tiger bag</li>
<li><strong>Has it contacted a medicine?</strong> If yes → yellow stream (purple if cytotoxic — rare in podiatry; blue for waste medicines)</li>
</ol>
<p>If still unsure after all four: use the <strong>clinical stream</strong> as the safe default, photograph the item, note the treatment, and confirm with your waste contractor in writing for next time. Never resolve uncertainty by defaulting to general waste.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Podiatry Scenarios',
   'Five Scenarios: What Went Wrong and What Should Have Happened', 15, 2,
'<h2>Scenario Training</h2>
<p>Each scenario below is drawn from real podiatry practice. Read the situation, decide what went wrong, then compare with the analysis. Use these in team training — they work better discussed than read.</p>

<h3>Scenario 1: The Busy Clinic Afternoon</h3>
<p><strong>Situation:</strong> Double-booked afternoon. The podiatrist works faster; blades are set on the trolley edge for a moment between steps; the assistant clears trolleys during turnover; several bags go out unlabelled because "there was no time".</p>
<p><strong>What went wrong:</strong> three mistakes at once — sharps set down (injury risk), assistant exposed to uncleared sharps, unlabelled bags (inspection failure).</p>
<p><strong>What should have happened:</strong> the speed problem is a capacity problem — but the safety floor does not move. Container within arm''s reach makes point-of-use disposal <em>faster</em> than setting down. Assistants never clear until the practitioner confirms sharps cleared. Labelling takes ten seconds per bag and is never the thing to cut.</p>

<h3>Scenario 2: The New Podiatry Assistant</h3>
<p><strong>Situation:</strong> A new assistant, keen to help, empties bins at the end of the day and combines the tiger bag''s contents with the orange bag "to save bags".</p>
<p><strong>What went wrong:</strong> stream mixing — the entire combined bag is now misclassified; the assistant was never trained; the bin areas were accessible to untrained staff.</p>
<p><strong>What should have happened:</strong> induction includes waste before the first shift ends; assistants handle general waste only until trained; clinical/offensive bags are moved only by trained, named staff.</p>

<h3>Scenario 3: The Locum Practitioner</h3>
<p><strong>Situation:</strong> A locum works Fridays. She uses the room''s sharps container but leaves it above the fill line at the end of the day; bags leave unsealed on the worktop for "the regular team".</p>
<p><strong>What went wrong:</strong> no locum induction; no end-of-session expectations in writing; the room''s "this room''s waste system" card was missing.</p>
<p><strong>What should have happened:</strong> the laminated room card (Module 8) covers container checks, bag sealing, and labelling; the locum signs a one-page waste briefing on arrival; the practice principal checks the room after the last locum session of each day.</p>

<h3>Scenario 4: The Patient Who Bleeds More Than Expected</h3>
<p><strong>Situation:</strong> During debridement, bleeding soaks the couch roll, drapes, and your apron. The assistant, uncertain, puts everything in the orange bag "to be safe", and the spillage on the floor is mopped with the regular mop which then returns to the cleaner''s cupboard.</p>
<p><strong>What went wrong:</strong> over-segregation (no infection — this is tiger-bag waste), and a contamination event: the mop is now a reservoir. Double-bagging for mechanical integrity would have been the correct response to volume.</p>
<p><strong>What should have happened:</strong> fluid volume changes <em>packaging</em>, not <em>stream</em> — tiger bag, doubled if sodden. Blood spills are cleaned with dedicated equipment or disposable materials per the spillage protocol; cleaning tools that contacted blood are either decontaminated per protocol or disposed of in the correct stream.</p>

<h3>Scenario 5: The Domiciliary Visit With No Options</h3>
<p><strong>Situation:</strong> A home-visit patient has no waste collection concerns, but the practitioner has forgotten his sealable carry container. He bags the infected patient''s dressings in a tiger bag "close enough", ties it into the patient''s outdoor bin, and drives back with the sharps container loose in the footwell.</p>
<p><strong>What went wrong:</strong> clinical waste in the offensive stream, clinical waste in a domestic bin (never permitted), and an unsecured sharps container in a vehicle.</p>
<p><strong>What should have happened:</strong> the correct bag was in the kit — colour discipline does not flex with convenience. Infected material returns in a sealed clinical bag in a rigid container. The sharps container is always secured. A forgotten piece of kit is a cancelled-compliance problem, not a substitute-with-whatever problem.</p>

<div class="callout callout-warning">
<h3>The Common Thread</h3>
<p>In every scenario, the practitioner knew the rules under calm conditions. The failures happened under pressure, through unfamiliarity, or through missing kit. Your defences are the same three things: designed stations, trained and briefed people (including locums and assistants), and a kit checklist that makes shortcuts impossible.</p>
</div>'),

  ('Common Mistakes and How to Avoid Them: Real-World Podiatry Scenarios',
   'The Self-Audit: Finding Your Own Mistakes Before Others Do', 15, 3,
'<h2>Turn the Top Ten Into Your Checklist</h2>
<p>This self-audit checks your practice against the ten mistakes from the first lesson. Run it monthly; keep completed copies in your waste file.</p>

<h3>The Self-Audit Checklist</h3>
<table>
<thead>
<tr><th>#</th><th>Question</th><th>Evidence to Look At</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Is any clean packaging in the clinical stream?</td><td>Bag tops at changeover; orange bin contents</td></tr>
<tr><td>2</td><td>Is any contaminated PPE in general waste?</td><td>Black bin inspection</td></tr>
<tr><td>3</td><td>Is infected-patient material reaching the orange bag?</td><td>Cross-check notes flags against bags used</td></tr>
<tr><td>4</td><td>Any sharp anywhere it should not be?</td><td>Trolleys, couches, bags, floors, decon area</td></tr>
<tr><td>5</td><td>Any container at or above its fill line?</td><td>Every container, every room</td></tr>
<tr><td>6</td><td>Are all bags labelled with address and date?</td><td>Storage area contents</td></tr>
<tr><td>7</td><td>Is storage secure and free of build-up?</td><td>Store inspection + storage log</td></tr>
<tr><td>8</td><td>Has every staff member had waste training?</td><td>Training records incl. locums and assistants</td></tr>
<tr><td>9</td><td>Was last month''s audit done and acted on?</td><td>Audit file</td></tr>
<tr><td>10</td><td>Are all transfer/consignment notes filed?</td><td>Documentation folder vs collection diary</td></tr>
</tbody>
</table>

<h3>The Question Behind Each "No"</h3>
<p>A failed item is a finding, not a verdict. For each failure, write three things in the audit record:</p>
<ol>
<li><strong>Root cause:</strong> knowledge, design, habit, or supply?</li>
<li><strong>Fix:</strong> the smallest systemic change that prevents recurrence</li>
<li><strong>Re-check date:</strong> two weeks out, in the diary</li>
</ol>

<div class="callout callout-info">
<h3>Photograph Your Baseline</h3>
<p>Photograph your waste stations, storage area, and documentation folder today. Next month''s photos make improvement — and drift — visible in a way words do not.</p>
</div>

<h3>Escalating From Findings to Culture</h3>
<ul>
<li>Three consecutive clean audits with photos: your evidence base for inspection is strong</li>
<li>A repeated failure despite a documented fix: escalate to a formal review — is the fix wrong, or is it not being applied?</li>
<li>Any near-miss or incident found during audit: log it separately with the injury-prevention view (what nearly happened to whom)</li>
</ul>

<h3>Your Mistake-Prevention Competence Check</h3>
<ol>
<li>Recite the when-in-doubt framework''s four questions in order.</li>
<li>State the safe default when still unsure, and the escalation route.</li>
<li>Name the last three findings from your own practice and their fixes.</li>
<li>Explain why over-segregation is a failure, with a cost example.</li>
<li>Describe the locum/assistant briefing your practice uses.</li>
</ol>

<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>You know the ten mistakes, their root causes, their costs, and the systemic fixes — and you have a self-audit that finds your own failures before an inspector does. Module 12 closes the course: training your team, formal audit, and inspection readiness.</p>
</div>'),

  ('Training Your Team, Internal Audit, and Inspection Readiness',
   'Training That Sticks: Templates and Techniques', 20, 1,
'<h2>Compliance Is a Team Sport</h2>
<p>Environmental Health Officers and professional registers increasingly expect podiatry practices to demonstrate not just compliance, but <strong>documented compliance</strong> — audit trails, training records, and evidence that procedures are actually followed. This module brings the whole course together into a system your whole team can run.</p>

<h3>What Every Role Must Know</h3>
<table>
<thead>
<tr><th>Role</th><th>Core Knowledge</th><th>Verified By</th></tr>
</thead>
<tbody>
<tr><td>Podiatrist / FHP</td><td>Full classification, sharps rules, documentation, domiciliary permissions</td><td>Observed practice + knowledge check</td></tr>
<tr><td>Podiatry assistant</td><td>PPE two-question rule, never touching sharps, bag-by-status, room reset sequences</td><td>Observed turnover</td></tr>
<tr><td>Reception</td><td>No handling of clinical bags; found-sharps escalation; storage area access control</td><td>Briefing + sign-off</td></tr>
<tr><td>Cleaners</td><td>Never move/open clinical bags; spillage escalation; who to call</td><td>Briefing + sign-off</td></tr>
<tr><td>Locums / associates</td><td>Room card, one-page waste briefing, signed on arrival</td><td>Signed briefing</td></tr>
</tbody>
</table>

<h3>Training Techniques That Work</h3>
<p>Different staff learn differently; use all three modes:</p>
<ul>
<li><strong>Visual aids:</strong> the colour-code chart and the two-question poster at every station — training that lives on the wall never forgets</li>
<li><strong>Hands-on demonstration:</strong> physically sort common items into bins during induction; assemble and label a sharps container; doff PPE with observation</li>
<li><strong>Scenario discussion:</strong> the five scenarios from Module 11, discussed as a group — "what would you do with this?" surfaces confusion safely</li>
</ul>

<h3>The Induction Template</h3>
<p>Every new team member, before their first unsupervised session:</p>
<ol>
<li>Read the practice waste policy (20 minutes)</li>
<li>Tour the stations: containers, bins, charts, storage area</li>
<li>Hands-on sort: 15 items into the correct bins, observed</li>
<li>Sharps container: assemble, label, fill-line check, temporary closure</li>
<li>PPE: don and doff, observed, with correct disposal</li>
<li>Scenarios: three Module 11 scenarios discussed</li>
<li>Signature: induction record filed with date and trainer</li>
</ol>

<div class="callout callout-info">
<h3>Annual Refreshers</h3>
<p>Waste training refreshes annually and after any significant change: new procedures, new containers, an incident, or audit findings. The refresher is short — the wall charts and scenario discussion carry it — but it is <strong>observed and recorded</strong> every time.</p>
</div>

<h3>The Quick-Reference Pack</h3>
<p>Print and display at each station:</p>
<ul>
<li>Colour-code chart (Module 3)</li>
<li>Four-question decision tree (Module 11)</li>
<li>Two-question PPE poster (Module 7)</li>
<li>Daily waste station checklist (Module 8)</li>
<li>Room card for locums (Module 8)</li>
</ul>
<p>Laminate everything. Treatment rooms are wet; paper charts disappear within weeks.</p>'),

  ('Training Your Team, Internal Audit, and Inspection Readiness',
   'The Internal Audit Programme and the Mock Inspection', 15, 2,
'<h2>From Checklists to a Programme</h2>
<p>You have audited individual things all through this course. Now assemble them into a monthly internal audit programme — the documented, repeated verification that inspectors and registers want to see.</p>

<h3>The Monthly Audit Programme</h3>
<table>
<thead>
<tr><th>Area</th><th>What to Check</th><th>Source Module</th></tr>
</thead>
<tbody>
<tr><td>Sharps containers</td><td>Fill levels below line; labels dated on assembly; three-month rule; assembly integrity; never on floor</td><td>Module 4</td></tr>
<tr><td>Segregation</td><td>Bag tops at changeover; notes flags vs bags used; no clean packaging in clinical; no sharps in bags</td><td>Modules 2, 6, 7</td></tr>
<tr><td>Labelling</td><td>Address and date on all stored bags; point-of-origin marks</td><td>Module 10</td></tr>
<tr><td>Storage</td><td>Locked, secure, away from public access, no build-up, weather-protected</td><td>Module 10</td></tr>
<tr><td>Documentation</td><td>Transfer/consignment notes filed and retained 3 years; carrier registration verified</td><td>Module 10</td></tr>
<tr><td>Training</td><td>All staff current on induction + annual refresher; locum briefings signed</td><td>This module</td></tr>
<tr><td>Incidents</td><td>Log complete; corrective actions closed out; re-audits done</td><td>Module 11</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Audit Rhythm</h3>
<p>Monthly suits most practices. Increase frequency when expanding, introducing new treatments, or after findings. Rotate the auditor in shared practices; in solo practices, compare against last month''s photos. File every completed checklist — the file itself is the deliverable an inspector values.</p>
</div>

<h3>The Mock Inspection</h3>
<p>Once or twice a year, run a mock inspection on yourself. Take the inspector''s first five questions from Module 1 and answer them against evidence:</p>
<ol>
<li>"Show me your sharps containers" — walk the rooms; check every container against Module 4''s checklist</li>
<li>"How do you segregate your waste?" — pick any staff member; they should give the two-question and four-question answers unprompted</li>
<li>"Where do you store sealed waste?" — open the store; score against Module 10''s table</li>
<li>"Who collects your waste and how often?" — produce the contract and carrier registration</li>
<li>"Show me your transfer notes" — produce twelve months of documentation in under five minutes</li>
</ol>

<h3>The Most Common Podiatry Compliance Failures</h3>
<ul>
<li><strong>Documentation gaps:</strong> unfiled consignment notes, no training records, no audit trail (the number one failure — Module 1''s warning, still true)</li>
<li><strong>Sharps container failures:</strong> overfilled, unlabelled, on the floor, or missing yellow lids in nail surgery rooms</li>
<li><strong>Over-segregation as pseudo-compliance:</strong> everything orange looks safe but signals untrained staff and wastes money</li>
<li><strong>Storage failures:</strong> bags in corridors or patient-accessible areas, or accumulating beyond the collection interval</li>
<li><strong>Unbriefed locums and assistants:</strong> the people doing the disposing never trained in the system</li>
</ul>

<h3>Closing the Loop</h3>
<p>Findings feed the training plan; training closes the findings; next month''s audit verifies the closure. That loop — audit → train → verify — written down and repeated monthly, is what "demonstrating documented compliance" means in practice.</p>'),

  ('Training Your Team, Internal Audit, and Inspection Readiness',
   'EHO Inspection Day and Your Certification', 15, 3,
'<h2>Inspection Day</h2>
<p>The mock inspection made you ready; this lesson makes the real day smooth. An EHO visit typically follows a predictable shape, and a prepared practice turns it into a formality.</p>

<h3>What the Officer Will Do</h3>
<ol>
<li><strong>Walk the treatment rooms:</strong> containers, bins, charts, positioning, cleanliness</li>
<li><strong>Inspect storage:</strong> security, labelling, build-up</li>
<li><strong>Ask the five questions</strong> from Module 1 — usually in this order</li>
<li><strong>Review documentation:</strong> policy, training records, transfer/consignment notes, audit records, incident log</li>
<li><strong>Discuss findings</strong> — advice, improvement notice, or nothing, depending on what they saw</li>
</ol>

<h3>Your Inspection-Day Playbook</h3>
<table>
<thead>
<tr><th>Moment</th><th>Your Move</th></tr>
</thead>
<tbody>
<tr><td>Officer arrives</td><td>Waste file ready on the desk; offer the tour yourself — you lead, they follow</td></tr>
<tr><td>Room walk</td><td>Narrate the system: "orange-lidded container at point of use, tiger and orange bags by status, charts displayed"</td></tr>
<tr><td>Documentation</td><td>Produce the file sections in order — legal position, policy, training, contract, notes, audits, incidents</td></tr>
<tr><td>Questions</td><td>Answer from the system, not from memory: "our policy says X, our last audit checked it on [date]"</td></tr>
<tr><td>Findings</td><td>Write them down; agree corrective actions and dates; thank them — findings are free consulting</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Never Improvise on Inspection Day</h3>
<p>If asked something you cannot evidence, the correct answer is: "I will check and send that to you" — followed by actually sending it. Guessing, or producing something inconsistent with your file, damages credibility more than an honest gap with a fix date.</p>
</div>

<h3>Your Final Assessment</h3>
<p>The course assessment tests applied judgement across all twelve modules:</p>
<ul>
<li>Classification: nail clippings, dressings, PPE, sharps and medicinal waste by infection status and medicine contact</li>
<li>Containers: lid colours, fill lines, the three-month rule, positioning, damaged-container response</li>
<li>Behaviour: point-of-use disposal, recapping prohibition, dropped-sharp drills</li>
<li>Domiciliary: permissions, portable kits, vehicle rules, never leaving containers</li>
<li>Systems: labelling, storage, carriers, documentation retention, audit, inspection readiness</li>
</ul>
<p>On successful completion you receive your <strong>Certificate of Completion in Clinical Waste Management for Podiatry Practitioners</strong> — suitable for display in your clinic and for demonstrating compliance to EHOs, insurers, and professional registers.</p>

<h3>Keeping Current</h3>
<ul>
<li>Review your waste policy annually and after any HTM 07-01 or regulatory update</li>
<li>Re-verify your carrier''s registration yearly</li>
<li>Re-read your professional body''s waste standards when they revise them</li>
<li>Keep your audit file growing — it is the living proof of everything this course taught</li>
</ul>

<div class="callout callout-info">
<h3>Module 12 Complete — Course Finished</h3>
<p>You have built a complete waste management system: legal foundations, classification, colour coding, containers, behaviour, podiatry-specific streams, PPE, stations, domiciliary protocols, storage and documentation, mistake prevention, and a trained, audited, inspection-ready team. Display your certificate with confidence — you have earned it.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-podiatry-practitioners'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

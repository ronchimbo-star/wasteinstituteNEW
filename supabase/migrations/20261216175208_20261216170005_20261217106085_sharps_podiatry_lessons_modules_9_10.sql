/*
# Populate lessons for Podiatry Sharps course modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "Sharps Safety and Disposal for Podiatrists" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug
     'sharps-safety-disposal-podiatrists'.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Audit, Documentation, and Inspection Readiness',
   'What to Check: The Monthly Sharps Audit', 20, 1,
'<h2>Compliance Is a Process, Not an Achievement</h2>
<p>Compliance is not a one-time achievement — it is a continuous process of monitoring, documenting, and improving. Environmental Health Officers and the HSE increasingly expect podiatry practices to demonstrate documented compliance: audit trails, training records, and evidence that procedures are actually followed. The monthly audit is the instrument that turns daily good habits into inspectable evidence.</p>

<h3>The Monthly Checks</h3>
<table>
<thead>
<tr><th>Check</th><th>What Good Looks Like</th><th>Common Failure</th></tr>
</thead>
<tbody>
<tr><td>Fill levels</td><td>Every container below the three-quarters fill line</td><td>A container filled to the aperture "because collection is Thursday"</td></tr>
<tr><td>Container age</td><td>Within three months of the assembly date on the label</td><td>A quiet room''s container carrying a date from last season</td></tr>
<tr><td>Labelling</td><td>Date and source completed on assembly for every container</td><td>Blank labels in shared rooms</td></tr>
<tr><td>Lid colours</td><td>Orange for routine podiatry; yellow where medicines are used; both in nail surgery</td><td>One bin serving a room that does nail surgery</td></tr>
<tr><td>Assembly</td><td>Lid positively clicked home on every side</td><td>Partially seated lids discovered during handling</td></tr>
<tr><td>Position</td><td>Arm''s reach, stable, never on the floor</td><td>Containers migrated to inconvenient corners over the month</td></tr>
<tr><td>Temporary closure</td><td>Engaged between patients in every room and kit</td><td>Permanently open apertures in busy rooms</td></tr>
<tr><td>Storage</td><td>Sealed containers in a lockable area away from patient and public access</td><td>Sealed containers on open shelving in a corridor</td></tr>
<tr><td>Domiciliary kits</td><td>Transport container present, closure engaged, kit sweep routine followed</td><td>A missing mobile container discovered mid-audit</td></tr>
<tr><td>Documentation</td><td>Risk assessments complete, reviewed, and action plan current</td><td>Assessment from two years ago with no review date</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Monthly, Not Quarterly</h3>
<p>Monthly checks are recommended for busy practices. A quarter is long enough for a container to breach its fill line, its three-month limit, and its correct position — and for none of it to be noticed. Monthly rhythm catches drift while it is still cheap to correct.</p>
</div>

<h3>Running the Audit</h3>
<ol>
<li>Use the same checklist every month — consistency is what makes month-on-month comparison meaningful</li>
<li>Walk every room and every mobile kit; do not audit from a desk</li>
<li>Record findings factually: what you saw, where, and when</li>
<li>Fix what can be fixed immediately (relabel, reposition, retire an overfilled container)</li>
<li>Carry everything else into the action plan with an owner and a deadline</li>
</ol>

<h3>Practical Exercise</h3>
<p>Put this month''s audit in the diary now, using the checklist above as your starting template. Add any checks specific to your practice — nail surgery sessions, burr decontamination records, domiciliary kit contents.</p>'),

  ('Audit, Documentation, and Inspection Readiness',
   'Documentation Systems and Continuous Improvement', 15, 2,
'<h2>One File, One Story</h2>
<p>Your documentation should tell one coherent story: this practice identifies its sharps hazards, controls them, trains its people, checks itself, and improves. Scattered documents tell no story at all. Keep a single sharps file — physical or digital — with the sections below.</p>

<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Frequency</th></tr>
</thead>
<tbody>
<tr><td>Sharps policy</td><td>Written procedures covering this course''s content</td><td>Annually</td></tr>
<tr><td>Risk assessments</td><td>Sharps assessment; rotary drill and burr assessment; recapping conclusion</td><td>Annually + on change</td></tr>
<tr><td>Instrument inventory</td><td>Every sharp, per setting, with hazard notes</td><td>On change</td></tr>
<tr><td>Training</td><td>Attendance and dated competency records per staff member</td><td>On induction + annually</td></tr>
<tr><td>Waste contract</td><td>Carrier registration, collection schedule, stream specification</td><td>On change</td></tr>
<tr><td>Transfer notes</td><td>Consignment notes filed chronologically, retained three years</td><td>Every collection</td></tr>
<tr><td>Incidents</td><td>Accident book entries, incident forms, RIDDOR references, learning actions</td><td>On occurrence</td></tr>
<tr><td>Audits</td><td>Monthly checklists, findings, and action plan status</td><td>Monthly</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Five-Minute Test</h3>
<p>Once a quarter, run this test: can you produce your last three consignment notes, your current risk assessment, and the training record of any named staff member within five minutes? If yes, your file works. If no, the gap you just found is exactly what an inspector will find too.</p>
</div>

<h3>Feeding Audit Data Into Improvement</h3>
<ul>
<li><strong>Track findings over time</strong>: the same finding three months running is a system problem, not a person problem — redesign the system</li>
<li><strong>Identify training gaps</strong>: repeated labelling or closure failures point to retraining needs, not reminders</li>
<li><strong>Identify equipment needs</strong>: recurring position or stability failures point to brackets, stands, or container sizes</li>
<li><strong>Close the loop</strong>: every action plan item gets a completion date; the audit that follows verifies it stayed fixed</li>
</ul>

<h3>What Inspectors Read First</h3>
<ol>
<li>The risk assessment — is it current, signed, and specific to podiatry?</li>
<li>The training records — every sharps handler, dated, covering the recapping prohibition?</li>
<li>The consignment notes — complete, descriptive, three years retained?</li>
<li>The incident records — documented injuries with follow-up, however minor?</li>
</ol>

<div class="callout callout-warning">
<h3>Records of Nothing Are Still Records</h3>
<p>If you have had no injuries, record that: a nil-incident log reviewed monthly is evidence your monitoring runs. An empty section an inspector cannot distinguish from neglect is a missed opportunity — one line per month, "no sharps incidents this month", signed and dated.</p>
</div>'),

  ('Audit, Documentation, and Inspection Readiness',
   'The Inspection Itself: Mock Inspection Checklist', 15, 3,
'<h2>What EHOs and the HSE Typically Ask</h2>
<p>You will also learn how to prepare for an EHO or HSE inspection specifically. Inspectors vary in style but converge on the same core questions. Prepare confident, documented answers for each:</p>

<ol>
<li>"Show me your sharps containers" — correct colours, assembled, labelled, below fill line, not on the floor</li>
<li>"Where do you store sealed containers?" — lockable, away from patient and public access</li>
<li>"Who collects your waste, how often, and is the carrier registered?" — matching your actual volume</li>
<li>"Show me your consignment notes" — three years, chronological, complete</li>
<li>"Show me your sharps risk assessment" — current, signed, podiatry-specific, including the rotary drill and burr assessment</li>
<li>"Show me your training records" — every sharps handler, dated, covering the recapping prohibition</li>
<li>"Tell me what happens when someone has a needlestick injury" — the sequence, delivered fluently by whoever is asked, not just the owner</li>
</ol>

<h3>The Mock Inspection Checklist</h3>
<p>Run this once a quarter; involve a second person playing the inspector:</p>
<table>
<thead>
<tr><th>Area</th><th>Check</th></tr>
</thead>
<tbody>
<tr><td>Treatment rooms</td><td>Containers correct colour, position, closure; no sharps on couches or trolleys</td></tr>
<tr><td>Nail surgery setup</td><td>Orange and yellow containers both present; LA route understood by all</td></tr>
<tr><td>Drilling area</td><td>LEV working; PPE available; burr decontamination records current</td></tr>
<tr><td>Storage</td><td>Sealed containers locked away; no public access route</td></tr>
<tr><td>Documentation</td><td>All eight file sections present and current; five-minute test passes</td></tr>
<tr><td>People</td><td>Any staff member can answer the needlestick question and describe the reporting route</td></tr>
<tr><td>Domiciliary kits</td><td>Transport container present, closure engaged, kit sweep routine documented</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Most Common Podiatry Compliance Failures</h3>
<ol>
<li>Missing or stale documentation — the practice handles sharps well but cannot prove it</li>
<li>No documented rotary drill and burr risk assessment despite drilling every week</li>
<li>LA needles in the orange container — a colour-code failure specific to nail surgery</li>
<li>Containers above the fill line or past the three-month limit</li>
<li>Domiciliary kits without a transport-approved container or a sweep routine</li>
</ol>
</div>

<h3>Presenting Your Documentation</h3>
<ul>
<li>Hand over the file promptly and completely — hesitancy reads as concealment</li>
<li>Walk the inspector through the file in the order of their questions</li>
<li>Volunteer your action plan: showing what you are improving demonstrates a living system</li>
<li>Record any verbal advice and the actions you take — informal advice acted upon is the best possible inspection outcome trajectory</li>
</ul>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You can now run a monthly sharps audit, maintain a single coherent documentation file, feed findings into improvement, and face an inspection with a mock-inspected practice. Module 10 brings the course together for the final assessment.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Sharps Safety Competence',
   'Revision: The Ten-Module System in One Page', 20, 1,
'<h2>The System, Reviewed</h2>
<p>Before the final assessment, revisit the core principle from each module. Read the list twice; the second pass, check each item against your own practice and note anything incomplete.</p>

<table>
<thead>
<tr><th>Module</th><th>Core Principle</th></tr>
</thead>
<tbody>
<tr><td>1. Legal framework</td><td>You are a waste producer under EPA 1990 s.34; the Sharps Regulations 2013 require point-of-use bins, no recapping, training, and documented follow-up; the PRFHC expects contracted clinical waste services</td></tr>
<tr><td>2. Sharps hazards</td><td>Blades, hollow-bore LA needles, nippers, percussive instruments, and rotary burrs each carry distinct hazards; hazards vary by setting — clinic, domiciliary, care home, nail surgery</td></tr>
<tr><td>3. Containers</td><td>UN 3291 / BS7320 / BS EN ISO 23907 compliance; orange default, yellow for medicine contact; label on assembly; three-quarters fill line; three-month maximum use</td></tr>
<tr><td>4. Point of use</td><td>Dispose at the chair; no recapping; no cross-room carrying; rehearsed drills for dropped sharps and knocked containers; the mobile system mirrors the clinic</td></tr>
<tr><td>5. Rotary burrs</td><td>Mandatory risk assessment for rotating drills and burrs; LEV recommended; single-use where decontamination cannot be assured; debris is clinical waste</td></tr>
<tr><td>6. Needlestick protocol</td><td>Bleed gently under running water, wash two minutes without scrubbing, do not suck, dry and cover; seek urgent medical advice; document; RIDDOR if BBV-contaminated</td></tr>
<tr><td>7. Risk assessment</td><td>Identify hazards and who is at risk; evaluate; apply the hierarchy of controls; record, review, and keep a live action plan</td></tr>
<tr><td>8. Training and culture</td><td>Statutory training for all exposed staff; competency checked by observation; leadership by example makes correct disposal the visible norm</td></tr>
<tr><td>9. Audit and inspection</td><td>Monthly audit; one coherent documentation file; mock inspection quarterly; the five-minute test</td></tr>
<tr><td>10. Assessment</td><td>Apply the whole system to real podiatry scenarios</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>How the Final Assessment Works</h3>
<p>The final assessment is a <strong>scenario-based quiz</strong> testing your ability to apply sharps safety protocols to real podiatry situations. You will be presented with scenarios drawn from practice — a dropped scalpel blade, a needlestick injury, a rotary burr risk assessment, a container overfill, an inspection — and asked to make the correct decisions.</p>
</div>

<h3>Revision Checklist</h3>
<ol>
<li>Can you state the immediate needlestick first aid sequence from memory?</li>
<li>Can you assign every instrument in your inventory to the correct container colour?</li>
<li>Can you name the two mandated risk assessments in the Sharps Regulations 2013?</li>
<li>Do you know your practice''s RIDDOR assessment route for a sharps injury?</li>
<li>Can you list the retirement routine for a full or three-month-old container?</li>
</ol>
<p>Any "no" answers point back to the relevant module — revisit before the assessment.</p>'),

  ('Final Assessment and Certification: Demonstrating Sharps Safety Competence',
   'Scenario Walk-Throughs Before You Begin', 15, 2,
'<h2>Five Scenarios, Five Decisions</h2>
<p>Work through each scenario and commit to an answer before reading the reasoning. These mirror the style of the final assessment.</p>

<h3>Scenario 1: The Overfilled Container</h3>
<p>During a busy week, a colleague reports that the treatment room container is packed above the fill line.</p>
<p><strong>Correct action:</strong> never press contents down or attempt to retrieve items. Close the container using the temporary closure if possible, place it in a secondary container, and arrange collection. Document the incident and review your fill-level monitoring. The failure is systemic — an oversized container or an infrequent collection — so fix the system, not just the bin.</p>

<h3>Scenario 2: The Dropped Blade on Carpet</h3>
<p>A scalpel blade drops onto a care home carpet during a domiciliary visit, with a resident in the room.</p>
<p><strong>Correct action:</strong> secure the scene first — ask the carer to move the resident away. Retrieve with forceps or the scoop-and-cardboard technique, never fingers. Place directly into your transport sharps container. Clean the area per contamination protocol where possible and record the near-miss at your base. The resident in reach is the risk that makes this a care-home-specific scenario.</p>

<h3>Scenario 3: The Burr Risk Assessment</h3>
<p>You have drilled nails for years with a desktop drill and no extraction, and no written assessment.</p>
<p><strong>Correct action:</strong> the Sharps Regulations 2013 require a documented risk assessment for rotating drills and burrs — write it before the next drilling session. Cover dust, spores, and inhaled particles; add local exhaust ventilation as the recommended engineering control; consider single-patient-use burrs where decontamination is difficult; and route drilling debris into the clinical waste stream confirmed with your waste contractor.</p>

<h3>Scenario 4: The Needlestick After a Block</h3>
<p>An assistant is injured by an LA needle from a nail surgery patient while clearing the trolley.</p>
<p><strong>Correct action:</strong> immediate first aid — bleed gently under running water, wash two minutes without scrubbing, do not suck, dry and cover with a waterproof dressing. Notify the clinic lead, seek urgent medical advice the same day, document in the accident book, run the exposure risk assessment including confidential source information, and assess RIDDOR reportability. Then fix the mechanism: the trolley was cleared before the sweep — point-of-use disposal and the assistant prompt failed together.</p>

<h3>Scenario 5: The Inspection Question</h3>
<p>An EHO asks your receptionist where the accident book is and what happens after a needlestick.</p>
<p><strong>Correct action:</strong> your training (Module 8) means any staff member can answer: the accident book location, the first aid sequence, who is notified, and that urgent medical advice is sought the same day. The inspection question you cannot script your way out of is answered by the culture you built months earlier.</p>

<div class="callout callout-warning">
<h3>If a Scenario Exposes a Gap</h3>
<p>Any scenario where your real practice would have failed is not just a quiz answer — it is an action plan item. Write it down, assign an owner, and fix it this week. That habit is the entire point of the course.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Sharps Safety Competence',
   'Your Certificate and Continuing Professional Development', 15, 3,
'<h2>Sitting the Final Assessment</h2>
<p>Complete the scenario-based quiz that follows this lesson. It draws on every module: classification and colour codes, container management, point-of-use disposal, rotary burr precautions, needlestick response, risk assessment, training, audit, and inspection readiness. Take it as you would face the situations themselves — read the scenario fully, identify the hazards, then commit to the decision.</p>

<h2>Your Certificate of Completion</h2>
<p>On successful completion, you receive your <strong>Certificate of Completion in Sharps Safety and Disposal for Podiatrists</strong>. This certificate demonstrates your competence to employers, EHOs, the HSE, insurers, and professional registers.</p>

<div class="callout callout-info">
<h3>Where the Certificate Lives</h3>
<p>File a copy of your certificate in your sharps management file — it completes the training section alongside your practice-level training records. If you are registered with a professional body, log the course in your CPD record while the details are fresh.</p>
</div>

<h3>Continuing Professional Development</h3>
<p>Sharps safety does not stand still. Stay updated with:</p>
<ul>
<li><strong>Sharps Regulations revisions</strong> — amendments to the Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 and their interpretation</li>
<li><strong>HSE guidance updates</strong> — including current RIDDOR reporting thresholds and needlestick follow-up guidance</li>
<li><strong>Waste regulation changes</strong> — Duty of Care requirements, consignment note rules, and HTM 07-01 revisions; where a change affects your waste streams, confirm the practical impact with your waste contractor</li>
<li><strong>Professional body updates</strong> — clinical governance expectations from your register, including the PRFHC clinical waste service expectation</li>
</ul>

<h3>Keeping the System Alive</h3>
<ol>
<li>Book the monthly audit and the quarterly mock inspection into next year''s calendar now</li>
<li>Diary the annual review of your sharps risk assessment and sharps policy</li>
<li>Schedule the annual refresher training and competency re-checks</li>
<li>Review your waste contract and collection frequency against your actual volume annually</li>
<li>Revisit your instrument inventory whenever you add a treatment</li>
</ol>

<h3>The One-Page Legacy</h3>
<p>If you keep one page from this course, keep the Module 10 revision table — the ten core principles. It is the checklist your practice runs on, the agenda for your monthly audit, and the syllabus for your next team training session.</p>

<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>You have completed Sharps Safety and Disposal for Podiatrists. You hold the legal framework, the hazard map, the container system, the point-of-use discipline, the rotary burr precautions, the needlestick protocol, the risk assessment method, the training plan, and the audit rhythm. Sit the final assessment, claim your certificate, and file it where an inspector — or the next version of you — can find it in five minutes.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-podiatrists'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

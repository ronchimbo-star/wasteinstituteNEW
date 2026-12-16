/*
# Populate lessons for Aesthetics Sharps course modules 7-8

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 7 and 8 of the
   "Sharps Safety and Disposal for Aesthetic Practices" course.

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
  ('Storage, Collection, and Waste Transfer Documentation',
   'Secure Storage of Sealed Containers', 20, 1,
'<h2>Storage Is a Legal Duty</h2>
<p>Once a sharps container is sealed, it becomes hazardous waste requiring secure storage until collection. You remain legally responsible for it while it is on your premises — including for any harm caused if a member of the public or a child accesses it.</p>

<h3>The Storage Requirements</h3>
<ul>
<li><strong>Secure, lockable area</strong> — a locked cupboard, a dedicated locked room, or a lockable external bin store</li>
<li><strong>Away from patient and public spaces</strong> — never in treatment rooms, reception, corridors with public access, or anywhere visible to clients</li>
<li><strong>Upright orientation</strong> — containers on stable surfaces, never stacked on their sides where lids can be stressed</li>
<li><strong>Hand hygiene stations recommended</strong> at storage areas</li>
<li><strong>Protection from weather</strong> if stored externally, per your contractor''s requirements</li>
</ul>

<div class="callout callout-warning">
<h3>The Reception Cupboard Is Not Secure Storage</h3>
<p>A cupboard behind reception that clients can glimpse, reach, or access when the receptionist steps away does not meet the standard. If the storage point is anywhere a client could plausibly access, it is not secure.</p>
</div>

<h3>Solutions for Small Clinics</h3>
<table>
<thead>
<tr><th>Constraint</th><th>Solution</th></tr>
</thead>
<tbody>
<tr><td>No spare room</td><td>A lockable steel cabinet in a staff-only area, fixed to the wall or floor</td></tr>
<tr><td>Treatment room only</td><td>Lockable cabinet high-mounted and out of client sightline; keys held by clinical staff only</td></tr>
<tr><td>Home-based mobile practice</td><td>Locked cabinet or box inaccessible to household members and visitors; declared as your base address with your contractor</td></tr>
<tr><td>Shared premises</td><td>Negotiate a dedicated lockable space; do not use a shared general cupboard</td></tr>
</tbody>
</table>

<h3>Keys and Access</h3>
<ul>
<li>Keys held by named clinical staff only — not left in locks, not on a shared hook</li>
<li>A log of who holds keys is proportionate for larger teams and demonstrates control</li>
<li>Cleaning staff must not need storage access; if they do, containers must be inaccessible within the storage area</li>
</ul>

<h3>Storage Duration and Volume</h3>
<p>Sealed containers should not accumulate indefinitely. Match your collection frequency to your fill rate so that at most one or two sealed containers wait at any time. Large, unsightly stockpiles signal both a scheduling problem and an inspection finding. If a sealed container waits more than a couple of collection cycles, reduce container sizes or increase collection frequency.</p>

<h3>Storage Checklist</h3>
<ol>
<li>Named, lockable location away from all client access</li>
<li>Containers upright, stable, lids intact</li>
<li>Keys held by named clinical staff</li>
<li>No more than a small number of sealed containers at any time</li>
<li>Hand hygiene available at or near the storage point</li>
<li>Location documented in your sharps policy — inspectors will ask where you store waste</li>
</ol>'),

  ('Storage, Collection, and Waste Transfer Documentation',
   'Consignment Notes and Transfer Documentation', 15, 2,
'<h2>The Paperwork Is the Proof</h2>
<p>The documentation that accompanies each collection is what proves your compliance to inspectors, insurers, and regulators. It is also the part of the system most often incomplete at aesthetic practices.</p>

<h3>What You Need</h3>
<ul>
<li><strong>Hazardous waste consignment notes</strong> — for every transfer of hazardous waste (your sharps). They track the waste from producer through collection to disposal</li>
<li><strong>Annual waste transfer note</strong> — for any non-hazardous waste streams under a recurring agreement</li>
<li><strong>Full written description of the waste</strong> on each note: correct EWC code, segregation method, quantities</li>
<li><strong>Records retained three years</strong> — the mandatory retention period for hazardous waste consignment notes</li>
</ul>

<div class="callout callout-info">
<h3>What a Good Consignment Note Shows</h3>
<p>Producer details (your clinic, address, premises code if held), waste description with EWC codes, quantity, the carrier and their registration number, the destination facility, and signatures at each handover. Check each note on the day: missing details are fixable immediately and unfixable three years later.</p>
</div>

<h3>EWC Codes for Aesthetic Waste</h3>
<table>
<thead>
<tr><th>Waste</th><th>Typical EWC Code</th></tr>
</thead>
<tbody>
<tr><td>Sharps with cytotoxic contamination (purple stream)</td><td>18 01 08* / 18 01 03* family — per contractor</td></tr>
<tr><td>Sharps with medicinal contamination (yellow stream)</td><td>18 01 03* — wastes whose collection and disposal is subject to special requirements</td></tr>
<tr><td>Non-medicinal sharps (orange stream)</td><td>18 01 03* / 18 01 04 — confirm split with contractor</td></tr>
</tbody>
</table>
<p>Your contractor completes and confirms the codes; your duty is to check the description matches what you actually produce. A note describing "offensive waste" for what is actually medicinal sharps is a failed description — the producer''s error, not the contractor''s.</p>

<h3>Checking Your Contractor''s Paperwork</h3>
<ol>
<li>Verify the carrier''s <strong>registration with the Environment Agency</strong> before the first collection — their registration number is public and checkable</li>
<li>Re-verify periodically; registrations lapse</li>
<li>Check every consignment note is complete, signed, and describes the waste truthfully</li>
<li>File notes chronologically; confirm you can retrieve any note within minutes</li>
<li>Diary the three-year retention: a note can leave your archive only after three full years</li>
</ol>

<h3>The Inspection Question</h3>
<p>"Show me your consignment notes for the last year" is a standard inspection request. The passing answer is a complete, ordered file produced in minutes. The failing answers: notes that cannot be found, notes with missing details, gaps where collections happened without paperwork, or notes retained less than three years.</p>

<h3>Right-Sizing Collections</h3>
<ul>
<li>Track fill rates for a month; schedule collections to match</li>
<li>Emergency collections cost more than scheduled ones — the data habit pays for itself</li>
<li>Never let a full container wait weeks to save a collection fee; the storage risk and inspection exposure outweigh the saving</li>
</ul>

<h3>Practical Exercise</h3>
<p>Locate every consignment note from the past twelve months. Check: complete details, correct descriptions, signatures, filed order. Gaps or missing notes from past collections are a finding to record and fix with your contractor now, not at inspection time.</p>'),

  ('Storage, Collection, and Waste Transfer Documentation',
   'Choosing and Managing Your Waste Contractor', 15, 3,
'<h2>Your Contractor Is Part of Your Compliance</h2>
<p>Your Duty of Care requires you to take reasonable steps to ensure your waste is managed correctly downstream. Choosing a competent contractor — and checking them periodically — is part of that duty.</p>

<h3>Questions Before Signing</h3>
<ol>
<li><strong>Are you registered with the Environment Agency as a waste carrier?</strong> — note the registration number and verify it publicly</li>
<li><strong>Which treatment facilities do my streams go to?</strong> — incineration for yellow and purple, per HTM 07-01</li>
<li><strong>What documentation do you provide per collection?</strong> — consignment notes for hazardous sharps, every time</li>
<li><strong>What are your container standards?</strong> — BS EN ISO 23907 compliant supply</li>
<li><strong>What happens if a load is rejected?</strong> — who bears re-classification costs, and what notice do I get?</li>
<li><strong>What is the response time for a damaged-container or urgent-collection call?</strong></li>
<li><strong>Can you support reusable container options</strong> if I want them later?</li>
</ol>

<div class="callout callout-warning">
<h3>Price Is Not the Only Variable</h3>
<p>The cheapest quote is expensive if it arrives with missing paperwork, rejected loads, or unresponsive service. Documentation completeness and reliability are compliance functions — weigh them at least equally with price.</p>
</div>

<h3>Managing the Relationship</h3>
<ul>
<li>Annual review: collection frequency vs actual fill rates; container supply; any rejected loads</li>
<li>Keep the carrier''s registration check in your yearly calendar — re-verify each year</li>
<li>Named contact for urgent issues; test the channel before you need it</li>
<li>Contract changes trigger a documentation review — new schedules mean new notes to check</li>
</ul>

<h3>Red Flags in a Contractor</h3>
<table>
<thead>
<tr><th>Red Flag</th><th>Why It Matters</th></tr>
</thead>
<tbody>
<tr><td>Reluctant to share registration number or facility details</td><td>Your Duty of Care requires you to know both</td></tr>
<tr><td>Paperwork arrives late, incomplete, or "summarised"</td><td>Consignment notes are legal records, not invoices</td></tr>
<tr><td>Suggests downgrading streams to save money</td><td>Misdescription is the producer''s legal liability</td></tr>
<tr><td>No process for damaged containers or rejected loads</td><td>You inherit the risk with no route out</td></tr>
</tbody>
</table>

<h3>Documentation Organisation for Instant Access</h3>
<p>Build a single file — physical folder or digital archive — ordered by date, containing: contract, carrier registration evidence, all consignment notes, annual waste transfer notes, and your collection schedule. Label it clearly. Inspectors judge compliance partly by how quickly documents appear; a five-second retrieval is worth more than any binder colour.</p>

<h3>Practical Exercise</h3>
<p>Write down your contractor''s registration number and verify it today via the public register. If you cannot find the number or the registration does not check out, treat that as your highest-priority action from this module.</p>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>Storage, consignment notes, and contractor management are now in place — the paper trail that turns daily good practice into provable compliance. Module 8 addresses the human system: training your team.</p>
</div>'),

  ('Training Your Team and Building a Sharps Safety Culture',
   'Structuring Effective Sharps Training', 20, 1,
'<h2>The Legal Requirement</h2>
<p>The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 require training for all staff who may be exposed to sharps — including those who never inject. Receptionists may dispose of packaging; cleaning staff handle waste bags. If any of them gets it wrong, the practice is non-compliant, regardless of who made the mistake.</p>

<h3>The Training Session That Works</h3>
<p>Short, memorable, and practical beats long and theoretical. Structure a session of roughly thirty minutes:</p>
<table>
<thead>
<tr><th>Segment</th><th>Content</th><th>Method</th></tr>
</thead>
<tbody>
<tr><td>The colour code</td><td>Purple = cytotoxic (toxin), yellow = medicinal, orange = blood-only</td><td>Visual: actual containers, the quick-reference poster</td></tr>
<tr><td>Point-of-use disposal</td><td>Skin to bin, no travel, no recapping — ever</td><td>Demonstration at the actual trolley position</td></tr>
<tr><td>Needlestick first aid</td><td>Bleed, wash two minutes, no sucking, cover, seek advice</td><td>Walk-through at the sink; hand out the printed steps</td></tr>
<tr><td>Reporting</td><td>Accident book, near-misses welcomed, RIDDOR basics</td><td>Show the accident book; tell a near-miss story</td></tr>
<tr><td>Container checks</td><td>Fill line, temporary closure, assembly date</td><td>Hands-on with a container in the room</td></tr>
</tbody>
</table>

<h3>Training Different Roles</h3>
<ul>
<li><strong>Injectors:</strong> full curriculum including stream classification and preparation-stage disposal</li>
<li><strong>Assistants and nurses:</strong> stream classification, room setup, cross-client reset</li>
<li><strong>Reception:</strong> never handle waste bags if a needle is suspected; report findings; know the first-aid basics</li>
<li><strong>Cleaning staff:</strong> if you find a needle, do not touch it — report it; the clinic lead retrieves it with tools</li>
</ul>

<div class="callout callout-info">
<h3>The Downloadable Template</h3>
<p>Use this module''s table as your session plan and keep a one-page quick-reference guide displayed in the treatment room. Record for each attendee: name, date, topics covered, and trainer. That record is what the inspector sees — and what Module 7''s legal file requires.</p>
</div>

<h3>Checking Understanding</h3>
<p>Training that ends at delivery is incomplete. Verify:</p>
<ul>
<li><strong>Ask:</strong> "Walk me through what you''d do right after a needlestick" — hear the first-aid sequence unprompted</li>
<li><strong>Observe:</strong> watch disposal during a real appointment; note pauses, surface rests, or recapping motions</li>
<li><strong>Quiz lightly:</strong> three items, three streams, thirty seconds — monthly, informally</li>
<li><strong>Audit documentation:</strong> can the team locate the accident book and quick-reference poster without prompting?</li>
</ul>

<h3>Frequency</h3>
<ul>
<li><strong>Induction:</strong> before a new team member''s first shift, not "in the next few weeks"</li>
<li><strong>Annual refresher:</strong> for everyone, logged</li>
<li><strong>Event-driven:</strong> after any near-miss or injury, and whenever a new product or stream enters the practice</li>
</ul>

<h3>Practical Exercise</h3>
<p>Book your next team training now, using the table above as the agenda. If you work alone, complete the walk-through yourself — solo practitioners benefit equally from rehearsing the needlestick sequence and observing their own disposal habits on video.</p>'),

  ('Training Your Team and Building a Sharps Safety Culture',
   'Building a Culture Where Safety Is Normal', 15, 2,
'<h2>Beyond Formal Training</h2>
<p>Compliant behaviour on inspection day is easy. Compliant behaviour every Tuesday afternoon when you are running late is the actual goal — and that comes from culture, not paperwork.</p>

<h3>Leadership by Example</h3>
<p>Culture follows what leaders do, not what they say:</p>
<ul>
<li>The clinic owner visibly uses the correct container, every time, without exception — including the rushed moments</li>
<li>The manager checks fill levels as part of the day, not as a chore delegated downward</li>
<li>The senior injector corrects a colleague who leaves a needle on a trolley — in the moment, without embarrassment</li>
</ul>

<div class="callout callout-warning">
<h3>The One Exception That Undoes Training</h3>
<p>If the team sees the practice owner recap a needle "just this once" because the day was busy, every training hour is discounted. Consistency at the top is the entire price of culture.</p>
</div>

<h3>Positive Reinforcement</h3>
<ul>
<li>Thank people when they report problems — the reporter is doing your safety system''s work</li>
<li>Share near-misses and their fixes in team huddles; celebrate the catch, never shame the cause</li>
<li>When someone spots a fill-line breach or a misclassified item, name the save out loud</li>
</ul>

<h3>Making Safety Normal</h3>
<p>Sharps safety should be a normal, expected part of every working day — not a topic that only comes up during inspections:</p>
<ul>
<li>Container checks built into room reset, like couch roll — not a separate "safety task"</li>
<li>The quick-reference poster as much a fixture as the mirror and the gloves</li>
<li>Stream talk in normal clinical language: "purple''s full, swap it before the next toxin" — not formal announcements, just work</li>
</ul>

<h3>Correcting Without Blame</h3>
<p>When someone gets it wrong:</p>
<ol>
<li>Fix the immediate risk (the needle, the container, the stream)</li>
<li>Ask what made the error easy — position? timing? ambiguity?</li>
<li>Fix the system that invited the error</li>
<li>Close the loop with the team so the fix is visible</li>
</ol>
<p>Blame teaches people to hide mistakes. Hidden mistakes are the ones that eventually injure someone.</p>

<h3>Signs Your Culture Is Working</h3>
<ul>
<li>Near-misses get reported without prompting — and get fixed</li>
<li>New staff ask questions about streams rather than guessing</li>
<li>Fill-line breaches are caught by whoever sees them, not just the manager</li>
<li>The temporary closure engages automatically at room reset</li>
</ul>

<h3>Practical Exercise</h3>
<p>At your next team huddle, tell one near-miss story and its fix — even a small one. If you cannot remember a near-miss, that itself is the agenda item: either reporting is not happening, or the team is not noticing. Both are fixable, and this module is the fix.</p>'),

  ('Training Your Team and Building a Sharps Safety Culture',
   'Competency, Records, and the Annual Cycle', 15, 3,
'<h2>Competency Is Demonstrated, Not Assumed</h2>
<p>A signed training sheet records attendance; competency is demonstrated behaviour. Build a simple annual cycle that proves both.</p>

<h3>The Competency Check</h3>
<p>For each sharps handler, once a year (and at induction), observe and confirm:</p>
<ol>
<li><strong>Disposal:</strong> point-of-use disposal, correct stream, no recapping, no surface rests</li>
<li><strong>Container management:</strong> fill-line recognition, temporary closure, correct labelling at changeover</li>
<li><strong>Incident response:</strong> recites and demonstrates the needlestick first-aid sequence</li>
<li><strong>Documentation:</strong> completes an accident book entry correctly; can locate consignment notes</li>
<li><strong>Stream knowledge:</strong> classifies ten common items correctly using the quick-reference</li>
</ol>
<p>Record each check: name, date, observer, result, and any follow-up actions. A gap found at a competency check is a training need — caught now, not at an incident.</p>

<h3>The Records That Matter</h3>
<table>
<thead>
<tr><th>Record</th><th>For Whom</th><th>Inspector Tests</th></tr>
</thead>
<tbody>
<tr><td>Training record per person</td><td>All staff including non-clinical</td><td>Dated, topics listed, signed</td></tr>
<tr><td>Competency check per person</td><td>All sharps handlers</td><td>Annual, observed, actions closed</td></tr>
<tr><td>Team huddle notes</td><td>Whole team</td><td>Near-misses discussed and fixed</td></tr>
<tr><td>Policy acknowledgment</td><td>Whole team</td><td>Everyone has read the current policy</td></tr>
</tbody>
</table>

<h3>The Annual Cycle</h3>
<ol>
<li><strong>Quarter 1:</strong> full team training refresher + policy review and re-acknowledgment</li>
<li><strong>Quarter 2:</strong> competency checks for all handlers</li>
<li><strong>Quarter 3:</strong> drill the needlestick protocol end-to-end with the team</li>
<li><strong>Quarter 4:</strong> audit the year: training records, incidents, near-misses, and set next year''s fixes</li>
</ol>

<div class="callout callout-info">
<h3>Linking to Your Legal File</h3>
<p>Every record above files into the Module 7 legal file structure. Training records are among the first documents an inspector requests — a complete, dated set answers the question before it is asked.</p>
</div>

<h3>Solo Practitioners</h3>
<p>If you work alone, run the same cycle with yourself as both trainer and trainee, and use an external check periodically — a peer review, a course assessment, or your waste contractor''s audit support. Self-assessment without external reference drifts; a yearly external check keeps it honest.</p>

<h3>Practical Exercise</h3>
<p>Open your calendar now and schedule the four quarterly events for the coming year. Culture is infrastructure: it exists when it is scheduled, staffed, and recorded — not when it is intended.</p>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Training structured, culture designed, and the annual cycle diarised. Module 9 turns to the internal audit — the system that monitors all of it.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-aesthetic-practices'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

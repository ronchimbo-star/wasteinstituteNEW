/*
# Populate lessons for Single-Use Equipment Safety (Tattoo & Piercing) modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 (common
   mistakes and real-world scenarios) and 10 (team training and safety culture) of
   the "Single-Use Equipment Safety for Tattoo & Piercing" course.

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
  ('Common Mistakes and How to Avoid Them: Real-World Scenarios',
   'The Top Ten Disposal Mistakes', 20, 1,
'<h2>Where Studios Actually Fail</h2>
<p>Compliance failures in tattoo studios cluster into a small, predictable set. None of them come from missing intelligence — they come from habit under pressure. Knowing the list is the first defence; drilling the scenarios in Lessons 2 and 3 is the second.</p>

<h3>The Top Ten</h3>
<table>
<thead>
<tr><th>#</th><th>Mistake</th><th>Type of Failure</th><th>Primary Risk</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Non-contaminated packaging in clinical bags</td><td>Over-segregation</td><td>Cost; signals weak understanding to inspectors</td></tr>
<tr><td>2</td><td>Contaminated gloves in general waste</td><td>Under-segregation</td><td>Exposure downstream; Duty of Care breach</td></tr>
<tr><td>3</td><td>Ink caps in general waste</td><td>Under-segregation</td><td>Clinical material in the public waste chain</td></tr>
<tr><td>4</td><td>Needles left on workstations or trays</td><td>Sharps handling</td><td>Needlestick to self, colleague, or cleaner</td></tr>
<tr><td>5</td><td>Overfilled sharps containers</td><td>Sharps handling</td><td>Needlestick at the aperture</td></tr>
<tr><td>6</td><td>Unlabelled clinical waste bags</td><td>Documentation</td><td>Enforcement finding; traceability loss</td></tr>
<tr><td>7</td><td>Waste stored in client-accessible areas</td><td>Storage</td><td>Public exposure; licensing risk</td></tr>
<tr><td>8</td><td>No training for new staff</td><td>Systemic</td><td>Every other mistake, repeated forever</td></tr>
<tr><td>9</td><td>No auditing</td><td>Systemic</td><td>Drift invisible until inspection or injury</td></tr>
<tr><td>10</td><td>Waste left in open receptacles overnight</td><td>Storage</td><td>Access, spillage, and pest attraction</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Read the Pattern</h3>
<p>Six of the ten are single-moment behavioural slips (4, 5, 2, 3, 6, 10), and four are structural (1, 7, 8, 9). Behavioural slips are fixed by layout and drills — the container position, the open bag holder, the clean-side setup. Structural failures are fixed by management routines — the rota, the audit, the training session. A studio needs both kinds of fix; training alone does not survive a busy Saturday.</p>
</div>

<h3>Why Good Artists Make Bad Bins</h3>
<ul>
<li><strong>Pressure:</strong> back-to-back sessions compress the between-client window, and disposal steps compress with it</li>
<li><strong>Distance:</strong> the wrong bin is closer than the right bin, and fatigue removes the correction</li>
<li><strong>Ambiguity:</strong> borderline items with no contractor answer become whichever bin is open</li>
<li><strong>Nobody is watching:</strong> the absence of checks converts a one-off slip into a habit</li>
</ul>
<p>Every drill in this module targets one of those four causes — because the cause, not the item, is what you must prevent.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Scenarios',
   'Scenario Drills: What Went Wrong and What Should Have Happened', 15, 2,
'<h2>Four Real-World Scenarios</h2>
<p>Work through each scenario twice: first decide what went wrong, then design the prevention. The prevention is almost always layout, rota, or written rules — not a warning to try harder.</p>

<h3>Scenario 1: The Busy Saturday</h3>
<p>Three artists, back-to-back bookings. At 4pm the shared clinical bag is full; an artist balances a used glove on the rim rather than replacing the bag. A client''s child in the waiting area brushes past the open station door; the glove falls inside the treatment space.</p>
<p><strong>What went wrong:</strong> no bag-change trigger between clients; no door policy on a busy day; waste accessible to the public.</p>
<p><strong>Prevention:</strong> replace the bag whenever it passes half-full as part of the turnover routine; keep treatment-room doors closed whenever a session is running; stock spare bags on every clean shelf so replacement is a ten-second action.</p>

<h3>Scenario 2: The New Apprentice</h3>
<p>A first-week apprentice, keen and quick, cleans down after a session and throws the used wipes and gloves into the general bin — the bin their last job used for everything. Nobody notices for a week.</p>
<p><strong>What went wrong:</strong> no day-one orientation on streams; no observed first turnover; no weekly bag check running.</p>
<p><strong>Prevention:</strong> every new starter gets the station orientation and waste map before their first clean-down; their first three turnovers are observed; the weekly bag check runs from week one, so a miss surfaces within days, not months.</p>

<h3>Scenario 3: The Guest Artist</h3>
<p>A guest artist works a Friday. Their recapping habit is unnoticed; their wrappers go into the clinical bag out of excess caution. Saturday''s weekly sort-check finds clean wrappers in clinical waste and — worse — a needle lying on the guest''s trolley edge.</p>
<p><strong>What went wrong:</strong> no orientation contract; no first-turnover observation; recapping risk imported into the studio.</p>
<p><strong>Prevention:</strong> the five-minute orientation and signed waste sheet (Module 7) for every guest; host observes the first turnover; the studio''s no-recapping and sharps-at-the-point-of-use rules are stated as non-negotiable house rules.</p>

<h3>Scenario 4: The Heavy Bleeder</h3>
<p>Mid-session, a client bleeds more than expected. Paper towels pile up; the artist''s gloves are soaked; the tray is spattered. Afterward, the artist clears up fast and puts the soaked towels in the general bin — the clinical bag is across the room behind a stool.</p>
<p><strong>What went wrong:</strong> the layout failed at the moment of highest volume; the artist resorted to the nearest bin under load.</p>
<p><strong>Prevention:</strong> clinical bag within arm''s reach on the contaminated side (Module 7 positioning); heavier-bleed sessions anticipated by staging spare towels and a second bag on the holder before starting; a spill protocol so clean-up is a sequence, not an improvisation.</p>

<div class="callout callout-warning">
<h3>The Common Thread</h3>
<p>In all four scenarios the artist knew the rules. Every failure traces to a system gap: a missing trigger, an unobserved start, an unbriefed guest, an out-of-reach container. When you review your own studio''s mistakes, chase the system gap — the behaviour will follow the fix.</p>
</div>

<h3>The When-in-Doubt Framework</h3>
<ol>
<li><strong>Is it a sharp?</strong> Yes → sharps container.</li>
<li><strong>Contaminated with blood, fluid, or ink?</strong> No → general waste.</li>
<li><strong>Contacted a medicine or pharmaceutical?</strong> Yes → yellow stream (purple for cytotoxic) per your contractor.</li>
<li><strong>Still unsure?</strong> → clinical stream now, contractor confirmation before the next collection, and the item raised at the next huddle.</li>
</ol>
<p>Every drill and every real event in your studio should resolve back to these four questions. When staff can recite them under pressure, ambiguous items stop becoming coin-flips.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Scenarios',
   'The Self-Audit Checklist: Finding Your Own Failures First', 15, 3,
'<h2>Audit Yourself Before Someone Else Does</h2>
<p>The most valuable audit is the one you run before an officer, an insurer, or an injury does. This checklist consolidates Modules 2 through 8 into one page. Run it monthly, in full, with findings dated and corrected on the record.</p>

<h3>Studio Segregation Self-Audit</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th><th>Pass / Fail</th></tr>
</thead>
<tbody>
<tr><td>Sharps containers</td><td>Correct colour, standard-compliant, positioned at point of use, dated at assembly, below fill lines</td><td></td></tr>
<tr><td>No recapping</td><td>Observed practice across at least one live session</td><td></td></tr>
<tr><td>Clinical bags</td><td>Held open in rigid holders, under three-quarters, labelled with studio name and hazard marking</td><td></td></tr>
<tr><td>Ink caps</td><td>None in general waste at the weekly sort-check</td><td></td></tr>
<tr><td>Clean packaging</td><td>None in clinical bags at the weekly sort-check</td><td></td></tr>
<tr><td>Bin separation</td><td>Clinical and general physically separated at every station</td><td></td></tr>
<tr><td>Storage</td><td>Locked, signage intact, sharps above floor, cleanable surfaces</td><td></td></tr>
<tr><td>Transfer notes</td><td>Complete, retained per rules, retrievable in five minutes</td><td></td></tr>
<tr><td>Carrier registration</td><td>Verified current</td><td></td></tr>
<tr><td>Borderline answers</td><td>Contractor confirmations in writing, displayed</td><td></td></tr>
<tr><td>Daily checks</td><td>Opening/closing checks initialed for the past month</td><td></td></tr>
<tr><td>Training records</td><td>Every current staff member oriented and recorded</td><td></td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Scoring the Audit</h3>
<p>Any failed row gets three entries: the finding, the fix, and the fix-by date. A finding without a date is a wish. Re-audit the failed rows at the next monthly cycle — twice-clean rows can drop to quarterly attention, which keeps the audit fast as your system matures.</p>
</div>

<h3>Photograph Before and After</h3>
<p>For each finding, photograph the failure and the fix. The pair becomes training material in Module 10 — real evidence from your own studio teaches better than any stock image, and it demonstrates to an inspector that your studio finds and corrects its own problems.</p>

<h3>Practical Exercise</h3>
<p>Run the full self-audit this week. Expect three to five findings in a typical first pass — that is normal and is precisely why the audit exists. Fix every finding with a dated entry, file the sheet, and schedule the next one. You are now ready for Module 10, which turns everything you have built into training and culture that survives staff turnover.</p>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You know the ten failures, the four causes behind them, the scenario drills that prevent them, and the self-audit that finds your own gaps first. Module 10 closes the course with the human system: training, competency checks, and a culture where correct disposal is simply how the studio works.</p>
</div>'),

  ('Training Your Team and Building a Single-Use Safety Culture',
   'The Training Session: Structure, Template, and Learning Styles', 20, 1,
'<h2>Thirty Minutes, Once, Then Reinforced</h2>
<p>A workable studio training session is thirty minutes, not a day. It happens at induction for every new starter — artists, apprentices, receptionists who touch treatment waste, and anyone who cleans the studio — and it is refreshed annually. The structure below covers everything this course has built, in the order a newcomer needs it.</p>

<h3>Session Template (30 Minutes)</h3>
<table>
<thead>
<tr><th>Minutes</th><th>Segment</th><th>Content</th></tr>
</thead>
<tbody>
<tr><td>0–5</td><td>Why it matters</td><td>One used needle, one labelled bag, one traced general bag: the three real consequences — injury, infection, enforcement</td></tr>
<tr><td>5–12</td><td>The four streams</td><td>Sharps, clinical, offensive, general — with the studio''s own waste map as the handout</td></tr>
<tr><td>12–18</td><td>The decision rules</td><td>Is it a sharp? / Did it contact blood or ink? / Medicine contact? / When in doubt — clinical, then confirm</td></tr>
<tr><td>18–24</td><td>Station walk-through</td><td>Hands on the actual containers: sharps aperture and fill line, bag holder, general bin separation, clean shelf</td></tr>
<tr><td>24–30</td><td>Incident basics</td><td>Needlestick first aid steps, who to tell, the accident book; spill basics; where the written protocol lives</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Match the Learning Style</h3>
<p><strong>Visual:</strong> colour-coded charts and the studio''s own bin photos on the wall. <strong>Hands-on:</strong> the item-sort exercise — a tray of mixed items, four labelled containers, the trainee sorts every item aloud. <strong>Scenario:</strong> "the wipe used on the skin before the needle — which bin?" discussed out loud. Every segment has one visual, one hands-on, and one scenario element; a thirty-minute session that only talks holds nobody.</p>
</div>

<h3>Who Must Be Trained</h3>
<ul>
<li>Every artist and apprentice — before their first unsupervised session</li>
<li>Piercers and any guest artists — orientation plus first-turnover observation</li>
<li>Reception and front-of-house — because they handle binned PPE at the desk and receive client questions</li>
<li>Cleaners and anyone handling studio refuse — they are the people most exposed to a mis-sorted bag</li>
</ul>

<h3>Records</h3>
<p>Every session is logged: name, date, topics, and the trainer''s initials. Records live in the waste policy file and surface at inspection as the answer to "how do you know your team knows?" — the question that sinks studios that trained everyone informally and wrote down none of it.</p>'),

  ('Training Your Team and Building a Single-Use Safety Culture',
   'Checking Competency and Correcting Drift', 15, 2,
'<h2>Training Ends; Competency Begins</h2>
<p>A signed training record proves attendance, not competence. Competency is demonstrated behaviour, checked on a schedule. Three checks cover it:</p>

<h3>1. The Sort Test</h3>
<p>Pick eight items from the studio''s real bins — two sharps, four clinical, two general, ideally including one borderline item with a documented contractor answer. The trainee sorts them aloud into the correct containers. Pass: eight for eight with reasons stated. Any miss: re-train that stream and re-test with different items.</p>

<h3>2. The Observed Turnover</h3>
<p>Watch one complete between-client reset without intervening. Score against the sequence: gloves off to clinical, wrap and barriers peeled not snapped, caps gathered to clinical, trolley disinfected, fresh barriers applied, bag replaced if past half. Two clean observed turnovers equal competency for that station; log the date and observer.</p>

<h3>3. The Documentation Check</h3>
<p>Ask the trainee to find: the last transfer note, the studio''s waste map, and the written needlestick protocol. Time it. Under five minutes for all three is the standard — the same five-minute test the file itself must pass.</p>

<div class="callout callout-warning">
<h3>Correcting Without Humiliation</h3>
<p>When you see a mis-sort or a habit slip, correct it in the moment, privately where possible, and name the rule — not the person. "Wrappers go in the general bin — that''s the clean-side rule" beats "you did it wrong" every time. Studios where corrections feel like punishment train their staff to hide mistakes, and hidden mistakes are the ones that become contamination and injuries.</p>
</div>

<h3>The Positive Feedback Loop</h3>
<ul>
<li>Notice correct behaviour aloud — "good catch locking that container" does more than any poster</li>
<li>Publish the weekly sort-check results on the staff wall, celebrating zero-finding weeks</li>
<li>Let competent staff run segments of the next training session — teaching a rule is the fastest way to own it</li>
</ul>

<h3>Worked Example: The Drifting Station</h3>
<p>A station''s sharps container has migrated two metres from the needle drop over three weeks. Nobody moved it deliberately — each turnover nudged it. The monthly audit catches it, the fix is a wall bracket, and the drift story is told at the next huddle. Total cost: one bracket and five minutes. The alternative ending is a needlestick from a deposit fumble at the new, worse distance — audits exist to buy the first ending.</p>'),

  ('Training Your Team and Building a Single-Use Safety Culture',
   'Culture: Making Correct Disposal the Default', 15, 3,
'<h2>Culture Is What Happens When Nobody Is Checking</h2>
<p>Rules, layout, and audits produce compliance while they are fresh. Culture is the system running itself — the senior artist who corrects a colleague without being asked, the owner whose own bins are exemplary, the apprentice who questions an ambiguous item because questioning is normal here. Culture is built deliberately, and it is the difference between a studio that passes inspections and one that merely survives them.</p>

<h3>The Four Culture Levers</h3>
<table>
<thead>
<tr><th>Lever</th><th>What It Looks Like</th><th>Who Owns It</th></tr>
</thead>
<tbody>
<tr><td>Leadership by example</td><td>The owner and senior artists visibly use the right container, every time — including when tired and busy</td><td>Owner / senior artists</td></tr>
<tr><td>Visible routines</td><td>Daily checks initialed on the wall; sort-check results published; audits photographed and shared</td><td>Studio manager</td></tr>
<tr><td>Peer correction as normal</td><td>Any artist may correct any artist, rule-not-person framing, no defensiveness tolerated</td><td>Everyone</td></tr>
<tr><td>Questioning welcomed</td><td>Borderline items go to the huddle list; contractor answers come back in writing</td><td>Owner / manager</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Huddle List</h3>
<p>Keep a small list by the bins titled "unsure this week". Any item that hesitated goes on it. At the weekly huddle, resolve each: decision made, contractor confirmation requested if needed, waste map updated. Two things happen: ambiguity drains out of the studio, and staff learn that "I asked" is a status symbol — the single strongest cultural signal a waste system can send.</p>
</div>

<h3>Making It Normal, Not Special</h3>
<p>The goal is that correct disposal attracts no attention at all — it is simply what hands do. That means: induction covers waste before the first needle opens; training records sit next to the autoclave log, not in a drawer; the waste map is updated the day a new service lands; and the annual refresher is booked like any other appointment. When waste tasks share the same status as machine setup, the culture is real.</p>

<h3>Your Certification and What Comes Next</h3>
<p>This module completes the course. You have built: a full waste map; a sharps system with positioning and fill-line discipline; correct handling of ink, barriers, and consumables; a clean-side setup that keeps packaging out of the clinical stream; workstation layouts for fixed, shared, and mobile work; labelled, stored, and documented collections; a scenario-tested defence against the ten classic failures; and now a training and culture system that holds it all together after staff changes and busy seasons.</p>
<p>On successful completion of the final assessment, you receive your Certificate of Completion in Single-Use Equipment Safety for Tattoo & Piercing — suitable for display in your studio and for your local authority registration file. Keep your waste policy file growing: the studio that audits itself never gets surprised.</p>

<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>You can now train any new starter in thirty minutes, verify competency with three checks, correct drift without humiliation, and build the culture that keeps every other module alive. The course is complete — your studio now has the full system, from the needle drop to the collection vehicle and back into daily habit.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'single-use-equipment-safety-needles-inks-barriers'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

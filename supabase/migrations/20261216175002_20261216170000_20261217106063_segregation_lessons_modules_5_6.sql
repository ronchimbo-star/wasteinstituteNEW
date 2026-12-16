/*
# Populate lessons for Practical Waste Segregation course, modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
   the "Practical Waste Segregation and Staff Training" course — waste station
   setup and train-the-trainer — following the established lesson HTML conventions
   (h2/h3/h4, tables, ul/ol, callout-info / callout-warning / callout-danger).
   Final lessons end with a 'Module N Complete' callout-info.

2. Changes
   - `lessons`: 6 rows inserted (durations 20/15/15 minutes), referenced by module
     title via the course slug.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Waste Station Setup: Practical Layout for Every Setting',
   'What Every Waste Station Needs', 20, 1,
'<h2>Design So That Correct Is Easy</h2>
<p>A compliant waste system is more than a bin in the corner. It requires the right containers in the right places, at every point of use, so that correct disposal is the <strong>easiest</strong> option for every staff member. People default to the nearest bin — so the design task is to make the nearest bin the right bin.</p>

<div class="callout callout-info">
<h3>The Standard Station</h3>
<p>Most points of waste production in a healthcare setting need four things:</p>
<ul>
<li>A <strong>sharps container</strong> (if sharps are used in that area) — correct lid colour for the sharps used there</li>
<li>A <strong>clinical waste bag</strong> for contaminated infectious items (yellow or orange as your streams require)</li>
<li>An <strong>offensive waste bag</strong> (tiger-stripe) for non-infectious contaminated soft waste</li>
<li>A <strong>general waste bin</strong> for non-contaminated packaging and wrappers</li>
</ul>
<p>Where a station lacks a stream (for example, no offensive bag next to the yellow bag), waste merges by default — and one wrong item reclassifies the whole bag.</p>
</div>

<h3>Positioning Rules</h3>
<table>
<thead>
<tr><th>Item</th><th>Rule</th></tr>
</thead>
<tbody>
<tr><td>Sharps container</td><td>Within arm''s reach of the point of use; stable; at a safe working height; never on the floor at any time; temporary closure engaged between uses</td></tr>
<tr><td>Clinical waste bag</td><td>In a foot-operated pedal bin with a liner; kept upright and secure; never overfilled past three-quarters</td></tr>
<tr><td>Offensive waste bag</td><td>Same pedal-bin arrangement, directly adjacent to the clinical waste bag so the choice is visible</td></tr>
<tr><td>General waste bin</td><td>Accessible but clearly separate from clinical waste to avoid cross-contamination</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Floor Rule</h3>
<p>Sharps containers on the floor are a triple hazard: kicked over, reached into by children, and invisible to the person walking past with a used needle. If you see a container on the floor anywhere in your organisation, that is an immediate fix — no discussion needed.</p>
</div>

<h3>Waste Stations in Different Settings</h3>
<h4>Treatment room (GP, podiatry, aesthetics)</h4>
<p>Sharps container wall-mounted or on the trolley at couch height; yellow/orange pedal bin and tiger-stripe pedal bin side by side at the room''s waste corner; small general bin for packaging.</p>
<h4>Care home bedroom</h4>
<p>Where care happens in the room, a compact station: wall bracket sharps container if injections or lancets are used, a tiger-stripe bag holder for pads and PPE, and clinical waste bags available from the trolley when infection status requires them. Communal bathrooms need their own sanitary waste provision.</p>
<h4>Dental surgery</h4>
<p>Sharps container behind the chair at arm''s reach — but positioned so the needle travels directly from the patient''s mouth into the aperture without the operator changing grip; amalgam separator container at the chair or in the dedicated area; pedal bins for clinical and offensive streams.</p>
<h4>Mobile practice (domiciliary visits, home visits)</h4>
<p>A portable kit: lockable portable sharps container, rigid leak-proof bags or containers for each stream used, and a plan for returning waste to your premises for storage and collection — never leave healthcare waste in a client''s home bin without express permission (Module 12 covers the formal consent requirements).</p>

<h3>The Design Walkthrough</h3>
<p>Stand where the waste is produced, hold an imaginary used item in your hand, and ask: <strong>without moving my feet, can I dispose of this correctly?</strong> If any stream is missing from arm''s reach, staff will improvise — and improvisation is where contamination and injuries begin.</p>'),

  ('Waste Station Setup: Practical Layout for Every Setting',
   'Shared Workspaces, Responsibilities, and Shift Checklists', 15, 2,
'<h2>Who Does What</h2>
<p>Shared workspaces fail in a predictable way: everyone assumes someone else is watching the bins. If multiple staff use the same room, the questions that must have named answers are: who checks the sharps container fill level? Who changes the clinical waste bag? Who ensures the station is stocked with the right containers and bags?</p>

<h3>Assigning Responsibilities</h3>
<p>Assign by role, not by hope:</p>
<ul>
<li><strong>Start-of-shift check</strong>: the first clinician or senior carer on duty confirms every container and bag is present, under the fill line, and correctly assembled</li>
<li><strong>During the shift</strong>: the person using the last of a liner or the fill line replaces it — disposal of waste you created is part of the clinical task</li>
<li><strong>End-of-shift check</strong>: the last clinician or senior carer on duty seals anything at the fill line, checks temporary closures, and flags any low stock</li>
</ul>

<div class="callout callout-info">
<h3>The Named-Person Principle</h3>
<p>"Everyone" means "no one". Each room or zone has one named accountable person per shift — written on the shift checklist, not remembered. In small practices, the accountable person may always be the same person; the principle still applies.</p>
</div>

<h3>The Daily Station Checklist</h3>
<p>Print, laminate, and clip the checklist inside the room''s waste cupboard or beside the station. Start-of-shift column and end-of-shift column:</p>
<table>
<thead>
<tr><th>Check</th><th>Start of Shift</th><th>End of Shift</th></tr>
</thead>
<tbody>
<tr><td>Sharps container present, correct lid colour, under fill line, temporary closure engaged</td><td>Yes/No</td><td>Yes/No</td></tr>
<tr><td>Clinical waste pedal bin present, lined, bag not overfilled</td><td>Yes/No</td><td>Yes/No</td></tr>
<tr><td>Tiger-stripe pedal bin present, lined, bag not overfilled</td><td>Yes/No</td><td>Yes/No</td></tr>
<tr><td>General waste bin present and separate</td><td>Yes/No</td><td>Yes/No</td></tr>
<tr><td>Colour-code chart visible and current</td><td>Yes/No</td><td>Yes/No</td></tr>
<tr><td>Spare liners and bags stocked</td><td>Yes/No</td><td>Yes/No</td></tr>
<tr><td>Any container to be sealed and dated for collection</td><td>—</td><td>Yes/No + initials</td></tr>
</tbody>
</table>

<h3>Bag Discipline</h3>
<ul>
<li>Never overfill a bag past three-quarters — overfilled bags split during carrying, and split bags are a contamination and injury event</li>
<li>Seal bags at the point of origin using the swan-neck technique (twist, loop, and secure the neck) — never transfer contents between bags</li>
<li>Label bags as required by your contractor (some require point-of-origin marking) before moving them to storage</li>
<li>Carry bags by the neck, away from the body — never cradle a clinical waste bag</li>
</ul>

<div class="callout callout-warning">
<h3>The Stocking Failure</h3>
<p>The most common station failure is not wrong behaviour — it is an empty holder. When the tiger-stripe roll runs out, staff use yellow bags "just for today", and the habit sticks. Stock checks on the checklist exist precisely to prevent this drift.</p>
</div>

<h3>Practical Exercise</h3>
<p>Walk every waste-producing area in your organisation this week with the checklist. Score each area honestly, and fix the gaps the same day: add the missing stream, mount the floor-standing sharps container, restock the liners. Re-walk in a month — Module 14 turns this into a formal audit rhythm.</p>'),

  ('Waste Station Setup: Practical Layout for Every Setting',
   'Layout Patterns and Diagrams for Your Setting', 15, 3,
'<h2>Four Layouts, One Pattern</h2>
<p>Whatever the setting, the pattern is identical: <strong>streams within reach, heights safe, colours visible, responsibilities named</strong>. This lesson gives you a worked layout for the four most common settings — adapt it to your own rooms.</p>

<h3>Treatment Room Layout (GP / Aesthetics / Podiatry)</h3>
<ul>
<li><strong>Couch side</strong>: sharps container on a wall bracket at couch height, within arm''s reach of where the clinician stands</li>
<li><strong>Waste corner</strong>: two pedal bins side by side — clinical (yellow or orange) and tiger-stripe — each with a liner, foot-operated, labels visible</li>
<li><strong>Door side</strong>: general waste bin for packaging; hand hygiene station on exit</li>
<li><strong>Wall</strong>: colour-code chart at eye level beside the pedal bins</li>
</ul>

<h3>Care Home Layout</h3>
<ul>
<li><strong>Bedrooms with nursing tasks</strong>: compact wall-bracket sharps container where injections or lancets are used; tiger-stripe bag holder in rooms where pads and PPE are changed</li>
<li><strong>Trolley-based care</strong>: the trolley carries lined bags for each stream plus a portable lockable sharps container — waste sorted at the point of care, not at the sluice</li>
<li><strong>Communal bathrooms</strong>: sanitary waste bins in each cubicle, serviced on contract</li>
<li><strong>Clinical/treatment room</strong>: full four-stream station as per the treatment room layout</li>
<li><strong>Sluice/utility</strong>: bulk storage for sealed bags and containers, lockable</li>
</ul>

<h3>Dental Surgery Layout</h3>
<ul>
<li><strong>Behind the chair</strong>: sharps container mounted so the needle travels directly from the patient''s mouth into the aperture; yellow-lidded for anaesthetic needles</li>
<li><strong>Surgery waste corner</strong>: pedal bins for clinical and offensive streams; general bin for packaging</li>
<li><strong>Amalgam point</strong>: mercury suppressant container at the chair or dedicated area — never an ordinary clinical waste bag (Module 9)</li>
<li><strong>Sterilisation area</strong>: its own station if sharps or contaminated items are handled there</li>
</ul>

<h3>Mobile / Domiciliary Layout</h3>
<ul>
<li>One bag per stream per visit, in rigid leak-proof carriers</li>
<li>Portable lockable sharps container returned to the vehicle in a secured box</li>
<li>Waste returned to the registered premises for secure storage and collection — with written authorisation when leaving clinical waste at a care home, and patient permission when at a home (Module 12)</li>
</ul>

<div class="callout callout-info">
<h3>Storage Is Part of the Station</h3>
<p>Every layout ends at the same place: a secure, lockable storage area where sealed bags and containers wait for collection — away from patient and public access, protected from weather if external, and large enough for the interval between collections. Ask your waste contractor to confirm the storage requirements for your streams and volumes.</p>
</div>

<h3>Your Setup Checklist</h3>
<ol>
<li>Every point of waste production has every stream it needs within reach</li>
<li>No sharps container on the floor anywhere</li>
<li>Colour-code chart at eye level at every station</li>
<li>Shift checklist in use in every shared room</li>
<li>Secure storage area identified, lockable, and sized for your collection interval</li>
<li>Mobile kits (if used) contain lockable sharps containers and rigid carriers</li>
</ol>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You can now design a compliant waste station for any setting and run it with named shift responsibilities. Module 6 turns to the human layer: training staff so the layout is actually used.</p>
</div>'),

  ('Train the Trainer: Delivering Effective 15-Minute Waste Safety Sessions',
   'The Anatomy of a 15-Minute Session', 20, 1,
'<h2>Why 15 Minutes Works</h2>
<p>Training is not a one-off event — it is an ongoing process. But in busy healthcare settings, an hour of classroom time is fantasy. The realistic unit of training is the 15-minute micro-session: short enough to fit before a shift or into a team meeting, frequent enough to build habit, and focused enough to change one behaviour at a time.</p>

<div class="callout callout-info">
<h3>The Four-Part Structure</h3>
<ol>
<li><strong>A clear learning objective</strong> (1 minute) — "By the end, you will correctly sort these five items"</li>
<li><strong>Three key messages</strong> (4 minutes) — no more; one of them is the decision framework, one is the colour, one is the common error</li>
<li><strong>A practical demonstration</strong> (7 minutes) — real items, real bins, hands where possible</li>
<li><strong>A check for understanding</strong> (3 minutes) — every attendee makes at least one bin decision out loud</li>
</ol>
</div>

<h3>Choosing the Objective</h3>
<p>One session, one behaviour. Good objectives look like:</p>
<ul>
<li>"Sort five common items from our setting into the correct bins"</li>
<li>"Demonstrate safe disposal of a used lancet at the point of use"</li>
<li>"Explain why nappies go in the tiger bag, not the yellow bag"</li>
<li>"Complete the start-of-shift waste station checklist correctly"</li>
</ul>
<p>Bad objectives are broad: "learn about waste management" changes nothing measurable.</p>

<h3>The Three Key Messages</h3>
<p>Structure each session around three messages, and make them sticky:</p>
<ol>
<li><strong>The rule</strong> — the colour or framework point, stated in one sentence</li>
<li><strong>The reason</strong> — cost, carbon, compliance, or safety; adults comply with reasons</li>
<li><strong>The local trap</strong> — the mistake your setting actually makes, from your audits (Module 14 feeds this)</li>
</ol>

<h3>Demonstration Techniques for Different Learning Styles</h3>
<table>
<thead>
<tr><th>Learning Style</th><th>Technique</th></tr>
</thead>
<tbody>
<tr><td>Visual</td><td>The colour-code chart at the station; colour swatches; photos of real items from your setting</td></tr>
<tr><td>Kinaesthetic (hands-on)</td><td>Pass round a clean glove, a wrapper, a swab; physically sort them; demonstrate container assembly and temporary closure</td></tr>
<tr><td>Auditory / discussion</td><td>Scenario-based discussion: "a resident with flu has used tissues — where?" Let the group argue; the argument is the learning</td></tr>
<tr><td>Reading</td><td>The pocket decision card (Module 3) and the displayed chart</td></tr>
</tbody>
</table>

<h3>Making It Memorable</h3>
<p>Use real items from the setting: a bloodied swab (sealed in a clear bag for safety), a needle wrapper, a used glove. Ask staff to make the bin decision. Discuss the reasoning using the four questions. Reinforce the decision framework every single session — the framework is the transferable skill; the items are just examples.</p>

<div class="callout callout-warning">
<h3>Do Not Demo With Live Sharps</h3>
<p>Use safe props: capped syringes without needles, pen-style devices, photographs, or items sealed in bags. Never pass a live sharp around a group. Your demonstration should itself model safe handling — a trainer who carries a loose needle around a meeting room has just taught the most dangerous lesson possible.</p>
</div>'),

  ('Train the Trainer: Delivering Effective 15-Minute Waste Safety Sessions',
   'Checking Competency and Using Real Items', 15, 2,
'<h2>Training Without Evidence Is Just Talk</h2>
<p>Regulators, EHOs, and commissioners increasingly expect evidence that training worked — not that it happened. Checking competency takes three forms, and all three leave a record.</p>

<h3>Method 1: The Sorting Test</h3>
<p>Ask a team member to sort a set of eight to ten common items from your setting into the correct bins. Observe silently. Note any hesitation or wrong call. Repeat quarterly with a rotating item set — include one genuinely tricky item each time (a bloodied swab from a resident with no infection; a wrapper that looks clinical but is clean).</p>

<h3>Method 2: Observation in Practice</h3>
<p>During a normal session, observe disposal behaviour without comment in the moment. Watch for the four handling rules from Module 4: disposal at point of use, no recapping, temporary closure, no retrieval. Feedback comes immediately after, privately and specifically: "I noticed you carried the needle to the bin — let''s look at moving the container closer."</p>

<h3>Method 3: Documentation Audit</h3>
<p>Check the paper trail: training records current for every staff member, shift checklists actually being initialled, accident book entries complete. Documentation gaps are training gaps in disguise.</p>

<div class="callout callout-info">
<h3>The Competency Record</h3>
<p>Keep a simple per-staff record: date, method (sorting/observation/documentation), result (competent / needs refresher), and assessor initials. This one-page record is exactly what an inspector asks to see — and it turns your micro-trainings into auditable evidence.</p>
</div>

<h3>Training Different Groups</h3>
<table>
<thead>
<tr><th>Group</th><th>Approach</th></tr>
</thead>
<tbody>
<tr><td>New starters</td><td>Full induction session within the first week: colour code, framework, handling rules, station checklist — with the sorting test before they work unsupervised</td></tr>
<tr><td>Agency and bank staff</td><td>Pocket decision card plus a two-minute station walkthrough on arrival; the chart does the training</td></tr>
<tr><td>Experienced staff</td><td>Micro-refreshers built on audit findings; they respond best to "here is what our last bag audit found"</td></tr>
<tr><td>Non-clinical staff</td><td>Cleaners, receptionists, and kitchen staff need the colour code and the "never reach into a bin or container" rule — they are injured by other people''s errors</td></tr>
</tbody>
</table>

<h3>When Someone Gets It Wrong</h3>
<p>Treat every wrong bin decision as a training event, not a disciplinary one — blame shuts down reporting, and silence is where contamination breeds. Walk the four questions aloud together, correct the decision, and note whether the gap is knowledge (they did not know), design (the right bin was not within reach), or habit (they knew and defaulted). Each gap type has a different fix: training, station redesign, or reinforcement.</p>

<h3>Practical Exercise</h3>
<p>Run one sorting test this week with one colleague. Record it on the competency template. That single record is the seed of your training file.</p>'),

  ('Train the Trainer: Delivering Effective 15-Minute Waste Safety Sessions',
   'Your Training Template and Session Plan', 15, 3,
'<h2>Adapt This Plan</h2>
<p>Below is a complete 15-minute session plan you can adapt for any setting. It assumes one objective, real props, and a check for understanding — the four-part structure from the first lesson, filled in.</p>

<h3>Session Plan Template</h3>
<table>
<thead>
<tr><th>Time</th><th>Segment</th><th>Content</th></tr>
</thead>
<tbody>
<tr><td>0–1 min</td><td>Objective</td><td>"By the end you will correctly sort these five items from [your setting] and explain one reason why"</td></tr>
<tr><td>1–5 min</td><td>Three key messages</td><td>1. The colour rule for today''s focus stream. 2. Why it matters (cost/carbon/compliance/safety). 3. The local trap from our last audit</td></tr>
<tr><td>5–12 min</td><td>Demonstration + practice</td><td>Sort five real (safe) items; walk the four questions for each; demonstrate temporary closure or swan-neck sealing</td></tr>
<tr><td>12–15 min</td><td>Check + record</td><td>Each attendee sorts one unseen item aloud; complete the competency record; one-line session note in the training log</td></tr>
</tbody>
</table>

<h3>Worked Examples by Sector</h3>
<h4>Care home session: "Tiger bags, not yellow"</h4>
<p>Objective: sort pad, glove, dressing, tissue, wrapper. Messages: nappies and pads are offensive waste; offensive is cheaper and greener; our trap is infection panic — only known or suspected infection changes the bag. Demonstration: sort five items, walk the four questions. Check: each attendee classifies one item aloud.</p>
<h4>Dental session: "Amalgam never touches a bag"</h4>
<p>Objective: state the amalgam route and sort five items. Messages: amalgam contains mercury; it goes in the mercury suppressant container; our trap is extracted teeth with restorations. Demonstration: show the container location, sort items. Check: scenario — "capsule plus bloodied gauze: what goes where?"</p>
<h4>Beauty clinic session: "Purple means toxin"</h4>
<p>Objective: sort injectable waste from a combined appointment. Messages: botulinum toxin is cytotoxic — purple; fillers are medicinal — yellow; one glove touching both is purple. Demonstration: sort from a mock treatment tray. Check: "where does the draw-up needle for toxin go?"</p>
<h4>Acupuncture session: "Orange lid, 7kg rule"</h4>
<p>Objective: sort needle, swab, couch roll, wrapper. Messages: needles with no medicine contact are orange-lidded; non-infectious swabs are tiger-stripe or black bag under 7kg; our trap is assuming everything clinical is yellow.</p>

<div class="callout callout-warning">
<h3>Train the Trainer Trap: Doing It All Yourself</h3>
<p>In small practices the practitioner is also the trainer, and training dies when the diary fills. Protect one recurring 15-minute slot — same day each month, in the calendar, non-negotiable. Consistency beats intensity.</p>
</div>

<h3>Your Quick-Reference Guide at Each Station</h3>
<p>Pair every session with the station-level quick-reference guide: colour swatches, the 8–12 most common items in your setting, and the one local trap. Training puts the knowledge in; the chart keeps it there between sessions.</p>

<h3>Your Training Programme Checklist</h3>
<ol>
<li>A recurring monthly 15-minute slot in the calendar</li>
<li>This session plan adapted for your setting, on paper</li>
<li>A safe prop kit: sealed swab, glove, wrapper, chart, pocket cards</li>
<li>Competency records started for every staff member</li>
<li>Induction path defined for new starters and agency staff</li>
</ol>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can now deliver effective micro-trainings, check competency with evidence, and adapt a session plan to any sector. Modules 7–13 apply everything to specific sectors, starting with beauty and aesthetics clinics.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'practical-waste-segregation-staff-training'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

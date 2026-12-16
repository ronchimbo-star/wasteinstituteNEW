/*
# Populate lessons for Piercing Aftercare course modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "Cleaning & Disinfection Protocols for Piercing Aftercare" course, matching
   the established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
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
  ('Common Mistakes and How to Avoid Them: Real-World Piercing Scenarios',
   'The Top Ten Mistakes and Their Root Causes', 20, 1,
'<h2>Mistakes Are System Failures</h2>
<p>Every mistake in this module looks, in the moment, like one person''s lapse. In the analysis, each traces to a system gap: a missing container, an ambiguous rule, an unassigned duty. Read this list twice — first as a checklist of what to prevent, second as a map of what your own systems might still allow.</p>

<h3>The Top Ten</h3>
<table>
<thead>
<tr><th>#</th><th>Mistake</th><th>Immediate Risk</th><th>Root Cause</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Non-contaminated packaging in clinical waste</td><td>Unnecessary cost, inflated waste volumes</td><td>No general bin in the room, or it is farther than the clinical bin</td></tr>
<tr><td>2</td><td>Contaminated gloves in general waste</td><td>Compliance failure; infection risk downstream</td><td>Procedure and utility gloves indistinguishable</td></tr>
<tr><td>3</td><td>Aftercare cotton buds in general waste</td><td>Contaminates the general stream</td><td>Byelaw rule not taught to new staff</td></tr>
<tr><td>4</td><td>Needle left on the workstation</td><td>Needlestick injury</td><td>Sharps container not at point of use</td></tr>
<tr><td>5</td><td>Sharps container overfilled</td><td>Injury at the aperture</td><td>No fill-line check in the open/close routine</td></tr>
<tr><td>6</td><td>Clinical bags not labelled with point of origin</td><td>Inspection failure; rejected collections</td><td>Labelling done "later" instead of at sealing</td></tr>
<tr><td>7</td><td>Waste stored in client-accessible areas</td><td>Direct exposure risk; compliance failure</td><td>No dedicated storage; improvisation when full</td></tr>
<tr><td>8</td><td>Couch not cleaned between clients</td><td>Infection transmission between clients</td><td>Reset routine not fixed under time pressure</td></tr>
<tr><td>9</td><td>New staff not trained on segregation</td><td>Every mistake recurs through them</td><td>No induction standard; learning by imitation</td></tr>
<tr><td>10</td><td>No audits</td><td>Drift until an inspection finds it</td><td>Audit not scheduled; no checklist exists</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Read the Third Column</h3>
<p>The immediate risks are obvious. The root causes are where prevention lives. Mistake 5 is not fixed by reminding people about fill lines — it is fixed by adding a five-second check to the opening routine with a named owner. For each mistake that could happen in your studio, identify the root-cause fix, not the reminder.</p>
</div>

<h3>The "When in Doubt" Framework</h3>
<p>When an item appears that does not obviously fit any rule, run this sequence:</p>
<ol>
<li><strong>Is it a sharp?</strong> Yes → sharps container (orange lid if no medicine/chemical contact)</li>
<li><strong>Did it contact blood, bodily fluid, or the treatment site?</strong> Yes → clinical waste (piercing byelaw standard)</li>
<li><strong>Did it contact a medicine or pharmaceutical product?</strong> Yes → yellow stream (purple for cytotoxic)</li>
<li><strong>None of the above?</strong> General waste</li>
<li><strong>Still unsure?</strong> Default to the more protective stream, note the item, and confirm with your waste contractor before the next collection</li>
</ol>
<p>Over-classification costs a little money. Under-classification costs compliance, safety, and potentially a prosecution. The asymmetry tells you which way to default.</p>

<h3>Practical Exercise</h3>
<p>Rate your studio honestly on each of the ten mistakes: "impossible here", "could happen", or "happens occasionally". Every "could happen" or "happens" row needs a root-cause fix with an owner and a date. This list becomes your Module 10 audit starting points.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Piercing Scenarios',
   'Five Scenarios, Five Analyses', 15, 2,
'<h2>Pressure Is the Variable</h2>
<p>The same studio runs flawlessly on a quiet Tuesday and leaks errors on a packed Saturday. These five scenarios are the real conditions in which mistakes happen. For each: what goes wrong, what should have happened, and the system fix.</p>

<h3>Scenario 1: The Saturday Queue</h3>
<p><strong>What goes wrong:</strong> three walk-ins waiting. The piercer reuses a wipe across two setup steps, drops the couch reset to "a quick spray", and tosses a bloodied gauze toward the general bin because it is closer.</p>
<p><strong>What should have happened:</strong> the reset is non-negotiable regardless of queue length — a skipped reset is a potential infection for the next client and the piercing studio''s most common inspection failure. The general bin distance rule exists for the gauze moment.</p>
<p><strong>System fix:</strong> the queue is a staffing problem, not a standards problem. Book buffers between appointments; if queues are chronic, the fix is capacity, never shortcuts.</p>

<h3>Scenario 2: The New Apprentice</h3>
<p><strong>What goes wrong:</strong> an apprentice, imitating a senior piercer, discards clean packaging in the clinical bag "the way it''s always done" and never learns the fill-line check because nobody told them the routine exists.</p>
<p><strong>What should have happened:</strong> induction covers the two-question sort, the byelaw rule, the fill-line check, and the ten-item sort drill before their first unassisted procedure.</p>
<p><strong>System fix:</strong> a written induction standard with a signed checklist (Module 10 gives you the template). Imitation transfers whatever habits the imitated person has — good and bad.</p>

<h3>Scenario 3: The Heavy Bleeder</h3>
<p><strong>What goes wrong:</strong> a client bleeds far more than expected. Blood reaches the couch seam and floor. The piercer, mid-procedure, wipes with whatever is at hand and continues.</p>
<p><strong>What should have happened:</strong> heavy bleeding pauses the procedure. Manage it as a spillage event: contain with granules or 10,000 ppm solution per the protocol, then resume with fresh gloves and a fresh sterile field. The couch seam and floor get the full spillage protocol, not a cosmetic wipe.</p>
<p><strong>System fix:</strong> the spillage kit lives in the treatment room (not the cupboard down the hall), and the drill in Module 3 is practised quarterly so it survives adrenaline.</p>

<h3>Scenario 4: The Spillage Mid-Procedure</h3>
<p><strong>What goes wrong:</strong> disinfectant granules are grabbed from a kit used for everything; the scoop is missing; paper towels from the general roll are used and binned in general waste.</p>
<p><strong>What should have happened:</strong> the dedicated kit is sealed and stocked precisely so its contents are always there and never cannibalised. All spill-related towels and PPE are clinical waste.</p>
<p><strong>System fix:</strong> the start-of-shift check includes "spillage kit sealed and stocked", and the kit is restocked the same day it is used, without exception.</p>

<h3>Scenario 5: The Guest Artist</h3>
<p><strong>What goes wrong:</strong> a guest artist works the weekend. Their waste mixes with the studio''s, bags go out unlabelled, and a sharps container they filled is never logged because "the studio handles collections".</p>
<p><strong>What should have happened:</strong> the guest induction (Module 7) covers the station layout, the sort rules, the labelling duty, and the container log. Guest waste is traceable; containers filled by guests are recorded and sealed by the host rota or the guest per the written agreement.</p>
<p><strong>System fix:</strong> the one-page signed guest induction, plus a simple sharps container log (assembly date, sealing date, who sealed).</p>

<div class="callout callout-warning">
<h3>The Pattern Across All Five</h3>
<p>None of these scenarios is caused by ignorance of the rules — they are caused by pressure meeting an unfixed system. Your defences are buffers in the diary, written induction, kits that live where they are used, and signed guest briefs. Build them when calm; they protect you when busy.</p>
</div>

<h3>Practical Exercise</h3>
<p>For each scenario, write down the closest version of it that has actually happened in your studio. If the honest answer is "exactly this", that scenario''s system fix jumps to the top of your action list.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Piercing Scenarios',
   'Your Self-Audit and Prevention Plan', 15, 3,
'<h2>From Mistakes to Controls</h2>
<p>This lesson converts Modules 1–9 into a self-audit you can run in an hour and a prevention plan that keeps the audit honest. The audit is the single highest-leverage habit in this course: studios that self-audit find their failures quietly; studios that do not find them during an inspection.</p>

<h3>The One-Hour Self-Audit</h3>
<table>
<thead>
<tr><th>Area</th><th>Check</th><th>Pass Looks Like</th></tr>
</thead>
<tbody>
<tr><td>Stations</td><td>Every station matches the Module 7 specification</td><td>Sharps at point of use, pedal clinical bin at arm''s reach, general bin distant</td></tr>
<tr><td>Fill lines</td><td>No sharps container above fill line; no bag above three-quarters</td><td>Immediate change-out when reached</td></tr>
<tr><td>Sorting</td><td>Run the ten-item sort with one team member</td><td>Ten correct answers, no hesitation on the big five</td></tr>
<tr><td>Labelling</td><td>Inspect stored bags and containers</td><td>Point of origin and dates present and legible</td></tr>
<tr><td>Storage</td><td>Module 8 table, row by row</td><td>Rigid holders, locked, vermin-proof, sharps above floor</td></tr>
<tr><td>Documentation</td><td>Last three collections'' notes retrievable in five minutes</td><td>Filed chronologically, retention period on track</td></tr>
<tr><td>Cleaning</td><td>Couch, trolley, and floor match the written schedule</td><td>Room condition matches the paper</td></tr>
<tr><td>Spillage kit</td><td>Sealed, stocked, in the room</td><td>Restocked same-day after any use</td></tr>
<tr><td>Training</td><td>Every current team member has a dated induction record</td><td>Signed checklists on file</td></tr>
<tr><td>Audit</td><td>Last self-audit on file, with actions closed</td><td>Documented, dated, signed</td></tr>
</tbody>
</table>

<h3>Building the Prevention Plan</h3>
<p>Every audit finding becomes a row with four columns:</p>
<ol>
<li><strong>Finding:</strong> what failed, plainly ("bag in storage unlabelled")</li>
<li><strong>Root cause:</strong> the system gap ("labels dispensed at stations but used only by the opener")</li>
<li><strong>Fix:</strong> the change ("labelling added to the closing checklist; rota updated")</li>
<li><strong>Owner and date:</strong> a person and a deadline — "Sam, by 15th"</li>
</ol>
<p>Review the plan monthly until every row closes. Then keep the closed plans: they demonstrate continuous improvement, which is precisely what EHOs reward in an inspection conversation.</p>

<div class="callout callout-info">
<h3>The Audit Frequency</h3>
<p>Monthly for the full hour. Weekly for the two-minute version (fill lines, bag levels, kit stock). The weekly version takes less time than one complaint investigation.</p>
</div>

<h3>Your First Audit: This Week</h3>
<ol>
<li>Book the hour now — in the diary, not "when things calm down"</li>
<li>Print the audit table above</li>
<li>Run it with a team member (two sets of eyes catch what one misses)</li>
<li>Write the prevention plan with owners and dates</li>
<li>File both documents — they are the seed of your Module 10 compliance file</li>
</ol>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You can now predict where studios fail, analyse failures to their root causes, and audit yourself before anyone else does. Module 10 completes the system: training the team, building the culture, and turning your everyday practices into documented, inspection-ready compliance.</p>
</div>'),

  ('Training Your Team and Building a Cleaning & Waste Safety Culture',
   'Delivering the Training Session', 20, 1,
'<h2>One Hour That Changes Everything</h2>
<p>Training in most studios happens by osmosis: watch, copy, hope. This lesson gives you a structured one-hour session that covers everything from Modules 1–9, adaptable for one apprentice or the whole team. The downloadable principle: keep it short, practical, and repeated — one memorable hour beats four forgettable ones.</p>

<h3>The Session Structure (60 minutes)</h3>
<table>
<thead>
<tr><th>Segment</th><th>Time</th><th>Method</th></tr>
</thead>
<tbody>
<tr><td>Why: the chain of infection and the byelaw rule</td><td>10 min</td><td>Talk through Module 1''s six-link table with studio-specific examples</td></tr>
<tr><td>The two-question sort</td><td>10 min</td><td>Walk the decision framework; colour-code chart on screen</td></tr>
<tr><td>Ten-item sort drill</td><td>10 min</td><td>Everyone answers aloud; errors corrected on the spot</td></tr>
<tr><td>Point-of-use sharps rules</td><td>10 min</td><td>The seven rules; recapping prohibition; fill-line demo</td></tr>
<tr><td>Reset and spillage demo</td><td>15 min</td><td>Hands-on: full between-clients reset; spillage protocol dry-run</td></tr>
<tr><td>Documentation and labels</td><td>5 min</td><td>Point-of-origin labelling; who checks what, when</td></tr>
</tbody>
</table>

<h3>Teaching to Learning Styles</h3>
<ul>
<li><strong>Visual:</strong> the colour-code chart, the chain-of-infection table, photos of your actual stations with the correct containers circled</li>
<li><strong>Kinaesthetic:</strong> the drills are the teaching — sorting real items, doing the reset, running the spillage dry-run. Watching you do it is not the same as doing it</li>
<li><strong>Read/write:</strong> a one-page quick-reference at each station; the written induction checklist they sign</li>
<li><strong>Scenario:</strong> the five pressure scenarios from Module 9, discussed openly — including mistakes the team has actually made, without blame</li>
</ul>

<div class="callout callout-info">
<h3>Use Your Own Studio''s Photos</h3>
<p>Generic training posters teach generic studios. Photograph your stations: correct containers in position, the pedal bin at arm''s reach, the sharps bracket, the labelled bag. Trainees match reality faster than diagrams — and the photos double as your inspection evidence that stations meet specification.</p>
</div>

<h3>Checking Understanding</h3>
<p>Training without verification is a talk. Verify each person, individually:</p>
<ol>
<li><strong>Sort check:</strong> ten items, correct bins, immediate answers</li>
<li><strong>Observation:</strong> watch one full procedure and reset — glove discipline, point-of-use disposal, labelling</li>
<li><strong>Question check:</strong> "Which bin does an aftercare cotton bud go in?" "When do you change a sharps container?" "Where is the spillage kit right now?"</li>
</ol>
<p>Record the results per person, dated. Record the gaps too — they become the follow-up.</p>

<h3>Frequency</h3>
<ul>
<li><strong>Induction:</strong> full session before any unassisted client work, signed and filed</li>
<li><strong>Annual refresher:</strong> the full hour for everyone</li>
<li><strong>Trigger-based:</strong> after any incident, near-miss, rejected collection, or audit failure — the specific segment, for the specific people</li>
</ul>

<h3>Practical Exercise</h3>
<p>Schedule your first structured session within two weeks. Prepare the three artefacts now: colour-code chart, station photos, quick-reference sheet. The session that never gets scheduled is the training system that does not exist.</p>'),

  ('Training Your Team and Building a Cleaning & Waste Safety Culture',
   'Building the Culture: Beyond the Checklist', 15, 2,
'<h2>Culture Is What Happens When No One Is Checking</h2>
<p>Checklists produce compliance when observed. Culture produces compliance at 6pm on a Saturday when the piercer is tired and no manager is in the room. The difference between the two is visible in three behaviours: what seniors do when juniors watch, what happens when someone sees a mistake, and what gets talked about at the end of the day.</p>

<h3>The Three Culture Levers</h3>
<table>
<thead>
<tr><th>Lever</th><th>Weak Culture</th><th>Strong Culture</th></tr>
</thead>
<tbody>
<tr><td>Modelling</td><td>Seniors shortcut when juniors watch</td><td>Seniors visibly follow every rule, especially small ones</td></tr>
<tr><td>Correction</td><td>Mistakes ignored to avoid awkwardness</td><td>Any team member corrects any other, immediately and without heat</td></tr>
<tr><td>Conversation</td><td>Waste talk happens only at inspection time</td><td>Fill levels, near-misses, and sort questions are daily small talk</td></tr>
</tbody>
</table>

<h3>Leadership by Example</h3>
<p>The studio owner''s hands are watched more than anyone''s. When the owner uses the pedal bin rather than flicking a wipe toward the general bin; when the senior artist seals the bag at three-quarters even with a queue waiting; when the manager walks the fill-line check with a coffee in hand — these are the moments culture is actually built. Conversely, one visible senior shortcut licenses ten invisible ones.</p>

<h3>Psychological Safety for Corrections</h3>
<p>The single most valuable cultural asset is a junior who says "I think that wipe should go in the clinical bag" to a senior. Protect that behaviour:</p>
<ul>
<li>Thank every correction publicly, even when it is wrong — the instinct is what you are reinforcing</li>
<li>Never defend a shortcut in the moment; revisit privately if a rule genuinely needs adjusting</li>
<li>Correct by system, not by person: "the general bin is too close — let me move it" beats "you used the wrong bin"</li>
<li>Log near-misses without punishment; the log is what lets you fix root causes (Module 9)</li>
</ul>

<div class="callout callout-warning">
<h3>The Silent Discount</h3>
<p>Every rule your team follows that leadership visibly skips is discounted — priced down until it disappears. A manager who never checks the storage area has, in effect, told the team the storage area does not matter. Culture audits itself in one question: <strong>which rules are currently being skipped by the most senior person in the room?</strong></p>
</div>

<h3>Making It Daily</h3>
<ul>
<li><strong>The two-minute open:</strong> whoever opens runs the start-of-shift check aloud with the person present — narrated habits transfer</li>
<li><strong>The end-of-day minute:</strong> one question at close — "anything today we should fix?" Near-misses surfaced here are cheap; the same near-misses surfaced by an inspector are not</li>
<li><strong>The visible board:</strong> fill-line status, restock needs, and the audit countdown on a whiteboard clients never see — visible to every artist every day</li>
</ul>

<h3>Practical Exercise</h3>
<p>This week: publicly thank one correction (whoever offers it), correct one system rather than one person, and run one narrated two-minute open. All three take less than five minutes combined — and they are the levers, not the posters.</p>'),

  ('Training Your Team and Building a Cleaning & Waste Safety Culture',
   'The Compliance File and Your Inspection Answer', 15, 3,
'<h2>Documented Compliance or Nothing</h2>
<p>An Environmental Health Officer cannot see your habits — they can see your room and they can read your file. The compliance file is how every practice in this course becomes provable. Build it once, maintain it monthly, and inspection day becomes a guided tour rather than an interrogation.</p>

<h3>The File Structure</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Frequency</th></tr>
</thead>
<tbody>
<tr><td>Policy</td><td>Written cleaning and waste policy covering segregation, containers, storage, collection, spillage, training</td><td>Annually, and on any change</td></tr>
<tr><td>Cleaning schedule</td><td>The Module 3 frequency table with named owners</td><td>On change</td></tr>
<tr><td>Training records</td><td>Signed induction checklists and refresher dates per person</td><td>On induction and annually</td></tr>
<tr><td>Waste contract</td><td>Carrier registration details, collection schedule, contract</td><td>On change</td></tr>
<tr><td>Transfer notes</td><td>All collection documentation, chronological</td><td>Every collection</td></tr>
<tr><td>Autoclave records</td><td>Cycle logs, indicator results, validation and service certificates</td><td>Every cycle / per schedule</td></tr>
<tr><td>Incidents</td><td>Accident book entries, spillages, near-misses, corrective actions</td><td>On occurrence</td></tr>
<tr><td>Audits</td><td>Self-audit results and closed prevention plans</td><td>Monthly</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Physical or Digital — Both Work</h3>
<p>A folder in the treatment room office works; a shared digital folder works equally well. The only failure is distribution: three partial files in three places. One file, one owner, one index page. The five-minute retrieval test (from Module 9) applies to the whole file: last three transfer notes, all training records, current policy — five minutes or the filing system needs work.</p>
</div>

<h3>What Inspectors Typically Ask</h3>
<ol>
<li>"Walk me through your waste streams" — answered by your policy and your stations</li>
<li>"Show me your sharps containers and their labels" — answered by Module 6 discipline</li>
<li>"Where is waste stored and who has access?" — answered by Module 8</li>
<li>"Show me your transfer notes" — answered by the file</li>
<li>"How are staff trained?" — answered by signed records and the ability of any team member to answer the sort questions live</li>
</ol>
<p>Notice that five out of five answers involve either the file or a team member speaking confidently. Inspections are passed in the months before the inspector arrives.</p>

<h3>The Written Policy: Minimum Contents</h3>
<ul>
<li>Who is responsible for what (named roles)</li>
<li>The segregation rules: the two-question sort, the byelaw clinical waste rule, sharps colour coding</li>
<li>Container standards, positioning, and fill-line rules</li>
<li>Storage requirements and access control</li>
<li>Collection arrangements and documentation retention</li>
<li>Spillage and needlestick protocols (referencing the drills)</li>
<li>Training commitments and frequencies</li>
<li>Audit schedule</li>
</ul>

<h3>Your Certification Path</h3>
<p>This is the final lesson of the course. To close it properly:</p>
<ol>
<li>Complete your compliance file index — every section present or a dated action to create it</li>
<li>Run the one-hour self-audit if you have not already (Module 9)</li>
<li>Book the team training session and record it</li>
<li>Take the final assessment and claim your Certificate of Completion in Cleaning & Disinfection Protocols for Piercing Aftercare — suitable for demonstrating training to EHOs, licensing teams, and insurers</li>
</ol>

<div class="callout callout-info">
<h3>Module 10 Complete — Course Complete</h3>
<p>You have built a complete system: the infection-control why, the decontamination how, the station design, the sharps discipline, the storage and paperwork, the mistake analysis, the training, and the culture. The file proves it; the drills maintain it; the culture sustains it. Keep the weekly two-minute check, the monthly audit, and the annual refresher — and your studio will pass inspections you never see coming.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'cleaning-disinfection-protocols-piercing-aftercare'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

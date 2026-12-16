/*
# Populate lessons for Injectable Therapies course modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
   the "Safe Waste Protocols for Injectable Therapies" course, matching the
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
  ('Avoiding Cross-Contamination: Keeping Purple and Yellow Streams Separate',
   'The Twenty Items: Your Item-by-Item Guide', 20, 1,
'<h2>Why Cross-Contamination Is the Number-One Failure</h2>
<p>The most common compliance failure in injectable waste management is not a missing document — it is a misclassified item. One Botox needle in a yellow bin forces the entire medicinal waste stream to be reclassified as hazardous. One filler syringe in a purple bin is a recorded segregation error. This lesson gives you the item-by-item map that prevents both.</p>

<h3>The Twenty Most Common Injectable Waste Items</h3>
<table>
<thead>
<tr><th>#</th><th>Item</th><th>Correct Route</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Toxin injection needle</td><td>Purple sharps container</td></tr>
<tr><td>2</td><td>Toxin draw-up needle</td><td>Purple sharps container</td></tr>
<tr><td>3</td><td>Toxin reconstitution syringe</td><td>Purple sharps container</td></tr>
<tr><td>4</td><td>Empty toxin vial</td><td>Purple waste route (not a sharps container)</td></tr>
<tr><td>5</td><td>Vial tray in direct contact with the vial</td><td>Purple waste route</td></tr>
<tr><td>6</td><td>Gloves with toxin traces</td><td>Purple waste route</td></tr>
<tr><td>7</td><td>Gloves with no product contact</td><td>General waste route</td></tr>
<tr><td>8</td><td>Filler syringe (used)</td><td>Yellow sharps container</td></tr>
<tr><td>9</td><td>Filler needle</td><td>Yellow sharps container</td></tr>
<tr><td>10</td><td>Filler cannula</td><td>Yellow sharps container</td></tr>
<tr><td>11</td><td>Skin booster needle and syringe</td><td>Yellow sharps container</td></tr>
<tr><td>12</td><td>Collagen stimulator syringe</td><td>Yellow sharps container</td></tr>
<tr><td>13</td><td>Saline draw-up needle (filler use)</td><td>Yellow sharps container</td></tr>
<tr><td>14</td><td>Saline draw-up needle (toxin use)</td><td>Purple sharps container</td></tr>
<tr><td>15</td><td>Partially used filler syringe</td><td>Yellow sharps container</td></tr>
<tr><td>16</td><td>Expired unopened filler</td><td>Yellow stream (medicinal waste disposal)</td></tr>
<tr><td>17</td><td>Expired reconstituted toxin</td><td>Purple stream (cytotoxic waste disposal)</td></tr>
<tr><td>18</td><td>Gauze/swabs with product residue</td><td>Contractor-directed medicinal soft waste — never general waste</td></tr>
<tr><td>19</td><td>Outer packaging, leaflets, unopened wrap</td><td>General waste</td></tr>
<tr><td>20</td><td>Mixed-contamination glove (toxin + filler)</td><td>Purple waste route — most hazardous component governs</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Print It, Post It</h3>
<p>This table belongs at your disposal point, updated as your menu changes. Practitioners under time pressure do not reason from first principles — they pattern-match. Give them the right patterns.</p>
</div>

<h3>Practical Exercise</h3>
<p>Delete any row that does not apply to your clinic, add rows for products unique to your menu, and have a second team member independently check the finished list. Two people agreeing on a classification is far stronger than one.</p>'),

  ('Avoiding Cross-Contamination: Keeping Purple and Yellow Streams Separate',
   'Mixed Contamination and the Most-Hazardous-Component Rule', 15, 2,
'<h2>When One Item Touches Two Streams</h2>
<p>Combined appointments create items contaminated with more than one product. A glove worn through a Botox-and-filler session has contacted both. The governing rule: <strong>the most hazardous component determines the disposal route</strong>. A glove contaminated with both cytotoxic and non-cytotoxic medicinal waste is cytotoxic waste — purple route.</p>

<h3>Applying the Rule</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Route</th><th>Reasoning</th></tr>
</thead>
<tbody>
<tr><td>Glove: toxin and filler contact</td><td>Purple waste route</td><td>Cytotoxic component governs</td></tr>
<tr><td>Glove: filler contact only</td><td>Contractor-directed medicinal soft waste</td><td>Medicinal, not cytotoxic</td></tr>
<tr><td>Trolley drape touched by toxin draw-up</td><td>Purple waste route</td><td>Cytotoxic contact</td></tr>
<tr><td>Swab with product residue, no toxin</td><td>Contractor-directed medicinal soft waste</td><td>Medicinal contact</td></tr>
<tr><td>Item with unknown contact history</td><td>Assume the more hazardous stream until verified</td><td>Safe default protects the whole stream</td></tr>
</tbody>
</table>

<h3>Worked Cases From Real Clinics</h3>

<h4>The rejected yellow load</h4>
<p>A clinic placed toxin draw-up needles in the yellow container for three weeks. The contractor''s inspection of the load identified cytotoxic contamination; the entire yellow stream was rejected and reclassified as hazardous cytotoxic waste. Cost: re-classification charges, a re-collection, and a documented incident. Prevention: the item-by-item table posted at the disposal point, and a weekly two-minute bin check.</p>

<h4>The shared trolley</h4>
<p>Two practitioners shared one trolley during a combined appointment — toxin on one side, filler on the other. A filler syringe was parked on the toxin side and swept into the purple bin. No harm done to the load (purple absorbs yellow), but the clinic logged it as a segregation error and introduced the sequencing rule: <strong>dispose in the sequence you inject, never park sharps</strong>.</p>

<h4>The ambiguous glove</h4>
<p>A cleaning team member found a glove on the floor of a treatment room after a toxin session. With unknown contact history, they correctly assumed the more hazardous stream (purple route) and raised it at the huddle. The clinic added a "final sweep" step to the end-of-session checklist so no waste item is ever left for interpretation.</p>

<div class="callout callout-danger">
<h3>Never Retrieve to Correct</h3>
<p>The instinct to fish a wrong item back out of a container is exactly how needlestick injuries happen. A misclassified item is a documentation problem; a hand reaching into a sharps container is an injury. Record, correct downstream, never retrieve.</p>
</div>

<h3>Structural Defences Against Contamination</h3>
<ul>
<li>Fixed container positions in every room — never swapped</li>
<li>Dispose at the moment of use; nothing waits on the trolley</li>
<li>Separate glove changes between toxin and filler phases of a combined session</li>
<li>Weekly two-minute check: scan each container''s visible contents at eye level</li>
<li>Any misclassification logged, reviewed, and fed into training — not silently corrected</li>
</ul>'),

  ('Avoiding Cross-Contamination: Keeping Purple and Yellow Streams Separate',
   'Contamination Drills and Your Prevention Checklist', 15, 3,
'<h2>Drills Build Reflexes</h2>
<p>Classification knowledge fades under time pressure unless it is rehearsed. Run these drills as short team huddles — five minutes each, one per week, rotating who leads.</p>

<h3>Drill 1: The Sorting Challenge</h3>
<p>Place photographs or actual clean replicas of ten items on the table: toxin needle, filler cannula, mixed-contamination glove, empty vial, booster syringe, outer box, product-residue swab, saline draw-up needle (toxin), saline draw-up needle (filler), expired unopened filler. Each team member assigns every item to its route aloud. Disagreements are the point — resolve them against the item-by-item table and update the table if the menu changed.</p>

<h3>Drill 2: The Near-Miss Walkthrough</h3>
<p>Read out a scenario: "Mid-appointment, you realise the needle in your hand is the toxin draw-up but you are standing at the yellow bin." Team members describe their next action. Correct answer: complete disposal into the correct container (two steps away, not two rooms away), then review why the needle nearly went to the wrong bin — usually a positional or sequencing cause, not a knowledge cause.</p>

<h3>Drill 3: The Bin Scan</h3>
<p>Physically walk to the containers and scan visible contents at eye level. Anything anomalous — a syringe brand that does not match the stream, a vial in a sharps container — is raised and logged. This drill doubles as your weekly audit.</p>

<h3>Drill 4: The New-Product Update</h3>
<p>A product joins the menu this week. Team walks through: which stream, which container, where does unused product go, does the disposal poster need updating? The poster is amended before the first appointment.</p>

<div class="callout callout-info">
<h3>Drill Frequency</h3>
<p>Four drills rotate monthly in a stable clinic. In a growing clinic — new rooms, new staff, new products — run them fortnightly until the system settles.</p>
</div>

<h3>Your Contamination Prevention Checklist</h3>
<ol>
<li>Item-by-item routing table posted at every disposal point and current</li>
<li>Fixed container positions; purple and yellow side by side, never swapped</li>
<li>Dispose at the moment of use — no parked sharps, ever</li>
<li>Gloves changed between toxin and filler phases of combined sessions</li>
<li>Weekly bin scan completed and noted</li>
<li>All misclassifications logged with cause and corrective action</li>
<li>Drills running on rotation, records kept with training files</li>
<li>Contractor notified immediately of any cytotoxic-contamination event in the yellow stream</li>
</ol>

<h3>When Prevention Still Fails</h3>
<p>Even strong systems slip. What separates compliant clinics from non-compliant ones is the response: immediate notification to the contractor where required, honest documentation, correction of the physical cause, and training refreshed within the week. Inspectors respond far better to a documented incident with a closed corrective loop than to an unblemished file they do not believe.</p>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>Your two streams are now defended structurally — by room design, sequencing rules, and rehearsed drills — not just by good intentions. Module 8 turns to the people side: training your whole team and building a safety culture that holds without you in the room.</p>
</div>'),

  ('Training Your Team and Building an Injectable Waste Safety Culture',
   'Designing the Training Session: Short, Practical, Memorable', 20, 1,
'<h2>Everyone Who Touches Waste Needs Training</h2>
<p>In most injectable clinics, more than one person handles waste. Injectors use the products. Receptionists may dispose of packaging. Cleaning staff empty general waste and handle bags. If any of them gets it wrong, the practice is non-compliant — regardless of who made the mistake and regardless of their role.</p>

<h3>The 30-Minute Session Structure</h3>
<table>
<thead>
<tr><th>Minutes</th><th>Segment</th><th>Method</th></tr>
</thead>
<tbody>
<tr><td>0–5</td><td>Why it matters: the purple/yellow distinction and the cost of contamination</td><td>Plain talk, real rejection example</td></tr>
<tr><td>5–12</td><td>The colour code for your clinic</td><td>Visual: actual containers or photos, item-by-item table</td></tr>
<tr><td>12–20</td><td>Point-of-use disposal and the recapping prohibition</td><td>Hands-on: demonstrate one-hand disposal at the couch</td></tr>
<tr><td>20–26</td><td>Scenarios: sorting challenge</td><td>Discussion: ten items, route each aloud</td></tr>
<tr><td>26–30</td><td>Documentation and incident reporting: who does what</td><td>Walk through the accident book and waste log</td></tr>
</tbody>
</table>

<h3>Training Different Learning Styles</h3>
<ul>
<li><strong>Visual:</strong> colour-code charts, the posted item-by-item table, labelled container photos of your actual rooms</li>
<li><strong>Kinaesthetic:</strong> hands-on container selection and one-hand disposal demonstration; sorting physical items</li>
<li><strong>Discussion-based:</strong> scenario conversations — "a glove contaminated with both toxin and filler: which route?" — where reasoning is practised out loud</li>
</ul>

<div class="callout callout-info">
<h3>Train Roles, Not Just Injectors</h3>
<p>Receptionists need to know that packaging is general waste and clinical waste is never theirs to "help with". Cleaners need to know which bags they may handle and that a leaking bag is reported, never re-bagged casually. Reception and cleaning staff are the most commonly untrained — and the most commonly caught out — people in a clinic''s waste chain.</p>
</div>

<h3>Checking Understanding</h3>
<p>Training that is not checked did not happen. Verify with three methods:</p>
<ol>
<li><strong>Question:</strong> "Which bin does a Botox needle go in?" — every team member, by name</li>
<li><strong>Observation:</strong> watch one real disposal per person during a live session</li>
<li><strong>Documentation:</strong> ask them to show where a rejected collection would be recorded</li>
</ol>

<h3>Records That Stand Up</h3>
<p>For each person, record: name, role, date, topics covered, trainer name, and the result of the checks above. Retrain annually, after any menu change, and after any incident. File these records in your legal file — they are among the first things an inspector requests.</p>

<h3>Practical Exercise</h3>
<p>Book the 30-minute session now. Use your real containers, your real poster, and your real products. Generic training produces generic habits; specific training produces correct ones.</p>'),

  ('Training Your Team and Building an Injectable Waste Safety Culture',
   'Competency, Correction, and Leading From the Front', 15, 2,
'<h2>From Trained to Competent</h2>
<p>Attending a session is the start. Competency is demonstrated behaviour — and it is verified over weeks, not awarded after thirty minutes.</p>

<h3>The Competency Ladder</h3>
<table>
<thead>
<tr><th>Stage</th><th>Evidence</th><th>Signed Off By</th></tr>
</thead>
<tbody>
<tr><td>Week 1</td><td>Shadows all disposals; names each stream aloud</td><td>Trainer, after each session</td></tr>
<tr><td>Week 2</td><td>Independent disposal observed once per session</td><td>Trainer, daily note</td></tr>
<tr><td>Week 3</td><td>Passes the three-item quiz; documentation walk-through</td><td>Trainer, recorded</td></tr>
<tr><td>Ongoing</td><td>Monthly spot-check clean; no misclassification events</td><td>Clinic lead, monthly</td></tr>
</tbody>
</table>

<h3>Correcting Without Drama</h3>
<p>When you see a wrong disposal, the correction happens immediately, privately where possible, and without blame:</p>
<ol>
<li>Name the correct action: "That filler syringe goes in the yellow container"</li>
<li>Ask what made the wrong choice easy — usually positioning or sequencing</li>
<li>Fix the environment the same day if that was the cause</li>
<li>Log it only if it was an actual misclassification into a container — training nudges need no record, real events do</li>
</ol>

<div class="callout callout-warning">
<h3>The Culture Killer</h3>
<p>Public blame for honest mistakes teaches the team to hide errors — and hidden errors become contaminated loads. The culture you want: errors surfaced instantly, causes fixed, nobody punished for reporting.</p>
</div>

<h3>Leadership by Example</h3>
<p>Culture is set by what the most senior person visibly does:</p>
<ul>
<li>The clinic owner uses the purple bin for toxin waste, every time, in front of the team</li>
<li>The manager checks fill levels on their daily walk-through</li>
<li>The senior injector corrects a colleague''s misclassification calmly and immediately</li>
<li>Leadership praises the person who <strong>reports</strong> a problem, not only the person who avoids one</li>
</ul>
<p>One visible lapse by the owner undoes a month of training. The team learns the real standard by watching, not by listening.</p>

<h3>Positive Reinforcement That Works</h3>
<ul>
<li>Thank the team member who spotted the vial in the sharps container</li>
<li>Clean audit results shared at the team huddle, by name</li>
<li>Improvements suggested by staff adopted and credited — "Priya''s two-bin trolley mount" beats an anonymous policy line</li>
</ul>

<h3>Making It Normal</h3>
<p>The end state is boring: correct disposal is simply how things are done here, unremarkable and unremarked. You reach that state through visible leadership, fast feedback, and an environment where the right action is always the easy action.</p>

<h3>Practical Exercise</h3>
<p>Identify one visible waste behaviour you personally model this week — and one correction you will deliver calmly if needed. Write down how you will handle it if the person you correct is more senior than you.</p>'),

  ('Training Your Team and Building an Injectable Waste Safety Culture',
   'The Quick-Reference System and Keeping Culture Alive', 15, 3,
'<h2>Posters Do What Policies Cannot</h2>
<p>A policy is read once; a poster is read every day. Your quick-reference system is the interface between your training and the moment of decision.</p>

<h3>What Goes at Every Disposal Point</h3>
<table>
<thead>
<tr><th>Item</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td>Item-by-item routing table</td><td>The twenty items, mapped — updated whenever the menu changes</td></tr>
<tr><td>Three-question decision card</td><td>Sharp? Toxin contact? Other medicine contact? — the fallback for unlisted items</td></tr>
<tr><td>Incident instruction</td><td>Who to tell, what to log, never retrieve from a container</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Poster Hygiene</h3>
<p>Laminated, current, and actually at the disposal point — not in the staff room, not behind a door. A poster showing products you no longer use teaches the wrong list. Review all posters quarterly alongside your policy review.</p>
</div>

<h3>The Training Calendar</h3>
<ul>
<li><strong>Induction:</strong> the 30-minute session before any waste handling, all roles</li>
<li><strong>Annual refresher:</strong> the full session, updated content, all staff</li>
<li><strong>After any menu change:</strong> a 10-minute update on new products and their streams</li>
<li><strong>After any incident:</strong> a focused huddle on the cause — within the week</li>
<li><strong>Monthly:</strong> one drill from Module 7, rotating leaders</li>
</ul>

<h3>Signs Your Culture Is Holding</h3>
<ul>
<li>Team members correct each other without waiting for the lead</li>
<li>Misclassifications are reported the same day, by the person who made them</li>
<li>Bin scans stay clean for consecutive months</li>
<li>New starters adopt the standard within their first two weeks</li>
<li>Improvement suggestions keep arriving — a quiet suggestion box is a quiet team</li>
</ul>

<h3>Signs Your Culture Is Drifting</h3>
<ul>
<li>Corrections only ever come from the owner</li>
<li>The same misclassification recurs — training has stopped landing</li>
<li>Posters are stale or missing; rooms re-arranged without waste in mind</li>
<li>Incident log entries become rare while contractor complaints rise</li>
</ul>

<h3>Your Culture Checklist</h3>
<ol>
<li>Every role trained — injectors, reception, cleaning — with dated records</li>
<li>Competency ladder completed for every new starter</li>
<li>Quick-reference system current at every disposal point</li>
<li>Drills and refreshers running on the calendar</li>
<li>Leadership visibly modelling correct disposal weekly</li>
<li>Incident log active: reports encouraged, causes fixed, nobody punished for honesty</li>
</ol>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Your team is trained, competent, and correcting itself. Module 9 formalises that ongoing vigilance into an audit system — monitoring, documentation, and continuous improvement.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'safe-waste-protocols-injectable-therapies'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

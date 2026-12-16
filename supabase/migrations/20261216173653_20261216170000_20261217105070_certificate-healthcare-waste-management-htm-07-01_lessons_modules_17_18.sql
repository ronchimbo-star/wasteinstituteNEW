/*
# Populate lessons for HTM 07-01 Certificate course modules 17-18

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 17 and 18 of the
   "Certificate in Healthcare Waste Management" course, matching the established
   lesson HTML conventions.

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
  ('Staff Training and Competency: Building a Waste Safety Culture',
   'Designing Training That Changes Behaviour', 20, 1,
'<h2>Knowledge Is Not Competency</h2>
<p>The NHS Clinical Waste Strategy is explicit that all NHS staff should understand their waste management responsibilities and the compliance standards required of them — and that improving staff knowledge and skills around compliance requirements and accountabilities is a strategic priority. But a staff member who can recite the colour code is not the same as one who uses it on a busy afternoon. Training design determines which one you get.</p>

<div class="callout callout-info">
<h3>Design Principle</h3>
<p>Train the <strong>decision</strong>, not the list. Staff face one item at a time, at speed, in context. Sessions built around real items and real decisions transfer to the floor; sessions built around slide-deck regulations do not.</p>
</div>

<h3>The Effective Session Structure</h3>
<table>
<thead>
<tr><th>Segment</th><th>Duration</th><th>Content</th></tr>
</thead>
<tbody>
<tr><td>Objective</td><td>1 minute</td><td>"By the end you will route any item from this department correctly"</td></tr>
<tr><td>Core rules</td><td>5 minutes</td><td>Colour code for your streams; the decision sequence; the two prohibitions (no recapping, no retrieval)</td></tr>
<tr><td>Real-item practice</td><td>5 minutes</td><td>Sort actual items from your setting; staff call the stream and the reasoning</td></tr>
<tr><td>Scenario</td><td>2 minutes</td><td>One awkward case — contamination, uncertainty, or the infection-status question</td></tr>
<tr><td>Check</td><td>2 minutes</td><td>Every participant routes one item correctly, aloud, with reasoning</td></tr>
</tbody>
</table>

<h3>Learning Styles, Practically</h3>
<ul>
<li><strong>Visual:</strong> the station chart IS the training aid — teach from the poster that will hang there</li>
<li><strong>Kinaesthetic:</strong> hands-on container assembly, swan-neck practice on a training bag, a real sharps container to close and label</li>
<li><strong>Auditory/social:</strong> scenario discussions — "what would you do if…" beats "here is what you must…"</li>
</ul>

<h3>Checking Understanding: Three Methods</h3>
<ol>
<li><strong>Observation:</strong> watch a real disposal in the department — the only test that measures behaviour</li>
<li><strong>Questioning:</strong> scenario prompts at huddles ("patient with confirmed infection — where does the dressing go?")</li>
<li><strong>Documentation:</strong> audit records that show decisions were right without prompting</li>
</ol>
<p>A signed attendance sheet proves presence, not competence. Pair every training record with at least one observation.</p>

<div class="callout callout-warning">
<h3>The Turnover Tax</h3>
<p>High-turnover environments (care homes, bank and agency staff, locums) lose trained staff faster than they can train them. The countermeasure is a standing <strong>induction module</strong> — short, standard, mandatory before first shift — plus monthly refreshers for the core team. Untrained agency staff routing waste "like at the last place" is how stream contamination starts.</p>
</div>

<h3>Accountability Language</h3>
<p>Training must name accountabilities: who is responsible for what, and what happens when standards slip. The NHS strategy emphasises compliance accountabilities deliberately — staff who know the "why" (legal duties, colleague safety, cost consequences) sustain the behaviour; staff who know only the "what" lapse under pressure.</p>'),

  ('Staff Training and Competency: Building a Waste Safety Culture',
   'Training the Hard Cases: Turnover, Agency, and Locums', 15, 2,
'<h2>The Population That Training Systems Miss</h2>
<p>Permanent staff get the annual refresher. Everyone else — bank workers, agency nurses, locum GPs, contracted cleaners, students on placement — falls between systems. Yet these are often the very people making disposal decisions in your setting. This lesson builds a training approach that reaches the whole population.</p>

<h3>Map Your Training Population</h3>
<table>
<thead>
<tr><th>Group</th><th>Risk Profile</th><th>Training Answer</th></tr>
</thead>
<tbody>
<tr><td>Permanent clinical staff</td><td>Complacency drift</td><td>Annual refresher + observation</td></tr>
<tr><td>Bank/agency staff</td><td>No local knowledge; habits from elsewhere</td><td>Mandatory local induction before first shift</td></tr>
<tr><td>Locums/visiting clinicians</td><td>Transient; unknown standards</td><td>Local rules card at sign-in; lead briefs on arrival</td></tr>
<tr><td>Cleaning/domestic contractors</td><td>Handle waste daily; least trained</td><td>Contractor training clause + local walkthrough</td></tr>
<tr><td>Students/placement staff</td><td>Eager but untrained</td><td>Supervised disposals until competency confirmed</td></tr>
<tr><td>Reception/admin</td><td>Occasional waste contact</td><td>General stream rules + what they must never handle</td></tr>
</tbody>
</table>

<h3>The Induction Module (10 Minutes, Standard)</h3>
<ol>
<li>The streams in this setting and their bins (station chart walk-through)</li>
<li>Sharps rules: point-of-use disposal, no recapping, no retrieval</li>
<li>The infection-status question: who decides, where it is recorded</li>
<li>What to do with uncertainty: protective default, then ask the lead</li>
<li>Reporting: spills, injuries, wrong-bin events — no blame for reporting</li>
</ol>
<p>Deliver it the same way every time; record it the same way every time. Consistency is what makes it auditable.</p>

<div class="callout callout-warning">
<h3>The Contractor Clause</h3>
<p>If cleaners or porters are contracted, waste training responsibilities belong in the contract: who trains them, to what standard, with what evidence. A contractor whose staff have never seen your station charts will route your waste by their habits from other buildings.</p>
</div>

<h3>Competency Assessment Checklist</h3>
<ol>
<li>Routes five common items correctly with reasoning</li>
<li>Assembles and labels a sharps container correctly</li>
<li>Closes a bag with a swan-neck seal</li>
<li>States the two sharps prohibitions unprompted</li>
<li>Names the person to ask when uncertain</li>
<li>Knows the spill and injury reporting routes</li>
</ol>
<p>Six out of six before independent working; re-assess after long absence or role change.</p>

<h3>Refresher Rhythm That Actually Happens</h3>
<p>Annual full sessions are forgotten in months; the working rhythm is layered:</p>
<ul>
<li><strong>Monthly:</strong> two-minute huddle item (one scenario, one item sort)</li>
<li><strong>Quarterly:</strong> ten-minute refresher for the whole team, rotating topic</li>
<li><strong>Annually:</strong> full session with competency check, records filed</li>
</ul>'),

  ('Staff Training and Competency: Building a Waste Safety Culture',
   'The Training Pack: Templates, Records, and Wall Guides', 15, 3,
'<h2>Build Once, Reuse Forever</h2>
<p>This lesson assembles the module into reusable assets: a session template, a records format, and a station quick-reference guide.</p>

<h3>Training Session Template (Fill In Per Session)</h3>
<table>
<thead>
<tr><th>Field</th><th>Entry</th></tr>
</thead>
<tbody>
<tr><td>Date / time / duration</td><td></td></tr>
<tr><td>Department / audience / numbers</td><td></td></tr>
<tr><td>Objective (one sentence)</td><td></td></tr>
<tr><td>Items used for practice</td><td></td></tr>
<tr><td>Scenario covered</td><td></td></tr>
<tr><td>Check results (who passed the item-routing check)</td><td></td></tr>
<tr><td>Follow-up actions / who needs observation</td><td></td></tr>
<tr><td>Trainer signature</td><td></td></tr>
</tbody>
</table>

<h3>Training Records: What to Keep</h3>
<ol>
<li>Per-person record: name, role, induction date, refresher dates, competency check dates and outcomes</li>
<li>Per-session record: the template above, filed chronologically</li>
<li>Observation log: date, person, what was observed, outcome</li>
</ol>
<p>Keep records for at least as long as your policy''s review cycle requires, and produce them on request — inspectors ask for training records early, and gaps read as system gaps.</p>

<h3>The Station Quick-Reference Guide</h3>
<p>One page, laminated, at eye height:</p>
<ul>
<li><strong>The bins in this station:</strong> colour, stream, three example items each — specific to this room, not generic</li>
<li><strong>The two sharps prohibitions:</strong> never recap, never retrieve</li>
<li><strong>The uncertainty rule:</strong> protective default + who to ask</li>
<li><strong>The reporting line:</strong> who to tell about spills, injuries, wrong-bin events</li>
</ul>

<div class="callout callout-info">
<h3>Drill: The One-Minute Competency Sweep</h3>
<p>At a team huddle, hand each of three staff a different real item and ask: "bin, and why?" Log the outcomes on the session template. Three sweeps a month covers a small team entirely — and the log becomes your competency evidence without a single formal exam.</p>
</div>

<h3>Culture: The Part That Outlasts Training</h3>
<ul>
<li><strong>Leaders model it:</strong> the manager who visibly uses the correct bin teaches more than any session</li>
<li><strong>Correct publicly, correct without blame:</strong> "good catch" for reported problems; private coaching for errors</li>
<li><strong>Make it easy to be right:</strong> stocked stations and current charts prevent most errors before training is even relevant</li>
</ul>
<p>Training transfers knowledge; culture keeps it deployed. The two together are what inspectors describe as "staff understand their waste responsibilities" — the standard the NHS strategy sets.</p>

<div class="callout callout-info">
<h3>Module 17 Complete</h3>
<p>You can now design sessions that change behaviour, reach transient staff groups, and evidence competency over time. Module 18 connects waste management to its closest neighbour — infection prevention and control.</p>
</div>'),

  ('Infection Prevention and Control: The Link Between Waste and Infection Risk',
   'The Chain of Infection and the Waste Link', 20, 1,
'<h2>Two Disciplines, One System</h2>
<p>Waste management and infection prevention are inseparable. Waste mishandled becomes a transmission route; infection control done poorly generates waste that is dangerous, unclassifiable, or both. Standard Infection Prevention and Control Precautions (SICPs) explicitly include the safe disposal of waste — including sharps and spillages — alongside safe management of equipment and hand hygiene. This module connects the two disciplines so staff see one system, not two policies.</p>

<div class="callout callout-info">
<h3>The Chain of Infection</h3>
<p>Infectious agent → reservoir → exit → transmission → entry → susceptible host. Waste touches three links: it is a <strong>reservoir</strong> (bags of contaminated material), a <strong>transmission</strong> route (hands, trolleys, corridors), and an <strong>exit/entry</strong> hazard (sharps injuries, spill contact). Correct waste handling breaks all three.</p>
</div>

<h3>How Waste Decisions Are Infection Decisions</h3>
<table>
<thead>
<tr><th>Waste Behaviour</th><th>Infection Consequence</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste in general waste</td><td>Pathogens leave the controlled waste system entirely — cleaners and the public exposed</td></tr>
<tr><td>Overfilled bags, poor seals</td><td>Release during handling and transport; environmental contamination</td></tr>
<tr><td>Sharps in bags</td><td>Percutaneous exposure to waste handlers — the highest-consequence waste failure</td></tr>
<tr><td>Delayed removal from care areas</td><td>Reservoir builds at the point of care; cross-contamination risk</td></tr>
<tr><td>Covered spillage, wrong cleanup</td><td>Dissemination instead of containment</td></tr>
</tbody>
</table>

<h3>SICPs Applied to Waste</h3>
<ul>
<li><strong>Safe disposal of waste:</strong> immediate, at point of use, correct stream — every time</li>
<li><strong>Safe management of equipment:</strong> decontaminate or dispose correctly; waste decisions are part of the equipment lifecycle</li>
<li><strong>Hand hygiene:</strong> after every waste contact — bag handling, container movement, storage rounds</li>
<li><strong>PPE:</strong> appropriate to the waste being handled; contaminated PPE itself becomes waste in the correct stream</li>
</ul>

<h3>Infection Risks by Stream</h3>
<ul>
<li><strong>Sharps:</strong> bloodborne viruses — hepatitis B, hepatitis C, HIV; the sharps rules (Module 4) are IPC rules</li>
<li><strong>Infectious waste:</strong> cross-contamination via handling, storage, and transport failures</li>
<li><strong>Offensive waste:</strong> low infection risk but high offence/odour risk — misclassification into general waste creates public exposure to body fluids</li>
<li><strong>Cytotoxic waste:</strong> toxic exposure risk alongside infection risk — purple stream discipline is both an IPC and COSHH matter</li>
</ul>

<div class="callout callout-warning">
<h3>The Cross-Reading Inspector</h3>
<p>IPC inspections read waste behaviour as IPC evidence. A ward where clinical waste sits unsealed in corridors is failing infection control — whatever the IPC policy says. Align the two policies (Module 16''s integration rule) and train them as one system.</p>
</div>'),

  ('Infection Prevention and Control: The Link Between Waste and Infection Risk',
   'Spillage Management: Blood and Body Fluids', 15, 2,
'<h2>The Spill Sequence</h2>
<p>Blood and body fluid spills require immediate, sequenced action. The protocol:</p>
<ol>
<li><strong>Prevent access</strong> to the area — cordon or redirect; nobody walks through a spill</li>
<li><strong>Put on PPE:</strong> apron and gloves (eye protection where splash risk exists)</li>
<li><strong>Apply disinfectant granules</strong> to congeal the spill, or make up disinfectant solution at <strong>10,000 ppm available chlorine</strong> and leave it for at least two minutes</li>
<li><strong>Pick up congealed material</strong> with a scoop and scraper or disposable paper towels — never your hands, even gloved, against sharp-contamination risk</li>
<li><strong>Place into the appropriate waste bag</strong> — clinical stream per the spill''s composition and source</li>
<li><strong>Clean the area thoroughly</strong> with disinfectant solution and dry it</li>
<li><strong>Dispose of equipment and PPE</strong> used in the cleanup into the correct waste stream</li>
<li><strong>Damp-mop the affected area</strong> for general cleaning; <strong>never use mops to pick up blood</strong></li>
</ol>

<div class="callout callout-danger">
<h3>The Mop Rule</h3>
<p>Mops are for final damp-mopping after cleanup — never for picking up blood or congealed material. A mop used on blood disseminates contamination across every surface it subsequently touches.</p>
</div>

<h3>Worked Decisions</h3>
<h4>Blood spill from a venepuncture site in a treatment room</h4>
<p>Full sequence above; cleanup materials and PPE into clinical waste; spill kit restocked immediately after.</p>

<h4>Urine spill, patient with no known infection</h4>
<p>Clean and dry with general-purpose procedure; no chlorine disinfectant required for routine urine on intact surfaces — per local cleaning policy. The absorbed materials are offensive stream at most.</p>

<h4>Spill involving sharps that fell with the fluid</h4>
<p>Sharps first — retrieved with tongs/forceps into a sharps container, never by hand — then the spill sequence. The combination is why spill kits carry forceps.</p>

<h4>Spill in a public corridor</h4>
<p>Prevent access immediately (a colleague stands guard while kit is fetched); treat as above; document. Public-area spills also raise the question of how the fluid got there — a waste-handling failure upstream deserves its own investigation.</p>

<h3>The Spillage Response Kit</h3>
<table>
<thead>
<tr><th>Item</th><th>Standard</th></tr>
</thead>
<tbody>
<tr><td>Disinfectant granules</td><td>In date; sufficient volume for the area''s risk</td></tr>
<tr><td>Chlorine disinfectant/tablets</td><td>Capable of 10,000 ppm available chlorine solution</td></tr>
<tr><td>Scoop and scraper</td><td>Single-use or dedicated; disposable towels</td></tr>
<tr><td>PPE</td><td>Aprons, gloves; eye protection where splash risk</td></tr>
<tr><td>Forceps/tongs</td><td>For sharps encountered in spills</td></tr>
<tr><td>Clinical waste bag</td><td>Correct stream for the setting</td></tr>
<tr><td>Instructions</td><td>The sequence, laminated, inside the kit</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Kit Placement</h3>
<p>Kits belong wherever blood spills are plausible: treatment rooms, phlebotomy areas, theatres, and any point of blood-drawn procedures. A kit that must be fetched from another floor is a kit that is not used in time.</p>
</div>'),

  ('Infection Prevention and Control: The Link Between Waste and Infection Risk',
   'The Spillage Drill and IPC-Waste Integration Checklist', 15, 3,
'<h2>Drill the Spill Before It Happens</h2>
<p>Spillage response is a sequence under time pressure — exactly the kind of skill that must be rehearsed, not read. Run the drill; audit the integration; close the loop.</p>

<h3>The Spillage Drill (10 Minutes, Twice Yearly + New Starters)</h3>
<ol>
<li>Simulate a blood spill (training fluid) in a controlled area</li>
<li>One staff member performs the full sequence: access control, PPE, granules/solution, two-minute contact time, pickup with scoop, bagging, cleaning, damp-mop, PPE disposal</li>
<li>Team observes against the checklist; facilitator logs deviations</li>
<li>Debrief: what was slow, what was skipped, what the kit was missing</li>
<li>Restock the kit used — drill kits revert to ready state same-day</li>
</ol>

<h3>Spill Drill Observation Checklist</h3>
<table>
<thead>
<tr><th>Step</th><th>Observed Correctly?</th></tr>
</thead>
<tbody>
<tr><td>Access prevented before cleanup started</td><td></td></tr>
<tr><td>PPE applied in correct order</td><td></td></tr>
<tr><td>Contact time respected (two minutes minimum)</td><td></td></tr>
<tr><td>No hand contact with congealed material</td><td></td></tr>
<tr><td>Waste bagged to correct stream, sealed, labelled</td><td></td></tr>
<tr><td>Mop used only for final damp-mop</td><td></td></tr>
<tr><td>Kit restocked and incident documented</td><td></td></tr>
</tbody>
</table>

<h3>IPC-Waste Integration Checklist (Quarterly)</h3>
<ol>
<li>Waste policy and IPC policy cross-referenced, no contradictions</li>
<li>Every clinical area''s station meets standard (Module 11 check)</li>
<li>Spill kits present, in date, and staff can locate them blindfolded-fast</li>
<li>Infection-status information reaches the waste decision point (how staff know a patient''s status)</li>
<li>Sharps injuries and near-misses reviewed jointly by waste and IPC leads</li>
<li>Hand hygiene practice observed after waste-handling tasks</li>
<li>Contracted cleaners included in both systems'' training and audit</li>
</ol>

<div class="callout callout-info">
<h3>The Joint Review Meeting</h3>
<p>Once a quarter, the waste lead and IPC lead review together: incidents, audit findings, stream changes, and upcoming service changes that affect either discipline. Fifteen minutes; shared log; actions with owners. This meeting is where "waste management and infection prevention are inseparable" becomes an operating fact rather than a slogan.</p>
</div>

<h3>From Findings to Training</h3>
<p>Every spill drill deviation and every integration-check failure becomes a training point at the next huddle — named as a system item ("our kit is missing forceps"), not an accusation. Findings handled this way build the culture that reports problems early, which is the IPC-waste system''s real defence.</p>

<div class="callout callout-info">
<h3>Module 18 Complete</h3>
<p>You now understand the infection logic behind every waste rule, can run spillage response to protocol, and can integrate the two disciplines through joint review. Module 19 prepares you to demonstrate all of it to an inspector.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
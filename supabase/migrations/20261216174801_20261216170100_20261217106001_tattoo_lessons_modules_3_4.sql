/*
# Populate lessons for Best Practice Tattoo Studio course modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
   the "Best Practice Tattoo Studio Clinical Waste Setup" course, matching the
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
  ('Sharps Containers for Tattoo Studios: Selection, Positioning, and Fill-Line Management',
   'Choosing Compliant Sharps Containers', 20, 1,
'<h2>The Non-Negotiable Standard</h2>
<p>Byelaws require tattoo needles to be placed after use in <strong>separate, covered, leak-proof boxes designed for the purpose</strong>. In practice this means a sharps container conforming to BS 7320 / BS EN ISO 23907 — rigid, puncture-resistant, with a temporary closure and a permanent lock once closed. Improvised containers — coffee tins, detergent bottles, lidded tubs — do not satisfy the byelaws and will be flagged at inspection.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The container protects everyone downstream of the artist: cleaning staff, colleagues, waste handlers, and the final treatment facility. A used tattoo needle can carry bloodborne viruses; a single protruding needle in a bag is a realistic exposure event. The container is the control measure.</p>
</div>

<h3>What a Compliant Container Must Have</h3>
<table>
<thead>
<tr><th>Feature</th><th>Why It Matters</th></tr>
</thead>
<tbody>
<tr><td>Rigid, puncture-resistant walls</td><td>Needles must never be able to penetrate the sides or base</td></tr>
<tr><td>Temporary closure (a partial lid position)</td><td>Lets you close the aperture between sessions so items cannot fall out or be reached in</td></tr>
<tr><td>Permanent lock (final closure)</td><td>Once sealed for collection, the container cannot be reopened safely</td></tr>
<tr><td>Fill line marked by the manufacturer</td><td>The visible limit beyond which the container must not be used</td></tr>
<tr><td>Leak-proof base and seams</td><td>Residual blood and ink must not escape during storage or transport</td></tr>
<tr><td>Label panel (studio name, start date)</td><td>Ties the container to your premises for the transfer note</td></tr>
<tr><td>Stable base or wall bracket</td><td>A container knocked off a bench by a client or pet is a spill event</td></tr>
</tbody>
</table>

<h3>Sizing for Studio Reality</h3>
<ul>
<li><strong>1–2 litre containers</strong> suit single stations and mobile artists — compact, but they fill fast during busy multi-session days</li>
<li><strong>3–5 litre containers</strong> are the workhorse for most permanent workstations</li>
<li><strong>Larger containers</strong> risk sitting half-full for weeks; a container that outlives its label ink or its start date is a hygiene problem in its own right</li>
</ul>
<p>Match size to actual weekly volume, not aspirations. Two chairs producing 15–20 cartridges per day will fill a 3–5 litre container in roughly a fortnight — a good cadence.</p>

<div class="callout callout-warning">
<h3>The Overfilling Problem</h3>
<p>Some local authority guidance has advised changing sharps containers as early as one-quarter full to reduce overfilling risk. The practical rule all guidance shares: <strong>never fill past the manufacturer''s fill line</strong>, and never wait until the container is completely full or difficult to close. Needles protruding through the aperture are the classic cause of studio sharps injuries. If your weekly volume is so low that containers rarely approach the line, choose smaller containers so they turn over regularly.</p>
</div>

<h3>Shopping List Questions for Your Supplier</h3>
<ol>
<li>Does the container conform to BS 7320 / BS EN ISO 23907?</li>
<li>What sizes are available, and what is the fill-line level on each?</li>
<li>Do you supply wall brackets or benches mounts?</li>
<li>Are the containers compatible with your collection service (single-use vs reusable streams)?</li>
<li>What is the minimum order, and can we mix sizes?</li>
</ol>

<h3>Practical Exercise</h3>
<p>Check every container currently in your studio against the seven-feature table above. Note any container that is improvised, missing a temporary closure, unlabelled, or past its fill line. That list is your container replacement order — write it today.</p>'),

  ('Sharps Containers for Tattoo Studios: Selection, Positioning, and Fill-Line Management',
   'Positioning Containers at the Point of Use', 15, 2,
'<h2>The Point-of-Use Principle</h2>
<p>Every workstation needs its own sharps container within <strong>arm''s reach of the tattoo chair</strong>. The reason is behavioural: the safe sequence is needle-out-of-skin straight into the container, with no walking, no recapping, no laying the cartridge on the bench "for a second". Distance is what turns safe disposal into an injury story.</p>

<h3>Placement Rules</h3>
<ul>
<li>Within <strong>arm''s reach</strong> of the working position — on the trolley, a bench mount, or a wall bracket beside the chair</li>
<li>Visible from the working position without the artist turning fully away from the client</li>
<li>On a <strong>stable surface or fixed mount</strong> — never on the floor, never on a drawer that gets opened mid-session</li>
<li>Temporary closure engaged whenever the station is not in active use</li>
<li>Out of reach of clients'' belongings, children, and pets in open-plan or semi-public spaces</li>
</ul>

<div class="callout callout-info">
<h3>One Container Per Station</h3>
<p>A single shared container across the room means artists carry used cartridges or hold them in their non-dominant hand — both are recognised injury mechanisms. Containers are cheap; a needlestick exposure involving a client''s blood is not. Buy one per chair.</p>
</div>

<h3>Assembly and Start-Up</h3>
<p>Every container must be correctly assembled and signed on before first use:</p>
<ol>
<li>Assemble per the manufacturer''s instructions — most push-fit lids require firm pressure until they click</li>
<li>Write the <strong>studio name</strong> and the <strong>date of first use</strong> on the label panel</li>
<li>Engage the temporary closure</li>
<li>Record the container in your waste log (start date, station location) so overdue containers get caught at audit</li>
</ol>

<h3>Common Positioning Failures</h3>
<table>
<thead>
<tr><th>Failure</th><th>Consequence</th></tr>
</thead>
<tbody>
<tr><td>Container on the floor beside the chair</td><td>Kicked, spilled, or reached into by children; awkward, unsafe posture when disposing</td></tr>
<tr><td>Container behind the artist, requiring a turn</td><td>Cartridges laid down "temporarily" and forgotten; two-handed repositioning</td></tr>
<tr><td>One container shared between two chairs</td><td>Cross-studio carrying; queueing at the bin with a used sharp in hand</td></tr>
<tr><td>Container on a wheeled trolley top shelf</td><td>Trolley moved mid-session with an open container aboard</td></tr>
<tr><td>Aperture left open between clients</td><td>Items can be retrieved by children or clients; contamination of the surround</td></tr>
</tbody>
</table>

<h3>Positioning Checklist</h3>
<ol>
<li>One assembled, labelled container per workstation, within arm''s reach</li>
<li>Mounted or placed so it cannot be knocked over during a session</li>
<li>Temporary closure engaged between clients and at closing time</li>
<li>Fill line clearly visible — no stickers or cloths covering it</li>
<li>A one-page "dispose at point of use" notice displayed beside the container</li>
</ol>

<h3>Practical Exercise</h3>
<p>Sit in each of your tattoo chairs and go through the motions of finishing a session. Can you reach the container without standing, turning your back to the client, or setting a used cartridge down on any surface? If any answer is no, move the container or add a bench mount today.</p>'),

  ('Sharps Containers for Tattoo Studios: Selection, Positioning, and Fill-Line Management',
   'Fill Lines, Closure, Damage, and the Container Lifecycle', 15, 3,
'<h2>The Container Lifecycle</h2>
<p>Every container passes through five stages, and each has a rule: <strong>assemble and label</strong> → <strong>use to the fill line</strong> → <strong>close and lock</strong> → <strong>store securely</strong> → <strong>hand to the registered carrier with paperwork</strong>. Skipping the rules at any stage creates the injury and compliance risks the other stages exist to prevent.</p>

<h3>Managing the Fill Line</h3>
<ul>
<li>Check fill levels at the end of each working day — it takes ten seconds per station</li>
<li>Change the container when contents reach the manufacturer''s fill line — typically around three-quarters full</li>
<li>Never shake a container down, press contents in, or retrieve anything from the aperture — ever</li>
<li>If a container approaches the line mid-session, finish the session with it and change it before the next client</li>
</ul>

<div class="callout callout-warning">
<h3>The Retrieval Rule</h3>
<p>The single most dangerous habit in any studio is reaching into or shaking down a sharps container — usually to "make more room" or retrieve a dropped item. There is no safe version of this. If something must be recovered (for example, a client''s property), the container is treated as compromised: seal it, place it inside a secondary rigid container, and contact your waste contractor for guidance.</p>
</div>

<h3>Closing and Storing Full Containers</h3>
<ol>
<li>Engage the temporary closure while still at the station, away from the working zone</li>
<li>Press the lid to <strong>permanent lock</strong> — confirm it cannot reopen</li>
<li>Record the closure date in your waste log</li>
<li>Move the sealed container to your secure storage area — above floor level, locked, out of reach of clients and visitors, pending collection</li>
</ol>

<h3>Damaged Containers</h3>
<p>If a container is cracked, punctured, leaking, or its lid fails:</p>
<ul>
<li><strong>Do not attempt to transfer sharps to another container</strong></li>
<li>Seal the damaged container within a secondary rigid container if possible and label it clearly</li>
<li>Contact your waste contractor for disposal guidance</li>
<li>Document the incident and check the positioning failure that caused it</li>
</ul>

<h3>Frequency Planning</h3>
<table>
<thead>
<tr><th>Studio Profile</th><th>Suggested Container Size</th><th>Expected Change Cadence</th></tr>
</thead>
<tbody>
<tr><td>One chair, 3–4 sessions/week</td><td>1–2 litre</td><td>Every 3–6 weeks</td></tr>
<tr><td>Two chairs, full days</td><td>3–5 litre</td><td>Every 2–4 weeks</td></tr>
<tr><td>Three-plus chairs or piercing</td><td>3–5 litre per station</td><td>Every 1–3 weeks</td></tr>
</tbody>
</table>
<p>Match your collection frequency to this cadence — a studio producing a full container every two weeks does not need weekly clinical waste collection, but a monthly collection risks sealed containers queueing in storage. Check with your waste contractor for the most economical compliant schedule.</p>

<h3>Practical Exercise</h3>
<p>Add a "sharps container check" line to your closing routine: fill level, temporary closure engaged, label legible, log updated. Run it for a week, then review the log. Any container older than its expected cadence without reaching the fill line is a signal to downsize.</p>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now select, position, and manage compliant sharps containers through their full lifecycle. Module 4 attacks the behaviours — recapping and carrying sharps — that container systems exist to eliminate.</p>
</div>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Studio Carrying',
   'Why Recapping and Carrying Cause Injuries', 20, 1,
'<h2>The Two Behaviours Behind Most Studio Injuries</h2>
<p>Nearly every avoidable sharps injury in a tattoo studio traces back to one of two behaviours: <strong>recapping</strong> a needle, or <strong>carrying</strong> a used sharp across the room to a shared container. Both turn a controlled moment — the needle leaving the skin — into a fumbling, distracted one.</p>

<h3>Why Recapping Is Banned</h3>
<p>Recapping requires the two hands that just handled a contaminated sharp to guide a needle point back into a small plastic opening — usually by feel, sometimes one-handed, always with the cap wobbling. This is precisely how percutaneous exposure injuries happen. Health and safety guidance for tattooing is unambiguous: needles must go from the skin into a sharps container with <strong>no recapping and no intermediate handling</strong>.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The safe disposal sequence is one motion: <strong>needle out of skin → straight into the container</strong>. Any step in between — a cap, a bench, a walk, a pause — is a deviation from the safe system of work you are legally expected to maintain.</p>
</div>

<h3>Why Carrying Is the Quiet Killer</h3>
<ul>
<li>A cartridge held in the non-dominant hand while the artist tidies with the dominant hand is one reflex spasm from injury</li>
<li>Used needles laid on the bench "for a second" get swept into cloths, grabbed with gloves, or brushed to the floor</li>
<li>Walking to a shared bin means passing clients, trolleys, and cables with an open contaminated sharp</li>
<li>Multiple used cartridges accumulated in a tray create a loose pile of needle points that move unpredictably</li>
</ul>

<h3>Where the Law Sits</h3>
<table>
<thead>
<tr><th>Obligation</th><th>Source</th><th>What It Means for Your Studio</th></tr>
</thead>
<tbody>
<tr><td>Provide a safe system of work</td><td>Health and Safety at Work etc. Act 1974</td><td>Written disposal procedure: point-of-use, no recapping</td></tr>
<tr><td>Suitable receptacles at point of use</td><td>Local authority byelaws</td><td>A compliant container at every station, within reach</td></tr>
<tr><td>Risk assessment</td><td>Management of Health and Safety at Work Regulations 1999</td><td>Document the disposal sequence as an assessed, controlled step</td></tr>
<tr><td>Report and investigate injuries</td><td>RIDDOR 2013</td><td>Sharps injuries assessed for reportability; accident book entry always</td></tr>
</tbody>
</table>

<h3>The Reframe That Changes Behaviour</h3>
<p>Artists recap because it feels tidier, or because a cap "makes the station safer" before cleaning. Reframe it: a used cartridge sitting uncapped in an open container is <strong>safer</strong> than the same cartridge recapped and carried. The container is the safety device — not the cap. Once a whole studio internalises this, the behaviour change sticks.</p>

<h3>Practical Exercise</h3>
<p>Write down your current disposal sequence, step by step, exactly as it happens today — including any "occasional" recapping or carrying. Then mark every step that would fail the one-motion principle. That marked list is your personal gap analysis for the next lesson, where we build the replacement routine.</p>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Studio Carrying',
   'Building the One-Motion Disposal Routine', 15, 2,
'<h2>The Standard Sequence</h2>
<p>Make this the only permitted way a used sharp leaves the skin in your studio. Print it, teach it, and audit it:</p>
<ol>
<li><strong>Finish the pass.</strong> Withdraw the needle from the skin.</li>
<li><strong>Move directly to the container.</strong> Eyes on the needle point, not the bin lid — the aperture is already open (temporary closure disengaged while working).</li>
<li><strong>Drop, do not push.</strong> Release the cartridge into the aperture. Never press down on contents or push items in with a finger.</li>
<li><strong>Engage temporary closure</strong> if stepping away from the station or finishing the session.</li>
<li><strong>Gloves off, hands washed</strong> per your infection control procedure.</li>
</ol>

<h3>Handling Machine Setups and Mid-Session Changes</h3>
<ul>
<li><strong>Needle changes mid-session:</strong> old cartridge goes to the container before the new one is opened — never both in hand at once</li>
<li><strong>Grips, tips, and tubes:</strong> single-use versions go into the clinical waste bag; reusable steel parts go into your reprocessing container — never loose in a pocket or tray</li>
<li><strong>Razors:</strong> straight into the sharps container after site prep — never into a bag where they can cut through</li>
<li><strong>Broken cartridges or dropped needles:</strong> use tongs or a scoop-and-sweep card, never gloved fingers; the recovery tool then goes in the sharps container too</li>
</ul>

<h3>What To Do When the Routine Breaks</h3>
<table>
<thead>
<tr><th>Situation</th><th>The Safe Response</th></tr>
</thead>
<tbody>
<tr><td>Needle dropped on the floor mid-session</td><td>Warn everyone to freeze, recover with tongs/scoop into the sharps container, clean the area per your procedure</td></tr>
<tr><td>Container not reachable at the moment of disposal</td><td>Hold the cartridge point-down over the sharps container''s side and step to it — never lay it down, never hand it to anyone</td></tr>
<tr><td>Needle stuck in gauze or a wipe</td><td>Lift the whole item carefully, needle uppermost, and place it entire into the sharps container</td></tr>
<tr><td>Client moves suddenly during disposal</td><td>Pause, steady, then complete the disposal — never rush the motion because of a wriggle</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Never Recap — Including "Just to Move It"</h3>
<p>Every exemption artists invent — moving to the bin, tidying the trolley, protecting a colleague — is answered the same way: bring the container closer, or hold the sharp point-down and carry it directly. Recapping to solve a positioning problem means the positioning is wrong. Fix Module 3''s positioning rules instead.</p>
</div>

<h3>Writing It Into Your System</h3>
<ul>
<li>Add the five-step sequence, word for word, to your written waste and infection control procedures</li>
<li>Add "no recapping, no benching, no carrying" as a specific clause in your guest artist agreement</li>
<li>Display the sequence beside every sharps container — the notice is your defence that a safe system existed</li>
</ul>

<h3>Practical Exercise</h3>
<p>Run a self-audit tomorrow: every time you dispose of a sharp, tick off the five steps in your head. Note any step you skipped and why. Most artists discover their failure point is step 2 — the container was not actually in reach. Fix the positioning, and the routine fixes itself.</p>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Studio Carrying',
   'Sharps Injury Response, Reporting, and Drills', 15, 3,
'<h2>First Aid: The First Two Minutes</h2>
<p>If you or a colleague sustains a sharps injury:</p>
<ol>
<li><strong>Encourage bleeding gently</strong> under running water — do not scrub</li>
<li><strong>Wash</strong> the wound with soap and running water for two minutes</li>
<li><strong>Do not suck</strong> the wound</li>
<li><strong>Dry and cover</strong> with a waterproof dressing</li>
<li><strong>Seek urgent medical advice</strong> — occupational health, GP, or A&E — because time-sensitive preventive treatment (notably for hepatitis B) may be available</li>
</ol>
<p>For splashes of blood onto eyes, mouth, or broken skin: irrigate thoroughly with water and follow the same reporting path.</p>

<h3>Documentation and Reporting</h3>
<ul>
<li>Record every injury in the <strong>accident book</strong> — however minor, and even when the needle was your own clean skin contact</li>
<li>Record the client and circumstances so a bloodborne virus exposure risk can be assessed</li>
<li>A <strong>RIDDOR 2013</strong> report to the HSE is required where a sharps injury involves a needle known to contain blood contaminated with a bloodborne virus (hepatitis B, hepatitis C, or HIV) — assess each case against current HSE guidance and report accordingly</li>
<li>Keep a record of the follow-up action taken and the outcome</li>
</ul>

<div class="callout callout-danger">
<h3>Do Not Investigate Alone</h3>
<p>A needlestick from a client whose blood status is unknown is a medical event, not a studio matter. The injured person sees a clinician the same day. The investigation of <em>how</em> it happened happens afterwards — and always ends with the question "which of our five steps was skipped, and why?"</p>
</div>

<h3>Learning From Every Injury</h3>
<p>Every injury, including near-misses, should trace back to a skipped step in the disposal routine or a positioning failure. Feed the finding back into your system: move the container, add a bench mount, re-brief the team, update the written procedure. Studios that treat injuries as system failures rather than personal failures stop having them.</p>

<h3>Team Drills</h3>
<ul>
<li><strong>Monthly spot-check:</strong> watch one disposal per artist; confirm the five-step sequence was followed</li>
<li><strong>Quarterly drill:</strong> stage a dropped-needle scenario; confirm everyone knows the freeze-recover-clean response</li>
<li><strong>Induction drill:</strong> every new artist (including guests) demonstrates point-of-use disposal before their first paid session</li>
<li><strong>After any injury:</strong> full team re-brief within a week, with the change made visible (moved container, new notice, updated procedure)</li>
</ul>

<h3>Your Injury Response Checklist</h3>
<ol>
<li>First aid steps posted where everyone can see them (washroom door is ideal)</li>
<li>Accident book accessible and used</li>
<li>Named contact and phone number for urgent medical advice kept with the first aid kit</li>
<li>RIDDOR decision recorded for every injury, even when the answer is "not reportable"</li>
<li>Written follow-up: cause identified, system changed, team briefed, dated and signed</li>
</ol>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>Your studio now has the behaviours locked down: point-of-use disposal, no recapping, no carrying, and a practiced injury response. Module 5 tackles the stream artists ask about most — what to do with leftover ink, pigments, and contaminated consumables.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'best-practice-tattoo-studio-clinical-waste-setup'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
/*
# Populate lessons for Clinical Waste Management for Beauty Professionals, modules 13-14

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 13 and 14 of
   the "Clinical Waste Management for Beauty Professionals" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Module 13 covers working with waste carriers and documentation; module 14
     covers common mistakes and real-world salon scenarios.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Working with Waste Carriers and Maintaining Documentation',
   'Choosing and Contracting a Waste Carrier', 20, 1,
'<h2>Your Contractor Is Part of Your Compliance System</h2>
<p>Your waste carrier determines whether your careful segregation survives to treatment, whether your documentation is right the first time, and whether problems become emails or enforcement. Choosing well — and managing the relationship actively — is a compliance skill, not just a purchasing decision.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Hiring a registered carrier does not transfer your Duty of Care. It fulfils part of it. Everything the contractor does with your waste is still traceable to you — which is why verifying and monitoring the carrier is a Section 34 obligation, not a courtesy.</p>
</div>

<h3>What to Verify Before Signing</h3>
<table>
<thead>
<tr><th>Check</th><th>What Good Looks Like</th><th>Why It Matters</th></tr>
</thead>
<tbody>
<tr><td>Waste carrier registration</td><td>Registration number given, checked on the Environment Agency public register (or Scottish / NI equivalent), recorded in your file</td><td>Using an unregistered carrier is your offence</td></tr>
<tr><td>Permitted streams</td><td>Contract lists every stream you produce: hygiene, orange clinical, sharps, medicinal / cytotoxic, hazardous chemicals</td><td>A carrier who cannot take a stream leaves you with an uncollected hazardous waste problem</td></tr>
<tr><td>Treatment routes</td><td>Contractor can state where each stream goes (incineration, alternative treatment, energy-from-waste)</td><td>Section 34 expects you to exercise control over downstream disposal</td></tr>
<tr><td>Documentation process</td><td>Consignment notes produced correctly first time, with correct EWC codes; duty of care questionnaires completed</td><td>You sign the description — errors become your false statements</td></tr>
<tr><td>Collection frequency</td><td>Matched to your measured volumes, with seasonal flexibility</td><td>Overflow and long accumulation are the most visible failures</td></tr>
<tr><td>Containers supplied</td><td>Correct colours, pedal bins, sharps containers, liner stock</td><td>Poor equipment guarantees poor segregation</td></tr>
</tbody>
</table>

<h3>The Duty of Care Questionnaire</h3>
<p>Most reputable carriers will ask you to complete a waste description questionnaire. Complete it honestly and precisely: it is the baseline description of your waste against which everything downstream is checked. Update it whenever your services change — adding injectables, nail chemistry, or new skin-piercing treatments all change the answer.</p>

<h3>Price vs Compliance</h3>
<p>The cheapest quote is frequently cheap because it assumes the lowest-cost stream mix — counting on the "everything orange" habit this course dismantles. A carrier quoting without seeing your volumes and streams is guessing. Give two or three carriers your actual weekly volumes by stream (from the exercises in earlier modules) and compare like with like — including container supply, frequency flexibility, and documentation quality.</p>

<div class="callout callout-warning">
<h3>Red Flags</h3>
<ul>
<li>Reluctance to provide a carrier registration number</li>
<li>Offers to "save you money" by describing clinical waste as general or hygiene waste</li>
<li>No interest in your duty of care questionnaire or your stream volumes</li>
<li>Cash payments, no paperwork, or verbal-only agreements</li>
<li>Vague answers about where waste goes after collection</li>
</ul>
<p>Any one of these is a reason to walk away; more than one is a pattern you cannot afford to be associated with. If waste traced to you is found fly-tipped, investigators start with the paper trail — and an unregistered or vague carrier makes your file look complicit even when you were not.</p>
</div>

<h3>Practical Exercise</h3>
<p>Write down your current carrier''s registration number, the date you verified it, and which streams your contract covers. Any blank is a task: verify it this week and file the evidence.</p>'),

  ('Working with Waste Carriers and Maintaining Documentation',
   'The Documentation System That Survives an Audit', 15, 2,
'<h2>Documentation Is the Course''s Spine</h2>
<p>Every module so far has ended with paperwork. This lesson consolidates it into one system you can maintain in minutes per week. The test it must pass: <strong>a stranger — an inspector, an auditor, a new salon manager — can reconstruct your waste compliance from the file alone.</strong></p>

<h3>The File Structure</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Retention</th></tr>
</thead>
<tbody>
<tr><td>1. Contract</td><td>Signed agreement, schedule of streams and frequency, container schedule</td><td>Life of contract + 1 year</td></tr>
<tr><td>2. Carrier verification</td><td>Registration number, public register check date and screenshot/printout</td><td>Current + each annual re-check</td></tr>
<tr><td>3. Duty of care questionnaire</td><td>Completed description of your waste, updated on service change</td><td>Current + previous version</td></tr>
<tr><td>4. Consignment notes</td><td>Every hazardous collection: orange clinical, sharps, medicinal, cytotoxic, chemicals</td><td>3 years (minimum)</td></tr>
<tr><td>5. Transfer notes</td><td>Annual note + collection records for non-hazardous controlled waste</td><td>2 years minimum; align with contract cycle</td></tr>
<tr><td>6. Audits and logs</td><td>Weekly stream audits, drills, incidents, near-misses</td><td>2 years</td></tr>
<tr><td>7. Training</td><td>Per-staff induction and refresher records</td><td>Employment + 1 year</td></tr>
<tr><td>8. Policies</td><td>Waste policy, sharps policy, spillage and injury procedures</td><td>Current + previous annual versions</td></tr>
</tbody>
</table>

<h3>Consignment Note Anatomy</h3>
<p>When a note arrives (paper or electronic), check before filing:</p>
<ol>
<li>Your premises details are complete and correct</li>
<li>EWC codes match the streams actually collected</li>
<li>Quantities are plausible against your volumes — not rounded guesses</li>
<li>The carrier''s details and registration are present</li>
<li>The collection date matches your records</li>
</ol>
<p>An error is fixed now, in a two-minute phone call — not discovered in year three during an audit, when the trail is cold.</p>

<div class="callout callout-info">
<h3>Electronic Systems</h3>
<p>Many contractors now run electronic consignment (edoc) systems. The legal requirements are identical: same codes, same retention, same accuracy. Your obligation is to make sure you can access and retrieve the records — download PDFs into your file periodically rather than relying solely on a portal login that outlives your contract.</p>
</div>

<h3>The Weekly Fifteen Minutes</h3>
<ul>
<li>File any new notes, checking them first</li>
<li>Log the week''s audit findings</li>
<li>Check the store against collection frequency — is anything accumulating?</li>
<li>One-line entry: date, what was checked, anything found</li>
</ul>
<p>That is the entire documentation workload when the system runs. The reason audits fail is not volume of paperwork — it is paperwork accumulated in bursts and never checked at the point of creation.</p>'),

  ('Working with Waste Carriers and Maintaining Documentation',
   'Managing the Relationship: Reviews, Problems, and Endings', 15, 3,
'<h2>Quarterly Contract Reviews</h2>
<p>Twice a year — or quarterly in a growing salon — hold a short, structured review of the waste contract. It takes 20 minutes and prevents most of the escalations this module describes:</p>
<ol>
<li><strong>Volumes vs frequency</strong> — is anything accumulating between collections?</li>
<li><strong>Contamination and refusals</strong> — any events this period, causes, fixes</li>
<li><strong>Documentation quality</strong> — notes correct first time? codes right?</li>
<li><strong>Service changes</strong> — new treatments added? streams changed? questionnaire updated?</li>
<li><strong>Cost per stream</strong> — is correct segregation showing its savings?</li>
</ol>

<h3>Managing Problems</h3>
<table>
<thead>
<tr><th>Problem</th><th>First Response</th><th>Escalation</th></tr>
</thead>
<tbody>
<tr><td>Missed collections (once)</td><td>Report same day; secure storage in the interim</td><td>Log it; watch for a repeat</td></tr>
<tr><td>Missed collections (repeated)</td><td>Written escalation to account manager; frequency review</td><td>Formal service review; consider re-tender if unresolved</td></tr>
<tr><td>Documentation errors</td><td>Return the note for correction <strong>before</strong> filing</td><td>Written record of the error pattern; raise at review</td></tr>
<tr><td>Refused collection (contamination)</td><td>Audit the stream, retrain, re-present corrected waste</td><td>Ask for the contractor''s contamination report; act on it</td></tr>
<tr><td>Price rises</td><td>Request the per-stream breakdown</td><td>Re-quote against your actual measured volumes, not estimates</td></tr>
<tr><td>Container supply failures</td><td>Chase; keep a container stock buffer</td><td>Contract review item with dates</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Never Clear a Backlog Improvisationally</h3>
<p>When collections fail, the temptation is to hand bags to any available carrier or take waste to the tip. Orange clinical waste, sharps containers, medicinal waste, and hazardous chemicals <strong>cannot go to a household waste site or an unlicensed carrier at all</strong> — and doing so is a serious Section 34 breach. Secure storage plus escalation is the only correct response.</p>
</div>

<h3>Changing Contractor</h3>
<p>If you move carriers, the ending is as documented as the start:</p>
<ul>
<li>Final collections produce final consignment and transfer notes — file them with the old contract</li>
<li>The new carrier completes a duty of care questionnaire and verifies their registration before the first collection</li>
<li>Waste held at handover is described accurately to the new carrier — nothing crosses the gap uncollected or undocumented</li>
<li>Retention obligations survive the change: your three-year consignment note duty does not reset</li>
</ul>

<h3>Your Relationship Checklist</h3>
<ul>
<li>Registration verified within the last 12 months, evidence filed</li>
<li>Quarterly review scheduled for the next two review dates</li>
<li>Problem log for missed collections, refusals, and documentation errors</li>
<li>Per-stream volume figures ready for any re-quote</li>
<li>End-of-contract checklist prepared before you ever need it</li>
</ul>

<div class="callout callout-info">
<h3>Module 13 Complete</h3>
<p>You can select, verify, and manage a waste carrier, run a documentation system that survives an audit, and handle reviews, problems, and contract changes. Module 14 turns to the mistakes that still catch out real salons — and how to avoid every one of them.</p>
</div>'),

  ('Common Mistakes and How to Avoid Them: Real-World Beauty Salon Scenarios',
   'The Ten Most Common Salon Waste Mistakes', 20, 1,
'<h2>Learning From Other Salons'' Failures</h2>
<p>This module walks through the mistakes that recur across hundreds of salon inspections, audits, and contractor reports. Each one maps directly back to a module you have already studied — use this as consolidation, and as a checklist for your own premises.</p>

<h3>The Ten</h3>
<table>
<thead>
<tr><th>#</th><th>Mistake</th><th>Why It Happens</th><th>The Fix</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Everything goes in the orange clinical bag</td><td>"Safe-seeming" default; nobody taught the hygiene stream</td><td>Modules 5-6 decision rules; hygiene bins at every station</td></tr>
<tr><td>2</td><td>Bloodied dressings in general waste</td><td>No orange bag at the couch</td><td>Orange bag holder in every fluid-capable room</td></tr>
<tr><td>3</td><td>Acetone wipes in general waste</td><td>Solvent route never arranged</td><td>Agree a solvent route with the contractor (Module 7)</td></tr>
<tr><td>4</td><td>Part-used chemicals decanted or drained</td><td>Nobody knows they are hazardous</td><td>SDS file + hazardous collection (Module 7)</td></tr>
<tr><td>5</td><td>Sharps bin at the door, not the couch</td><td>Positioning decided at fit-out, never reviewed</td><td>Point-of-use positioning (Module 9)</td></tr>
<tr><td>6</td><td>Recapping under time pressure</td><td>Bin too far; habit from training elsewhere</td><td>One-handed disposal; written prohibition (Module 9)</td></tr>
<tr><td>7</td><td>Unlabelled bins in treatment zones</td><td>Labels assumed unnecessary "because trained"</td><td>Label standard (Module 10)</td></tr>
<tr><td>8</td><td>Streams re-mixed in the store</td><td>Sacks stacked without separation</td><td>Fixed labelled positions in the store (Module 11)</td></tr>
<tr><td>9</td><td>Consignment notes unfiled or uncheckeed</td><td>Documentation in bursts</td><td>Weekly fifteen minutes (Module 13)</td></tr>
<tr><td>10</td><td>Carrier registration never verified</td><td>Assumed the contract proves it</td><td>Verification and annual re-check (Module 13)</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Pattern Behind All Ten</h3>
<p>Nearly every mistake is a <strong>system design failure, not a carelessness failure</strong>. The bin was too far, the label was missing, the route was never arranged. When you find one of these in your salon, fix the system before you coach the person.</p>
</div>

<h3>Self-Assessment</h3>
<p>Score your salon on all ten, honestly: compliant / partially / failing. Any "failing" is this week''s priority. Any "partially" goes on the monthly audit list. Keep the scored sheet in your inspection pack — it is evidence of a self-critical system, which inspectors value highly.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Beauty Salon Scenarios',
   'Scenario Walkthroughs', 15, 2,
'<h2>Six Scenarios, Worked</h2>
<p>Apply the whole course to realistic situations. For each scenario, decide what went wrong, what the legal exposure is, and what to change.</p>

<h3>Scenario 1: The Rejected Collection</h3>
<p>A contractor refuses an orange clinical sack because it contains clean gloves and packaging.</p>
<ul>
<li><strong>What went wrong</strong> — the station design failed: the hygiene bin was full, so staff defaulted to the orange bag (Module 5, 10)</li>
<li><strong>Legal exposure</strong> — misdescribed waste; the consignment note would not have matched the contents</li>
<li><strong>Fix</strong> — right-size hygiene capacity in that zone; re-brief; audit the stream for two weeks</li>
</ul>

<h3>Scenario 2: The Bloodied Dressing at Reception</h3>
<p>A client returns to reception holding a bloodied dressing she removed herself, asking where to put it.</p>
<ul>
<li><strong>What went wrong</strong> — nothing yet; this is the moment of risk</li>
<li><strong>Correct response</strong> — gloved staff member takes it to the nearest orange bag; reception has no clinical bins by design (Module 10)</li>
<li><strong>Fix</strong> — brief the team; consider asking clients with dressings to wait for staff removal</li>
</ul>

<h3>Scenario 3: The Toxin Needle in the Yellow Bin</h3>
<p>An inspection finds one botulinum toxin needle in a yellow-lidded sharps container in the salon''s aesthetics room.</p>
<ul>
<li><strong>What went wrong</strong> — the two-question sequence failed, likely during a mixed toxin-plus-filler appointment (Module 8)</li>
<li><strong>Legal exposure</strong> — stream contamination; the container contents now need re-classification; cytotoxic waste is hazardous waste misdescribed</li>
<li><strong>Fix</strong> — sequential disposal rule (one product at a time); purple and yellow side by side; monthly identification drill</li>
</ul>

<h3>Scenario 4: The Full Sharps Bin</h3>
<p>A sharps container is found past the fill line with items protruding, three weeks into use.</p>
<ul>
<li><strong>What went wrong</strong> — container size mismatched to volume; fill-line monitoring absent (Modules 4, 11)</li>
<li><strong>Legal exposure</strong> — Sharps Regulations 2013 exposure; carriers may refuse collection</li>
<li><strong>Fix</strong> — right-size the container; add fill-line check to the daily routine; never press contents down</li>
</ul>

<h3>Scenario 5: The Fly-Tipped Sacks</h3>
<p>Sacks from the salon are found fly-tipped nearby; the local authority traces them to the premises.</p>
<ul>
<li><strong>What went wrong</strong> — somewhere between the salon and disposal, waste left the lawful chain — often a "man with a van" arrangement or an employee improvising</li>
<li><strong>Legal exposure</strong> — as the producer, the salon faces the investigation; Section 34 requires proof of proper transfer</li>
<li><strong>Fix</strong> — verify the carrier registration (Module 13); ban informal disposal arrangements in writing; secure the store against waste leaving without a collection</li>
</ul>

<h3>Scenario 6: The New Treatment Launch</h3>
<p>The salon launches a chemical peel service. Three weeks later, the hygiene bin contains peel-neutraliser wipes and the contractor raises chemical contamination.</p>
<ul>
<li><strong>What went wrong</strong> — the new-service trigger from Module 12 was never fired: no SDS check, no stream decision, no staff brief</li>
<li><strong>Legal exposure</strong> — misdescribed waste; possible hazardous waste mismanagement depending on the product</li>
<li><strong>Fix</strong> — adopt the new-service review as a standing trigger: SDS check, stream decision, bin provision, staff brief, before the first client</li>
</ul>

<div class="callout callout-danger">
<h3>The Common Thread</h3>
<p>Five of the six scenarios were fully preventable by <strong>design and briefing changes that cost nothing</strong> — bin positions, labels, routines, and a launch checklist. Compliance failures in salons are rarely expensive to prevent; they are only expensive to experience.</p>
</div>'),

  ('Common Mistakes and How to Avoid Them: Real-World Beauty Salon Scenarios',
   'Your Prevention Checklist and Error-Response Playbook', 15, 3,
'<h2>Prevention: The Master Checklist</h2>
<p>Consolidate every module''s checklist into one master list. Run it quarterly as a full walk-through and keep the dated results in your inspection pack:</p>
<ol>
<li>Hygiene bin at every treatment station; orange bag only where fluids can occur</li>
<li>Bloodied items disposed at the couch, at point of use</li>
<li>Solvent and chemical routes agreed and labelled</li>
<li>No part-used chemicals decanted; SDS file current</li>
<li>Sharps containers at arm''s reach of every point of use</li>
<li>No recapping anywhere; one-handed disposal trained</li>
<li>Every bin in a treatment zone labelled with ins and outs</li>
<li>Store secure, segregated, sacks tied and dated</li>
<li>Consignment notes checked and filed weekly; three-year retention</li>
<li>Carrier registration verified annually</li>
<li>Drills run monthly; near-misses logged</li>
<li>New-service trigger fired for every treatment launch</li>
</ol>

<h2>The Error-Response Playbook</h2>
<p>When a mistake is found — by your audit, your staff, or an inspector — respond in this sequence:</p>
<table>
<thead>
<tr><th>Step</th><th>Action</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td>1. Contain</td><td>Make the situation safe: secure the waste, close the bin, isolate contamination</td><td>Safety before paperwork</td></tr>
<tr><td>2. Describe</td><td>Write down exactly what was found, where, when, and by whom</td><td>Facts only; no blame at this stage</td></tr>
<tr><td>3. Correct the waste</td><td>Re-sort where lawful, or hold for contractor direction on misdescribed or contaminated loads</td><td>Never attempt to hide or quietly dispose of mis-sorted waste</td></tr>
<tr><td>4. Find the system cause</td><td>Bin position? Label? Routine? Training gap?</td><td>The Module 14 pattern: systems, not carelessness</td></tr>
<tr><td>5. Fix the system</td><td>Implement the design or process change with a date and owner</td><td>Evidence kept in the inspection pack</td></tr>
<tr><td>6. Brief and log</td><td>Team brief; log the event and the fix</td><td>Closes the loop; feeds the annual review</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Self-Reported Errors Are Your Best Evidence</h3>
<p>An inspector who finds an error <strong>you already found, logged, and fixed</strong> sees a working compliance system. The same error found first by the inspector looks like neglect. Your audit and error logs are not bureaucracy — they are the difference between advice and enforcement.</p>
</div>

<h3>Building the Habit Loop</h3>
<p>The master checklist runs on the routine calendar from Module 12: daily five minutes, weekly fifteen, monthly drill, quarterly full walk-through. Attach the routines to existing habits — end of day, payroll day, team meeting — so the system runs on rhythm, not memory.</p>

<div class="callout callout-info">
<h3>Module 14 Complete</h3>
<p>You can recognise the ten most common salon waste mistakes, work through realistic scenarios, run the master prevention checklist, and respond to errors with a playbook that turns mistakes into evidence of a working system. Module 15 completes the course: training your team, internal audit, and full inspection readiness.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-beauty-professionals'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
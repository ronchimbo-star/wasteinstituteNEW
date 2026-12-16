/*
# Populate lessons for Mobile Podiatry course modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 (end-of-day
   disposal and transfer to the waste carrier) and 8 (incident management and
   inspection readiness) of the "Mobile Podiatry: Managing Waste Safely on the Go"
   course.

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
  ('End-of-Day Disposal: Returning to Base and Transferring to Your Waste Carrier',
   'The Base Storage System', 20, 1,
'<h2>The Chain''s Final Link</h2>
<p>Everything the round produces converges on your base: the locked sharps container, the tied clinical bags, the sealed offensive and general pockets. Base is where mobile waste stops being a travelling problem and becomes a managed stock — stored securely, labelled correctly, and handed to a registered carrier on schedule.</p>

<h3>What a Mobile Practitioner''s Base Needs</h3>
<p>"Base" can be a clinic, a dedicated room at home, or a secure outbuilding — the standards are the same:</p>
<table>
<thead>
<tr><th>Requirement</th><th>Standard</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Secure, lockable storage area</td><td>Clinical waste stored locked away from household members and visitors</td><td>Your home is not exempt from public-access rules</td></tr>
<tr><td>Cleanable surfaces</td><td>Smooth, intact, disinfectable shelving or floor area — never carpet</td><td>Spill management and hygiene</td></tr>
<tr><td>Sharps racking, above floor</td><td>Sealed containers stored upright, above floor level, out of reach of children and visitors</td><td>The fixed-clinic storage rule, applied at home</td></tr>
<tr><td>Separation of streams</td><td>Clinical, offensive, and general kept distinct; clean supplies elsewhere entirely</td><td>Prevents cross-contamination and stream mixing</td></tr>
<tr><td>Labelling station</td><td>Labels and marker at hand; every bag identified with your practice name</td><td>Traceability from base to collection</td></tr>
<tr><td>Documentation drawer</td><td>Transfer notes, carrier evidence, round logs, audits</td><td>The five-minute test lives here</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Home-Base Problem</h3>
<p>Most mobile podiatrists base from home, which means household members live metres from clinical waste. The controls that make it lawful: a dedicated lockable storage unit or room (not the garage corner behind the bikes), signage where others can see it, keys held by you alone, and household members briefed that the waste storage is a professional area they do not open. A home base that family members can wander into is a storage failure, not a domestic arrangement.</p>
</div>

<h3>The End-of-Day Unpack</h3>
<ol>
<li><strong>Vehicle box to the storage area</strong> — carried, not rolled through shared spaces open-box</li>
<li><strong>Clinical bags:</strong> labelled (practice name), placed in the secure area — or straight into the collection container if collection is due</li>
<li><strong>Sharps container:</strong> if below the fill line and still serviceable, it restocks the kit for tomorrow; if at the line, sealed, labelled, and racked for collection</li>
<li><strong>Offensive/general:</strong> separated to their storage points per your contractor''s scheme</li>
<li><strong>Vehicle box:</strong> wiped and inspected; restocked for tomorrow — fresh bags, labels, hygiene kit, spare container</li>
<li><strong>Round log completed:</strong> visits, waste produced, routes used, any incidents</li>
</ol>

<h3>Why the Same-Day Rule</h3>
<p>Waste held in vehicles degrades and risks; waste held at base accumulates properly. The operating rhythm — vehicle emptied daily, base emptied on collection days — keeps every hold short and every storage interval controlled. The only exception is planned multi-day rounds, written into your route note in advance.</p>'),

  ('End-of-Day Disposal: Returning to Base and Transferring to Your Waste Carrier',
   'The Collection and the Paper Trail', 15, 2,
'<h2>Handing Over Lawfully</h2>
<p>The transfer to your registered carrier is the moment your Duty of Care passes from you to them — but only if the transfer is done correctly. Done lazily, the duty quietly stays with you.</p>

<h3>The Carrier Requirements</h3>
<ul>
<li><strong>Registered carrier only:</strong> verify the registration yourself on the public register, keep the evidence, re-check annually</li>
<li><strong>Correct documentation per collection:</strong> a waste transfer note identifying the type of waste, type of container, quantity, time and place of transfer, and the name and address of transferor and transferee; consignment notes where the stream requires them</li>
<li><strong>Retention:</strong> transfer notes held for the required period (two years on the premises for transfer notes; three years for hazardous waste consignment notes where they apply) and producible in five minutes</li>
</ul>

<table>
<thead>
<tr><th>Collection Day Step</th><th>What Good Looks Like</th></tr>
</thead>
<tbody>
<tr><td>Before collection</td><td>Waste staged: bags tied and labelled, sealed sharps containers racked, quantities counted</td></tr>
<tr><td>At handover</td><td>You (or your named representative) witness the transfer; quantities agree with the paperwork</td></tr>
<tr><td>Documentation</td><td>Note completed and signed by both parties; filed the same day</td></tr>
<tr><td>After collection</td><td>Storage area reset; next collection diarised; any discrepancy raised with the contractor in writing</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>What "Correctly Described" Means</h3>
<p>Transfer notes must describe the waste accurately: "clinical waste (source: domiciliary podiatry practice), X clinical waste bags, X sharps containers". Vague descriptions ("waste", "mixed") weaken the document that proves your compliance — and an inspector reading your file reads the descriptions as evidence of how deliberately you manage waste.</p>
</div>

<h3>Choosing and Reviewing a Contractor as a Mobile Practitioner</h3>
<table>
<thead>
<tr><th>Question</th><th>What Good Looks Like</th></tr>
</thead>
<tbody>
<tr><td>Do they collect from a home base?</td><td>Explicit written confirmation — some contractors treat domestic addresses differently</td></tr>
<tr><td>What streams do they accept?</td><td>Written confirmation for sharps, clinical, and offensive streams you produce</td></tr>
<tr><td>What frequency suits your volume?</td><td>Matched to your measured output — a low-volume round may suit monthly clinical plus quarterly sharps</td></tr>
<tr><td>What containers do they supply?</td><td>Compliant containers, or agreement to use your own compliant purchases</td></tr>
<tr><td>What happens on a missed collection?</td><td>A stated re-visit commitment — your base storage must bridge the gap</td></tr>
</tbody>
</table>

<h3>Worked Example: The Monthly Cycle</h3>
<p>A domiciliary podiatrist produces roughly four clinical bags and one sharps container a month. Arrangement: monthly clinical collection, sharps container swapped whenever full (about quarterly), offensive waste per the council''s scheme where accepted. Collection day: bags counted, note signed, file updated, storage reset. Total administration: about fifteen minutes a month — which is what a correct system costs when every earlier module is working.</p>'),

  ('End-of-Day Disposal: Returning to Base and Transferring to Your Waste Carrier',
   'The End-to-End Drill and the Complete Chain Audit', 15, 3,
'<h2>Drilling the Whole Chain</h2>
<p>Modules 2 through 7 built the chain link by link: kit → chair → vehicle → base → carrier. This lesson drills the chain as one unbroken sequence, then audits it — the way pilots drill a circuit, not just the landing.</p>

<h3>The End-to-End Drill (Run Quarterly)</h3>
<ol>
<li><strong>Morning load check:</strong> kit complete, spare container aboard, vehicle box secured (Module 2)</li>
<li><strong>Visit sequence:</strong> permission → waste side → point-of-use sharps deposits → breakdown → the look (Modules 3 and 5)</li>
<li><strong>Transport legs:</strong> locked container, tied bags upright, clean/waste separated (Module 6)</li>
<li><strong>Care home legs:</strong> authorisation checked on the register, designated route used, round log completed (Module 4)</li>
<li><strong>Base unpack:</strong> same-day rule, labelled bags, sharps racked or restocked, box reset (this module)</li>
<li><strong>Paperwork:</strong> round log closed; collection documentation filed when due</li>
</ol>
<p>Run the drill aloud on one real round each quarter. Any step that hesitates is the next training or layout fix.</p>

<h3>The Complete Chain Audit</h3>
<table>
<thead>
<tr><th>Link</th><th>Evidence It Exists</th><th>Checked</th></tr>
</thead>
<tbody>
<tr><td>Kit</td><td>Inventory audit (Module 2); photos filed</td><td></td></tr>
<tr><td>Chair side</td><td>Point-of-use deposits observed; blade discipline holds</td><td></td></tr>
<tr><td>Permissions</td><td>Authorisation register current; facility permissions recorded in notes</td><td></td></tr>
<tr><td>Transport</td><td>Transport audit clean; vehicle photos filed</td><td></td></tr>
<tr><td>Base</td><td>Locked storage, signage, racking, labelling station</td><td></td></tr>
<tr><td>Carrier</td><td>Registration evidence current; transfer notes filed and retrievable</td><td></td></tr>
<tr><td>Documentation</td><td>Five-minute test passes on any item in the file</td><td></td></tr>
<tr><td>Incidents</td><td>Scripts rehearsed; accident book present; records complete</td><td></td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Chain Test</h3>
<p>An inspector, a care home manager, or a client''s family member can ask about any link at any time. The standard is that no question requires a pause longer than the time it takes to open the file. "Let me show you" is the phrase of a compliant mobile practice; "I''ll have to check" is the phrase that starts an investigation.</p>
</div>

<h3>Practical Exercise</h3>
<p>Complete the chain audit this week, one link per day if that fits the schedule. File the completed sheet. Any failed link gets a dated fix — and the fix is usually one lesson of this course re-run, which is exactly what the course structure is for.</p>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>The chain is closed: from the portable kit at the client''s chair to the signed transfer note in your file. Module 8 — the final module — prepares you for the events you cannot schedule: incidents, and the inspections that follow them.</p>
</div>'),

  ('Incident Management and Inspection Readiness for Mobile Practice',
   'The Mobile Needlestick Protocol', 20, 1,
'<h2>The Incident You Plan For Most</h2>
<p>Sharps injuries remain the defining incident of percutaneous practice. On the road, the protocol must work with no clinic around you — no occupational health department down the corridor, no colleague to take over the visit. The mobile needlestick protocol is therefore longer on preparation and shorter on improvisation.</p>

<h3>Immediate Response (At the Client''s Home)</h3>
<ol>
<li><strong>Encourage gentle bleeding</strong> under running water — do not scrub, do not suck the wound</li>
<li><strong>Wash with soap and running water</strong> for a sustained period; dry; cover with a waterproof dressing from the kit</li>
<li><strong>Complete or safely pause the visit</strong> — a wound dressed and a client informed comes before the round</li>
<li><strong>Seek urgent medical advice the same day</strong> — time-sensitive post-exposure assessment (hepatitis B, and HIV post-exposure prophylaxis where indicated) is a clock that starts immediately; use the nearest urgent care or occupational health route, wherever the round has taken you</li>
</ol>

<h3>Same-Day Documentation</h3>
<table>
<thead>
<tr><th>Record</th><th>Content</th><th>Where</th></tr>
</thead>
<tbody>
<tr><td>Accident book entry</td><td>Date, time, location, the sharp involved, the mechanism, first aid given</td><td>Accident book in the kit; transferred to base records</td></tr>
<tr><td>Source and exposure assessment</td><td>What the sharp contacted; treatment performed</td><td>Incident record</td></tr>
<tr><td>Medical follow-up</td><td>Where advice was sought; any treatment plan</td><td>Incident record (clinical details with your GP/OH)</td></tr>
<tr><td>Review of the failure</td><td>Which disposal moment broke: distance, aperture, blade set-down</td><td>Incident record → training fix</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>RIDDOR in Brief</h3>
<p>A RIDDOR report is required where a sharps injury involves a needle known to contain blood contaminated with a bloodborne virus, and in other circumstances defined by HSE guidance. Assess every injury against the current guidance; regardless of reportability, every injury is documented and reviewed. For a sole trader, the duty sits with you directly — there is no employer layer to hold it.</p>
</div>

<h3>Prevention: The Honest Review</h3>
<p>Every needlestick has a mechanism, and in mobile practice the mechanism is almost always one of: the container beyond arm''s reach; the aperture obscured or overfull; a blade set down for a moment mid-task; a deposit attempted while looking at the client rather than the bin. The review names the mechanism and fixes the setup — the drill from Module 3 rerun until the failure mode is gone.</p>

<h3>Vaccination Status</h3>
<p>Hepatitis B vaccination with documented response is the baseline professional protection for percutaneous practice. Keep your vaccination and response record in the kit file — it is both an occupational health requirement and, after any incident, the first document the assessing clinician will want.</p>'),

  ('Incident Management and Inspection Readiness for Mobile Practice',
   'Spillages, Damaged Containers, and Other Road Incidents', 15, 2,
'<h2>Beyond the Needlestick</h2>
<p>Mobile practice adds incident types that fixed clinics rarely meet. Each has a rehearsed script — rehearsed because the real event never happens at a convenient moment.</p>

<h3>Script: Spillage at a Client''s Home</h3>
<ol>
<li><strong>Contain immediately:</strong> keep the client and others away; gloves on</li>
<li><strong>Absorb and lift:</strong> absorbent material from the spill kit; contaminated items lifted with tools or gloved hands — never bare hands</li>
<li><strong>Clinical bag:</strong> all spill-generated waste — absorbents, gloves, wipes — goes into your clinical waste and travels with you</li>
<li><strong>Disinfect the surface</strong> per your infection control policy; agree with the client on any cleaning of their soft furnishings</li>
<li><strong>Record:</strong> cause, clean-up, any follow-up, in the incident record</li>
</ol>

<h3>Script: Damaged or Breached Sharps Container</h3>
<ul>
<li><strong>In the vehicle or at base:</strong> do not hand-search. Gloves doubled, tool-based transfer of contents into a replacement container, damaged container packaged inside secondary rigid packaging, labelled, and disposed of intact via the normal stream</li>
<li><strong>At a visit:</strong> finish deposits with the container as it is only if the aperture and closures remain safe; otherwise switch to the spare container (which is why it rides in the boot) and deal with the damaged one at base</li>
<li><strong>Record the failure</strong> and how the container was damaged — transport crush and overfill are the two usual causes, and both have module fixes</li>
</ul>

<h3>Script: Waste Left, Lost, or Misrouted</h3>
<table>
<thead>
<tr><th>Event</th><th>Response</th></tr>
</thead>
<tbody>
<tr><td>A bag was left at a client''s home</td><td>Return immediately; if collected with household waste unknowingly, inform the client, notify the local authority, and record — prevention is the exit "look"</td></tr>
<tr><td>Waste stolen from the vehicle</td><td>Police report (crime number), contractor notified, incident recorded; evidence that the waste was secured when taken supports your Duty of Care</td></tr>
<tr><td>Waste placed in a home bin by mistake</td><td>Retrieve if possible; if already collected, inform the client and local authority, record the event, and fix the step that allowed it</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Own It Fast</h3>
<p>Mobile incidents multiply by delay. A bag left behind and reported by you same-day is a corrected error; the same bag reported by the client next week is a complaint; reported by the council, an investigation. Speed of self-reporting is the single biggest mitigating factor in every mobile waste incident — and it is entirely within your control.</p>
</div>

<h3>The Incident Kit Checklist</h3>
<ul>
<li>Accident book and incident forms</li>
<li>Needlestick first-aid card; vaccination record</li>
<li>Spill kit, in date, with dedicated bag</li>
<li>Spare sharps container</li>
<li>Contractor incident line and local authority environmental health contact, written down</li>
</ul>

<h3>Drill</h3>
<p>At your next quarterly script rehearsal (Module 6), add these three scripts to the needlestick rehearsal. Touch the kit items each script names. Fifteen minutes per quarter buys you calm execution on the day it counts.</p>'),

  ('Incident Management and Inspection Readiness for Mobile Practice',
   'Inspection Readiness: The File, the Kit, and the Conversation', 15, 3,
'<h2>Who Might Inspect a Mobile Practice</h2>
<p>Mobile podiatrists face inspection from several directions: local authority environmental health teams (particularly where waste has surfaced in the wrong place), the Health and Safety Executive after serious incidents, care home managers exercising their own compliance checks, and professional body audits. Insurers increasingly ask about waste compliance at renewal. All of them assess the same thing: whether your system is documented and real.</p>

<h3>The Inspection-Ready File</h3>
<table>
<thead>
<tr><th>Section</th><th>The Question It Answers</th></tr>
</thead>
<tbody>
<tr><td>Legal position and registration</td><td>Who are you and what do you practise?</td></tr>
<tr><td>Waste route description</td><td>Where does your waste go, step by step?</td></tr>
<tr><td>Care home authorisation register and letters</td><td>What right do you have to dispose on-site, and where?</td></tr>
<tr><td>Domiciliary facility permissions (in visit notes)</td><td>What permission covers your use of client homes?</td></tr>
<tr><td>Carrier registration evidence and transfer notes</td><td>Who carries your waste, and can you prove every transfer?</td></tr>
<tr><td>Training records</td><td>How do you know the system is known and followed?</td></tr>
<tr><td>Audits and drills</td><td>How do you find your own failures first?</td></tr>
<tr><td>Incident records</td><td>What happened, what was done, what changed?</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Five-Minute Standard</h3>
<p>The whole file passes one test: any section produced within five minutes of being asked. Mobile practitioners who pass this test turn inspections into confirmations — the officer or manager reads a working system instead of hunting for one. Schedule a quarterly file check: pull three sections at random, time yourself, fix the gaps.</p>
</div>

<h3>The Conversation</h3>
<p>Inspection questions for mobile practice are predictable:</p>
<ol>
<li>"Where does your waste go after a visit?" — the route description, spoken from habit, matching the file</li>
<li>"What happens at a care home?" — the authorisation register and the designated-route rule</li>
<li>"Show me your sharps container setup" — the vehicle photo and the kit itself, both current</li>
<li>"Show me your transfer notes" — filed, retained, five minutes</li>
<li>"How do you train and check yourself?" — training record, drills, audits</li>
</ol>
<p>Every answer exists twice: once in your practice and once on paper. Inspection readiness means the two never diverge.</p>

<h3>The Kit Inspection</h3>
<p>Be ready to show the kit itself: compliant locked sharps container, rigid bag holders, spill kit, accident book, spare container. A kit presented confidently — with its photos, labels, and spare — answers more questions than any document.</p>

<h3>Certification and the System You Built</h3>
<p>This module completes the course. Across eight modules you have built: the legal framework and compliance file; the compliant portable kit; clinic-grade sharps handling at the chair; written care home authorisations worked into daily rounds; domiciliary visits with permission honoured and the domestic bin rule absolute; secure, audited vehicle transport; end-of-day disposal into a documented carrier chain; and incident scripts and inspection readiness that hold it all together under pressure. On successful completion of the final assessment you receive your Certificate of Completion in Mobile Podiatry Waste Management — and, more importantly, a system that runs lawfully whether or not anyone is watching.</p>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>You can now manage mobile incidents with rehearsed scripts, document them honestly, and face any inspection with a file, a kit, and a conversation that all match. The course is complete — your mobile waste system runs from the client''s chair to the signed transfer note, every working day.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'mobile-podiatry-managing-waste-safely'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

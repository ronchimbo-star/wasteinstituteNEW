/*
# Populate lessons for HTM 07-01 Certificate course modules 24-25

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 24 and 25 of the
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
  ('Incident Management: Needlestick Injuries, Spillages, and Reporting',
   'The Needlestick Protocol: Response, Documentation, Follow-Up', 20, 1,
'<h2>When Prevention Fails, Process Takes Over</h2>
<p>Even with the best systems, incidents happen. A needlestick injury is the highest-consequence waste-related event in healthcare, and the response sequence is fixed: immediate first aid, urgent medical advice, reporting, and documented follow-up under the Health and Safety (Sharp Instruments in Healthcare) Regulations 2013.</p>

<h3>The Immediate Response Sequence</h3>
<ol>
<li><strong>Encourage the wound to bleed gently</strong> — do not scrub, do not suck the wound</li>
<li><strong>Wash</strong> with soap and running water</li>
<li><strong>Do not</strong> apply chemicals or antiseptics directly to the wound before washing</li>
<li><strong>Dry and cover</strong> with a waterproof dressing</li>
<li><strong>Seek urgent medical advice</strong> — occupational health in hours; emergency services out of hours. Time matters: some preventive treatment is time-critical</li>
<li><strong>Report</strong> to your employer or lead — immediately, not at shift end</li>
<li><strong>Document</strong> in the accident book or incident system, same day</li>
</ol>

<div class="callout callout-danger">
<h3>The Time-Critical Step</h3>
<p>For high-risk exposures, post-exposure prophylaxis and hepatitis B immunisation are time-sensitive. The wash-and-seek sequence exists because minutes genuinely count. Nobody finishes a list before seeking advice.</p>
</div>

<h3>What the Regulations Require</h3>
<p>The Sharps Regulations 2013 require documentation and follow-up for sharps injuries: a recorded risk assessment of the exposure, information-gathering where a source patient is involved (handled under clinical governance, not by the injured person), a defined follow-up pathway, and review of the circumstances to prevent recurrence.</p>

<h3>Information to Record at the Time</h3>
<table>
<thead>
<tr><th>Record</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Date, time, location, task being performed</td><td>Exposure assessment and root-cause analysis</td></tr>
<tr><td>Device and its contamination (what it contacted)</td><td>Risk stratification of the exposure</td></tr>
<tr><td>Circumstances: point-of-use disposal? recapping involved?</td><td>Identifies the behavioural or environmental cause</td></tr>
<tr><td>First aid given and when advice was sought</td><td>Response quality evidence</td></tr>
<tr><td>Witnesses</td><td>Corroboration and learning</td></tr>
</tbody>
</table>

<h3>RIDDOR</h3>
<p>A RIDDOR report is required when a sharps injury involves a needle known to contain blood contaminated with a bloodborne virus. Not every sharps injury is reportable — assess the circumstances and outcome against current HSE RIDDOR guidance. Regardless of RIDDOR status, every injury is documented internally and reviewed.</p>

<h3>Spillages: The Companion Incident</h3>
<p>Blood and body fluid spills follow the Module 18 sequence: prevent access, PPE, disinfectant (granules or 10,000 ppm available chlorine solution, two minutes minimum contact), pick up congealed material with a scoop, clean, dispose of materials and PPE correctly, damp-mop. Every spill that escapes containment is an incident: documented, reviewed, and fed into prevention the same way as an injury.</p>'),

  ('Incident Management: Needlestick Injuries, Spillages, and Reporting',
   'Root Cause Analysis: Learning From Incidents', 15, 2,
'<h2>Incidents Are Data</h2>
<p>A well-handled incident demonstrates professional competence; a well-analysed one prevents the next. Root cause analysis (RCA) is the difference between "staff will be reminded" and a real fix.</p>

<h3>The RCA Framework (Five Whys, Structured)</h3>
<ol>
<li><strong>State the event</strong> precisely: who, what, where, when, doing what task</li>
<li><strong>Ask why</strong> five times, following the chain of causes — not people-blame</li>
<li><strong>Identify the system cause:</strong> almost every waste incident traces to environment, equipment, training, or workload — not "carelessness"</li>
<li><strong>Agree corrective actions</strong> with owners and dates</li>
<li><strong>Verify</strong> at the next audit that the action landed</li>
</ol>

<h3>Worked Example</h3>
<p><strong>Event:</strong> a nurse sustains a needlestick from a phlebotomy needle while clearing a trolley at the end of a busy clinic.</p>
<ul>
<li>Why? The needle was under a glove in the clinical waste bag on the trolley.</li>
<li>Why was it in the bag? It was dropped there during a difficult blood draw.</li>
<li>Why was a dropped sharp not immediately disposed of? The sharps container was across the room.</li>
<li>Why across the room? Its wall bracket was moved during cleaning and not replaced.</li>
<li>Why not replaced? No one owned the post-cleaning station check.</li>
</ul>
<p><strong>System cause:</strong> the bracket replacement had no owner. <strong>Actions:</strong> bracket refixed; station check added to the cleaning sign-off; point-of-use disposal rehearsed at the next huddle. Five minutes of analysis produced three concrete fixes — "be careful with bags" produced none.</p>

<div class="callout callout-warning">
<h3>The Blame Failure Mode</h3>
<p>Analysis that ends at the individual stops learning at the surface. If the same incident recurs after "staff were reminded", the RCA stopped too early. Cultures that blame get fewer reports — and then believe their incident rate is falling, when actually their visibility is.</p>
</div>

<h3>Spillage Incident Analysis</h3>
<p>The same framework applies to spills that escaped containment: was the kit stocked? Was the sequence rushed? Did the bag fail, and why (overfill, wrong container, swan-neck skipped)? Each answer maps to a module-level fix you already know.</p>

<h3>The Incident Register</h3>
<table>
<thead>
<tr><th>Field</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td>Date / type (injury, spill, rejection, contamination)</td><td>Trend analysis by type</td></tr>
<tr><td>Location / department</td><td>Hotspot mapping (Module 23)</td></tr>
<tr><td>Root cause (system-level)</td><td>Links to corrective actions</td></tr>
<tr><td>Actions, owners, dates</td><td>Closure tracking</td></tr>
<tr><td>Verification date</td><td>Proves the fix landed</td></tr>
</tbody>
</table>
<p>Review the register quarterly alongside your waste data — incidents are the most expensive data points you own.</p>'),

  ('Incident Management: Needlestick Injuries, Spillages, and Reporting',
   'The Incident Response Kit and Rehearsal Plan', 15, 3,
'<h2>Prepare, Then Rehearse</h2>
<p>Incident response under pressure depends on two things being true in advance: the resources exist, and people have rehearsed. This lesson packages both.</p>

<h3>The Incident Response Kit (Per Clinical Area)</h3>
<ol>
<li><strong>Spill kit:</strong> stocked, in date, laminated sequence inside (Module 18)</li>
<li><strong>Accident book/incident forms</strong> accessible at the point of need — not "in the office somewhere"</li>
<li><strong>Occupational health / emergency contact card:</strong> numbers and out-of-hours routes visible</li>
<li><strong>Sharps injury poster:</strong> the seven-step response sequence at eye height</li>
<li><strong>PPE stock</strong> for spill and cleanup response</li>
</ol>

<h3>The Rehearsal Plan</h3>
<table>
<thead>
<tr><th>Drill</th><th>Frequency</th><th>Participants</th></tr>
</thead>
<tbody>
<tr><td>Needlestick verbal walkthrough</td><td>Quarterly huddle</td><td>Whole team, rotating lead</td></tr>
<tr><td>Spill response practical</td><td>Twice yearly + new starters</td><td>Hands-on performer + observers</td></tr>
<tr><td>Incident form completion</td><td>Annually</td><td>All leads — complete one live form</td></tr>
<tr><td>RCA exercise on a past (anonymised) incident</td><td>Annually</td><td>Leads and waste group</td></tr>
</tbody>
</table>

<h3>Drill: The Ninety-Second Needlestick Walkthrough</h3>
<p>At a huddle, one staff member narrates the full response aloud — bleed, wash, cover, seek advice, report, document, follow-up — while a colleague checks against the poster. Rotating the narrator monthly means every team member eventually performs it. The drill costs three minutes per quarter and builds the reflex the Regulations assume.</p>

<div class="callout callout-info">
<h3>The Reporting Culture Standard</h3>
<p>Every incident and near-miss reported within the shift, without blame. A near-miss (a sharp found in a bag, a spill almost walked through) is reported like an incident — it is free information about the next real one. The manager''s response to a report teaches the team whether reporting is safe.</p>
</div>

<h3>Documentation Quality Checklist</h3>
<ol>
<li>Incident recorded same day, facts only, complete fields</li>
<li>RIDDOR assessment done and recorded (including "not reportable" with reason)</li>
<li>RCA completed within one week for injuries and containment failures</li>
<li>Corrective actions logged with owners and verification dates</li>
<li>Register updated; quarterly review sees the trend</li>
</ol>

<div class="callout callout-info">
<h3>Module 24 Complete</h3>
<p>You can now run the needlestick and spillage protocols to standard, analyse incidents to their system causes, and rehearse your team''s response. Module 25 brings all twenty-four modules together for the final assessment.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating HTM 07-01 Competence',
   'The Consolidated Review: All Streams, All Systems', 20, 1,
'<h2>Twenty-Four Modules, One Framework</h2>
<p>Everything in this course reduces to a single operating framework: <strong>classify correctly, segregate at the point of use, store securely, document every transfer, audit continuously, and respond to incidents by protocol</strong>. This lesson compresses the course into its working essentials for revision.</p>

<h3>The Legal Layer</h3>
<ul>
<li><strong>Environmental Protection Act 1990 s.34:</strong> your Duty of Care — from production to final disposal</li>
<li><strong>Hazardous Waste Regulations 2005 (as amended) / WM3:</strong> classification, hazard properties, mirror entries</li>
<li><strong>Controlled Waste Regulations 2012:</strong> what counts as controlled and household-related healthcare waste</li>
<li><strong>Sharps Regulations 2013:</strong> containers at point of use, no recapping, injury follow-up</li>
<li><strong>HTM 07-01:</strong> the operating standard — colour code, containers, storage, documentation</li>
</ul>

<h3>The Stream Map</h3>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Route</th></tr>
</thead>
<tbody>
<tr><td>Infectious (anatomical/chemical/medicinal content)</td><td>Yellow bag</td><td>Incineration</td></tr>
<tr><td>Infectious (soft, no chemicals/medicines)</td><td>Orange bag</td><td>Alternative treatment</td></tr>
<tr><td>Offensive/hygiene</td><td>Tiger bag</td><td>Energy-from-waste/landfill</td></tr>
<tr><td>Cytotoxic/cytostatic</td><td>Purple</td><td>High-temperature incineration (&gt;1,000°C)</td></tr>
<tr><td>Non-hazardous medicines</td><td>Blue container</td><td>Incineration, authorised facility</td></tr>
<tr><td>Anatomical</td><td>Red lid</td><td>Incineration only</td></tr>
<tr><td>Sharps</td><td>Yellow/orange/purple lids by contamination</td><td>By stream</td></tr>
<tr><td>Domestic</td><td>Black bag</td><td>Municipal</td></tr>
</tbody>
</table>

<h3>The Numbers Worth Remembering</h3>
<ul>
<li><strong>20:20:60</strong> — the segregation target: ≤20% HTI, ≤20% AT, ≥60% EfW/offensive</li>
<li><strong>Three-quarters</strong> — maximum bag fill; sharps fill line at the manufacturer''s mark</li>
<li><strong>Three years</strong> — hazardous waste consignment note retention</li>
<li><strong>95%</strong> — documentation accuracy KPI</li>
<li><strong>Two years</strong> — pre-acceptance audit cycle for dental, veterinary, and laboratories under 5 tonnes</li>
<li><strong>10,000 ppm</strong> — available chlorine for spill disinfectant solution, two minutes contact</li>
</ul>

<div class="callout callout-info">
<h3>The Systems You Built</h3>
<p>Station standards and daily checks (M11), containers and labelling under UN 3291 (M12), internal and pre-acceptance audits (M13), the documentation file (M14), the contractor chain (M15), the policy (M16), training and competency (M17), IPC integration (M18), inspection readiness (M19), community, dental, care home and veterinary application (M20-21), confidential waste (M22), data and reporting (M23), and incident management (M24). Twelve systems, one framework.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating HTM 07-01 Competence',
   'Scenario Practice: Applying the Framework Under Pressure', 15, 2,
'<h2>Work the Scenarios Before the Assessment</h2>
<p>The final assessment presents scenarios from across healthcare settings and asks for classification, segregation, and disposal decisions. Rehearse the reasoning with these — the answer matters less than reaching it by the framework.</p>

<h3>Scenario 1: The Busy Treatment Room</h3>
<p>A dressing from a patient with no known infection is bloodstained; the gloves worn were clean; a saline draw-up needle sits on the trolley.</p>
<p><strong>Framework:</strong> dressing → non-infectious, fluid-contaminated → tiger bag. Gloves → general per local policy (no contamination). Needle → sharp, medicine contact → yellow-lidded sharps container, point of use.</p>

<h3>Scenario 2: The Cytotoxic Surprise</h3>
<p>During a ward tidy, an empty vial labelled with a chemotherapy drug is found in a general waste bag already sealed.</p>
<p><strong>Framework:</strong> the bag is now contaminated — treat as cytotoxic waste, purple stream, and document. Investigate upstream: who discarded it, why the purple stream was not used, station check at that location. Incident registered; RCA-lite completed.</p>

<h3>Scenario 3: The Care Home Question</h3>
<p>A resident with a confirmed infection requires a catheter change; afterwards, the carer asks whether the pad also used that morning goes in clinical waste.</p>
<p><strong>Framework:</strong> the catheter-related waste → clinical stream (infectious source). The morning pad, produced before the infection-relevant care → offensive stream unless your IPC guidance treats the resident''s status as affecting all waste — the policy decides, and the carer''s job is to check the status flag, not guess.</p>

<h3>Scenario 4: The Dental Collection</h3>
<p>The waste carrier asks why your consignment note shows no amalgam line; capsules have been accumulating in a clinical waste bag.</p>
<p><strong>Framework:</strong> immediate correction — amalgam is specialist waste with mercury suppressant containers, never clinical waste. Segregate the accumulated items correctly, correct the documentation, register the incident, and audit the surgery''s station.</p>

<h3>Scenario 5: The Community Needle</h3>
<p>A domiciliary nurse finishes an injection and the patient offers to "put it in our kitchen bin with the others".</p>
<p><strong>Framework:</strong> decline — your needle goes into your community sharps box at the point of use. Then address the patient''s own sharps: confirm the local household sharps scheme, teach it, and document the safeguarding-adjacent finding if household sharps are going into domestic waste.</p>

<div class="callout callout-warning">
<h3>The Assessment Mindset</h3>
<p>Every scenario is answered the same way: assess the source, identify the composition, apply the stream map, then check the system (container present? labelled? documented?). Answers given without reasons are guesses — in the assessment and on the ward alike.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating HTM 07-01 Competence',
   'The Assessment, Your Certificate, and CPD', 15, 3,
'<h2>The Final Assessment</h2>
<p>The assessment is scenario-based, drawn from hospitals, clinics, dental practices, care homes, and community settings. Expect questions that test:</p>
<ul>
<li><strong>Classification:</strong> WM3 categories, infectious vs offensive, hazardous properties</li>
<li><strong>Segregation:</strong> the full colour map, the four-question decision sequence, contamination rules</li>
<li><strong>Sharps:</strong> container colours by contamination, handling rules, injury response</li>
<li><strong>Systems:</strong> audits, documentation, retention, contractor verification</li>
<li><strong>Application:</strong> sector scenarios — dental amalgam, care home volumes, community transport, veterinary streams</li>
</ul>
<p>Answer by the framework: source → composition → stream → system. Every module of this course built one link of that chain.</p>

<h2>Your Certificate</h2>
<p>On successful completion you receive your <strong>Certificate of Completion in Healthcare Waste Management: HTM 07-01 Compliance, Auditing & Sustainable Practice</strong>. It evidences to employers, commissioners, EHOs, and the Environment Agency that you hold a working command of UK healthcare waste management — classification, segregation, auditing, documentation, and inspection readiness across healthcare sectors.</p>

<div class="callout callout-info">
<h3>Put It to Work This Week</h3>
<p>The certificate is the start of the operating life: run the station audit (M11), verify your contractor file (M15), check your policy''s signature date (M16), and build your first quarterly dashboard (M23). Competence that is exercised immediately becomes the system; competence left in a folder becomes a memory.</p>
</div>

<h2>Continuing Professional Development</h2>
<p>Healthcare waste regulation and strategy move. Your CPD routine:</p>
<ol>
<li><strong>Watch for HTM 07-01 revisions</strong> — the 2023 edition replaced the 2013 one; future amendments will follow</li>
<li><strong>Track NHS Clinical Waste Strategy updates</strong> — targets and KPIs evolve (20:20:60, documentation accuracy, kg-per-patient metrics)</li>
<li><strong>Review regulatory changes</strong> via the Environment Agency and HSE notices — classification guidance, RIDDOR thresholds, carrier requirements</li>
<li><strong>Refresh annually:</strong> re-take key modules of this course, re-run the drills, re-verify your contractor and policy</li>
<li><strong>Extend sideways:</strong> the Waste Institute''s specialist courses (segregation training, data and ESG reporting, sector-specific programmes) build on this certificate</li>
</ol>

<h2>Closing the Loop</h2>
<p>You began with a legal duty; you finish with a complete operating system. The duty of care is discharged not by intention but by infrastructure: the right container at the right point of use, the correct colour code, the documentation that proves it, the audits that keep it honest, and the people trained to keep it working. Maintain the system, and the certificate stays true.</p>

<div class="callout callout-info">
<h3>Module 25 Complete — Course Complete</h3>
<p>Congratulations on completing the Certificate in Healthcare Waste Management. You hold the full HTM 07-01 framework: every stream, every system, every sector. Keep the checklists close, keep the data flowing, and keep improving — that is what the certificate certifies.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
/*
# Populate lessons for Practical Waste Segregation course, modules 13-14

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 13 and 14 of
   the "Practical Waste Segregation and Staff Training" course — the Veterinary &
   Other Settings sector module and the Monitoring, Audit & Continuous Improvement
   module — following the established lesson HTML conventions (h2/h3/h4, tables,
   ul/ol, callout-info / callout-warning / callout-danger). Final lessons end with
   a 'Module N Complete' callout-info.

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
  ('Sector Focus: Veterinary Practices and Other Healthcare Settings',
   'Veterinary Waste: The Same Logic, Different Patients', 20, 1,
'<h2>Same Categories, Different Species</h2>
<p>Veterinary practices produce anatomical waste, infectious waste, sharps, and offensive waste — the same categories as human healthcare but with different patient types. The decision framework you learned in Module 3 transfers entirely; what changes is the substances involved (animal tissues, veterinary medicines) and some regulatory specifics.</p>

<div class="callout callout-info">
<h3>The Veterinary Streams</h3>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Items</th></tr>
</thead>
<tbody>
<tr><td>Anatomical waste</td><td>Yellow bag / red-lid container per contractor arrangements</td><td>Animal tissue, organs, carcasses and parts from clinical procedures</td></tr>
<tr><td>Infectious waste</td><td>Clinical waste bag (orange/yellow by composition)</td><td>Waste from animals with suspected or confirmed zoonotic infection (e.g. suspected rabies cases follow special rules — always take specialist advice)</td></tr>
<tr><td>Sharps</td><td>Yellow-lidded container (medicinal contact)</td><td>Vaccination needles, suture needles, scalpel blades, lancets — most have contacted veterinary medicines</td></tr>
<tr><td>Medicines</td><td>Blue container / specialist route</td><td>Expired, unused, or recalled veterinary medicines; cytotoxic chemotherapy drugs for animal patients follow the cytotoxic (purple) stream</td></tr>
<tr><td>Offensive/hygiene waste</td><td>Tiger-stripe bag</td><td>Non-infectious bedding, PPE, and contaminated soft waste from healthy animals, per your contractor''s arrangements</td></tr>
</tbody>
</table>
</div>

<h3>Walk One Consulting Session Through the Framework</h3>
<ol>
<li><strong>Routine vaccination</strong>: needle → yellow-lidded container (vaccine contact); packaging → black bag</li>
<li><strong>Wound suturing under sedation</strong>: suture needle → yellow-lidded container; gauze with blood and no infection → per your policy and contractor, offensive or clinical; sedative-contaminated items → yellow bag</li>
<li><strong>Benign lump removal, healthy dog</strong>: excised tissue → anatomical stream (yellow/red per your contractor); bloodied swabs → clinical per composition</li>
<li><strong>Chemotherapy patient</strong>: every item that contacted the cytotoxic drug — vials, syringes, gloves, tubing → cytotoxic (purple) stream; this is the highest-risk stream in the practice</li>
<li><strong>Healthy animal bedding and PPE</strong> → offensive or general per your contractor''s arrangements and local rules</li>
</ol>

<div class="callout callout-warning">
<h3>Zoonosis Changes Everything</h3>
<p>Suspected zoonotic disease (leptospirosis, suspected rabies, tuberculosis) changes the classification and sometimes the disposal route entirely, and some cases trigger statutory notification. The waste question "is the patient known or suspected to have an infection?" is the same — but the consequences are larger. Vets take specialist advice for notifiable and high-consequence cases; never route that waste by assumption.</p>
</div>

<h3>Laboratories</h3>
<p>Laboratories (medical, veterinary, research) generate infectious waste, chemical waste, and sharps:</p>
<ul>
<li><strong>Infectious waste</strong>: cultures, specimens, contaminated plastics — clinical streams per composition, often inactivated on site by approved sterilisation before disposal</li>
<li><strong>Chemical waste</strong>: reagents, fixatives, solvents — specialist routes per COSHH and the SDS; never into bags or drains without SDS direction</li>
<li><strong>Sharps</strong>: pasteur pipettes, blades, slides where broken — sharps containers; broken glass has its own rigid-container route in many labs</li>
<li>Laboratories producing under 5 tonnes of clinical waste per year audit every 2 years</li>
</ul>'),

  ('Sector Focus: Veterinary Practices and Other Healthcare Settings',
   'Adapting the Framework and the Two-Year Audit Rule', 15, 2,
'<h2>One Framework, Many Settings</h2>
<p>Community healthcare, occupational health, residential care, prisons, schools with medical rooms, event first aid — the decision framework remains the same everywhere: is it a sharp? Is it contaminated? Is the patient known or suspected to have an infection? Is it contaminated with a medicine or chemical? Only the application varies by setting.</p>

<h3>Adaptation Patterns</h3>
<table>
<thead>
<tr><th>Setting</th><th>The Adaptation</th></tr>
</thead>
<tbody>
<tr><td>Occupational health</td><td>Phlebotomy and vaccination sharps → yellow-lidded; spill kits for specimen transport; most soft waste is offensive or general</td></tr>
<tr><td>Community nursing bases</td><td>Full clinical profile; sharps carried in portable containers for home visits (Module 12 consent rules apply)</td></tr>
<tr><td>Event first aid</td><td>Portable kits, sharps container in every kit, all waste returned to base for disposal through a compliant contract</td></tr>
<tr><td>Schools/residential special settings</td><td>Intimate care waste → tiger-stripe unless infection; emergency medication sharps → yellow-lidded; storage must be child-safe and lockable</td></tr>
<tr><td>Prisons/detention settings</td><td>Clinical profile plus security overlay — containers fixed, storage locked, self-harm considerations inform container mounting</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Constant: Point of Origin Decides</h3>
<p>Wherever waste is produced, its stream is decided there — by what it contacted and the infection status of its source. Portable systems exist so the correct stream is available at the point of origin, not back at base.</p>
</div>

<h3>The Audit Rule for These Settings</h3>
<p>Veterinary practices, dental practices, and laboratories that produce less than 5 tonnes of clinical waste per year require audits every 2 years. Producers above that threshold audit annually. Your waste contractor can confirm your annual tonnage from your collections — ask them, and put the audit interval on your compliance calendar. The audit demonstrates what the Environment Agency requires: rigorous segregation at source, checked on an ongoing basis.</p>

<h3>The Adapted Audit Checklist</h3>
<ol>
<li>Every stream the setting produces is present at every point of production (or a portable equivalent is)</li>
<li>Sharps containers: correct lid colours, fill lines, temporary closures, labelling</li>
<li>Streams that should never mix (chemicals, cytotoxics, anatomical) physically separated</li>
<li>Consignment/transfer notes complete, retained three years for hazardous waste</li>
<li>Training records current for every person handling waste</li>
<li>Storage secure, sized to collection interval</li>
<li>For veterinary settings: chemotherapy (cytotoxic) pathway audited end to end</li>
</ol>

<h3>Practical Exercise</h3>
<p>Whatever setting you manage, take the Module 5 station walkthrough and run it in your own environment this week, adapted to your streams. Note where a stream is missing at a point of production — those gaps are where contamination happens, and each one is a training or station-design fix.</p>'),

  ('Sector Focus: Veterinary Practices and Other Healthcare Settings',
   'Station Setup Across Settings and Sector Drills', 15, 3,
'<h2>The Veterinary Practice Station Map</h2>
<p>Veterinary premises combine consulting, surgery, kennels, and a chemically rich pharmacy — a station for each.</p>

<h3>Consulting Room</h3>
<ul>
<li>Yellow-lidded sharps container at the consultation table (most veterinary sharps have medicine contact)</li>
<li>Pedal bins: clinical bag and offensive/general per your arrangements; chart on the wall</li>
</ul>

<h3>Theatre / Surgery</h3>
<ul>
<li>Sharps container within arm''s reach of the table</li>
<li>Anatomical waste into its dedicated stream (yellow/red per your contractor) — never mixed with other clinical waste</li>
<li>Cytotoxic station for chemotherapy patients: purple stream containers, dedicated PPE disposal</li>
</ul>

<h3>Kennels / Ward</h3>
<ul>
<li>Beding and general animal waste per your contractor''s arrangements</li>
<li>Waste from infectious animals (isolation ward) → clinical streams; isolation ward bins labelled and kept separate</li>
</ul>

<h3>Pharmacy / Prep</h3>
<ul>
<li>Blue container for non-hazardous expired medicines; cytotoxic residuals → purple stream</li>
<li>Chemical storage with SDS folder; specialist route for bulk chemical waste</li>
</ul>

<div class="callout callout-warning">
<h3>The Chemotherapy Contamination Event</h3>
<p>One cytotoxic-contaminated item in the wrong stream contaminates it. In veterinary practice, chemotherapy waste is the analogue of botulinum toxin in aesthetics: the highest-consequence segregation error. Train it annually, audit it every cycle.</p>
</div>

<h3>Scenario Drills</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Response</th></tr>
</thead>
<tbody>
<tr><td>Excised tissue from a routine spay goes into the ordinary clinical waste bag</td><td>Move to the anatomical stream per your contractor''s arrangements; coach the theatre team</td></tr>
<tr><td>Vaccination needles accumulate in a tray by the till for disposal "at closing"</td><td>Immediate disposal at the consultation table into the yellow-lidded container; retrain</td></tr>
<tr><td>A chemotherapy drip set is binned in the ward clinical bag</td><td>Purple/cytotoxic stream; treat the bag as contaminated per your protocol; investigate and retrain</td></tr>
<tr><td>Isolation ward bedding (suspected leptospirosis) put into the general animal-waste route</td><td>Clinical infectious stream; take specialist advice for the case; review ward labelling</td></tr>
<tr><td>Laboratory fixative poured down the sink</td><td>Stop — check the SDS and your chemical waste contract; specialist route</td></tr>
</tbody>
</table>

<h3>Your Setting Checklist</h3>
<ol>
<li>Station map drawn for your setting with every stream at every point of production</li>
<li>Cytotoxic pathway (if used) audited end to end annually</li>
<li>Anatomical stream clearly separated and labelled</li>
<li>Audit interval on the compliance calendar (2-yearly under 5 tonnes — confirm with your waste contractor)</li>
<li>Isolation/infectious case procedure written and drilled</li>
</ol>

<div class="callout callout-info">
<h3>Module 13 Complete</h3>
<p>The framework now extends to every healthcare-adjacent setting: veterinary, laboratory, community, occupational, and residential. Module 14 turns to keeping it all true over time: monitoring, audit, and continuous improvement.</p>
</div>'),

  ('Monitoring, Audit, and Continuous Improvement',
   'What to Check: The Audit Content', 20, 1,
'<h2>Compliance Is a Process, Not an Event</h2>
<p>Compliance is not a one-time achievement. It is a continuous process of monitoring, documenting, and improving. Environmental Health Officers and the Environment Agency increasingly expect healthcare organisations to demonstrate documented compliance — audit trails, training records, and evidence that procedures are actually followed, not just written.</p>

<div class="callout callout-info">
<h3>The Regulatory Hook</h3>
<p>The Environment Agency expects healthcare waste producers to rigorously segregate waste at source and to check and confirm through an audit that they are doing this on an ongoing basis. The audit is not optional diligence — it is the mechanism by which you prove the duty is discharged.</p>
</div>

<h3>The Four Audit Domains</h3>
<table>
<thead>
<tr><th>Domain</th><th>What to Check</th><th>Pass Standard</th></tr>
</thead>
<tbody>
<tr><td>Sharps containers</td><td>Fill levels — any above the fill line? Correct lid colours per area? Temporary closures engaged? Labelled with origin and dates? Positioned off the floor, arm''s reach?</td><td>No container above fill line; correct colour in every area; closures engaged between uses</td></tr>
<tr><td>Bags and labelling</td><td>Clinical waste bags marked with point of origin? Bags no more than three-quarters full? Contents match the stream (bag checks)? Swan-necked and sealed?</td><td>Correct contents per stream; sealed and labelled correctly</td></tr>
<tr><td>Storage</td><td>Is the storage area locked and away from patient/public spaces? Sized to the collection interval? Weather-protected if external?</td><td>Secure, lockable, adequate, compliant</td></tr>
<tr><td>Documentation</td><td>Are waste transfer notes complete and retained? Consignment notes (hazardous waste) retained three years? Carrier registration verified recently? Training records current?</td><td>Complete, filed, retrievable within minutes</td></tr>
</tbody>
</table>

<h3>How to Check Without Creating Risk</h3>
<ul>
<li><strong>Bag checks</strong>: inspect bags visually and with gloved hands at the open top — never rummage deep into unknown waste, and never into sharps containers</li>
<li><strong>Walk the waste journey</strong>: point of production → station → storage → collection point; errors live at the transitions</li>
<li><strong>Sample, do not census</strong>: one bag per stream per area per cycle; rotate areas monthly</li>
<li><strong>Photograph</strong>: a photo of each station (good and bad) documents findings better than prose</li>
</ul>

<h3>Frequency and Methodology</h3>
<ul>
<li><strong>Monthly checks</strong> for busy settings — a short documented walkthrough (station checklist scores plus one bag sample)</li>
<li><strong>Formal audit</strong> at your required interval — 2-yearly for producers under 5 tonnes of clinical waste per year (dental, veterinary, laboratories), annually above; your contractor confirms your interval</li>
<li><strong>Event-triggered checks</strong>: after a rejected collection, a contamination find, an outbreak, or a service change</li>
</ul>

<div class="callout callout-warning">
<h3>Audits That Find Nothing</h3>
<p>An audit that finds nothing every time is usually an audit that is not looking. Rotate areas, vary the sampled items, and include one deliberately tricky item in staff sorting checks. The point is confidence grounded in evidence, not clean paperwork.</p>
</div>'),

  ('Monitoring, Audit, and Continuous Improvement',
   'Documenting Findings and Feeding the Improvement Loop', 15, 2,
'<h2>Findings Without Records Are Anecdotes</h2>
<p>An audit produces value in two forms: the fix, and the evidence. Both need documentation.</p>

<h3>The Audit Record</h3>
<p>For each audit, record: date, auditor, areas covered, method (checklist/bag samples/photos), findings (each non-conformance with its location), corrective action assigned with an owner and a due date, and the verification date when the fix was confirmed. One page per cycle, filed chronologically.</p>

<h3>Feeding the Training Loop</h3>
<p>Every finding is a training signal. Map the finding type to the response:</p>
<table>
<thead>
<tr><th>Finding Type</th><th>Root Cause Category</th><th>Response</th></tr>
</thead>
<tbody>
<tr><td>Wrong item in a bin</td><td>Knowledge or habit</td><td>15-minute micro-training on that stream (Module 6); sorting drill with the exact item</td></tr>
<tr><td>Right bin missing at a point of production</td><td>Station design</td><td>Add the stream; re-walk the layout (Module 5)</td></tr>
<tr><td>Overfilled container or bag</td><td>Process/ownership</td><td>Shift checklist reinforcement; named responsibility; consider collection frequency</td></tr>
<tr><td>Missing or incomplete documentation</td><td>Admin process</td><td>File rebuild; assign ownership; calendar the retention checks</td></tr>
<tr><td>Repeated finding, same area</td><td>Leadership/culture</td><td>Escalate to Module 15: visible leadership engagement, not another poster</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Improvement Signal in Your Data</h3>
<p>Track three numbers cycle over cycle: contamination events per audit, tiger-stripe volume (should rise as segregation improves), and yellow-bag volume (should fall unless casemix changed). Rising offensive volumes with falling clinical volumes is the 20:20:60 target happening in your organisation — show the trend to your manager and your contractor.</p>
</div>

<h3>Using Audit Data With Your Contractor</h3>
<ul>
<li>Share contamination findings — good contractors want to know and will help retrain</li>
<li>Re-tender or re-price when segregation improvements change your stream volumes; the savings you calculated in Module 1 are real only when the contract reflects them</li>
<li>Log rejected collections formally: what was rejected, why, the cost, and the corrective action — a rejection is the most expensive training event you will ever run</li>
</ul>

<h3>The Template Audit Report</h3>
<ol>
<li><strong>Header</strong>: date, auditor, areas, interval (monthly/formal)</li>
<li><strong>Scorecard</strong>: the four domains, pass/fail per area</li>
<li><strong>Findings</strong>: each with location, photo reference, and severity (fix today / fix this month / monitor)</li>
<li><strong>Actions</strong>: owner, due date, verification date</li>
<li><strong>Trend</strong>: contamination count and stream volumes versus last cycle</li>
<li><strong>Sign-off</strong>: manager signature — accountability makes audits stick</li>
</ol>'),

  ('Monitoring, Audit, and Continuous Improvement',
   'The Annual Cycle and Continuous Improvement', 15, 3,
'<h2>Assembling the Year</h2>
<p>Individually, everything in this module is simple. Assembled into a cycle, it becomes a compliance system that runs itself and generates evidence continuously.</p>

<h3>The Annual Waste Compliance Cycle</h3>
<table>
<thead>
<tr><th>When</th><th>Activity</th><th>Output</th></tr>
</thead>
<tbody>
<tr><td>Monthly</td><td>Documented walkthrough + one bag sample per area (rotating)</td><td>One-page record; fixes assigned</td></tr>
<tr><td>Monthly</td><td>15-minute micro-training built on the last audit''s findings</td><td>Competency records updated</td></tr>
<tr><td>Quarterly</td><td>Sorting test with a rotated item set; station stock and chart review</td><td>Competency records; chart updates</td></tr>
<tr><td>Annually (or 2-yearly per your interval)</td><td>Formal audit: all four domains, full report, manager sign-off</td><td>Audit report; contractor briefing</td></tr>
<tr><td>Annually</td><td>Policy and chart review; carrier registration re-verification; documentation retention check</td><td>Updated policy; verification note</td></tr>
<tr><td>On change</td><td>New product/service/premises → station and chart update, targeted training</td><td>Update note in the file</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>What the Inspector Sees</h3>
<p>When an EHO or Environment Agency officer asks for evidence, you produce within minutes: the monthly records, the formal audit report, training and competency records, transfer/consignment notes (three years for hazardous waste), and the policy. That folder — built by the cycle, not assembled the night before — is the difference between advice and enforcement.</p>
</div>

<h3>Continuous Improvement in Practice</h3>
<ol>
<li><strong>Track the trend</strong>: contamination events, stream volumes, rejections — plotted cycle over cycle on one page</li>
<li><strong>Find the hotspot</strong>: contamination clusters by area, shift, or item type; target the training and the station design there</li>
<li><strong>Close the loop</strong>: every corrective action verified — an action without a verification date is an intention</li>
<li><strong>Celebrate the wins</strong>: falling yellow-bag volumes, clean bag checks, zero rejections — name them in the team meeting; the behaviour you celebrate is the behaviour you repeat</li>
</ol>

<h3>Practical Exercise</h3>
<p>Put your own cycle in the calendar now: the monthly walkthrough date, the formal audit date, the annual policy review. Two minutes of calendaring converts this module from knowledge into a running system.</p>

<h3>Your Audit System Checklist</h3>
<ol>
<li>Monthly walkthrough documented and filed</li>
<li>Formal audit scheduled per your required interval</li>
<li>Audit report template in use, manager sign-off</li>
<li>Training loop fed by findings every month</li>
<li>Trend page: contamination count and stream volumes</li>
<li>Documentation retention check annually; consignment notes retrievable</li>
</ol>

<div class="callout callout-info">
<h3>Module 14 Complete</h3>
<p>Your compliance cycle is designed and scheduled: monitor monthly, audit formally, feed findings into training, and track the trend. Module 15 adds the layer that makes systems stick — culture.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'practical-waste-segregation-staff-training'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

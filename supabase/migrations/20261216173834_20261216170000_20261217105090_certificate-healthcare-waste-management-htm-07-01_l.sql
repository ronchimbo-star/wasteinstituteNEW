/*
# Populate lessons for HTM 07-01 Certificate course modules 22-23

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 22 and 23 of the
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
  ('Confidential Waste and Secure Document Destruction in Healthcare',
   'Confidential Waste: What It Is and Why It Is Regulated', 20, 1,
'<h2>The Stream Nobody Puts on the Colour Chart</h2>
<p>Healthcare organisations handle some of the most sensitive information that exists: diagnoses, prescriptions, referral letters, employee records. When records are no longer needed, they cannot simply be thrown into general waste. Confidential waste is its own managed stream, governed by data protection law and British Standards — and mishandling it is a reportable data breach, not a housekeeping lapse.</p>

<div class="callout callout-info">
<h3>The Definition</h3>
<p>Confidential waste includes any material that contains information that would identify an individual patient or employee, or business-sensitive information. Examples: medical records, prescription information, referral letters, HR files, appointment lists, and anything bearing a patient identifier.</p>
</div>

<h3>The Legal Frame</h3>
<table>
<thead>
<tr><th>Requirement</th><th>What It Means in Practice</th></tr>
</thead>
<tbody>
<tr><td>GDPR / Data Protection</td><td>Personal data must be kept secure and protected against accidental loss, damage, or unauthorised access up until its final destruction</td></tr>
<tr><td>BS EN 15713</td><td>The British/European standard for secure destruction of confidential material: collection, transport, and destruction requirements</td></tr>
<tr><td>Duty of Care (EPA 1990)</td><td>The paper stream still has a documented transfer chain — confidential waste contractors provide full audit trails</td></tr>
</tbody>
</table>

<h3>What Goes in Confidential Waste</h3>
<ul>
<li>Patient records and any printouts bearing identifiers (name, NHS number, DOB, address)</li>
<li>Prescription forms and medication labels</li>
<li>Referral and discharge letters, appointment lists, diaries with patient names</li>
<li>HR files, application forms, occupational health records</li>
<li>Business-sensitive material: contracts, finance, staff rotas</li>
<li>Label waste: medicine labels, wristbands, specimen request forms</li>
</ul>

<div class="callout callout-warning">
<h3>The Commonest Breach</h3>
<p>The single most common confidential-waste failure is not a stolen filing cabinet — it is a <strong>document in general waste</strong>: a referral letter in a black bag, a prescription in a recycling bin, a label sheet left on a desk and binned at day''s end. Secure destruction only works if every item that reaches the confidential bin was placed there by someone who knew the rule.</p>
</div>

<h3>Destruction Methods</h3>
<p>Acceptable destruction methods include <strong>shredding (cross-shredding as the minimum)</strong>, pulping, or incineration. The method must render the information irrecoverable — strip-shredding that leaves A5 halves is not destruction. Professional confidential waste contractors destroy to BS EN 15713 and issue <strong>certificates of destruction</strong>, which are your documented proof.</p>

<h3>The Chain: Secure to the End</h3>
<p>The data protection obligation runs from the moment the material is no longer needed until final destruction. That means: locked consoles or containers at the point of generation; secure, screened storage; transported by vetted personnel; destruction by an approved method; and an audit trail — typically a certificate per collection — connecting your organisation to the destruction event.</p>'),

  ('Confidential Waste and Secure Document Destruction in Healthcare',
   'GDPR, BS EN 15713, and Choosing a Contractor', 15, 2,
'<h2>The Compliance Layer Cake</h2>
<p>Confidential waste compliance stacks three regimes: data protection law (what must be protected), the British Standard (how destruction is done properly), and the waste Duty of Care (the transfer chain). A contractor who satisfies all three is what you are buying.</p>

<h3>BS EN 15713 in Practice</h3>
<p>The standard governs secure destruction services end to end. Key elements you should expect from a compliant provider:</p>
<ul>
<li><strong>Secure containers</strong> at your premises: lockable consoles, no unauthorised access</li>
<li><strong>Screened personnel:</strong> employee screening for staff handling your material</li>
<li><strong>Controlled transportation:</strong> tracked, secure vehicles; no mixed loads that could expose your material</li>
<li><strong>Approved destruction:</strong> cross-shredding or better, at a controlled facility</li>
<li><strong>Audit trail:</strong> collection records and certificates of destruction for every service</li>
</ul>

<h3>Choosing a Contractor: The Checklist</h3>
<table>
<thead>
<tr><th>Question</th><th>Good Answer Looks Like</th></tr>
</thead>
<tbody>
<tr><td>BS EN 15713 certified?</td><td>Certification current; certificate number verifiable</td></tr>
<tr><td>Screened staff?</td><td>Written confirmation of vetting regime</td></tr>
<tr><td>Certificates of destruction?</td><td>Issued per collection, retained, retrievable</td></tr>
<tr><td>Destruction method?</td><td>Cross-shredding minimum; pulping/incineration offered</td></tr>
<tr><td>Chain of custody?</td><td>Documented from console to destruction</td></tr>
<tr><td>Insurance?</td><td>Professional indemnity appropriate to data handling</td></tr>
</tbody>
</table>

<h3>Worked Scenarios</h3>
<h4>A hospital department prints a ward list daily; yesterday''s list is obsolete each morning</h4>
<p>Daily confidential disposal: console at the nurses'' station, emptied on a schedule matching the generation rate. If the list is purely transient and handled digitally, print fewer — waste minimisation applies to paper too.</p>

<h4>A GP practice finds prescription forms in the recycling bin</h4>
<p>This is a potential data breach: assess per your data protection policy (what was exposed, for how long, whose data), report internally, consider whether external reporting thresholds are met, and fix the cause — usually console placement and staff briefing at the specific point the forms were binned.</p>

<h4>A care home receives records from a closed agency and must dispose of them</h4>
<p>Bulk confidential disposal via a certified contractor: locked storage until collection, full audit trail, certificates retained with the home''s records.</p>

<div class="callout callout-info">
<h3>Certificates of Destruction</h3>
<p>A certificate of destruction provides documented proof that confidential information has been securely destroyed. File them per collection, indexed by date — they are the confidential-waste equivalent of consignment notes, and they answer the same inspection question: "prove it happened properly".</p>
</div>

<h3>What Your Organisation Must Still Do</h3>
<p>The contractor destroys; you still govern. Your responsibilities: scope the service correctly (all sites, all generators), position consoles where confidential waste is actually created, train every staff group on what goes in, and audit — checking consoles are used, not bypassed, and certificates arrive for every collection.</p>'),

  ('Confidential Waste and Secure Document Destruction in Healthcare',
   'The Confidential Waste Audit and Staff Drill', 15, 3,
'<h2>Audit the Stream Like Any Other</h2>
<p>Confidential waste earns its own audit checklist. Run it quarterly; investigate every failure.</p>

<h3>Confidential Waste Audit Checklist</h3>
<ol>
<li><strong>Consoles present and positioned</strong> where confidential waste is generated — records rooms, reception, nurses'' stations, HR</li>
<li><strong>Consoles locked</strong> and undamaged; keys/apertures controlled</li>
<li><strong>Correct use:</strong> sample general and recycling bins at the same locations — any document bearing identifiers found there is a breach event and a training failure</li>
<li><strong>Collections on schedule;</strong> consoles never overflowing (overflow drives bypass)</li>
<li><strong>Certificates of destruction on file</strong> for every collection in the period</li>
<li><strong>Contractor evidence current:</strong> BS EN 15713 certification and screening confirmations reviewed annually</li>
<li><strong>Digital equivalents covered:</strong> obsolete media (drives, USB sticks) routed through the WEEE/confidential route your policy defines — not general waste</li>
<li><strong>Leavers and joiners trained;</strong> the rule appears in induction</li>
</ol>

<h3>The Staff Drill: The Identifier Sweep</h3>
<p>Take ten items from a day''s waste generation (safely reproduced): a specimen request form, a medicine label, a printed appointment list, a blank letterhead, a discharge summary, a rota with staff names, an envelope with a name and address, a prescription form, a sticky note with a patient phone number, and a glossy health leaflet. Staff sort into confidential vs not, with reasons.</p>
<p>The teaching points: identifier-bearing items are confidential <strong>regardless of document type</strong> (labels and sticky notes count); blank letterhead is not; and the leaflet is not — but anything stapled to it may be. The drill takes five minutes and prevents the general-bin breach, which is the failure that actually happens.</p>

<div class="callout callout-warning">
<h3>The Breach Response Path</h3>
<p>Found identifiers in general waste? Follow your data protection incident process: secure the material, assess the exposure, document, report internally, and escalate per your policy where thresholds are met. Fix the physical cause the same day — console placement, signage, or staffing — and log the corrective action.</p>
</div>

<h3>Template: Destruction Certificate File</h3>
<table>
<thead>
<tr><th>Field</th><th>Entry</th></tr>
</thead>
<tbody>
<tr><td>Collection date / reference</td><td></td></tr>
<tr><td>Site and console locations serviced</td><td></td></tr>
<tr><td>Contractor and BS EN 15713 status</td><td></td></tr>
<tr><td>Certificate number</td><td></td></tr>
<tr><td>Filed by / date</td><td></td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Module 22 Complete</h3>
<p>You can now define confidential waste, specify and audit a compliant destruction service, and train the identifier rule that prevents the commonest breach. Module 23 turns to measuring all your streams — waste data, reporting, and continuous improvement.</p>
</div>'),

  ('Waste Data, Reporting, and Continuous Improvement',
   'What to Measure: The Waste Data Set', 20, 1,
'<h2>Compliance Is a Journey — Data Is the Map</h2>
<p>Continuous improvement requires measurement. You cannot improve what you cannot see, and in waste management what you cannot see is usually: volumes per stream, segregation performance, cost per stream, and the trends behind them. This module defines the data set and how to use it.</p>

<h3>The Core Data Set</h3>
<table>
<thead>
<tr><th>Measure</th><th>Source</th><th>Why It Matters</th></tr>
</thead>
<tbody>
<tr><td>Waste volumes by stream (kg)</td><td>Invoices, collection records, weight tickets</td><td>The base metric — everything else derives from it</td></tr>
<tr><td>Segregation compliance rate</td><td>Internal audits (Modules 11, 13)</td><td>Links data to behaviour on the ground</td></tr>
<tr><td>Cost per stream and per collection</td><td>Invoices</td><td>Reveals over-treatment and scheduling waste</td></tr>
<tr><td>Carbon emissions per stream</td><td>Volumes × emission factors (Module 23 / ESG course)</td><td>The sustainability view of the same data</td></tr>
<tr><td>Documentation accuracy</td><td>Consignment/transfer note reconciliation</td><td>Compliance evidence quality</td></tr>
</tbody>
</table>

<h3>The NHS Key Performance Indicators</h3>
<p>The NHS Clinical Waste Strategy defines KPIs that shape what "good" looks like across the system — and they are useful reference points for any healthcare organisation:</p>
<ul>
<li>Proportion of providers that have <strong>implemented arrangements for segregation of offensive waste</strong></li>
<li><strong>Quantity generated (kg per patient)</strong> for each waste stream — HTI, AT, and offensive waste</li>
<li>Proportion of providers achieving <strong>minimum 95% accuracy in maintaining and recording waste consignment and transfer documentation</strong></li>
</ul>

<div class="callout callout-info">
<h3>The 20:20:60 Yardstick</h3>
<p>The segregation ratio target — 20% or less to high-temperature incineration, 20% or less to alternative treatment, 60% or more to energy-from-waste or offensive waste — is the single most communicable waste metric in UK healthcare. Even outside the NHS, tracking your own ratio gives leadership a number everyone understands.</p>
</div>

<h3>Data Sources You Already Have</h3>
<ul>
<li><strong>Invoices:</strong> usually show waste type, quantity, and collection frequency — the starting point for everything</li>
<li><strong>Consignment and transfer notes:</strong> stream-level quantities and codes</li>
<li><strong>Internal audits:</strong> compliance rates and contamination events</li>
<li><strong>Container counts:</strong> a pragmatic proxy where weights are absent — with a consistent conversion method</li>
</ul>

<h3>From Data to Hotspots</h3>
<p>Improvement begins with pattern-spotting: a yellow-stream spike after a new starter cohort (training drift), a tiger-stream volume that should be higher (under-segregation), collections consistently at half capacity (schedule waste). Each pattern points at a specific, fixable cause — which is exactly what makes data-led improvement faster than policy-led improvement.</p>'),

  ('Waste Data, Reporting, and Continuous Improvement',
   'Using Data: Targeting Training and Right-Sizing the Service', 15, 2,
'<h2>Three Moves With the Same Data Set</h2>
<p>Once the core data exists, three improvement moves apply repeatedly: hotspot analysis, targeted training, and service right-sizing.</p>

<h3>Move 1: Hotspot Analysis</h3>
<p>Map volumes and audit findings by area and time:</p>
<table>
<thead>
<tr><th>Pattern</th><th>Likely Cause</th><th>Action</th></tr>
</thead>
<tbody>
<tr><td>Yellow volume spikes in one department</td><td>Training drift or a changed service</td><td>Targeted session at that station (Module 17)</td></tr>
<tr><td>Tiger volume lower than expected</td><td>Offensive waste going clinical</td><td>Station audit for the missing tiger bag; source-rule refresher</td></tr>
<tr><td>Sharps collections frequent but bins half-full</td><td>Lifecycle discipline, not volume</td><td>Check fill-line practice and swap scheduling</td></tr>
<tr><td>Documentation errors clustering</td><td>Labelling or process failure</td><td>Module 14 reconciliation; retrain origin-labelling</td></tr>
</tbody>
</table>

<h3>Move 2: Targeted Training</h3>
<p>Data makes training efficient. Instead of rehearsing everything to everyone, aim sessions at the measured gaps: the department with the yellow spike, the shift with the contamination findings. Log the intervention and watch the next month''s data — improvement visible in the numbers is the strongest feedback a team can get.</p>

<h3>Move 3: Right-Sizing</h3>
<p>Pair volume data with fill-rate observations:</p>
<ul>
<li>Collections consistently at half capacity → reduce frequency or container sizes</li>
<li>Chronic overflow → increase frequency; check for hidden stream diversion first</li>
<li>Cost per kilogram higher than comparable streams → question over-treatment (yellow where orange would do; clinical where tiger would do)</li>
</ul>

<h3>Worked Example: The Quarter Turnaround</h3>
<p>A clinic''s data shows yellow-stream volume 30% above comparable practices, tiger volume minimal, and audit findings concentrated in one corridor of rooms. Sequence: station audit finds no tiger bags in that corridor; targeted fifteen-minute session delivered there; volumes re-checked monthly. Within a quarter, yellow volume falls, tiger volume rises, and the clinic''s segregation ratio moves materially toward target — from one corridor''s findings. Data told them where to look; the fix was ordinary.</p>

<div class="callout callout-warning">
<h3>Measure Honestly</h3>
<p>Data quality matters more than data beauty. Where weights are estimated, use a consistent conversion and say so. A plausible, consistent series you can defend beats an impressive one you cannot — the 95% documentation accuracy expectation applies to your reporting just as it applies to your consignment notes.</p>
</div>'),

  ('Waste Data, Reporting, and Continuous Improvement',
   'The Reporting Dashboard and the Quarterly Cycle', 15, 3,
'<h2>Build a One-Page Dashboard</h2>
<p>Reporting fails when it drowns. A single page, refreshed quarterly, carrying the numbers leadership and auditors both want:</p>

<h3>Quarterly Waste Data Dashboard (Template)</h3>
<table>
<thead>
<tr><th>Metric</th><th>This Quarter</th><th>Last Quarter</th><th>Trend</th><th>Target/Note</th></tr>
</thead>
<tbody>
<tr><td>Total kg per stream (clinical/offensive/general)</td><td></td><td></td><td></td><td>Stable or falling clinical</td></tr>
<tr><td>Segregation ratio vs 20:20:60</td><td></td><td></td><td></td><td>≤20% HTI, ≤20% AT, ≥60% EfW/OW</td></tr>
<tr><td>kg per patient/activity unit</td><td></td><td></td><td></td><td>NHS KPI format</td></tr>
<tr><td>Cost per stream</td><td></td><td></td><td></td><td>Flag over-treatment</td></tr>
<tr><td>Audit compliance rate</td><td></td><td></td><td></td><td>Station checks passed</td></tr>
<tr><td>Documentation accuracy</td><td></td><td></td><td></td><td>Toward 95%</td></tr>
<tr><td>Incidents (spills, injuries, rejections)</td><td></td><td></td><td></td><td>Downward, resolved</td></tr>
<tr><td>Training coverage</td><td></td><td></td><td></td><td>All staff in date</td></tr>
</tbody>
</table>

<h3>The Quarterly Cycle</h3>
<ol>
<li><strong>Collect</strong> (monthly): volumes, costs, audit scores — nothing exotic, from invoices and checklists</li>
<li><strong>Compile</strong> (quarterly): fill the dashboard; write three bullet points of narrative — what moved and why</li>
<li><strong>Review</strong> (quarterly): 30 minutes with management; agree the one or two improvement actions for next quarter</li>
<li><strong>Close the loop</strong>: next quarter''s dashboard shows whether the actions worked</li>
</ol>

<div class="callout callout-info">
<h3>Who Gets the Report</h3>
<p>Senior management (costs, risks, targets), your waste contractor (schedule and volume alignment), commissioners or clients where required, and — increasingly relevant — sustainability reporting (the companion course in this series uses the same data for carbon and ESG purposes). One data set, many audiences.</p>
</div>

<h3>Drill: Build Your Baseline</h3>
<p>Using your last three invoices and your last audit, fill the dashboard now — trend columns blank is fine. The exercise usually takes under an hour and produces the most-used document in your waste programme. If a metric cannot be filled (no stream-level weights), that gap is your first data improvement action.</p>

<h3>Continuous Improvement, Institutionalised</h3>
<ul>
<li>Every quarter: two actions from the review, each with an owner and a measurable outcome</li>
<li>Every year: policy review informed by the four quarters of dashboards (Module 16)</li>
<li>Every audit cycle: checklists updated with the items data proved mattered most</li>
</ul>
<p>That is the whole engine: measure → report → act → re-measure. Nothing more sophisticated is required to run a genuinely improving waste service.</p>

<div class="callout callout-info">
<h3>Module 23 Complete</h3>
<p>You can now define the waste data set, use it to target training and right-sizing, and report it on a quarterly cycle that leadership can act on. Module 24 covers the incidents that interrupt every good system — and how to respond to them.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
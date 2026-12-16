/*
# Populate lessons for HTM 07-01 Certificate course modules 15-16

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 15 and 16 of the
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
  ('Working with Waste Carriers and Treatment Facilities',
   'Your Waste Chain: Carriers, Permits, and Liability', 20, 1,
'<h2>You Are Liable for Other People''s Licences</h2>
<p>Your Duty of Care under the Environmental Protection Act 1990 does not end at your gate. If your waste is carried by an unregistered carrier, or treated by a facility not permitted for that waste type, the legal exposure lands on you. Clinical waste must be transported by a registered waste carrier, and you must check with the Environment Agency that your contractor is licensed to carry and dispose of the types of waste you are producing.</p>

<div class="callout callout-info">
<h3>The Chain of Parties</h3>
<p><strong>Producer (you)</strong> → <strong>registered carrier</strong> → <strong>permitted treatment facility</strong>. Every link must hold the correct registration or permit for the streams you produce. Your consignment notes are the thread that ties the chain together — and your verification records are the evidence that you checked it.</p>
</div>

<h3>What to Verify, and When</h3>
<table>
<thead>
<tr><th>Verification</th><th>What to Check</th><th>When</th></tr>
</thead>
<tbody>
<tr><td>Carrier registration</td><td>Environment Agency registration, valid and covering your waste types</td><td>Before first collection; periodically thereafter</td></tr>
<tr><td>Receiving facility permit</td><td>Permitted for your streams (e.g. high-temperature incineration for cytotoxic and anatomical)</td><td>At contract start; on any destination change</td></tr>
<tr><td>Pre-acceptance audit</td><td>The facility holds a current, representative audit report from you</td><td>Per audit schedule — and before new streams start</td></tr>
<tr><td>Insurance</td><td>Contractor holds appropriate cover</td><td>At contract start; renewal dates diarised</td></tr>
</tbody>
</table>

<h3>Pre-Acceptance: The Facility''s Legal Position</h3>
<p>Before waste arrives at a treatment facility, the operator must get a representative waste pre-acceptance audit report from the waste producer. The audit report must include general information about the practice, a comparison with the requirements of HTM 07-01 and WM3, and details of waste types and quantities. Facilities must also technically assess the suitability of the wastes for on-site treatment or transfer to make sure they can meet permit conditions — and must not accept wastes which are not suitable.</p>

<div class="callout callout-warning">
<h3>The Rejection Signal</h3>
<p>A rejected collection means the facility judged the waste unsuitable for its permit. Treat every rejection as a compliance event: document it, identify the mismatch (wrong stream, wrong description, contaminated load), and correct the cause. Repeated rejections put your whole waste chain under scrutiny.</p>
</div>

<h3>Audit Frequency for Pre-Acceptance</h3>
<p>Audit frequency depends on waste volume and setting. Broadly: larger producers require audits more frequently (e.g. every 12 months for producers of 5 tonnes or more of clinical waste per year), while veterinary practices, dental practices, and laboratories producing under 5 tonnes require audits every 2 years, and other healthcare producers on a longer cycle (every 5 years in the published scheme). Confirm your exact cycle against the current published requirements and your contractor''s pre-acceptance procedure — and diarise it.</p>'),

  ('Working with Waste Carriers and Treatment Facilities',
   'Auditing Your Contractor and Handling a Rejected Collection', 15, 2,
'<h2>The Contractor Audit</h2>
<p>Your waste contractor is a compliance partner, and like any partner they need periodic checking. The audit is not adversarial — it is how good contracts stay good.</p>

<h3>The Waste Carrier Audit Checklist</h3>
<ol>
<li><strong>Registration current:</strong> Environment Agency registration verified and filed (dated screenshot or printout)</li>
<li><strong>Coverage matches streams:</strong> the carrier is licensed for the waste types you actually produce — including hazardous streams</li>
<li><strong>Vehicles and handling:</strong> appropriate, secure transport; drivers aware of healthcare waste requirements</li>
<li><strong>Documentation loop:</strong> consignment notes completed at every collection, copies returned to you, quantities consistent</li>
<li><strong>Schedule vs volume:</strong> collection frequency matches your actual fill rates (Module 11''s right-sizing)</li>
<li><strong>Destination permits:</strong> treatment facilities permitted for each stream, confirmed in writing</li>
<li><strong>Pre-acceptance audit current</strong> and consistent with your consignment descriptions</li>
<li><strong>Incident handling:</strong> spills, rejections, or missed collections reported and resolved with records</li>
</ol>

<h3>Worked Scenario: Handling a Rejection</h3>
<p>Your yellow-stream collection is refused at the treatment facility: the load description says infectious soft waste, but the load contains visible chemical vials. Sequence the response:</p>
<ol>
<li><strong>Document</strong> the rejection: date, reason, photographs where safe</li>
<li><strong>Contain</strong> the returned waste securely in your storage — do not relabel it to force acceptance</li>
<li><strong>Diagnose:</strong> which room or process introduced chemical vials into yellow bags? (Your stream data and labelling point you there fast)</li>
<li><strong>Correct:</strong> retrain the source station; adjust the poster; brief the team lead</li>
<li><strong>Reconcile documentation:</strong> correct the description if the stream itself needs redefining</li>
<li><strong>Follow up</strong> at the next collection to confirm the fix</li>
</ol>

<div class="callout callout-warning">
<h3>Never Relabel to Move a Problem</h3>
<p>Reclassifying a mis-described load on paper without correcting the segregation on the ground is a documentation fraud as well as a Duty of Care failure. Fix the stream; the paperwork follows reality.</p>
</div>

<h3>When to Change Contractor</h3>
<ul>
<li>Registration lapses or coverage is refused for your streams</li>
<li>Documentation loop breaks repeatedly (missing copies, wrong quantities)</li>
<li>Chronic rejections traced to their handling rather than your segregation</li>
<li>Permit changes at their destination facilities that no longer cover your waste</li>
</ul>
<p>Change cleanly: overlap contracts, transfer documentation history, and complete a fresh pre-acceptance audit with the new contractor''s facilities before the first collection.</p>'),

  ('Working with Waste Carriers and Treatment Facilities',
   'The Contractor File and Annual Review Drill', 15, 3,
'<h2>The Contractor File</h2>
<p>Keep a dedicated section in your compliance file for the waste chain. Structure:</p>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Refresh</th></tr>
</thead>
<tbody>
<tr><td>Contract</td><td>Signed agreement, service schedule, pricing</td><td>On change</td></tr>
<tr><td>Registrations</td><td>Carrier registration evidence; destination permits</td><td>At checks; diarised renewals</td></tr>
<tr><td>Pre-acceptance audit</td><td>Current report + submission confirmation</td><td>Per audit cycle</td></tr>
<tr><td>Collections log</td><td>Dates, streams, quantities; notes returned</td><td>Every collection</td></tr>
<tr><td>Issues log</td><td>Rejections, missed collections, resolutions</td><td>On occurrence</td></tr>
<tr><td>Review notes</td><td>Annual contractor review outcomes</td><td>Annually</td></tr>
</tbody>
</table>

<h3>The Annual Contractor Review (60 Minutes)</h3>
<ol>
<li>Walk the checklist from Lesson 2 — score each item</li>
<li>Compare scheduled vs actual collections; right-size if drifted</li>
<li>Reconcile your stream list with the contractor''s descriptions on notes</li>
<li>Confirm pre-acceptance audit status and next due date</li>
<li>Review the issues log: patterns, not just events</li>
<li>Agree actions with dates and owners; minute the meeting</li>
</ol>

<div class="callout callout-info">
<h3>The Inspection Payoff</h3>
<p>When an inspector asks "who carries your waste and how do you know they are registered?", the contractor file is the answer. Producers who can open a dated, complete file in seconds convert inspection questions into confirmations.</p>
</div>

<h3>Drill: The Registration Check</h3>
<p>Right now, verify your carrier''s registration on the public register and file dated evidence. If you cannot complete this in ten minutes, your file has a hole — and the hole is the finding. Repeat the check at least annually and on contract change.</p>

<h3>Before You Introduce a New Stream</h3>
<p>New treatment or service line? Before the first patient: confirm the stream''s code and description, the container, the contractor''s coverage for it, the destination facility''s permit, and the pre-acceptance audit update. New streams introduced without chain verification are how otherwise-compliant organisations acquire their worst findings.</p>

<div class="callout callout-info">
<h3>Module 15 Complete</h3>
<p>You can now verify and audit your waste chain, handle rejections correctly, and maintain a contractor file that satisfies inspection. Module 16 moves inside your organisation — writing the waste policy that binds it all together.</p>
</div>'),

  ('Healthcare Waste Policy: Developing and Implementing a Compliant Framework',
   'The Waste Policy: What It Must Contain', 20, 1,
'<h2>The First Document Every Inspector Requests</h2>
<p>All healthcare organisations should have a waste policy that specifies how they manage waste and identifies who is responsible for it. The policy is the skeleton key to your whole system: it defines the streams, the containers, the responsibilities, and the standards your audits will check against. When it is current and signed, everything downstream aligns; when it is stale or missing, nothing you do on the ground reads as "system" — only as "practice".</p>

<div class="callout callout-info">
<h3>Policy vs Procedure</h3>
<p>The <strong>policy</strong> states what your organisation requires and who owns it. <strong>Procedures</strong> say how: station checklists, spill protocols, drill templates. Keep the policy readable and the procedures operational — a 40-page policy nobody opens is worse than a tight one everybody uses.</p>
</div>

<h3>The Seven Required Components</h3>
<ol>
<li><strong>Classification and segregation procedures:</strong> the streams your organisation produces, the HTM 07-01 colour code mapping, and the decision rules staff follow</li>
<li><strong>Container selection and labelling:</strong> UN 3291 requirements, container types per setting, origin and date labelling rules</li>
<li><strong>Storage requirements:</strong> designated lockable areas, no build-up, security and access control</li>
<li><strong>Collection arrangements:</strong> contractor, schedule, verification of registration and permits</li>
<li><strong>Training and competency:</strong> who is trained, how often, how competency is checked</li>
<li><strong>Audit and monitoring:</strong> internal audit frequency, checklists used, how findings feed improvement</li>
<li><strong>Incident response:</strong> spills, injuries, rejections, and their reporting routes</li>
</ol>

<h3>Roles and Responsibilities</h3>
<p>The single most common policy weakness is responsibility without a name. Every element above needs an owner:</p>
<table>
<thead>
<tr><th>Element</th><th>Typical Owner</th></tr>
</thead>
<tbody>
<tr><td>Policy currency and review</td><td>Registered manager / waste lead</td></tr>
<tr><td>Day-to-day segregation standards</td><td>Department leads / senior nurses</td></tr>
<tr><td>Contractor and documentation</td><td>Practice/operations manager</td></tr>
<tr><td>Training delivery and records</td><td>Training lead</td></tr>
<tr><td>Audits and improvement</td><td>Waste lead / IPC link</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Integration Requirement</h3>
<p>Your waste policy must not contradict your infection prevention and control policy, health and safety policy, or medicines governance. Inspectors cross-read them: an IPC policy that says one thing about infectious waste and a waste policy that says another is a finding against both. Review them together, on a shared cycle.</p>
</div>

<h3>Scope Statements That Prevent Arguments</h3>
<p>Say explicitly what the policy covers: which sites, which staff (including agency, locum, and contracted cleaners), which streams. Ambiguity at the boundary — "does this cover the cleaning contractor?" — is where accountability dissolves. Answer it in the scope, in writing.</p>'),

  ('Healthcare Waste Policy: Developing and Implementing a Compliant Framework',
   'Implementation: From Signed Policy to Working Practice', 15, 2,
'<h2>The Implementation Gap</h2>
<p>Organisations fail between the signature and the floor: a good policy adopted by email, never turned into stations, training, and checks. Implementation is a project with a short task list — do it once, properly, and the policy runs itself thereafter.</p>

<h3>The Implementation Sequence</h3>
<ol>
<li><strong>Brief the leads first:</strong> every department lead hears the policy''s requirements and their named responsibilities before staff-wide communication</li>
<li><strong>Align the estate:</strong> stations checked against the policy''s container and chart requirements; gaps fixed and stocked</li>
<li><strong>Train everyone:</strong> short, practical sessions per team (Module 17 covers delivery), with records kept</li>
<li><strong>Post the quick-reference material:</strong> charts and decision trees at every station, consistent with the policy</li>
<li><strong>Start the audit rhythm:</strong> monthly checks against the policy''s audit standard, findings logged</li>
<li><strong>Review at 90 days:</strong> what the audits found, what needs amending, what training gaps emerged</li>
</ol>

<h3>Worked Scenario: The New Practice Manager</h3>
<p>You inherit a policy dated four years ago, signed by your predecessor. Sequence the revival:</p>
<ol>
<li>Read it against current HTM 07-01 expectations — list every divergence (streams, containers, codes, roles)</li>
<li>Walk the setting: which requirements are already met, which are paper-only</li>
<li>Update and re-sign the policy; name yourself as owner; date the review</li>
<li>Run the implementation sequence above — compressed, because much exists already</li>
<li>File the old and new versions: the revision history itself is evidence of governance</li>
</ol>

<div class="callout callout-warning">
<h3>The Unsigned Policy</h3>
<p>An undated, unsigned policy is a draft — and inspectors treat drafts accordingly. Signature, date, named owner, and next review date are the four marks of a live document. They take one minute and change the document''s legal character.</p>
</div>

<h3>Keeping the Policy Alive</h3>
<ul>
<li><strong>Trigger-based review:</strong> any regulation change, contractor change, new stream, or repeated audit finding triggers an out-of-cycle review</li>
<li><strong>Annual review:</strong> scheduled regardless, even if the outcome is "no changes needed"</li>
<li><strong>Audit feedback:</strong> recurring findings get written into the policy as explicit requirements — the policy absorbs the lessons</li>
</ul>

<h3>Distribution Reality</h3>
<p>A policy in one folder is not distributed. Every lead holds their copy; the quick-reference extracts live at the stations; induction packs include the summary; and the master copy sits in the compliance file with its review log. The test: ask any staff member where the waste rules are — they should point to the station, not the folder.</p>'),

  ('Healthcare Waste Policy: Developing and Implementing a Compliant Framework',
   'The Policy Template and Implementation Checklist', 15, 3,
'<h2>Your Adaptable Policy Template</h2>
<p>Use this skeleton to write or verify your policy. It is deliberately short — each section should be as long as your setting needs and no longer.</p>

<h3>Template Structure</h3>
<ol>
<li><strong>Title, version, dates:</strong> version number, approval date, review date, named owner, signature</li>
<li><strong>Scope:</strong> sites, staff groups (including agency/contractors), streams covered</li>
<li><strong>Legal basis:</strong> EPA 1990 s.34 Duty of Care; Hazardous Waste Regulations 2005 (as amended); Controlled Waste Regulations 2012; Sharps Regulations 2013; HTM 07-01</li>
<li><strong>Streams and containers:</strong> table mapping each stream to its container, colour, and treatment route</li>
<li><strong>Segregation rules:</strong> the decision sequence staff follow; prohibited practices (recapping, decanting, overfilling)</li>
<li><strong>Labelling and packaging:</strong> UN 3291 approval, origin labelling, swan-neck closure, sharps labelling</li>
<li><strong>Storage:</strong> locations, security, no-build-up standard, cleaning</li>
<li><strong>Collections and contractors:</strong> schedule, verification duties, documentation retention (three years for hazardous consignment notes)</li>
<li><strong>Training and competency:</strong> induction requirement, refresh frequency, records kept</li>
<li><strong>Audit:</strong> monthly station and storage checks, quarterly reviews, findings process</li>
<li><strong>Incidents:</strong> spill protocol reference, injury protocol reference, rejection handling, reporting routes</li>
<li><strong>Responsibilities:</strong> named roles per element</li>
</ol>

<h3>The Implementation Checklist</h3>
<table>
<thead>
<tr><th>Step</th><th>Done When</th></tr>
</thead>
<tbody>
<tr><td>Policy drafted and consulted</td><td>Leads have read it; contradictions with IPC/H&S resolved</td></tr>
<tr><td>Approved</td><td>Signed, dated, versioned, owner named, review date set</td></tr>
<tr><td>Estate aligned</td><td>Every station meets the container/chart standard</td></tr>
<tr><td>Trained</td><td>All staff trained with records; induction updated</td></tr>
<tr><td>Audits started</td><td>First monthly check logged with findings</td></tr>
<tr><td>90-day review</td><td>Amendments minuted; policy v1.1 issued if changed</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Drill: The Policy Walk</h3>
<p>Take the signed policy and walk one department end-to-end: station standard, chart, training records, last audit, storage, documentation. Tick each policy requirement against observed reality. Every mismatch is either an implementation gap (fix the ground) or a policy error (fix the paper) — name which, in writing.</p>
</div>

<h3>Common Policy Failures</h3>
<ul>
<li><strong>Ghost responsibilities:</strong> roles named that no longer exist — update at every staffing change</li>
<li><strong>Stream tables from a template:</strong> streams listed that your setting does not produce, and vice versa — cut and add until the table is yours</li>
<li><strong>Audit section with no method:</strong> "audits will occur" without frequency or checklist references — bind the Module 13 checklists into the policy by reference</li>
</ul>

<div class="callout callout-info">
<h3>Module 16 Complete</h3>
<p>You can now write, implement, and keep alive a compliant waste policy — the document that makes everything else legible to inspectors and auditors. Module 17 turns to the people who make it work: staff training and competency.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
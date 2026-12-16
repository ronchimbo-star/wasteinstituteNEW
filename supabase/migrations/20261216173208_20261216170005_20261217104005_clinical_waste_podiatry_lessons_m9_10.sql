/*
# Populate lessons for Clinical Waste (Podiatry) course modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "Clinical Waste Management for Podiatry Practitioners" course, matching the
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
  ('Domiciliary and Mobile Podiatry: Waste Management on the Move',
   'The Law Follows You: Legal Duties Outside Your Clinic', 20, 1,
'<h2>Same Law, Different Rooms</h2>
<p>Mobile podiatry brings unique waste management challenges. You cannot simply wheel a bin to the door. You need to transport waste safely, store it correctly in your vehicle, and dispose of it properly at the end of the day. The regulations apply wherever you practise — a patient''s home, a care home, or a community setting. Your Duty of Care under the Environmental Protection Act 1990 does not pause at the clinic door.</p>

<h3>What Your Professional Register Requires</h3>
<p>The Professional Register for Foot Health Care (PRFHC) sets explicit requirements for domiciliary work:</p>
<ul>
<li>All registrants must have <strong>authorisation in writing from care homes</strong> when wishing to dispose of clinical waste on-site</li>
<li>All registrants must follow correct guidelines when disposing of clinical waste when working domiciliary and have <strong>permission (verbal or written) from patients</strong> to dispose of their waste on-site</li>
<li>It is the responsibility of all registrants to have appropriate <strong>sharps removal services set in place</strong> — even if you never work from fixed premises</li>
<li>The PRFHC takes no responsibility and provides no support for registrants who fail to follow these guidelines</li>
</ul>

<div class="callout callout-info">
<h3>The Core Mobile Principle</h3>
<p>Clinical waste and sharps produced during domiciliary care are <strong>your</strong> waste under your Duty of Care. They are not household waste, and they are not the care home''s waste unless the home formally accepts them in writing. You produced them; you own them to final disposal.</p>
</div>

<h3>Your Waste Contract as a Mobile Practitioner</h3>
<p>Every mobile podiatrist needs a waste arrangement of their own:</p>
<ul>
<li>A contract with a licensed/authorised waste contractor who accepts waste returned to your base — or a service that includes mobile collection</li>
<li>A registered carrier whose registration you have verified and recorded</li>
<li>Transfer notes (and consignment notes for hazardous waste) generated for your collections, retained three years</li>
<li>A secure storage point at your base for waste awaiting collection — locked, away from public access</li>
</ul>
<p>If you currently finish home visits and "take it home to work out later", you are storing controlled waste without a compliant arrangement — fix this first; it is the highest-risk gap in mobile practice.</p>

<h3>Who Is Responsible When Several People Share a Site</h3>
<table>
<thead>
<tr><th>Setting</th><th>Whose Duty of Care?</th><th>What You Need</th></tr>
</thead>
<tbody>
<tr><td>Private home</td><td>Yours</td><td>Patient permission; remove waste via your contract</td></tr>
<tr><td>Care home with written authorisation</td><td>Shared per the home''s policy</td><td>Written authorisation on file; follow home''s segregation rules</td></tr>
<tr><td>Care home without authorisation</td><td>Yours</td><td>Remove all waste with you — no on-site disposal</td></tr>
<tr><td>Sheltered housing / community hall</td><td>Yours</td><td>Site manager notification; remove all waste</td></tr>
<tr><td>Clinic you visit as an associate</td><td>Shared — clinic as premises holder</td><td>Written agreement on whose contract and systems apply</td>
</tbody>
</table>

<h3>The Environment Agency View</h3>
<p>As a waste producer carrying your own clinical waste in your vehicle, you may also need to consider <strong>waste carrier registration</strong> for transporting waste you have produced — requirements differ for carrying your own waste versus third-party waste, and your contractor can confirm the current position. When in doubt, register: it is inexpensive and removes an entire argument from any future inspection.</p>

<h3>Practical Exercise</h3>
<p>Write down, for your mobile practice today: your contractor and carrier registration number; where your secure storage point is; which care homes have given written authorisation (with dates); and your patient-permission wording. Any blank is a gap — Module 8''s kit checklist and this module''s legal checklist together close it.</p>'),

  ('Domiciliary and Mobile Podiatry: Waste Management on the Move',
   'Vehicle Transport and Site Routines Done Right', 15, 2,
'<h2>The Vehicle Is a Waste Store</h2>
<p>Between collection and disposal, your vehicle is a waste storage location — and it must meet the standards the law applies to any storage: secure, contained, separated, documented.</p>

<h3>Vehicle Layout Rules</h3>
<ul>
<li><strong>Secured sharps container:</strong> portable container locked shut for transport, held upright in a crate, box, or strap so it cannot tip or slide. Never loose in a footwell or door pocket</li>
<li><strong>Waste containment:</strong> sealed bags inside a rigid sealable container — never loose bags on seats or in an open boot</li>
<li><strong>Clean/dirty separation:</strong> sterile equipment, clean supplies, and food/drink areas are physically separated from waste. A partitioned boot, a locked box system, or separate crates with a rigid barrier</li>
<li><strong>No accumulation:</strong> waste returns to base the same day where practicable; a vehicle is transport, not a storeroom</li>
</ul>

<h3>Site Routines: The Private Home</h3>
<ol>
<li><strong>Setup:</strong> pad down on a stable surface; bags accessible; sharps container open (temporary position) on a flat, stable surface within reach</li>
<li><strong>During:</strong> standard segregation by patient status; sharps disposed at point of use; nothing on floors, beds, or chair arms</li>
<li><strong>Pack up:</strong> pad folded over debris into correct bag; bags sealed; sharps to temporary closure then locked for transport</li>
<li><strong>Depart:</strong> bags into the rigid carry container; container secured; a visual sweep for dropped items before you leave</li>
</ol>

<h3>Site Routines: The Care Home</h3>
<ol>
<li>Confirm your <strong>written authorisation</strong> is current before any on-site disposal</li>
<li>Follow the home''s segregation system for streams they accept — their containers, their labels</li>
<li>Sharps: confirm whether the home''s sharps contract covers your containers, or yours return with you — never assume either way; agree it in the authorisation</li>
<li>Waste the home does not accept returns with you under your own contract</li>
</ol>

<div class="callout callout-warning">
<h3>The Domestic Bin Temptation</h3>
<p>On a busy round, a patient''s household bin can seem like an easy answer for a bag of clippings. Resist it: clinical waste and sharps must <strong>never</strong> enter domestic bins, and offensive waste in a patient''s bin creates traceability and permission problems. Non-contaminated packaging only, with the patient''s permission, is the limit.</p>
</div>

<h3>Spillage During Transport</h3>
<ol>
<li>Stop safely; hazard warning; PPE on (compact spill kit)</li>
<li>Contain with absorbent granules or disinfectant solution; scoop solids with the kit''s scraper — never hands</li>
<li>All contaminated material into appropriate bags — classified by source and status as usual</li>
<li>Disinfect the affected surface thoroughly; dry; remove PPE into the correct stream</li>
<li>Log the incident: what spilled, why containment failed, what changes (better bags, smaller volumes, container repair)</li>
</ol>

<h3>A Damaged Sharps Container Away From Base</h3>
<p>If your portable container is damaged on the road: do not transfer sharps. Place the container inside a secondary rigid container (your carry box works), lock and label it, and contact your contractor from the roadside for guidance. Log the incident and inspect the container''s replacement for transport rating before the next round.</p>

<h3>The Mobile Day Checklist</h3>
<ol>
<li>Kit complete (Module 8 table); container dates checked; bags stocked</li>
<li>Authorisations and permissions wallet in the vehicle and current</li>
<li>Vehicle layout verified: sharps secured, waste contained, clean/dirty separated</li>
<li>Per visit: setup, segregation, pack-up, sweep sequences followed</li>
<li>Return to base: bags to secure storage; fill levels noted; contractor collections scheduled</li>
</ol>'),

  ('Domiciliary and Mobile Podiatry: Waste Management on the Move',
   'The Domiciliary Waste Protocol — Write It, Prove It, Audit It', 15, 3,
'<h2>Your Protocol Is Your Defence</h2>
<p>Everything in this module becomes real when it is written down: a domiciliary waste protocol that names your permissions, routes, containers, and routines — and an audit trail that proves you follow it. Inspectors, registers, and insurers all respond to the same thing: a protocol plus evidence of its use.</p>

<h3>The Domiciliary Waste Protocol Template</h3>
<p>Adapt this structure for your practice:</p>
<table>
<thead>
<tr><th>Section</th><th>Contents</th></tr>
</thead>
<tbody>
<tr><td>Scope</td><td>Where you practise: homes, care homes, community sites</td></tr>
<tr><td>Legal basis</td><td>EPA 1990 Duty of Care; register requirements; carrier registration status</td></tr>
<tr><td>Waste contract</td><td>Contractor, carrier registration, collection frequency, storage point at base</td></tr>
<tr><td>Permissions</td><td>Care home written authorisations (named, dated); patient permission wording</td></tr>
<tr><td>Kit</td><td>The Module 8 mobile kit table, as an inventory checklist</td></tr>
<tr><td>Sequences</td><td>Setup, during-visit segregation, pack-up, vehicle loading, base return</td></tr>
<tr><td>Vehicle rules</td><td>Securement, separation, same-day return, spillage response</td></tr>
<tr><td>Incidents</td><td>Spillage, damaged container, dropped sharps, lost permission — reporting routes</td></tr>
<tr><td>Audit</td><td>Monthly mobile audit items (below)</td></tr>
</tbody>
</table>

<h3>Proving It: The Mobile Audit Trail</h3>
<p>Keep — in your waste file and your vehicle wallet:</p>
<ul>
<li>Care home authorisations, one per home, signed and dated, renewed on management change</li>
<li>Your standard patient-permission wording (and signed records where written permission is used)</li>
<li>Transfer/consignment notes from your contractor — retained three years</li>
<li>Kit inspection records: a monthly tick through the inventory table</li>
<li>Incident log for anything that occurred on the road or on site</li>
</ul>

<h3>The Monthly Mobile Audit</h3>
<ol>
<li><strong>Container check:</strong> portable sharps container(s) within three months of assembly, below fill line, label legible</li>
<li><strong>Kit check:</strong> every item present and serviceable; spill kit in date</li>
<li><strong>Paper check:</strong> authorisations current; no site visited without a record</li>
<li><strong>Vehicle check:</strong> securement and clean/dirty separation intact after a week of use</li>
<li><strong>Flow check:</strong> waste from every visit reached base storage same day — review the week''s diary against your storage log</li>
</ol>

<div class="callout callout-info">
<h3>Training Cover and New Staff</h3>
<p>Anyone who drives your round inherits your protocol. Induction for mobile work includes a accompanied day: kit use, site routines, permissions, vehicle loading, base return. Competency is observed, not assumed — a locum who "will figure it out" is a Duty of Care risk you own.</p>
</div>

<h3>When a Site Refuses or Changes Its Policy</h3>
<p>Care homes change contractors and policies. When a home withdraws or alters its authorisation: stop on-site disposal immediately, revert to full removal under your own contract, and record the change. A permission that lapsed without your knowledge is still a compliance breach — so diarise an annual review of every site authorisation.</p>

<h3>Your Domiciliary Competence Check</h3>
<ol>
<li>State the three PRFHC domiciliary requirements without notes.</li>
<li>Describe your vehicle securement and clean/dirty separation.</li>
<li>Recite your private-home pack-up sequence.</li>
<li>Name the two documents (minimum) you carry for site permissions.</li>
<li>Describe your roadside spillage response.</li>
</ol>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You can now run a legally sound mobile practice: duties established, contract in place, vehicle compliant, site routines rehearsed, protocol written and auditable. Module 10 covers what happens to your waste after it leaves the treatment room — storage, labelling, and collection.</p>
</div>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Labelling and Secure Storage: Your Waste Until Collection', 20, 1,
'<h2>Half the Job Is After the Bin</h2>
<p>Correct segregation at the point of production is only half the battle. Once a bag or container is full, it must be sealed, labelled, stored securely, and collected by an authorised carrier. This lesson covers your legal position from the moment a bag is tied to the moment the contractor drives away.</p>

<h3>Labelling: Traceability From the Start</h3>
<p>Waste bags should be <strong>labelled with the address and date prior to collection</strong> by the waste contractor to ensure traceability if an incident occurs. Clinical waste bags must be sealed securely and marked with a point of origin label prior to disposal.</p>
<ul>
<li>Label at sealing time, not at collection time — the label must survive handling and storage</li>
<li>Minimum content: your practice address, the date, and (where your contractor requires) the waste stream description</li>
<li>Sharps containers: the assembly label (date and source) completed at assembly continues to serve this role — add closure date if required</li>
</ul>

<div class="callout callout-info">
<h3>Why Traceability Matters to You</h3>
<p>If a bag splits in transport, is fly-tipped, or injures a handler, the label is what connects the incident to its producer — and what proves the waste was properly packaged and described when it left you. Unlabelled waste is assumed to be non-compliant waste.</p>
</div>

<h3>Secure Storage: The Legal Standard</h3>
<p>Waste must be stored <strong>safely and in a secure place away from areas of public access</strong> within the premises, and there should be <strong>no build-up</strong> of waste receptacles. For sharps containers specifically: they must be stored in a safe, designated, secure area — in a locked area — and should never be placed in corridors or areas with access to the general public unless a specific risk assessment identifies the need.</p>

<h3>Designing Your Storage Point</h3>
<table>
<thead>
<tr><th>Requirement</th><th>Practical Standard</th></tr>
</thead>
<tbody>
<tr><td>Secure</td><td>Lockable room, cupboard, or external bin store; keys restricted to named staff</td></tr>
<tr><td>Away from public access</td><td>Not reachable by patients, visitors, or passers-by; external stores lockable and invisible from the street</td></tr>
<tr><td>Weather-protected</td><td>Bag integrity degrades with moisture and UV — covered storage preserves it</td></tr>
<tr><td>No build-up</td><td>Storage sized to your collection interval; if bags accumulate, the collection frequency is wrong</td></tr>
<tr><td>Segregated within</td><td>Full sharps containers, clinical bags, and offensive bags identifiable separately</td></tr>
<tr><td>Fire safety</td><td>Not blocking exits; not an accelerant risk near ignition sources; consistent with your fire risk assessment</td></tr>
</tbody>
</table>

<h3>The Build-Up Trap</h3>
<p>"No build-up" is the requirement practices miss most. It means your storage must never become a backlog: a month of bags in a stockroom indicates your collection frequency no longer matches your volume. Two fixes: larger/more frequent collections, or better upstream segregation reducing clinical volumes. Either way, the storage log tells you which.</p>

<h3>Keeping a Simple Storage Log</h3>
<ul>
<li>Date each bag/container entered storage</li>
<li>Date each left on collection — matched against the contractor''s documentation</li>
<li>Flag anything stored longer than your collection interval; investigate why</li>
</ul>

<h3>Before the Contractor Arrives</h3>
<ol>
<li>All bags labelled (address + date) and sealed; sharps containers locked with labels complete</li>
<li>Access to the store arranged — the contractor should never handle keys to areas beyond the store, and never collect unlabelled waste</li>
<li>Any anomalies (damaged container, suspect bag) identified before handover, not during it</li>
</ol>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Carriers, Documentation, and EWC Codes', 15, 2,
'<h2>Transferring Waste Legally</h2>
<p>Waste must be transferred to an <strong>authorised waste contractor</strong> for transport to an authorised waste disposal site, and you must retain copies of the waste documentation. This lesson covers the contract, the paperwork, and the codes that describe your waste.</p>

<h3>Vetting Your Contractor</h3>
<ul>
<li>Verify the carrier is a <strong>registered waste carrier</strong> — record their registration number and check it against the public register before the first collection</li>
<li>Confirm the destination facility is authorised for the waste streams they collect from you</li>
<li>Re-check registration periodically and whenever the contract or company changes</li>
<li>Confirm which streams they accept: clinical, offensive, medicinal, sharps — and in what packaging and quantities</li>
</ul>

<h3>The Documentation</h3>
<table>
<thead>
<tr><th>Waste</th><th>Document</th><th>Retention</th></tr>
</thead>
<tbody>
<tr><td>Hazardous clinical waste (infectious, medicinally contaminated)</td><td>Consignment note per collection/movement</td><td><strong>3 years</strong></td></tr>
<tr><td>Offensive waste (non-hazardous)</td><td>Waste transfer note (often annual with per-collection schedules)</td><td>2 years minimum (many keep 3 for consistency)</td></tr>
<tr><td>Sharps containers</td><td>Per your contractor: consignment or transfer documentation</td><td>3 years where hazardous</td></tr>
</tbody>
</table>
<p>Consignment notes travel with the waste and describe: the producer, the waste types with EWC codes, quantities, the carrier, and the destination. Check each note for accuracy when it arrives — an incorrectly described waste is your description on paper.</p>

<div class="callout callout-info">
<h3>The Three-Year Rule</h3>
<p>Consignment notes for hazardous waste must be retained for <strong>three years</strong>. Inspectors ask for the last twelve months routinely, and for the full retention period when investigating incidents. File chronologically, immediately, and never rely on the contractor to hold your copies.</p>
</div>

<h3>EWC Codes You Will See</h3>
<p>European Waste Catalogue codes classify waste on your documentation:</p>
<table>
<thead>
<tr><th>Code</th><th>Waste</th><th>Your Stream</th></tr>
</thead>
<tbody>
<tr><td>18 01 03</td><td>Wastes from natal care/diagnosis/treatment whose collection and disposal is subject to special requirements (infectious)</td><td>Clinical — orange/yellow</td></tr>
<tr><td>18 01 04</td><td>Wastes whose collection and disposal is not subject to special requirements</td><td>Offensive — tiger (in healthcare coding)</td></tr>
<tr><td>18 01 08*</td><td>Cytotoxic and cytostatic medicines</td><td>Purple (rare in podiatry)</td></tr>
<tr><td>18 01 09</td><td>Medicines other than cytotoxic and cytostatic</td><td>Blue / medicinal stream</td></tr>
<tr><td>18 01 01</td><td>Sharps (subject to special requirements where infectious/medicinal)</td><td>Sharps containers</td></tr>
<tr><td>20 03 01</td><td>Mixed municipal waste</td><td>Black bag</td></tr>
</tbody>
</table>
<p>You do not need to assign codes yourself — your contractor does — but you should recognise them and be able to confirm that the description matches what you actually discard.</p>

<h3>When a Collection Is Rejected</h3>
<p>Rejections happen: sharps found in bags, colours mixed, labels missing, packaging damaged. The correct response:</p>
<ol>
<li>Do not argue the point at the door — the driver''s decision stands for that load</li>
<li>Identify the offending items, re-segregate, re-label, and re-book</li>
<li>Log the rejection in your waste file: cause, corrective action, re-audit date</li>
<li>Treat repeat rejections as a systemic failure: retrain, re-audit, and review your contractor relationship</li>
</ol>

<h3>Cost Control Through Documentation Review</h3>
<ul>
<li>Reconcile collections against your actual volumes quarterly — are you paying for capacity you do not fill?</li>
<li>Check that offensive waste is not being billed as clinical (a common overcharge when segregation is sloppy)</li>
<li>Keep consignment notes summarised on one index page so an inspector gets answers in seconds</li>
</ul>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'The Storage and Collection Audit Checklist', 15, 3,
'<h2>Audit the Back End</h2>
<p>Front-of-room segregation gets the attention; back-of-house storage and collection is where inspections quietly fail. This checklist audits everything from the moment a bag is sealed to the moment documentation is filed.</p>

<h3>The Checklist</h3>
<table>
<thead>
<tr><th>#</th><th>Check</th><th>Pass Condition</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Bag labelling</td><td>Every stored bag labelled with address and date before collection</td></tr>
<tr><td>2</td><td>Bag sealing</td><td>Swan-neck sealed, no overfilled bags, no split or compromised bags in store</td></tr>
<tr><td>3</td><td>Sharps container labels</td><td>Date and source legible on every container in store; closures locked</td></tr>
<tr><td>4</td><td>Storage security</td><td>Lockable, key-restricted, away from public access; sharps never in corridors</td></tr>
<tr><td>5</td><td>Weather protection</td><td>Covered storage; no moisture-degraded bags</td></tr>
<tr><td>6</td><td>No build-up</td><td>Stored volume consistent with collection interval; storage log current</td></tr>
<tr><td>7</td><td>Carrier registration</td><td>Verified and recorded; re-check date in diary</td></tr>
<tr><td>8</td><td>Documentation</td><td>Consignment notes complete and retained 3 years; transfer notes current; filed chronologically</td></tr>
<tr><td>9</td><td>Code accuracy</td><td>EWC codes on notes match the streams actually collected</td></tr>
<tr><td>10</td><td>Rejection log</td><td>Any past rejections logged with corrective actions and re-audit dates</td></tr>
</tbody>
</table>

<h3>Scoring and Follow-Up</h3>
<ul>
<li>Failed checks 1–6 are <strong>same-day fixes</strong>: relabel, reseal, resecure, or re-book the collection</li>
<li>Failed checks 7–9 are <strong>system fixes</strong>: contract review, filing discipline, or contractor dialogue</li>
<li>Check 10 failures grow the log — the corrective action from each rejection is the input to the next training session</li>
</ul>

<div class="callout callout-warning">
<h3>The Missing-Paper Failure</h3>
<p>The most common audit failure in well-run practices: waste handled perfectly, consignment notes never filed. The contractor has their copies; you cannot produce yours. Set a recurring calendar item: "file waste paperwork" on every collection day.</p>
</div>

<h3>Building the Paper Trail Habit</h3>
<ul>
<li>One folder (physical or digital), chronological, one index page listing: date, note type, waste, quantity</li>
<li>Photograph consignment notes on arrival as a backup — originals filed, images in cloud storage</li>
<li>Annual review: pull a random month''s notes and verify against your collection diary</li>
</ul>

<h3>Your Storage-and-Collection Competence Check</h3>
<ol>
<li>State the labelling minimum for every bag before collection.</li>
<li>Describe your storage point against all six requirements.</li>
<li>Name the retention period for hazardous waste consignment notes.</li>
<li>Identify the EWC code families for your clinical and offensive streams.</li>
<li>Describe your response to a rejected collection.</li>
</ol>

<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>Your waste now has a complete legal journey: produced correctly, labelled, stored securely, transferred to a verified carrier, documented, and retained. Module 11 turns to the human factor — the mistakes that still happen and how to prevent them.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-podiatry-practitioners'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

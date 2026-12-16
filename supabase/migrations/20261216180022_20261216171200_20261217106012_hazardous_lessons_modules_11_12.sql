/*
# Populate lessons for Managing Hazardous Waste (Tattoo & Piercing Studios) modules 11-12

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 11 and 12 of
   the "Managing Hazardous Waste in Tattoo & Piercing Studios" course, matching the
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
  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Secure Storage: The Standard for Hazardous Studios', 20, 1,
'<h2>Your Responsibility Does Not Pause at the Bin</h2>
<p>Between sealing and collection, waste remains legally yours — and in a hazardous-capable studio, "waste" includes sharps, blood-contaminated bags, chemical containers, and offensive waste simultaneously. The storage standard must hold for all of them:</p>
<ul>
<li>Clinical waste sacks stored in a <strong>locked, secure, easily cleansable area</strong> awaiting collection</li>
<li>A <strong>biohazard sign</strong> clearly displayed on the door</li>
<li>Sharps containers stored <strong>above floor level</strong>, out of reach of children and visitors</li>
<li><strong>Chemical containers</strong> stored per COSHH — incompatible products not sharing spill space</li>
<li>Daily checks: secure, clean, organised</li>
</ul>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Storage security protects people: clients, children, cleaners, couriers, contractors. In a hazardous studio the stored waste is more dangerous and more legally sensitive — an unsecured chemical container next to an unsecured sharps container is two enforcement failures in one photo.</p>
</div>

<h3>What a Compliant Storage Area Looks Like</h3>
<table>
<thead>
<tr><th>Element</th><th>Standard</th></tr>
</thead>
<tbody>
<tr><td>Access</td><td>Locked door or cabinet; staff-only keys; never propped open for a collection</td></tr>
<tr><td>Signage</td><td>Biohazard sign; "clinical and chemical waste storage — authorised staff only"</td></tr>
<tr><td>Surfaces</td><td>Smooth, cleanable floors and walls; washable shelving</td></tr>
<tr><td>Sharps placement</td><td>Above floor level, stable shelf, never loose-stacked</td></tr>
<tr><td>Bags</td><td>Sealed bags in rigid containment — never loose piles</td></tr>
<tr><td>Chemicals</td><td>Secondary containment; incompatible products separated; labelled; per COSHH layout</td></tr>
<tr><td>Cleanliness</td><td>Daily check; spills cleaned per procedure; no residue build-up</td></tr>
<tr><td>Capacity</td><td>Room for the longest realistic collection gap across all streams</td></tr>
</tbody>
</table>

<h3>Small Studios and Shared Premises</h3>
<ul>
<li>A lockable cabinet can satisfy every requirement: sharps on the high shelf, bags in a lidded bin inside, chemical containers in their own bunded tray</li>
<li>Never store clinical or chemical waste in porches, sheds, vehicles, or shared-access areas</li>
<li>Shared buildings: written agreement with the landlord that your regulated waste never enters communal bins or waste areas</li>
<li>Mobile artists and chair renters: agree compliant storage with the studio owner before the first session — taking waste home is never compliant</li>
</ul>

<div class="callout callout-warning">
<h3>The Propped Door</h3>
<p>The most common storage failure is the door propped open during a busy day. Fit a self-closer or coded lock if the habit is entrenched — make secure the lazy option. One photograph of a propped waste door in an inspection report is an enforcement conversation.</p>
</div>

<h3>Practical Exercise</h3>
<p>Inspect your storage area against the eight-element table today. Photograph as-is, note every failure, fix the cheapest immediately (signage, shelf height). Re-photograph after fixes; keep both images in the hazardous waste file.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Labelling, Consignment Notes, and the Handover', 15, 2,
'<h2>Labelling: What Goes On What</h2>
<table>
<thead>
<tr><th>Item</th><th>Label Content</th><th>When</th></tr>
</thead>
<tbody>
<tr><td>Clinical bag</td><td>Studio name (carrier''s preferred format)</td><td>At sealing</td></tr>
<tr><td>Tiger bag</td><td>Studio name</td><td>At sealing</td></tr>
<tr><td>Sharps container</td><td>Studio name + date of first use; closure date when locked</td><td>At assembly / closure</td></tr>
<tr><td>Chemical container</td><td>Content description + studio name, matching consignment note language</td><td>At first use</td></tr>
<tr><td>Storage area</td><td>Biohazard sign + authorised-staff notice</td><td>Permanent</td></tr>
</tbody>
</table>

<h3>Transfer Notes and Consignment Notes</h3>
<p>Your two documentation tracks, per stream:</p>
<ul>
<li><strong>Hazardous streams (chemical waste, and any clinical streams your contractor codes as hazardous):</strong> a <strong>consignment note</strong> per movement — waste description, EWC code (18 01 xx chapter for healthcare wastes; chemical codes per SDS/contractor), quantity, parties. Retained <strong>three years</strong></li>
<li><strong>Non-hazardous streams (clinical/offensive per contractor, municipal):</strong> a <strong>waste transfer note</strong> per transfer — waste type, container type, quantity, time and place, parties. Retained <strong>two years</strong></li>
<li>Confirm which of your streams sits on which track, in writing, with your contractor — and re-confirm whenever the contract changes</li>
</ul>

<div class="callout callout-info">
<h3>What the Notes Prove</h3>
<p>Consignment notes are tracked from your premises to final treatment. The three-year retention exists so any point in the chain can be audited back to you. If your waste is dumped and traced, these notes are the first document an Environment Agency officer asks for — their absence converts you from witness to suspect.</p>
</div>

<h3>The Handover Routine</h3>
<ol>
<li><strong>Before collection day:</strong> all streams staged in storage; quantities match your log; correct notes requested (consignment vs transfer)</li>
<li><strong>At handover:</strong> carrier registration current (re-verified at least annually); quantities match reality — never sign for two boxes when handing over three</li>
<li><strong>Descriptions honest:</strong> "offensive hygiene waste", "clinical waste — sharps, one 5L container", "waste ink, one 10L container" — never "mixed waste"</li>
<li><strong>File same day:</strong> notes filed chronologically; collection logged with date and quantities</li>
<li><strong>Reconcile monthly:</strong> log vs notes; investigate any mismatch within the week</li>
</ol>

<h3>Practical Exercise</h3>
<p>Check your last three notes: complete descriptions, correct parties, right retention track, filed same day. Then verify your carrier''s registration on the EA public register today and log the check with its date.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Collection Frequency, Missed Collections, and Incidents', 15, 3,
'<h2>Matching Frequency to Multi-Stream Volume</h2>
<table>
<thead>
<tr><th>Studio Profile</th><th>Typical Output</th><th>Sensible Cadence</th></tr>
</thead>
<tbody>
<tr><td>One operator, part-time</td><td>1–2 clinical bags/week; sharps 4–6 weeks; chemicals rare</td><td>Fortnightly to monthly</td></tr>
<tr><td>Two operators, full days</td><td>4–8 clinical bags/week; sharps 2–4 weeks; ink waste continuous</td><td>Weekly to fortnightly</td></tr>
<tr><td>Tattoo + piercing, three-plus operators</td><td>8+ bags/week; sharps 1–2 weeks; tiger stream active</td><td>Weekly</td></tr>
</tbody>
</table>
<p>Hard rules regardless of cadence: the daily-change byelaw standard applies to receptacles in the studio; sealed waste must fit secure storage without overflowing; chemical collections follow the contractor''s schedule — never accumulate beyond their storage guidance.</p>

<h3>Missed and Problem Collections</h3>
<ol>
<li><strong>Never</strong> overflow storage or move waste to another stream to cope</li>
<li>Call the contractor same day; get the revised date in writing</li>
<li>Storage at capacity: request an interim collection; note the failure</li>
<li>Refused bags/containers: ask why (labelling? classification? packaging?) and fix the root cause before the next attempt</li>
</ol>

<div class="callout callout-warning">
<h3>The Overflow Temptation</h3>
<p>A full storage area with no collection booked is the most dangerous moment in the waste lifecycle. Overflow decisions — double-stacking, shed storage, extras into the trade bin — are how producers enter enforcement files. Capacity problems are solved with a phone call, never a workaround.</p>
</div>

<h3>Incidents in the Storage Area</h3>
<ul>
<li><strong>Leaking/split bag:</strong> gloves and apron; clean per spill procedure; re-bag into new yellow; log the incident and failure point</li>
<li><strong>Damaged sharps container:</strong> minimise movement; secondary rigid containment if moved; contractor guidance; log it</li>
<li><strong>Chemical container leak:</strong> chemical spill response (Module 8); separate from all other stored waste; contractor same day; log it</li>
<li><strong>Unauthorised access:</strong> assess what was disturbed, re-secure, log, review access control same week</li>
</ul>

<h3>Your Storage and Collection Checklist</h3>
<ol>
<li>Storage locked, signed, cleanable, checked daily</li>
<li>Sharps above floor level; bags in rigid containment; chemicals bunded and separated</li>
<li>Transfer notes (two years) and consignment notes (three years) filed same day</li>
<li>Carrier registration verified and re-verified annually</li>
<li>Frequency matched to real volume; missed-collection procedure written</li>
<li>Incident log current, actions closed</li>
</ol>

<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>All four streams now leave the studio correctly, securely, and on the right paperwork track. Module 12 completes the course with the carrier relationship, the audit system, and continuous improvement.</p>
</div>'),

  ('Working with Waste Carriers and Maintaining Documentation',
   'Choosing and Contracting a Multi-Stream Carrier', 20, 1,
'<h2>The Carrier Is Half Your Compliance System</h2>
<p>Your Duty of Care requires waste to move only to authorised persons — registered carriers, permitted facilities. A hazardous-capable studio needs a carrier who takes <strong>every stream</strong>: clinical bags, sharps containers, tiger bags where used, chemical waste (with consignment notes), and municipal trade waste or its equivalent. Two carriers splitting streams is workable but doubles the paperwork and doubles the verification burden — one answer is simpler if quality allows.</p>

<div class="callout callout-info">
<h3>Verification Is a Legal Act</h3>
<p>Check the carrier on the Environment Agency''s public register before the first collection. Record the registration number, type, and the date checked. Re-verify at least annually — registrations lapse, and last year''s check does not cover this year''s van.</p>
</div>

<h3>What to Agree Before Signing</h3>
<table>
<thead>
<tr><th>Term</th><th>Why It Matters</th><th>Watch For</th></tr>
</thead>
<tbody>
<tr><td>All streams accepted</td><td>Clinical, sharps, offensive, chemical, municipal</td><td>Carriers who take sharps but not waste ink</td></tr>
<tr><td>Coding and notes</td><td>Which streams are consignment-note vs transfer-note; EWC codes stated</td><td>Vague answers about codes or retention</td></tr>
<tr><td>Frequency per stream</td><td>Clinical weekly may pair with chemical quarterly</td><td>One-size schedules that ignore stream realities</td></tr>
<tr><td>Containers supplied</td><td>Sharps, bags, chemical containers, tiger bags</td><td>Hidden container charges</td></tr>
<tr><td>Contingency</td><td>Missed collections, extra volume, urgent one-offs</td><td>No written missed-collection process</td></tr>
<tr><td>Producer registration</td><td>Whether you need hazardous waste producer registration (or a waiver)</td><td>Nobody mentions registration at all</td></tr>
</tbody>
</table>

<h3>Questions That Reveal a Good Contractor</h3>
<ol>
<li>"Can I see how each stream is tracked to final treatment?" — confident chain descriptions for clinical <em>and</em> chemical</li>
<li>"Which of my streams need consignment notes, and what codes?" — stream-specific, written answer</li>
<li>"Do I need hazardous waste producer registration?" — they should know your duty and answer plainly</li>
<li>"What happens if a bag or container is rejected?" — a defined process, not improvisation</li>
</ol>

<h3>Red Flags</h3>
<ul>
<li>Cash, no paperwork, vague registration — an unregistered carrier means <strong>you</strong> carry the prosecution risk for whatever they do with your waste</li>
<li>Prices far below market — compliant hazardous treatment is expensive; the discount lives somewhere illegal</li>
<li>Refusal to state EWC codes or note types in writing</li>
</ul>

<h3>Practical Exercise</h3>
<p>Verify your carrier on the EA register today and log it. Ask the four questions. Any vague answer becomes the conversation at renewal — or the reason to gather two alternative quotes with your log''s real volumes.</p>'),

  ('Working with Waste Carriers and Maintaining Documentation',
   'The Documentation System That Proves Everything', 15, 2,
'<h2>Five Documents Carry Your Defence</h2>
<table>
<thead>
<tr><th>Document</th><th>Covers</th><th>Retention</th><th>Created By</th></tr>
</thead>
<tbody>
<tr><td>Hazardous waste consignment notes</td><td>Hazardous streams (chemical; any hazardous-coded clinical)</td><td>Three years</td><td>Carrier, per movement</td></tr>
<tr><td>Waste transfer notes</td><td>Non-hazardous clinical/offensive/municipal</td><td>Two years</td><td>Carrier, per transfer</td></tr>
<tr><td>Written waste policy</td><td>Procedures, codes, grey-zone rules, routes</td><td>Current + previous</td><td>You, reviewed annually</td></tr>
<tr><td>COSHH assessments + SDS</td><td>Every product stocked</td><td>Current + on change</td><td>You/suppliers</td></tr>
<tr><td>Internal records</td><td>Logs, audits, training, incidents</td><td>Rolling 12+ months</td><td>You, continuously</td></tr>
</tbody>
</table>

<h3>What Good Notes Contain</h3>
<ul>
<li><strong>Consignment note:</strong> waste description and EWC code, quantity, time and place of transfer, producer details, carrier and their registration, both signatures</li>
<li><strong>Transfer note:</strong> waste type, container type, quantity, time and place, transferor and transferee names/addresses, carrier registration, signatures</li>
<li>Descriptions honest and specific — "clinical waste — sharps, one container", "offensive hygiene waste, three bags", "waste ink, one 10L drum" — never "mixed waste"</li>
</ul>

<h3>The Filing Routine That Never Fails</h3>
<ol>
<li><strong>Same day:</strong> every note filed chronologically in the hazardous waste file — never a pile, never the van</li>
<li><strong>Same day:</strong> collection logged (date, quantities per stream, note reference)</li>
<li><strong>Monthly:</strong> one-minute reconciliation — log vs notes, both tracks</li>
<li><strong>Annually:</strong> archive the year''s section with retention dates written on it (two years transfer, three years consignment)</li>
</ol>

<div class="callout callout-info">
<h3>Why the Log Matters as Much as the Notes</h3>
<p>The waste log — dates, quantities per stream, container turnover — is your continuous record. A mismatch (three bags logged, two collected) caught within a month is a phone call; discovered at inspection two years later it is an unexplained gap in a hazardous waste trail.</p>
</div>

<h3>Digital vs Paper</h3>
<ul>
<li>Paper originals are the default; scan as backup, keep originals retrievable on the premises</li>
<li>Contractor portals: use them, but download notes to your own archive — portals do not promise three years</li>
<li>Photos of storage, stations, signage are documentation — dated and filed</li>
</ul>

<h3>Practical Exercise</h3>
<p>Build or refresh the hazardous waste file with the five-document structure. Reconcile both tracks: every logged collection has its note, every note its log entry. Gaps older than a month get a contractor call now.</p>'),

  ('Working with Waste Carriers and Maintaining Documentation',
   'Auditing the Chain, Handling Problems, and Renewals', 15, 3,
'<h2>Auditing Your Waste Chain Annually</h2>
<ol>
<li><strong>Carrier:</strong> re-verify registration; confirm the registration type covers everything they carry</li>
<li><strong>Contract:</strong> frequency vs actual volume per stream, from the log''s yearly counts</li>
<li><strong>Paperwork:</strong> sample three notes (mix both tracks) — complete, descriptive, signed, same-day filed?</li>
<li><strong>COSHH:</strong> inventory vs SDS file; assessments still current after any product changes</li>
<li><strong>Cost:</strong> per-stream costs benchmarked with real volumes against two alternatives</li>
<li><strong>Storage:</strong> re-photograph; signage, locks, bunding, separation all to standard</li>
</ol>

<h3>When Problems Arise With the Carrier</h3>
<table>
<thead>
<tr><th>Problem</th><th>Immediate Action</th><th>Prevention</th></tr>
</thead>
<tbody>
<tr><td>Repeated missed collections</td><td>Written complaint; revised schedule; interim collection if near capacity</td><td>Frequency matched at contract start</td></tr>
<tr><td>Notes not provided</td><td>Written request; log every gap; escalate within a month</td><td>Paperwork requirement in the contract</td></tr>
<tr><td>Registration lapses</td><td>Suspend collections; verify; compliant alternative if not restored</td><td>Annual verification in the compliance calendar</td></tr>
<tr><td>Wrong code or description on a note</td><td>Correct before signing; refuse vague descriptions</td><td>Codes agreed in writing at contract start</td></tr>
<tr><td>Waste traced back to you</td><td>Produce the complete file immediately; cooperate fully with the EA</td><td>This entire course</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>If the Environment Agency Calls</h3>
<p>A trace-back interview is a process, not an accusation. Produce your documentation quickly and completely: consignment and transfer notes, the log, the contract, verification records, COSHH file. Studios with complete files close the conversation in one meeting; studios without them become investigations — and hazardous waste investigations run long.</p>
</div>

<h3>Renewals and Switching Contractors</h3>
<ul>
<li><strong>Renewals are leverage:</strong> real volumes from your log, quoted against two alternatives every year or two</li>
<li><strong>Switching:</strong> new carrier''s registration, streams, codes, and note types confirmed before the old one''s last collection; no gap with neither responsible</li>
<li><strong>Changeover:</strong> all outstanding waste collected before the switch; new file section opens with the verification record as page one</li>
<li><strong>Re-confirm on switch:</strong> which streams change documentation track — codes differ between carriers</li>
</ul>

<h3>Your Annual Waste Chain Review Checklist</h3>
<ol>
<li>Carrier registration verified and dated</li>
<li>Contract matches real per-stream volume</li>
<li>Sampled notes complete on both tracks</li>
<li>COSHH file reconciled with the inventory</li>
<li>Costs benchmarked</li>
<li>Storage re-photographed to standard</li>
<li>Waste policy re-dated and re-signed</li>
<li>Compliance calendar updated for next year</li>
</ol>

<div class="callout callout-info">
<h3>Module 12 Complete</h3>
<p>Your carrier relationship and documentation system are a closed loop: verification, both note tracks, the log, reconciliation, audit, renewal. Module 13 turns to the mistakes other studios make — so yours can avoid them.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'managing-hazardous-waste-tattoo-piercing-studios'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
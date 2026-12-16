/*
# Populate lessons for Best Practice Tattoo Studio course modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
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
  ('Byelaw Compliance: What Local Authorities Require from Tattoo Studios',
   'The Byelaws Clause by Clause', 20, 1,
'<h2>Reading the Byelaws Like an Inspector</h2>
<p>Local authority byelaws under the Local Government (Miscellaneous Provisions) Act 1982 are the rules your registration hangs on. Wording varies between councils, but the waste clauses share a common skeleton. This lesson walks that skeleton clause by clause so you can map your own council''s version onto your procedures.</p>

<div class="callout callout-info">
<h3>Find Your Own Version</h3>
<p>Search your council''s website for "tattooing byelaws" or ask your EHO for a copy at registration. Read the waste clauses against this lesson and note any local variations — some councils add extra requirements on storage or record keeping. File the byelaws at the front of your waste management file.</p>
</div>

<h3>The Common Waste Clauses</h3>
<table>
<thead>
<tr><th>Typical Clause</th><th>What It Requires</th><th>Your Evidence</th></tr>
</thead>
<tbody>
<tr><td>Suitable receptacles</td><td>All waste from treatment placed in covered, washable, leak-proof receptacles or lined with leak-proof bags</td><td>Pedal bins with liners at every station; photos in the waste file</td></tr>
<tr><td>Daily emptying</td><td>Receptacles emptied, or bags changed, at least once every working day, or more frequently as necessary</td><td>Closing routine checklist, signed daily</td></tr>
<tr><td>Cleaning of receptacles</td><td>Where liners are not used, receptacles must be cleaned after emptying</td><td>Cleaning schedule showing bin cleaning</td></tr>
<tr><td>Sharps boxes</td><td>Needles placed after use in separate covered leak-proof boxes designed for the purpose</td><td>BS EN 23907 containers at point of use</td></tr>
<tr><td>Storage before disposal</td><td>Clinical waste stored in a secure, lockable, cleanable area with a biohazard sign, awaiting collection by a registered carrier</td><td>Storage photos, lock, signage</td></tr>
<tr><td>Registered carrier</td><td>Waste transported by a registered carrier; licensee ensures a suitable carrier is appointed</td><td>Carrier registration details, verification date</td></tr>
<tr><td>Transfer documentation</td><td>Transfer notes identifying waste type, container, quantity, transfer details; retained (two years) and available for inspection</td><td>Filed notes, chronological</td></tr>
<tr><td>Written instructions</td><td>Written instructions on the safe disposal of waste available to staff</td><td>Your written waste policy and station notices</td></tr>
</tbody>
</table>

<h3>The Daily-Emptying Clause in Practice</h3>
<p>The "at least once every working day" requirement surprises many artists, who assume emptying "when full" is fine. It is not. The clause exists because receptacles holding blood- and ink-contaminated waste become a hygiene and odour problem fast. Your closing routine must include bag changes at every station every working day — including quiet days, including Fridays before a weekend closure.</p>

<h3>Where Studios Get Caught</h3>
<ul>
<li><strong>Weekend closure:</strong> Friday''s bags changed, but Monday''s inspection finds Saturday overflow — the daily rule applies to working days only, so make Friday change airtight</li>
<li><strong>Guest-heavy weeks:</strong> extra artists mean extra volume; "more frequently as necessary" applies, so add midday changes during guest spots</li>
<li><strong>Shared premises:</strong> landlords sometimes assume their commercial waste covers studio waste — it does not; clinical waste is yours alone</li>
</ul>

<div class="callout callout-warning">
<h3>Byelaw Breaches Are Registration Matters</h3>
<p>Byelaw breaches are criminal offences in their own right (fine on conviction), but the practical consequence runs deeper: an EHO who documents repeated byelaw failures can attach conditions to your registration or move to revoke it. Treat every clause as a licence condition, because functionally it is one.</p>
</div>

<h3>Practical Exercise</h3>
<p>Obtain your council''s current byelaws this week. Build a two-column mapping table: clause on the left, your studio''s evidence on the right. Any clause with an empty right-hand cell is your compliance gap list for the rest of this module.</p>'),

  ('Byelaw Compliance: What Local Authorities Require from Tattoo Studios',
   'Registration, Records, and the EHO Relationship', 15, 2,
'<h2>Registration Duties Beyond the Chair</h2>
<p>Your registration as a skin-piercing/tattooing business carries administrative duties that intersect directly with waste compliance:</p>
<ul>
<li><strong>Display the registration certificate</strong> where clients can see it — and where it reminds staff the byelaws apply</li>
<li><strong>Notify changes</strong> (new artists, new premises, ownership change) to the council as required locally</li>
<li><strong>Keep records available</strong> — byelaw and guidance expectations include written waste instructions, training records, and transfer documentation on the premises</li>
<li><strong>Cooperate with inspections</strong> — obstructing an authorised officer is itself an offence</li>
</ul>

<h3>Records EHOs Expect On the Premises</h3>
<table>
<thead>
<tr><th>Record</th><th>Retained</th><th>Where</th></tr>
</thead>
<tbody>
<tr><td>Written waste policy/procedures</td><td>Current version, reviewed annually</td><td>Waste management file</td></tr>
<tr><td>Waste transfer notes</td><td>Two years minimum</td><td>Waste file, chronological</td></tr>
<tr><td>Consignment notes (hazardous streams, where applicable)</td><td>Three years</td><td>Waste file, chronological</td></tr>
<tr><td>Carrier registration verification</td><td>Current, with date-checked note</td><td>Waste file, contract section</td></tr>
<tr><td>Training records</td><td>Per artist, induction + refreshers</td><td>Staff file or waste file</td></tr>
<tr><td>Audit checklists and sign-offs</td><td>Rolling 12 months</td><td>Waste file</td></tr>
<tr><td>Incident log (injuries, spills, storage events)</td><td>Rolling, with actions closed</td><td>Waste file</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>On the Premises Means On the Premises</h3>
<p>Records stored only in a cloud drive or at the owner''s home do not satisfy "available for inspection". Keep physical or offline copies of the core set at the studio. Digital backups are welcome, but the inspector''s ask is immediate access.</p>
</div>

<h3>Working With Your EHO</h3>
<ul>
<li><strong>Ask early:</strong> when in doubt about a byelaw interpretation, email your EHO and keep the reply — written advice is powerful evidence of good faith</li>
<li><strong>Volunteer improvements:</strong> if you find a failure during an internal audit, fix it and log the fix before anyone asks. Self-identified corrections read as competence</li>
<li><strong>Prepare a guide:</strong> a one-page "waste system summary" (streams, containers, carrier, storage, frequency) lets an inspector orient in two minutes and sets the tone for the visit</li>
<li><strong>Never argue a finding on the day:</strong> note it, fix it, and respond in writing afterwards if you disagree — the fix is remembered longer than the argument</li>
</ul>

<h3>Practical Exercise</h3>
<p>Write your one-page waste system summary now: studio name, waste streams produced, containers at each station, storage arrangements, carrier name and registration, collection frequency, and where records are kept. Laminate it and keep it at reception for inspection days.</p>'),

  ('Byelaw Compliance: What Local Authorities Require from Tattoo Studios',
   'The Mock Inspection and Your Byelaw Readiness File', 15, 3,
'<h2>Run Your Own Inspection</h2>
<p>The best inspection preparation is a rehearsal. Book ninety minutes with a senior colleague and walk the studio as an EHO would — from the street, not from the staff room.</p>

<h3>The Mock Inspection Sequence</h3>
<ol>
<li><strong>Entrance and reception:</strong> is the registration certificate displayed? Any waste visible in client areas?</li>
<li><strong>Each workstation:</strong> sharps container present, labelled, under fill line, temporary closure engaged? Pedal bin lined and clean? Classification notice displayed?</li>
<li><strong>Washroom:</strong> bags correct, spill kit stocked, first aid and injury procedure posted?</li>
<li><strong>Storage area:</strong> locked? Biohazard sign? Sharps above floor level? Bags in rigid containment? Clean and organised?</li>
<li><strong>Documents:</strong> produce within five minutes — waste policy, last three transfer notes, carrier verification, training records, audit checklist, incident log</li>
<li><strong>Staff questions:</strong> ask each artist "where does a used cartridge go?", "what goes in the yellow bag?", "what happens after a needlestick?" — the answers must match the written procedure</li>
</ol>

<h3>Scoring Your Rehearsal</h3>
<table>
<thead>
<tr><th>Finding Type</th><th>Example</th><th>Action</th></tr>
</thead>
<tbody>
<tr><td>Physical</td><td>Container on floor, notice missing</td><td>Fix same day</td></tr>
<tr><td>Process</td><td>Bags changed but not labelled</td><td>Fix + re-brief + add to closing checklist</td></tr>
<tr><td>Documentation</td><td>Transfer note missing from file</td><td>Retrieve from carrier; fix filing routine</td></tr>
<tr><td>Knowledge</td><td>Artist answers differ from policy</td><td>Targeted refresher within a week</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Knowledge Gap Is the Dangerous One</h3>
<p>Physical and paper failures are visible and fixable. A staff member who answers the waste questions wrongly is a live compliance risk between inspections — every day they work, the written procedure is not being followed. If your mock inspection surfaces a knowledge gap, the refresher happens before that artist''s next session, not next month.</p>
</div>

<h3>Your Byelaw Readiness File</h3>
<p>Assemble one folder — physical, at reception or the office — containing:</p>
<ol>
<li>Your council''s byelaws and your clause-by-clause mapping table</li>
<li>The written waste policy (current, dated, signed)</li>
<li>The one-page waste system summary</li>
<li>Last three transfer notes (and consignment notes where applicable)</li>
<li>Carrier registration verification with date</li>
<li>Training records per artist</li>
<li>Completed audit checklists, station sign-offs, and the mock inspection report</li>
</ol>
<p>That folder answers ninety percent of what an inspection asks for in the first fifteen minutes.</p>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You can now read the byelaws clause by clause, map your evidence, maintain the records EHOs expect, and rehearse an inspection before the real one. Module 10 completes the paperwork picture — building the carrier relationship and the documentation system that proves everything.</p>
</div>'),

  ('Working with Waste Carriers and Maintaining Documentation',
   'Choosing and Contracting a Registered Carrier', 20, 1,
'<h2>The Carrier Is Half Your Compliance System</h2>
<p>Your Duty of Care under the Environmental Protection Act 1990 requires waste to be transferred only to an authorised person — in practice, a <strong>registered waste carrier</strong>. Group A and B clinical waste must be transported by a registered carrier, and it is the licensee''s duty to ensure a suitable carrier is appointed. Everything your studio does correctly at the chair is undone by a carrier who dumps waste in a layby — and the trace-back lands on you.</p>

<div class="callout callout-info">
<h3>Verification Is a Legal Act</h3>
<p>Check your carrier on the Environment Agency''s public waste carrier register before the first collection. Note the registration number, the date you checked, and the registration type. Re-verify at least annually — registrations lapse, and last year''s check does not cover this year''s van.</p>
</div>

<h3>What to Agree Before Signing</h3>
<table>
<thead>
<tr><th>Term</th><th>Why It Matters</th><th>Watch For</th></tr>
</thead>
<tbody>
<tr><td>Streams accepted</td><td>Clinical bags, sharps containers, waste ink/chemical, offensive where relevant</td><td>Carriers who take sharps but not ink — you need one answer for every stream</td></tr>
<tr><td>Collection frequency</td><td>Matched to your real volume, with seasonal flexibility</td><td>Fixed monthly collection for a studio that fills bags daily</td></tr>
<tr><td>Containers supplied</td><td>Sharps containers, clinical bags, pedal bins, ink containers</td><td>Hidden container charges on top of collection fees</td></tr>
<tr><td>Paperwork</td><td>Transfer notes every collection; consignment notes where streams are hazardous</td><td>"We send notes quarterly" — notes are per transfer</td></tr>
<tr><td>Storage advice</td><td>Guidance on compliant storage volumes between collections</td><td>No interest in your premises or volume at all</td></tr>
<tr><td>Contingency</td><td>What happens on missed collections, extra volume, urgent one-offs</td><td>Vague answers — get the missed-collection process in writing</td></tr>
</tbody>
</table>

<h3>Questions That Reveal a Good Contractor</h3>
<ol>
<li>"Can I see how my waste is tracked from collection to treatment?" — good carriers describe the chain confidently</li>
<li>"What happens if a bag I seal is rejected at your facility?" — you want a defined process, not improvisation</li>
<li>"Which of my streams need consignment notes?" — a confident, stream-specific answer signals real compliance knowledge</li>
<li>"Can we adjust frequency seasonally?" — studios have busy and quiet seasons; rigid contracts break</li>
</ol>

<h3>Red Flags</h3>
<ul>
<li>Cash, no paperwork, "we know a guy" — an unregistered carrier means <strong>you</strong> carry the prosecution risk for everything they do with your waste</li>
<li>Prices dramatically below the market — compliant clinical waste treatment is expensive; the discount is somewhere, and it is usually in legality</li>
<li>Refusal to provide the carrier registration number up front</li>
</ul>

<h3>Practical Exercise</h3>
<p>Verify your current carrier on the EA register today and record the check. Then ask them the four questions above. If any answer is vague, that is your conversation at the next renewal — or your reason to collect two alternative quotes.</p>'),

  ('Working with Waste Carriers and Maintaining Documentation',
   'The Documentation System That Proves Everything', 15, 2,
'<h2>Four Documents Carry Your Defence</h2>
<p>Everything your studio does with waste ends in paper. Four document types, properly kept, prove your Duty of Care from the chair to final treatment:</p>

<table>
<thead>
<tr><th>Document</th><th>Covers</th><th>Retention</th><th>Created By</th></tr>
</thead>
<tbody>
<tr><td>Waste transfer note</td><td>Non-hazardous clinical/offensive/municipal transfers</td><td>Two years</td><td>Carrier at each collection</td></tr>
<tr><td>Hazardous waste consignment note</td><td>Hazardous streams (confirm which with your carrier)</td><td>Three years</td><td>Carrier at each collection</td></tr>
<tr><td>Written waste policy</td><td>Your procedures — the "safe system" evidence</td><td>Current + previous versions</td><td>You, reviewed annually</td></tr>
<tr><td>Internal records (logs, audits, training, incidents)</td><td>Evidence the policy is actually followed</td><td>Rolling 12+ months</td><td>You, continuously</td></tr>
</tbody>
</table>

<h3>What a Good Transfer Note Contains</h3>
<ul>
<li>Type of waste and type of container</li>
<li>Quantity (number of bags/containers — describe honestly; never "mixed waste")</li>
<li>Time and place of transfer</li>
<li>Name and address of transferor (you) and transferee (the carrier)</li>
<li>Carrier registration reference</li>
<li>Signatures of both parties</li>
</ul>

<h3>The Filing Routine That Never Fails</h3>
<ol>
<li><strong>Same day:</strong> every note filed chronologically in the waste file — never a pile, never a wallet, never the van</li>
<li><strong>Same day:</strong> log the collection in your waste log (date, quantities collected, note reference)</li>
<li><strong>Monthly:</strong> one-minute check — does the file''s last note match the log''s last collection?</li>
<li><strong>Annually:</strong> archive the previous year''s section with a retention date written on it (two years for transfer notes, three for consignments)</li>
</ol>

<div class="callout callout-info">
<h3>Why the Log Matters as Much as the Notes</h3>
<p>The waste log — dates, quantities, container turnover — is your own continuous record. When a quantity mismatch appears (you logged three bags; the note says two), you catch it within a month, while the collection is still a memory. A log plus notes is a system; notes alone are a shoebox.</p>
</div>

<h3>Digital vs Paper</h3>
<ul>
<li>Paper originals of transfer and consignment notes are the default; scan them as backup if you like, but keep originals retrievable</li>
<li>If your carrier offers a customer portal, use it — but download notes to your own archive rather than trusting the portal to exist in three years</li>
<li>Photos of storage areas, station setups, and signage are documentation too — file them with dates and update them when things change</li>
</ul>

<h3>Practical Exercise</h3>
<p>Build or refresh your waste file today with the four-document structure. Then reconcile: does every logged collection have its note? Every note a log entry? Any gap older than a month gets a call to the carrier now.</p>'),

  ('Working with Waste Carriers and Maintaining Documentation',
   'Auditing the Chain, Handling Problems, and Renewals', 15, 3,
'<h2>Auditing Your Waste Chain Annually</h2>
<p>Once a year, step back and audit the whole chain — carrier, paperwork, volumes, and costs:</p>
<ol>
<li><strong>Carrier:</strong> re-verify registration on the EA register; confirm the registration type still covers what they carry for you</li>
<li><strong>Contract:</strong> does collection frequency still match actual volume? Compare the log''s yearly quantities with the contract''s assumptions</li>
<li><strong>Paperwork:</strong> sample three random notes from the year — complete, descriptive, signed, filed same day?</li>
<li><strong>Cost:</strong> compare per-bag and per-container costs; use your log''s real volumes to get honest quotes from alternative contractors</li>
<li><strong>Storage:</strong> re-photograph the storage area; confirm signage, locks, and shelving still meet the standard</li>
</ol>

<h3>When Problems Arise With the Carrier</h3>
<table>
<thead>
<tr><th>Problem</th><th>Immediate Action</th><th>Prevention</th></tr>
</thead>
<tbody>
<tr><td>Repeated missed collections</td><td>Written complaint; revised schedule in writing; interim collection if storage nears capacity</td><td>Frequency matched to volume at contract start</td></tr>
<tr><td>Notes not provided</td><td>Request in writing; withhold nothing but log every gap; escalate if unresolved in a month</td><td>Paperwork requirement written into the contract</td></tr>
<tr><td>Registration lapses</td><td>Suspend collections; verify; use a compliant alternative if not restored promptly</td><td>Annual verification reminder in your compliance calendar</td></tr>
<tr><td>Waste traced back to you downstream</td><td>Produce your complete file immediately — notes, log, contract, verification dates; cooperate fully with the EA</td><td>The entire system in this course</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>If the Environment Agency Calls</h3>
<p>A trace-back interview is not an accusation — it is a process. Your job is to produce your documentation quickly and completely: transfer notes, the waste log, the contract, verification records. Studios with complete files close the conversation in one meeting. Studios without them become investigations.</p>
</div>

<h3>Renewals and Switching Contractors</h3>
<ul>
<li><strong>Renewal season is leverage season:</strong> take your log''s real volumes to two alternative quotes every year or two — even if you stay, the benchmark keeps pricing honest</li>
<li><strong>Switching:</strong> confirm the new carrier''s registration, streams, and paperwork before the last collection of the old one; never have a gap where neither is responsible</li>
<li><strong>On switching:</strong> collect all outstanding waste before the changeover; open the file section for the new carrier with their verification record as page one</li>
</ul>

<h3>Your Annual Waste Chain Review Checklist</h3>
<ol>
<li>Carrier registration verified and dated</li>
<li>Contract terms still match real volume and streams</li>
<li>Three sampled notes complete and same-day filed</li>
<li>Costs benchmarked against two alternative quotes</li>
<li>Storage re-photographed and to standard</li>
<li>Waste policy reviewed, re-dated, and re-signed</li>
<li>Compliance calendar updated for next year (verifications, policy review, audit dates)</li>
</ol>

<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>Your carrier relationship and documentation system are now a closed loop: verification, notes, log, audit, and renewal. Module 11 turns to the human system — training your team and building a culture where compliance happens even when nobody is watching.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'best-practice-tattoo-studio-clinical-waste-setup'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
/*
# Populate lessons for Clinical Waste Management for Beauty Professionals, modules 11-12

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 11 and 12 of
   the "Clinical Waste Management for Beauty Professionals" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Module 11 covers storage, labelling, and collection; module 12 covers byelaw
     compliance requirements from local authorities.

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
   'Storage Standards for Each Stream', 20, 1,
'<h2>You Own It Until It Is Treated</h2>
<p>Your Duty of Care under EPA 1990 Section 34 does not pause when a bag is tied. Waste on your premises — even waste awaiting collection — remains your legal responsibility. Storage failures are among the easiest for an inspector to observe and among the most damaging in enforcement terms, because they demonstrate systemic neglect rather than a one-off mistake.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Storage standards exist to prevent three things: <strong>unauthorised access</strong>, <strong>stream re-mixing</strong>, and <strong>container failure before collection</strong>. Every rule in this lesson maps to one of those three.</p>
</div>

<h3>Standards by Stream</h3>
<table>
<thead>
<tr><th>Stream</th><th>Storage Standard</th><th>Key Risks if Wrong</th></tr>
</thead>
<tbody>
<tr><td>General / municipal</td><td>Standard bins, closed lids, secure external area</td><td>Pests, vermin attraction, litter spread</td></tr>
<tr><td>Hygiene (tiger stripe)</td><td>Rigid lidded container or sacke storage in a covered, secure area; separated from general waste</td><td>Odour, pest attraction, misdescription on transfer notes</td></tr>
<tr><td>Orange clinical</td><td>Rigid, lidded, lockable clinical waste container or secured sacks in a dedicated area; never loose sacks accessible to the public</td><td>Public access to infectious waste — a serious enforcement matter</td></tr>
<tr><td>Sharps containers</td><td>Upright, sealed containers in a lockable store until collection; carried by handle only when moving</td><td>Tipping, injury, access injuries — a Sharps Regulations 2013 issue</td></tr>
<tr><td>Yellow / purple medicinal soft waste</td><td>Per contractor container type, sealed, secure, separated from clinical general sacks</td><td>Stream contamination; consignment note mismatch</td></tr>
<tr><td>Hazardous chemicals</td><td>Original containers, bunded area, incompatible chemicals separated</td><td>Spill, reaction, trade effluent breach</td></tr>
</tbody>
</table>

<h3>The Secure Store</h3>
<ul>
<li>Lockable — with the key held by senior staff only, not on a hook by the door</li>
<li>Access-controlled — no client, visitor, or delivery route passes through it</li>
<li>Segregated internally — each stream has a fixed, labelled position; streams are never stacked or mixed</li>
<li>Covered and cleanable — washable floor, no direct soil contact for any sack</li>
<li>Capable of holding your maximum interval between collections without overflow</li>
</ul>

<h3>How Long Can Waste Be Held?</h3>
<p>Clinical and hazardous waste should be held only for the interval your contract and local practice allow — days, not weeks. Large accumulations increase risk and may conflict with your agreement or local authority expectations. If your store regularly fills before collection day, the fix is <strong>frequency, not bigger bins</strong>.</p>

<div class="callout callout-warning">
<h3>The Public Access Test</h3>
<p>Stand outside your salon and look at your waste store. Could a member of the public reach a clinical bag, a sharps container, or a chemical container? If yes — through an unlocked door, over a low wall, from an alley — you have a live Duty of Care exposure today. Securing it is usually a same-day fix: a lock, a hasp, or a move to an internal store.</p>
</div>

<h3>Practical Exercise</h3>
<p>Photograph your waste store now. Mark every element that meets the standards above, and every defect. Most salons find two or three same-day fixes — a missing lock, unlabelled holding positions, or sacks sitting directly on the ground.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Labelling and Documentation for Transport', 15, 2,
'<h2>Labels Are Legal Statements</h2>
<p>Every container that leaves your premises must be labelled so that anyone handling it — your staff, the carrier, the treatment facility — knows exactly what it contains and where it came from. Labels are not administrative decoration; under EPA 1990 Section 34 and the Hazardous Waste Regulations 2005 they are part of your legal waste description.</p>

<h3>What Must Be Labelled</h3>
<table>
<thead>
<tr><th>Container</th><th>Required Markings</th></tr>
</thead>
<tbody>
<tr><td>Orange clinical sacks</td><td>Stream colour; premises identification (name / address or code agreed with contractor); date when tied</td></tr>
<tr><td>Hygiene sacks</td><td>Stream colour; premises identification; date when tied</td></tr>
<tr><td>Sharps containers</td><td>Premises details, assembly date, signed at assembly; sealed date when full</td></tr>
<tr><td>Medicinal / cytotoxic soft waste</td><td>Contractor''s prescribed container and labelling, including EWC codes 18-01-09 / 18-01-08* on documentation</td></tr>
<tr><td>Hazardous chemical containers</td><td>Original product labels intact plus hazardous waste labels; never decanted into unmarked vessels</td></tr>
</tbody>
</table>

<h3>Documentation for Each Stream</h3>
<ul>
<li><strong>Hazardous streams</strong> (clinical infectious waste, medicinal, cytotoxic, hazardous chemicals): a <strong>consignment note</strong> for every collection, retained for <strong>three years</strong>, with accurate EWC codes and quantities</li>
<li><strong>Non-hazardous controlled waste</strong> (hygiene, general): covered by a <strong>waste transfer note</strong>, typically an annual note with season or collection records retained with it</li>
<li>Documentation must match reality: the codes and quantities on the note must describe what was actually collected</li>
</ul>

<h3>The EWC Codes a Salon Actually Uses</h3>
<table>
<thead>
<tr><th>EWC Code</th><th>Waste</th></tr>
</thead>
<tbody>
<tr><td>18-01-03*</td><td>Waste whose collection and disposal is subject to special requirements (infectious clinical waste)</td></tr>
<tr><td>18-01-04</td><td>Wastes whose collection and disposal is not subject to special requirements (offensive / hygiene)</td></tr>
<tr><td>18-01-09</td><td>Medicines other than cytotoxic and cytostatic</td></tr>
<tr><td>18-01-08*</td><td>Cytotoxic and cytostatic medicines</td></tr>
<tr><td>20-03-01</td><td>Mixed municipal waste</td></tr>
<tr><td>06-02-05* (or similar)</td><td>Salon chemical waste, per composition</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why Codes Matter to You</h3>
<p>Incorrect EWC codes on a consignment note are a false description of your waste — your legal statement, not the contractor''s. They can invalidate the note, trigger a facility rejection, and expose you under Section 34. Check the codes the first time a new contractor collects, and whenever you add a treatment service that changes your streams.</p>
</div>

<h3>Pre-Collection Checklist</h3>
<ol>
<li>All sacks tied, labelled with premises identification and tie date</li>
<li>Sharps containers sealed, signed, and dated</li>
<li>Streams physically separated in the store</li>
<li>Consignment note prepared or contractor''s electronic system ready — EWC codes and quantities checked</li>
<li>Store access arranged — the carrier can reach everything without moving streams across each other</li>
</ol>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'The Collection Itself: Carriers, Notes, and Problem Events', 15, 3,
'<h2>The Handover Is a Legal Transfer</h2>
<p>When your waste is collected, legal responsibility for it moves — but only if the transfer is done correctly: a registered carrier, an accurate document, and a container the carrier can lawfully accept. Handovers that skip any of these are the transfer-point failures that trace back to the producer.</p>

<h3>Verifying Your Carrier</h3>
<ul>
<li>Your carrier must hold a <strong>waste carrier registration</strong> with the Environment Agency (or the equivalent body in Scotland or Northern Ireland) — verify the registration number and check it on the public register before the first collection and periodically thereafter</li>
<li>Record the registration number on your waste contract file</li>
<li>A carrier refusing to show their registration is a walk-away signal — using an unregistered carrier is your offence, not just theirs</li>
</ul>

<h3>What the Carrier May Refuse</h3>
<table>
<thead>
<tr><th>Problem at Handover</th><th>Typical Outcome</th><th>Your Follow-Up</th></tr>
</thead>
<tbody>
<tr><td>Sacks not tied or labelled</td><td>Refusal to collect those sacks</td><td>Re-tie, label, add to next collection; fix the workflow cause</td></tr>
<tr><td>Sharps container overfilled past the fill line</td><td>Refusal — and a report back to your contract manager</td><td>Do not press down; seal and present in a secondary rigid container if the contractor directs; review fill-line monitoring</td></tr>
<tr><td>Wrong items in a stream (contamination)</td><td>Load rejection or re-classification invoice</td><td>Audit the stream, retrain, and correct the label or position defects that caused it</td></tr>
<tr><td>Documentation mismatch (codes, quantities)</td><td>Note cannot be completed correctly</td><td>Correct the description before the waste leaves — never sign for a description you cannot verify</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>Never Sign for Waste You Cannot Describe</h3>
<p>When you sign a consignment note, you are certifying the description of your waste. If the quantities or codes are guesses — or the sacks presented are not what the note describes — the signature is a false statement. Count, check, and correct before signing, every collection.</p>
</div>

<h3>Missed Collections and Problem Events</h3>
<ul>
<li><strong>Missed collection</strong> — report the same day; store the waste securely in the meantime; if misses recur, escalate in writing and review frequency</li>
<li><strong>Collection refused</strong> — do not present the same waste to a different, cheaper carrier to clear the backlog; diagnose and fix the cause</li>
<li><strong>Spillage during handover</strong> — use the spillage kit; contaminated clean-up materials join the orange stream; report to the contractor and record the event</li>
<li><strong>Damaged container</strong> — seal within a secondary rigid container, label, and seek contractor direction before the next collection</li>
</ul>

<h3>The Waste Contract File</h3>
<p>By the end of this module, your file should contain: the contract, the carrier''s registration number and verification date, copies of all consignment and transfer notes, collection schedules, correspondence about missed or refused collections, and your storage and labelling checklists. Module 13 turns this file into a working relationship with your contractor — and module 12, which follows, covers the byelaw layer that local authorities layer on top.</p>

<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>You can now store every stream securely, label and document it for transport, and manage the collection handover including refusals and missed collections. Module 12 covers the byelaw requirements that local authorities impose on beauty premises.</p>
</div>'),

  ('Byelaw Compliance: What Local Authorities Require from Beauty Salons',
   'The Byelaw Layer: Where Local Rules Sit on Top of National Law', 20, 1,
'<h2>National Law Sets the Floor; Byelaws Add the Local Layer</h2>
<p>Everything so far in this course flows from national law: the Environmental Protection Act 1990, the Hazardous Waste Regulations 2005, HTM 07-01, and the Sharps Regulations 2013. On top of that floor, local authorities impose their own requirements — through <strong>byelaws</strong> for skin-piercing and special treatments, through licensing conditions, and through Environmental Health Officer (EHO) inspection. The local layer varies by council, so this module teaches you the pattern, and your job is to confirm your own council''s specifics.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Byelaws and licensing conditions typically govern <strong>premises standards, registration, record-keeping, and hygiene practice</strong> — including how waste is contained and how long records are kept. National waste law governs what the waste is and where it goes. You must satisfy both simultaneously.</p>
</div>

<h3>What Local Authorities Typically Require</h3>
<table>
<thead>
<tr><th>Requirement Area</th><th>Typical Byelaw or Condition</th><th>Where It Intersects Waste</th></tr>
</thead>
<tbody>
<tr><td>Premises registration or licensing</td><td>Skin-piercing / special treatments registered or licensed with the council</td><td>Your registration may specify waste handling and disposal standards</td></tr>
<tr><td>Hygiene byelaws</td><td>Cleanliness of premises, equipment, and staff; adequate facilities</td><td>Clinical waste bins provided, lidded, pedal-operated, emptied regularly</td></tr>
<tr><td>Record-keeping</td><td>Client records, sterilisation logs, sometimes waste disposal records</td><td>Consignment notes and transfer notes may be requested at inspection</td></tr>
<tr><td>Notifiable diseases / incident cooperation</td><td>Duty to cooperate with the council on infection incidents</td><td>Waste and injury records support the investigation</td></tr>
<tr><td>Display requirements</td><td>Certificate of registration displayed</td><td>Waste compliance is not usually displayed — but inspection readiness is expected</td></tr>
</tbody>
</table>

<h3>Who Enforces What</h3>
<ul>
<li><strong>Local authority EHOs</strong> — hygiene, byelaws, licensing conditions, and (for most salons) the Duty of Care enforcement on site</li>
<li><strong>Environment Agency</strong> — hazardous waste regime, carrier registration, larger-scale enforcement</li>
<li><strong>HSE</strong> — sharps injuries and workplace safety in serious or reported cases</li>
<li><strong>Licensing teams</strong> — special treatments licences, conditions attached to your premises licence</li>
</ul>

<h3>Variation Between Councils</h3>
<p>Two salons in different council areas can face different rules: one may require registration of skin-piercing activities (including some beauty treatments), while another operates a licensing scheme with conditions; the detail of hygiene byelaws also differs. Because the pattern is similar but the detail is local:</p>
<ul>
<li>Check your council''s published byelaws and licensing conditions for beauty and skin-piercing premises</li>
<li>Ask your licensing officer or EHO directly what waste records they expect at inspection</li>
<li>Where your contractor''s documentation meets a national standard but your council expects more, follow the stricter local expectation</li>
</ul>

<div class="callout callout-warning">
<h3>The Most Common Byelaw Failure</h3>
<p>In operational experience, the byelaw-layer failure salons receive most often is not exotic: it is <strong>inadequate waste containers</strong> — missing lids, no pedal operation, bins overflowing between collections, or clinical waste stored in client-visible areas. These are visible in seconds during a routine inspection and are all preventable with the station design from Module 10.</p>
</div>

<h3>Practical Exercise</h3>
<p>Find your council''s beauty / skin-piercing byelaws or licensing conditions online (or phone the licensing team). List every requirement that touches waste, containers, or record-keeping, and mark each as met / not met / unsure in your salon today.</p>'),

  ('Byelaw Compliance: What Local Authorities Require from Beauty Salons',
   'Preparing for the EHO Visit', 15, 2,
'<h2>The Inspection You Can Pass on Any Day</h2>
<p>EHO visits are frequently unannounced. The standard to aim for is simple: <strong>any day is a good day to be inspected</strong>. Preparation is therefore not an event before a visit — it is the standing state of your salon.</p>

<h3>What an EHO Looks At</h3>
<ol>
<li><strong>Waste containers</strong> — correct streams, lidded and pedal-operated in treatment zones, not overfilled, correctly labelled</li>
<li><strong>The waste store</strong> — secure, segregated, no public access, sacks tied and dated</li>
<li><strong>Documentation</strong> — consignment notes, transfer notes, training records, incident records; produced quickly and completely</li>
<li><strong>Practice</strong> — how staff actually dispose of items during treatments; sharps handled at point of use; no recapping</li>
<li><strong>Licence / registration</strong> — displayed or available, conditions being met</li>
</ol>

<h3>The Documentation Pack</h3>
<p>Keep a single inspection pack — physical folder or digital folder — containing:</p>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Refresh</th></tr>
</thead>
<tbody>
<tr><td>Legal and licence</td><td>Special treatments registration / licence, hazardous waste producer notification if applicable</td><td>On change</td></tr>
<tr><td>Waste contract</td><td>Contract, carrier registration number with verification date</td><td>On change + annual check</td></tr>
<tr><td>Notes</td><td>Consignment notes (3 years) and transfer notes, filed chronologically</td><td>Every collection</td></tr>
<tr><td>Training</td><td>Per-staff records: induction date, modules completed, drills</td><td>On induction + annually</td></tr>
<tr><td>Incidents</td><td>Accident book, near-miss log, corrective actions</td><td>On occurrence</td></tr>
<tr><td>Audits</td><td>Weekly stream audits, labelling audits, monthly drills</td><td>Weekly / monthly</td></tr>
<tr><td>Policies</td><td>Written waste policy, sharps policy, spillage and injury procedures</td><td>Annually</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Five-Minute Rule</h3>
<p>Apply the test from Module 1 of this course at salon scale: can you put your hands on the last three consignment notes, the training records, and the written policy within five minutes? If not, the pack needs work before an inspector ever arrives.</p>
</div>

<h3>During the Visit</h3>
<ul>
<li>Be cooperative and factual — answer what is asked, and produce documents rather than describing them</li>
<li>Walk with the inspector; note every observation they make</li>
<li>If they identify a deficiency, ask what "good" looks like and by when they expect it</li>
<li>Never argue interpretation on the spot — note it, and seek clarification afterwards through your contractor, your licence conditions, or written guidance</li>
</ul>

<h3>After the Visit</h3>
<ol>
<li>Log every finding with dates and owners</li>
<li>Fix immediate risks same-day (access, overflow, missing lids)</li>
<li>Complete longer-term actions on a dated plan; keep evidence of completion</li>
<li>Feed systemic findings into your annual policy review and training plan</li>
</ol>'),

  ('Byelaw Compliance: What Local Authorities Require from Beauty Salons',
   'Building Your Standing Compliance System', 15, 3,
'<h2>From Pass-One-Inspection to Pass-Every-Inspection</h2>
<p>Everything in this module distils into a standing system: a small set of routines that keep the salon permanently inspection-ready without heroic effort before visits. The system has four parts: <strong>routines, records, roles, and reviews</strong>.</p>

<h3>1. Routines</h3>
<table>
<thead>
<tr><th>Frequency</th><th>Routine</th><th>Evidence</th></tr>
</thead>
<tbody>
<tr><td>Daily</td><td>End-of-day bin and store check; sharps closures engaged</td><td>Tick list or app note</td></tr>
<tr><td>Weekly</td><td>Stream audit (sack tops), labelling audit</td><td>Audit log entry</td></tr>
<tr><td>Monthly</td><td>Safe handling drill; PPE / pads spot-checks; container fill-line review</td><td>Drill log</td></tr>
<tr><td>Quarterly</td><td>Collection frequency vs volume review; store condition review</td><td>Review note</td></tr>
<tr><td>Annually</td><td>Policy review, training refresh, carrier registration re-check</td><td>Updated policy and records</td></tr>
</tbody>
</table>

<h3>2. Records</h3>
<ul>
<li>Consignment notes and transfer notes filed chronologically, three years for hazardous</li>
<li>Training records per staff member</li>
<li>Audit, drill, and incident logs</li>
</ul>

<h3>3. Roles</h3>
<p>Even a two-person salon assigns names: who runs the weekly audit, who files the notes, who verifies the carrier registration, who updates the training record when someone new starts. Named roles prevent the "I thought you did it" failure that leaves documentation gaps exactly when an inspector asks.</p>

<h3>4. Reviews</h3>
<p>Trigger a mini-review of your waste system whenever you: add a treatment service, change contractor, move premises, take on staff, or receive an inspection finding. Each trigger changes either your streams, your volumes, or your responsibilities — and each is cheaper to absorb as a planned review than as a post-inspection correction.</p>

<div class="callout callout-danger">
<h3>The Reputation Multiplier</h3>
<p>Local authorities share information. A salon with a documented compliance system that resolves findings quickly builds a low-risk profile; a salon with repeated visible failures attracts closer attention on every future visit. Your compliance system is also your reputation system.</p>
</div>

<h3>Your Standing System Checklist</h3>
<ol>
<li>All routines from the table above running, with evidence logs</li>
<li>Inspection pack complete and reachable in five minutes</li>
<li>Named roles for every recurring task</li>
<li>Trigger list for reviews displayed in the staff area</li>
<li>Annual review scheduled and calendared for the year ahead</li>
</ol>

<div class="callout callout-info">
<h3>Module 12 Complete</h3>
<p>You understand the byelaw and licensing layer, how EHO inspections work, and how to run a standing compliance system that keeps you permanently inspection-ready. Module 13 turns to the commercial side: working with waste carriers and maintaining documentation.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-beauty-professionals'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
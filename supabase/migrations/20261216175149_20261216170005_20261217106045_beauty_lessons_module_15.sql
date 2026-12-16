/*
# Populate lessons for Clinical Waste Management for Beauty Professionals, module 15

1. Purpose
   Adds the authored lesson content (3 lessons) for module 15 ("Training Your Team,
   Internal Audit, and Inspection Readiness") of the "Clinical Waste Management for
   Beauty Professionals" course, matching the established lesson HTML conventions
   (h2/h3/h4, tables, ul/ol, callout-info / callout-warning / callout-danger).

2. Changes
   - `lessons`: 3 rows inserted, referenced by module title via the course slug.
     This is the final module of the course; the last lesson closes with the
     Module 15 Complete callout.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Training Your Team, Internal Audit, and Inspection Readiness',
   'Training That Sticks: Induction, Refreshers, and Evidence', 20, 1,
'<h2>Training Is the Multiplier</h2>
<p>Everything in this course — classification, colour coding, point-of-use disposal, documentation — only works if every person who touches waste applies it. Training converts your compliance system from a manager''s knowledge into a salon-wide practice. And under the Sharps Regulations 2013 and your Section 34 Duty of Care, providing training is not optional: it is a legal duty for anyone who may be exposed to sharps or handles waste.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Training without records did not happen — as far as an inspector is concerned. Every session, briefing, and drill produces a dated record with names and topics. The record is as important as the training itself.</p>
</div>

<h3>The Training Programme</h3>
<table>
<thead>
<tr><th>Stage</th><th>Content</th><th>Format</th><th>Evidence</th></tr>
</thead>
<tbody>
<tr><td>Induction (day one)</td><td>Streams and bins at their own station; what goes where; no recapping; injury protocol</td><td>Walk-through at their actual workstation, supervised disposals</td><td>Signed induction record</td></tr>
<tr><td>First week</td><td>Shadowing: three facials or equivalent, disposing every item themselves under supervision</td><td>Supervised practice</td><td>Shadowing sign-off</td></tr>
<tr><td>First month</td><td>Full course content: HTM 07-01 colour code, EWC basics, documentation, storage, store security</td><td>Structured session + this course modules</td><td>Training record + completion date</td></tr>
<tr><td>Refresher (annual)</td><td>Decision rules, drills, incident lessons from the past year, policy updates</td><td>Team session</td><td>Refreshed records for all staff</td></tr>
<tr><td>Event-driven</td><td>New treatment or product launch; post-incident learning; audit findings</td><td>Short briefing</td><td>Briefing note with attendees</td></tr>
</tbody>
</table>

<h3>Why Walk-Through Beats Presentation</h3>
<p>Adults learn disposal at the bin, not in the staff room. Every training element in the table above happens <strong>at the actual waste stations</strong> where the decisions occur. A fifteen-minute station walk-through produces better sorting than an hour of slides — and it surfaces design defects (missing labels, distant bins) that the trainee finds and the manager can fix immediately.</p>

<h3>Testing Comprehension</h3>
<p>Training is confirmed by demonstration, not attendance. Use these checks:</p>
<ul>
<li><strong>The item test</strong> — present five real items (clean pad, bloodied gauze, solvent wipe, filler syringe sample, foil) and ask for the stream and the bin</li>
<li><strong>The drill</strong> — one simulated point-of-use disposal observed for the one-handed technique</li>
<li><strong>The protocol recital</strong> — the injury protocol from memory</li>
</ul>
<p>Any miss is retrained on the spot and retested within a week. Log the result either way.</p>

<div class="callout callout-warning">
<h3>The Bank-Holiday Problem</h3>
<p>Temporary and cover staff dispose of waste with none of your training. Either cover staff receive the station walk-through before their first shift, or bins in treatment zones are locked out of their reach and supervised by permanent staff. Untrained hands at your bins are your legal responsibility regardless of whose payroll they sit on.</p>
</div>

<h3>Practical Exercise</h3>
<p>Build your salon''s training matrix: one row per staff member, one column per training stage, cells showing dates. Any blank cell in the induction or refresher columns is a training gap to close this month.</p>'),

  ('Training Your Team, Internal Audit, and Inspection Readiness',
   'The Internal Audit Programme', 15, 2,
'<h2>Audit Your Own Salon Before Anyone Else Does</h2>
<p>The internal audit is the formal version of the weekly checks from earlier modules — a structured, scored, documented walk-through of the entire waste system. Run quarterly, it catches drift before it becomes failure, and it produces the self-critical evidence that inspectors and insurers weight most heavily.</p>

<h3>The Audit Scope</h3>
<table>
<thead>
<tr><th>Audit Area</th><th>What Is Checked</th><th>Source Module</th></tr>
</thead>
<tbody>
<tr><td>Streams and sorting</td><td>Sack tops and bin contents at every station; mis-sorts logged by type</td><td>Modules 2, 5, 6, 7, 8</td></tr>
<tr><td>Point of use</td><td>Container positions; observed disposal technique; no recapping; sharps closures engaged</td><td>Module 9</td></tr>
<tr><td>Stations and labelling</td><td>Labels complete and legible; colours visible; pedal operation; poster accuracy</td><td>Module 10</td></tr>
<tr><td>Storage</td><td>Store secure and segregated; sacks tied and dated; no public access; no accumulation</td><td>Module 11</td></tr>
<tr><td>Documentation</td><td>Notes filed and checked; retention periods met; carrier registration verified</td><td>Modules 11, 13</td></tr>
<tr><td>Training</td><td>Matrix complete; refresher dates current; drills logged</td><td>Module 15</td></tr>
<tr><td>Chemicals</td><td>SDS file current; no decanted containers; awaiting-disposal area managed</td><td>Module 7</td></tr>
</tbody>
</table>

<h3>Scoring and Thresholds</h3>
<p>Score each area pass / partial / fail. Apply these thresholds:</p>
<ul>
<li><strong>Any fail</strong> — corrective action with a date and a named owner, completed within the week</li>
<li><strong>Any partial</strong> — added to the monthly audit focus list until two consecutive passes</li>
<li><strong>Repeat failure of the same item across two audits</strong> — escalate from corrective action to system redesign, per the Module 14 playbook</li>
</ul>

<h3>Who Audits Whom</h3>
<p>Audit your own station? Everyone is lenient with their own habits. Rotate: the person who works zone A audits zone B. In a solo salon, audit against the master checklist with a fresh mind — a different weekday, or with a trusted peer salon swapping audits twice a year. The rotation matters more than the score: it keeps the audit honest.</p>

<div class="callout callout-info">
<h3>The Audit Is Evidence, Not Judgement</h3>
<p>Frame audits to the team as the system checking itself. Findings lead to design fixes and training, never to blame — the Module 14 principle. A team that reports its own errors freely gives you a compliance system no inspection can destabilise.</p>
</div>

<h3>The Audit Record</h3>
<p>Each quarterly audit produces a one-page record: date, auditor, areas checked, findings, corrective actions with owners and dates, and the next audit date. File it in the inspection pack. Twelve pages a year is the paper trail that demonstrates a living compliance system.</p>'),

  ('Training Your Team, Internal Audit, and Inspection Readiness',
   'Inspection Readiness: The Final Integration', 15, 3,
'<h2>The Complete System, Assembled</h2>
<p>This final lesson integrates the whole course into the state an inspector should find on any unannounced visit. Work through it as a final self-assessment; every item references the module that built it.</p>

<h3>The Inspection-Ready Salon</h3>
<table>
<thead>
<tr><th>Inspector Asks / Looks At</th><th>What They Find</th><th>Built In</th></tr>
</thead>
<tbody>
<tr><td>"Show me your bins"</td><td>Correct streams, pedal-operated, labelled, at the point of use</td><td>Modules 5-10</td></tr>
<tr><td>"Show me your store"</td><td>Secure, segregated, tied and dated sacks, no public access</td><td>Module 11</td></tr>
<tr><td>"Show me your consignment notes"</td><td>Three years, filed chronologically, checked at receipt</td><td>Modules 11, 13</td></tr>
<tr><td>"Who carries your waste?"</td><td>Registered carrier, verification dated and filed</td><td>Module 13</td></tr>
<tr><td>"Show me your training records"</td><td>Complete matrix, refreshers current, drills logged</td><td>Module 15</td></tr>
<tr><td>Observed practice</td><td>Point-of-use disposal, no recapping, correct streams, calm and automatic</td><td>Modules 9, 15</td></tr>
<tr><td>Staff questions</td><td>Any team member can state the streams and the injury protocol</td><td>Modules 12, 15</td></tr>
</tbody>
</table>

<h3>The Final Walk-Through</h3>
<p>Complete this once now, and calendar it quarterly alongside the internal audit:</p>
<ol>
<li>Walk every zone: correct bins present, labelled, pedal-operated, not overfilled</li>
<li>Check the store: locked, segregated, sacks dated, sharps upright and sealed</li>
<li>Open the inspection pack: five-minute test on consignment notes, training records, policies</li>
<li>Verify the training matrix has no blank induction or refresher cells</li>
<li>Confirm the last drill and audit dates are within schedule</li>
<li>Ask a team member — unannounced — to name the streams and the injury protocol</li>
<li>Fix or diary every gap found, with a date and an owner</li>
</ol>

<div class="callout callout-danger">
<h3>The Standard You Walk Past Is the Standard You Accept</h3>
<p>Compliance decays at the speed of unaddressed small failures: the unlabelled bin nobody mentions, the sack tied without a date, the refresher deferred a month. The final skill of this course is refusing to walk past them. Every small correction made the day it is noticed is an enforcement finding that never happens.</p>
</div>

<h3>Where This Course Ends and Your Practice Begins</h3>
<p>You have built, module by module: legal grounding (EPA 1990 s.34, Hazardous Waste Regulations 2005, Controlled Waste Regulations 2012, Sharps Regulations 2013, HTM 07-01), complete stream classification with EWC codes, point-of-use disposal design, station layout and labelling, storage and collection standards, byelaw and EHO readiness, carrier and documentation management, error prevention, and now training and audit systems. The regulations in this course are amended from time to time and local requirements vary — re-verify specifics with your waste contractor, your council''s licensing team, and current official guidance at each annual review.</p>

<h3>Your Continuing Calendar</h3>
<ul>
<li><strong>Daily</strong> — end-of-day bin and store check (five minutes)</li>
<li><strong>Weekly</strong> — stream and labelling audit; documentation fifteen minutes</li>
<li><strong>Monthly</strong> — drill, spot-checks, container fill-line review</li>
<li><strong>Quarterly</strong> — internal audit and final walk-through; carrier review</li>
<li><strong>Annually</strong> — policy review, training refreshers, registration re-check, council requirement re-check</li>
</ul>

<div class="callout callout-info">
<h3>Module 15 Complete — Course Complete</h3>
<p>You have completed the Clinical Waste Management for Beauty Professionals course: every stream classified, every bin positioned, every document filed, every team member trained, and every inspection question answerable in five minutes. Keep the calendar running, keep the audits honest, and your salon will remain permanently inspection-ready.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-beauty-professionals'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
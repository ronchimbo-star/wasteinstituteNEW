-- ============================================================================
-- Migration: 20261217111410_carehome_lessons_modules_10_12.sql
-- Title: Care Home Clinical Waste Management — Lessons for Modules 10-12 (part 1 of 3)
-- Course: care-home-clinical-waste-management (Waste Institute)
-- Purpose: Populate 3 authored lessons per module for modules 10, 11 and 12 of the
--          care home clinical waste compliance course.
-- Changes: Inserts 9 lessons total (durations 20/15/15 minutes, display_order 1/2/3):
--   Module 10 "Storage, Labelling, and Collection: What Happens After the Bin is Full"
--   Module 11 "Working with Waste Carriers and Maintaining Documentation"
--   Module 12 "CQC Inspection Readiness: What Inspectors Look For"
--   Content is authored HTML (h2/h3/h4/p/strong/em/ul/ol/li/table/div callouts),
--   British English, no citation markers, no markdown.
-- Idempotency: INSERT ... SELECT ... WHERE NOT EXISTS on (module_id, title) — safe to
--   re-run; already-present lessons are skipped. No UPDATE or DELETE is performed.
--   Modules are referenced by course slug plus exact module title, so re-runs match
--   the same rows. No BEGIN/COMMIT — applied as a single Supabase migration.
-- ============================================================================

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Storage, Labelling, and Collection: What Happens After the Bin is Full', 'Sealing, Labelling and Identifying Waste Containers Correctly', 20, 1,
'<h2>Sealing, Labelling and Identifying Waste Containers Correctly</h2>
<p>Segregation at the point of production only counts if the container survives the journey to the treatment facility with its identity intact. A perfectly segregated bag that leaves your home unlabelled, or a sharps container closed without a signature, breaks the written description of waste that section 34 of the Environmental Protection Act 1990 requires you to provide. This lesson sets out what must appear on each container type and how to close each one safely.</p>
<h3>What the label must achieve</h3>
<p>When waste leaves your premises it must be accompanied by an accurate written description: the relevant EWC code, the quantity, and enough detail for the carrier and the treatment site to handle it lawfully. The label on the container is the physical start of that description. HTM 07-01 expects healthcare waste containers to identify the producer and, where relevant, the location of production, so that any bag found out of place can be traced back to the exact room, unit or shift that filled it.</p>
<h3>Labelling requirements by container type</h3>
<table>
<thead>
<tr><th>Container</th><th>Minimum identification</th><th>Common failures</th></tr>
</thead>
<tbody>
<tr><td>Yellow or orange clinical waste sack (EWC 18 01 03)</td><td>Care home name, area of origin such as the dirty utility, date of closure and hazard wording</td><td>Sacks tied off by agency staff without labels; marker pen smudged beyond reading; source recorded only as a generic front door</td></tr>
<tr><td>Tiger-striped offensive waste sack (EWC 18 01 04)</td><td>The operator name — your care home — in accordance with the duty of care</td><td>Tiger bags left unlabelled because staff assume offensive waste needs no paperwork</td></tr>
<tr><td>Sharps container (EWC 18 01 01)</td><td>Business name and address on assembly, the date the container was started, and the date of closure plus a signature when it is locked</td><td>Containers in use for months with no start date; closure signed by someone who never checked the fill line</td></tr>
<tr><td>Waste medicines container (EWC 18 01 09)</td><td>Producer details and date, with denaturing or witnessing recorded where your medicines policy requires it</td><td>Loose tablets dropped into the container with no witness entry</td></tr>
</tbody>
</table>
<h3>Closing containers safely</h3>
<ul>
<li><strong>Sacks:</strong> close at no more than two thirds full. Release excess air carefully and away from the face, then tie a swan neck — twist the neck, fold it over and secure it so the neck cannot spring open.</li>
<li><strong>Sharps containers:</strong> keep the aperture closed when not in use, never fill beyond the designated fill line, and lock the lid permanently at closure so the contents cannot be retrieved.</li>
<li><strong>Never decant:</strong> waste must not be transferred from one container to another once sealed, even to consolidate a part-full sack.</li>
</ul>
<div class="callout callout-danger">
<h3>Never Repack Clinical Waste</h3>
<p>If a clinical waste sack splits or is overfilled, do not tip its contents into another bag. Place the failed sack inside a new, correctly labelled sack — or treat the spilled contents as clinical waste — and record the incident. Repacking risks sharps injuries and contaminates staff who were never trained or vaccinated for the task.</p>
</div>
<h3>A two-minute closing routine</h3>
<ol>
<li>Check the fill line before you start to close; if the sack is more than two thirds full, stop adding waste.</li>
<li>Apply the label while the container is still open so the source details are complete and legible.</li>
<li>Tie or lock the closure, then date and initial the label as the person who sealed it.</li>
<li>Move the container straight to the holding point in your storage area — never leave sealed bags on trolleys or in corridors overnight.</li>
</ol>
<div class="callout callout-warning">
<h3>Illegible Labels Are a Duty of Care Failure</h3>
<p>A label that cannot be read by the collector cannot describe the waste. Use permanent marker on a dry surface, check it is legible before the bag leaves the room, and replace faded printed labels during your weekly storage checks.</p>
</div>
<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>You can now close and label every container type used in your home so that each sack or rigid container carries a complete, traceable description of its contents — the first half of the post-disposal process. Lesson 2 moves the finished container into the storage area itself, covering the security, signage and siting standards HTM 07-01 expects a care home to meet.</p>
</div>'),
  ('Storage, Labelling, and Collection: What Happens After the Bin is Full', 'Secure Waste Storage Areas: HTM 07-01 Siting, Signage and Security', 15, 2,
'<h2>Secure Waste Storage Areas: HTM 07-01 Siting, Signage and Security</h2>
<p>Once containers are sealed and labelled they must wait somewhere. In a care home that waiting place is one of the most scrutinised corners of the building — by the waste carrier, by Environmental Health Officers, and by CQC inspectors who treat a badly run waste store as evidence of wider premises failings. This lesson defines the physical standard your storage area must meet and the checks that keep it there.</p>
<h3>The core standard: locked, secure and cleansable</h3>
<p>Clinical waste sacks removed from holding containers must be stored in a locked, secure, easily cleansable area while they await collection by a registered waste carrier. In practice this means a dedicated room, compound or lockable bay that residents, visitors and untrained staff cannot enter, with smooth impervious surfaces that can be washed down after any spillage. A biohazard sign must be clearly displayed on the door of the storage area, warning that clinical waste is held inside.</p>
<h3>Requirements at a glance</h3>
<table>
<thead>
<tr><th>Requirement</th><th>What it means in practice</th><th>Evidence for inspection</th></tr>
</thead>
<tbody>
<tr><td>Secure access</td><td>Door or gate kept locked; keys held only by trained staff; contractors escorted</td><td>Key control note in the waste policy; monthly audit confirming the lock is in use</td></tr>
<tr><td>Signage</td><td>Biohazard sign on the door; no unauthorised entry notice</td><td>Photo of signage in the audit record</td></tr>
<tr><td>Cleansable surfaces</td><td>Impervious washable floor and walls; wash-down point or hot and cold water available</td><td>Cleaning schedule that includes the waste store after spillages</td></tr>
<tr><td>Siting</td><td>Away from food preparation, laundry and resident areas; protected from weather and vermin</td><td>Site plan or risk assessment showing the location</td></tr>
<tr><td>Sharps security</td><td>Sharps containers stored above floor level and safely out of reach of residents and visitors, even inside the locked store</td><td>Wall bracket or shelf provided; audit confirms height</td></tr>
<tr><td>Capacity</td><td>Enough space for the volume produced between collections, plus contingency for one missed collection</td><td>Volume review after any change to the collection schedule</td></tr>
</tbody>
</table>
<h3>Why siting matters as much as security</h3>
<p>A waste store sited next to the kitchen invites cross-contamination and pest activity; one beside a resident lounge invites curious hands and complaint; one open to the elements degrades sacks and lets leachate escape. Choose a location on the service side of the building, shaded and covered, with hard standing for the collection vehicle and a route that avoids carrying bags through dining or lounge areas.</p>
<h3>How long can waste wait?</h3>
<p>Collections should be frequent enough that sacks do not accumulate, deteriorate or generate odour. Offensive (tiger) waste is produced in large volumes in most care homes, so the storage area must be sized for that stream as well as for clinical waste. Build contingency into the schedule for bank holidays and winter illness peaks, and know what you will do if capacity is exceeded — typically an emergency collection call before any bag is double-stacked or left outside the secure area.</p>
<div class="callout callout-warning">
<h3>Sharps Containers Never Sit on the Floor</h3>
<p>Even in a locked store, a sharps container on the floor can be knocked, kicked or reached by a crawling resident during a maintenance visit with the door open. Wall-mount or shelve every container, in the dirty utility and in the waste store alike.</p>
</div>
<h3>Managing keys and access</h3>
<p>Decide who holds keys — usually the manager, deputy and senior carers on each shift — and record that in the policy. When the store is opened for a collection, staff stay with it until the carrier leaves. An unlocked waste store with a collection in progress is still an unlocked waste store if you walk away.</p>
<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>You can now state the physical standard for a compliant care home waste store — locked, cleansable, signed, correctly sited and sized, with sharps kept off the floor — and the evidence each requirement produces. Lesson 3 completes the module with collection scheduling, what to check at every hand-over, and a storage audit routine you can run weekly.</p>
</div>'),
  ('Storage, Labelling, and Collection: What Happens After the Bin is Full', 'Collection Scheduling, Hand-Over Checks and Your Storage Audit Routine', 15, 3,
'<h2>Collection Scheduling, Hand-Over Checks and Your Storage Audit Routine</h2>
<p>The last stage of the post-disposal chain is the hand-over to your registered waste carrier. Done well, it is a routine that takes minutes and generates the paperwork your compliance file depends on. Done badly, it produces missed collections, overflowing stores and transfer notes that do not match what actually left the site. This lesson builds that routine and the weekly audit that keeps it honest.</p>
<h3>Right-sizing your collection schedule</h3>
<ul>
<li>Match frequency to production by stream: clinical waste in most care homes needs a weekly or twice-weekly collection; offensive waste volumes usually justify their own regular schedule.</li>
<li>Review the schedule seasonally — winter increases continence and PPE waste; summer increases garden and general volumes that compete for storage space.</li>
<li>Always retain contingency capacity: the store should cope with at least one missed collection before it becomes unsafe.</li>
</ul>
<h3>What to check at every collection</h3>
<table>
<thead>
<tr><th>Step</th><th>What to check</th><th>If it fails</th></tr>
</thead>
<tbody>
<tr><td>The carrier arrives</td><td>Vehicle is branded or the driver identifies themselves; they are acting for your contracted registered carrier</td><td>Refuse the hand-over and call the contractor; an unidentified taker means an untraceable transfer</td></tr>
<tr><td>The waste leaves</td><td>Only properly sealed, labelled containers are handed over; nothing is left loose or double-handled</td><td>Re-seal or re-bag before transfer; never hand over a split sack</td></tr>
<tr><td>The paperwork</td><td>The collection is covered by a current waste transfer note or seasonal note listing the correct EWC codes</td><td>Do not rely on verbal assurances; log the gap and escalate to the contractor the same day</td></tr>
<tr><td>The store afterwards</td><td>No spillages, damage or waste left behind; door relocked; signage intact</td><td>Photograph, clean as necessary and report to the contractor with the date and time</td></tr>
</tbody>
</table>
<div class="callout callout-warning">
<h3>Never Accept a Verbal-Only Collection</h3>
<p>A collection with no transfer note reference leaves you unable to demonstrate your duty of care under EPA 1990 section 34. Record the date, the driver, the vehicle and what was taken, then chase the documentation the same working day. Transfer notes must be retained for two years and be available for inspection.</p>
</div>
<h3>Missed collections and emergencies</h3>
<p>Log every missed collection with the date, time and volume affected. One missed collection is a service failure; two in a quarter is a pattern to escalate under your contract. If the store is full or a sack has failed, arrange an emergency collection rather than stacking bags outside, storing waste in a corridor, or double-bagging into general waste — each of those is a compliance failure far more serious than the original miss.</p>
<h3>Your weekly storage audit</h3>
<ol>
<li>Walk the route from dirty utility to store: no sealed bags left on trolleys, no sacks on floors.</li>
<li>Open the store: door locked and signage intact, sharps off the floor, no odour or pest signs.</li>
<li>Sample labels: every container legible, dated and traceable to a source.</li>
<li>Check the diary: next collection date confirmed, contingency capacity available.</li>
<li>Record the result — one line in the audit log — and act on anything found the same day.</li>
</ol>
<h3>Practical Exercise</h3>
<p>This week, complete one full pass of the routine above in your own home. Time each stage, photograph the waste store door and the sharps storage position, and write down every defect you find — however small. Score the store out of ten on security, signage, cleanliness, capacity and labelling. Keep the completed sheet: it becomes the baseline for the internal audit programme in Module 17 and evidence of a working storage regime for Module 12.</p>
<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>This module took waste from the sealed container to the hand-over: correct labelling and closing, a locked and correctly sited store, a scheduled collection with checked paperwork, and a weekly audit to hold the standard. Module 11 moves to the other end of that relationship — choosing, documenting with and auditing your waste carrier.</p>
</div>'),
  ('Working with Waste Carriers and Maintaining Documentation', 'Choosing a Registered Waste Carrier: Due Diligence Before You Sign', 20, 1,
'<h2>Choosing a Registered Waste Carrier: Due Diligence Before You Sign</h2>
<p>Your waste carrier is not just a collection service — they are a critical partner in your compliance. Under section 34 of the Environmental Protection Act 1990 you must take reasonable steps to ensure that anyone you transfer waste to is a registered waste carrier, and that the waste will be managed correctly after it leaves you. If the carrier is not licensed, or the documentation is wrong, the liability does not stop at their gate: it follows you.</p>
<h3>Why carrier checks are your responsibility</h3>
<p>The duty of care requires each person in the waste chain to check the next one. Passing waste to an unregistered carrier — however reputable they appear — can make you party to an illegal transfer, with penalties falling on both parties. The check is simple, free and repeatable, and there is no excuse for skipping it when you award or renew a contract.</p>
<h3>Checking the public register</h3>
<ol>
<li>Take the carrier registration number from the waste transfer note or the side of the vehicle.</li>
<li>Search the Environment Agency public register of waste carriers, brokers and dealers.</li>
<li>Confirm the registration is live, matches the trading name on the quote, and covers waste carriage rather than a broker-only entry.</li>
<li>Save a dated screenshot or printout to your compliance file.</li>
<li>Repeat the check at least annually and whenever the contract changes hands.</li>
</ol>
<h3>Questions to ask before signing</h3>
<table>
<thead>
<tr><th>Question</th><th>Why it matters</th><th>A good answer sounds like</th></tr>
</thead>
<tbody>
<tr><td>Where does each stream go, and how is it treated?</td><td>Your duty extends to how the waste is ultimately managed, not just to the kerbside hand-over</td><td>Named treatment sites per stream — for example orange waste to alternative treatment, tiger waste to permitted treatment or energy recovery</td></tr>
<tr><td>How do you handle rejected or contaminated containers?</td><td>Rejections create sudden storage pressure and extra cost</td><td>A written policy: they return or collect rejected containers promptly and tell you why</td></tr>
<tr><td>Do you use your own vehicles or subcontract?</td><td>Every link in the chain must be registered and documented</td><td>Subcontractors named in the contract, all registered carriers</td></tr>
<tr><td>What documentation do you provide and when?</td><td>You must hold transfer notes on the premises for two years</td><td>A transfer note or seasonal note reference for every collection, available electronically within days</td></tr>
<tr><td>What is your response time for a missed collection?</td><td>Missed collections become compliance failures within a day or two</td><td>A committed working-day response with an emergency option</td></tr>
<tr><td>What contingency covers bank holidays and winter peaks?</td><td>Care home waste does not stop for holidays</td><td>A published seasonal schedule with agreed extra lifts on request</td></tr>
</tbody>
</table>
<h3>Red flags</h3>
<ul>
<li>Quotes far below the market with no explanation of treatment routes.</li>
<li>Reluctance to name treatment sites or to put service levels in writing.</li>
<li>A single generic EWC code used for everything, or descriptions such as general waste for clinical streams.</li>
<li>No registration number offered, or a number that does not resolve on the public register.</li>
</ul>
<div class="callout callout-warning">
<h3>Informal Carriers Are Not a Shortcut</h3>
<p>A local handyman with a trailer, a neighbouring business with a van, or a farmer offering to bulk out a tiger waste load is not a registered waste carrier for your clinical and offensive streams. One such transfer can undermine two years of otherwise perfect documentation.</p>
</div>
<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>You can now run proper due diligence on any prospective waste carrier: register check, treatment-route questions and contract red flags — with the evidence filed. Lesson 2 turns to the paperwork itself, covering exactly what a compliant waste transfer note must contain and how to keep it.</p>
</div>'),
  ('Working with Waste Carriers and Maintaining Documentation', 'Waste Transfer Notes: Contents, Retention and Common Errors', 15, 2,
'<h2>Waste Transfer Notes: Contents, Retention and Common Errors</h2>
<p>The waste transfer note is the document that proves your duty of care was discharged. Every transfer of controlled waste from your care home must be covered by one, and you must keep copies for two years and make them available for inspection. This lesson breaks the note down field by field, explains the seasonal note most carriers use, and lists the errors that most often surface in audits and inspections.</p>
<h3>What a compliant transfer note must contain</h3>
<table>
<thead>
<tr><th>Required information</th><th>Example for a care home</th></tr>
</thead>
<tbody>
<tr><td>Waste producer (transferor) name and address</td><td>The care home, with its full postal address — not a head office</td></tr>
<tr><td>Transferee name and address</td><td>The waste management company holding the contract</td></tr>
<tr><td>Carrier registration number</td><td>The number verified against the public register in Lesson 1</td></tr>
<tr><td>Description of the waste</td><td>EWC codes per stream: 18 01 03 infectious clinical waste, 18 01 01 sharps, 18 01 04 offensive hygiene waste, 18 01 09 waste medicines</td></tr>
<tr><td>Form the waste is in</td><td>Yellow sacks, orange sacks, tiger-striped sacks, lidded sharps containers, rigid medicines containers</td></tr>
<tr><td>Quantity</td><td>Number of sacks and containers, or weight, consistent with what actually left the site</td></tr>
<tr><td>Time and place of transfer</td><td>Date and the care home premises where the collection took place</td></tr>
</tbody>
</table>
<h3>Retention: two years, on or near the premises</h3>
<p>Transfer notes must be held for two years and be producible for inspection by the regulator or an Environmental Health Officer. Electronic transfer note systems are acceptable and increasingly standard — but confirm you can retrieve and display a note without waiting on the contractor, because an inspector will not wait a week for an email. File notes by date and stream, and keep them with the carrier registration evidence from Lesson 1.</p>
<h3>Seasonal and rolling notes</h3>
<p>Many carriers cover repeated collections with a single seasonal transfer note valid for up to twelve months. This is lawful and convenient, but it expires: an out-of-date seasonal note means recent collections are undocumented. Diarise the expiry date, chase the renewal before it lapses, and check that the quantities and streams listed still match your service after any contract change.</p>
<div class="callout callout-danger">
<h3>No Note, No Defence</h3>
<p>If waste leaves your home with no transfer note covering it, the deposit may be illegal — and both the carrier and the producer can be prosecuted. Never rely on a verbal assurance that the paperwork is somewhere in the system. Log the collection yourself, chase the note the same day, and escalate if it does not arrive within a working week.</p>
</div>
<h3>Common errors and how to catch them</h3>
<ul>
<li><strong>Wrong EWC codes:</strong> tiger-bagged offensive waste recorded as 18 01 03 inflates hazardous-looking volumes; infectious waste recorded as 18 01 04 hides a real risk. Reconcile codes against your actual streams each quarter.</li>
<li><strong>Quantities that cannot be true:</strong> the same round number every month, or counts that ignore winter peaks.</li>
<li><strong>Missing carrier registration number</strong> — the field auditors most often find blank.</li>
<li><strong>Expired seasonal notes</strong> discovered only when an inspector asks to see current documentation.</li>
</ul>
<div class="callout callout-warning">
<h3>Check the Note Against the Lorry</h3>
<p>Once a month, compare one transfer note against what actually left: sack counts by colour, sharps container numbers and the streams collected. A five-minute reconciliation catches drifting descriptions before they become inspection findings.</p>
</div>
<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>You can now read a transfer note field by field, verify it against reality, retain it correctly for two years, and keep seasonal notes current. Lesson 3 completes the module with the ongoing management of your contractor: the key performance indicators, review meetings and escalation route that keep service and paperwork aligned.</p>
</div>'),
  ('Working with Waste Carriers and Maintaining Documentation', 'Auditing Your Waste Contractor: KPIs, Reviews and Escalation', 15, 3,
'<h2>Auditing Your Waste Contractor: KPIs, Reviews and Escalation</h2>
<p>Signing a good contract is the start of carrier management, not the end. Over a multi-year relationship, missed collections, drifting paperwork and quiet price rises erode compliance until one day a rejection or an inspection exposes the gap. A lightweight quarterly measurement and an annual review keep the contract doing what you bought it to do.</p>
<h3>What to measure</h3>
<table>
<thead>
<tr><th>KPI</th><th>Target</th><th>Escalate when</th></tr>
</thead>
<tbody>
<tr><td>Missed collections</td><td>Zero</td><td>Two in any quarter, or any miss that filled the store</td></tr>
<tr><td>Spillages at collection</td><td>Zero</td><td>Any spillage caused by the carrier or their equipment</td></tr>
<tr><td>Documentation timeliness</td><td>Transfer note reference available within five working days</td><td>Any collection left without a retrievable note</td></tr>
<tr><td>Rejections or contaminated containers</td><td>Zero</td><td>Any rejection — always ask for the reason in writing</td></tr>
<tr><td>Container and sack supply</td><td>Delivered within the contracted lead time</td><td>Any stockout that forced substitute bins or improvised bags</td></tr>
<tr><td>Invoicing accuracy</td><td>Charges match contracted rates and actual lifts</td><td>Any unexplained extra lift or rate change</td></tr>
</tbody>
</table>
<h3>The annual contract review</h3>
<ul>
<li>Volumes by stream over the year, so the schedule and container stock are right-sized.</li>
<li>Contamination and rejection data the contractor holds from the treatment sites — they see what you cannot.</li>
<li>Service performance against every KPI above, with agreed corrective actions and dates.</li>
<li>Updated evidence: live carrier registration, current insurance, and confirmation of treatment routes per stream.</li>
<li>Price and forecast: agreed rates for the coming year and any volume changes you expect, such as a new wing or rising continence waste volumes.</li>
</ul>
<h3>The escalation ladder</h3>
<ol>
<li><strong>Log it:</strong> every failure recorded with date, time and impact in your waste incident log.</li>
<li><strong>Service manager:</strong> a written summary when a KPI breaches its threshold, asking for a corrective plan.</li>
<li><strong>Formal letter:</strong> a cure period set against the contract terms if performance does not recover.</li>
<li><strong>Retender:</strong> if cure fails, market-test the contract — armed with your KPI record, you are negotiating from evidence, not frustration.</li>
</ol>
<h3>Keep the evidence file growing</h3>
<p>File the register checks, transfer notes, review minutes and KPI logs together. That single file then feeds three audiences with no extra work: the internal audit programme in Module 17, the CQC inspection file in Module 12, and any Environmental Health query about your duty of care.</p>
<h3>Practical Exercise</h3>
<p>Build a one-page contractor scorecard from the KPI table above, with a column per month and a notes line for each incident. Back-fill it for the last quarter from your memory, diaries and invoices — anything you cannot evidence is itself a finding. Score this month honestly, then book fifteen minutes with the contractor or with your own senior team to agree one corrective action. Keep the scorecard: it becomes a standing page in your compliance file.</p>
<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>You can now select a carrier with documented due diligence, hold compliant transfer notes for two years, and manage contractor performance with KPIs, annual reviews and a fair escalation ladder. Module 12 turns to the audience all of this evidence ultimately serves: the CQC inspector.</p>
</div>'),
  ('CQC Inspection Readiness: What Inspectors Look For', 'How the CQC Assesses Waste Management Under the Safe Key Question', 20, 1,
'<h2>How the CQC Assesses Waste Management Under the Safe Key Question</h2>
<p>The Care Quality Commission assesses care homes against its key questions — Safe, Effective, Caring, Responsive and Well-led. Waste management sits squarely within <strong>Safe</strong>: waste that is wrongly segregated, badly stored or left overflowing is a source of infection risk to residents, staff and visitors. This lesson maps waste onto the framework so you can anticipate exactly where an inspector will look.</p>
<h3>The regulations that reach your bins</h3>
<table>
<thead>
<tr><th>Regulatory lens</th><th>What it means for waste</th><th>What good looks like</th></tr>
</thead>
<tbody>
<tr><td>Safe care and treatment</td><td>Infection risks must be controlled; waste is a recognised reservoir and route of transmission</td><td>Correct segregation at point of use, safe sharps management, PPE disposed of properly after every episode of care</td></tr>
<tr><td>Premises and equipment</td><td>Facilities must be suitable — including where waste is held before collection</td><td>A locked, cleansable, signed waste store; bins in good condition; sharps containers wall-mounted below the fill line</td></tr>
<tr><td>Good governance</td><td>Systems must be audited and risks assessed; inspectors judge you on records, not intentions</td><td>A current waste policy, training records, transfer notes retained for two years, audit trails</td></tr>
</tbody>
</table>
<h3>What inspectors actually do</h3>
<ul>
<li><strong>Read the policy:</strong> is it named to a responsible person, dated within the year, and does it match HTM 07-01 colour codes rather than a generic template?</li>
<li><strong>Walk the dirty utility and waste store:</strong> overflowing sacks, unlabelled bags, sharps containers past the fill line, or an unlocked store door are immediate, visible findings.</li>
<li><strong>Ask staff, not managers:</strong> care staff are asked which bin an item goes in and what they do after a spillage. The answers reveal whether training landed.</li>
<li><strong>Check the paperwork trail:</strong> transfer notes, training matrix, audit results and the incident log, cross-referenced against what they saw.</li>
</ul>
<h3>Why inspectors sample, and what that means</h3>
<p>An inspection is a sample, not a census. Inspectors form a view of your systems from a handful of observations — one overflowing bin in a corridor, one care assistant who cannot name the tiger stream, one out-of-date seasonal transfer note. That is good news for a well-run home: small, consistent habits produce disproportionately strong evidence. It is also why a single lapse is never just a single lapse; inspectors will widen the sample until they understand whether the system or only the moment failed.</p>
<div class="callout callout-info">
<h3>Inspectors Follow the Resident Journey</h3>
<p>Expect the waste questions to arrive mid-walkthrough of care, not in a formal interview. An inspector accompanying a medication round will glance at where gloves and packaging went; a visit to a resident room after personal care is also a waste observation. Keep every point of use inspection-ready, not just the store.</p>
</div>
<h3>Triggers that widen the waste lens</h3>
<ul>
<li>A reported sharps injury or spillage incident.</li>
<li>Complaints mentioning smells, bins or vermin.</li>
<li>A previous inspection action or requirement touching premises or infection control.</li>
<li>Changes of manager or heavy reliance on agency staff, both of which raise training-record questions.</li>
</ul>
<div class="callout callout-warning">
<h3>Observations Outweigh Documents</h3>
<p>A perfect policy cannot compensate for what the inspector sees. Evidence and practice must match: if the policy says two thirds fill and the walkthrough shows brimming sacks, the policy becomes evidence against you. Where practice and paperwork conflict, inspectors believe their eyes.</p>
</div>
<div class="callout callout-info">
<h3>Module 12 Complete</h3>
<p>You now know where waste sits in the CQC framework, how inspectors sample, and which observations and records they weight most heavily. Lesson 2 lists the specific evidence pack inspectors expect and the staff questions they ask; Lesson 3 helps you assemble the file and rehearse with a mock inspection.</p>
</div>'),
  ('CQC Inspection Readiness: What Inspectors Look For', 'Evidence Inspectors Expect: Policies, Records and the Bin Walkthrough', 15, 2,
'<h2>Evidence Inspectors Expect: Policies, Records and the Bin Walkthrough</h2>
<p>Inspection readiness is mostly a filing exercise done early. Every document an inspector may ask for should exist, be current, and be findable within a minute or two. This lesson lists the expected evidence, explains what the bin walkthrough reveals, and prepares your staff for the questions inspectors actually ask.</p>
<h3>The evidence pack</h3>
<table>
<thead>
<tr><th>Evidence</th><th>Where it should be held</th><th>How current it must be</th></tr>
</thead>
<tbody>
<tr><td>Waste management policy</td><td>Policy folder and the inspection-ready waste file</td><td>Reviewed annually, named responsible person, aligned to HTM 07-01 colour codes</td></tr>
<tr><td>Staff training records</td><td>Training matrix plus per-person certificates or sign-offs</td><td>Induction completed before independent working; annual refresh recorded</td></tr>
<tr><td>Waste transfer notes</td><td>Compliance file, paper or retrievable electronically</td><td>Retained for two years; current seasonal note in date</td></tr>
<tr><td>Carrier registration check</td><td>Same file, dated screenshot or printout</td><td>Checked within the last twelve months</td></tr>
<tr><td>Internal audit results</td><td>Audit log with actions and close-out dates</td><td>Regular cadence with recent entries and completed actions</td></tr>
<tr><td>Incident and near-miss log</td><td>Incident system or waste section of the accident book</td><td>Entries up to date, with corrective actions closed</td></tr>
</tbody>
</table>
<h3>What the bin walkthrough reveals</h3>
<p>Inspectors judge practice at the point of use. They will see whether every bin is the right colour and correctly lidded, whether signage is at eye level and legible, whether sacks are closed below the fill line, whether sharps containers are mounted safely and apertures are shut, and whether PPE actually lands in the right stream after care. They will also notice what is missing: a bin that overflowed because it is sited too far from where care happens tells them your systems were designed on paper, not on the corridor.</p>
<h3>Questions inspectors ask care staff</h3>
<ul>
<li>Which bin does a used continence pad go in — and why that one?</li>
<li>Where do your gloves and apron go after personal care?</li>
<li>What do you do with a dressing from unbroken skin?</li>
<li>A resident finds a needle in the garden — what do you do, in order?</li>
<li>Who would you tell if a waste bin was overflowing all weekend?</li>
</ul>
<p>Confident, specific answers with the reasoning attached — the pad is offensive waste because it has not been exposed to infection, gloves go to tiger because the care was not infectious — demonstrate trained competence. Hesitation, or answering clinical waste for everything, signals training that covered the words but not the decisions.</p>
<div class="callout callout-warning">
<h3>Beware the Everything-Is-Clinical Reflex</h3>
<p>Many homes over-segregate out of caution, so staff answer clinical waste to every question. Inspectors are not reassured by over-segregation: it suggests staff were never taught the streams, and it inflates cost. Train the reasoning, not just the bin colour.</p>
</div>
<div class="callout callout-info">
<h3>Module 12 Complete</h3>
<p>You can now name every document in the evidence pack, keep each of them current, and anticipate the walkthrough and the staff questions. Lesson 3 assembles these pieces into an inspection-ready waste file and a quarterly mock inspection routine.</p>
</div>'),
  ('CQC Inspection Readiness: What Inspectors Look For', 'Building Your Inspection-Ready Waste File and Running a Mock Inspection', 15, 3,
'<h2>Building Your Inspection-Ready Waste File and Running a Mock Inspection</h2>
<p>Everything in Modules 10 to 12 generates evidence. This lesson gathers it into a single inspection-ready waste file, then adds the routine that keeps the file honest: a quarterly mock inspection you run yourself. Homes that rehearse inspections find the real thing anticlimactic — which is the goal.</p>
<h3>Assembling the file</h3>
<ol>
<li><strong>Tab 1 — Policy:</strong> the current waste management policy with its review date and named responsible person.</li>
<li><strong>Tab 2 — Training:</strong> the training matrix, induction records and annual refresh dates for every member of staff, including agency and kitchen teams.</li>
<li><strong>Tab 3 — Legal paperwork:</strong> two years of transfer notes, the current seasonal note, and the dated carrier registration check.</li>
<li><strong>Tab 4 — Audits:</strong> the weekly storage audit log and monthly bin-check results with actions closed out.</li>
<li><strong>Tab 5 — Incidents:</strong> the waste-related incident and near-miss log with corrective actions and dates.</li>
<li><strong>Tab 6 — Contractor:</strong> the KPI scorecard, annual review minutes and contract summary from Module 11.</li>
</ol>
<h3>Running the mock inspection</h3>
<table>
<thead>
<tr><th>Step</th><th>What you do</th><th>What it tests</th></tr>
</thead>
<tbody>
<tr><td>1. Brief an outsider</td><td>Ask a manager from another department, or a peer home manager, to inspect with no coaching</td><td>Whether a stranger can read your systems from the evidence alone</td></tr>
<tr><td>2. Walk the resident journey</td><td>Follow the route a resident takes — lounge, bedroom, bathroom, dining — noting every bin passed</td><td>Point-of-use segregation, signage, fill lines, sharps mounting</td></tr>
<tr><td>3. Open the store</td><td>Check lock, signage, cleanliness, capacity and sharps storage height</td><td>Premises and equipment compliance</td></tr>
<tr><td>4. Ask three staff</td><td>Use the question set from Lesson 2 on staff chosen at random</td><td>Whether training reached the shift floor</td></tr>
<tr><td>5. Demand the file</td><td>Ask for transfer notes, training records and audits with a five-minute deadline</td><td>Findability and currency of evidence</td></tr>
<tr><td>6. Debrief and act</td><td>Score each area, agree corrective actions with owners and dates, record in the audit log</td><td>Good governance — evidence that you act on findings</td></tr>
</tbody>
</table>
<h3>Keeping it alive</h3>
<p>A file assembled the week before an inspection reads like a scramble, and inspectors notice. Run the mock inspection quarterly, file each result, and let the actions show a rising trend closed out over time. The sequence of dated documents — audit, finding, action, re-audit — is precisely the continuous improvement evidence that reassures inspectors and satisfies governance.</p>
<h3>Practical Exercise</h3>
<p>Within the next fortnight: build the six-tab file (an expanding folder is fine), then run a thirty-minute mock walkthrough using the Lesson 2 question set with two members of staff. Score security, signage, segregation accuracy, paperwork and staff knowledge each out of five, total twenty. Record the score, agree no more than three corrective actions with named owners and dates, and diarise the next mock inspection for the following quarter.</p>
<div class="callout callout-info">
<h3>Module 12 Complete</h3>
<p>You can now assemble the complete inspection-ready waste file, rehearse an inspection on your own premises, and convert findings into dated, closed-out actions. Module 13 broadens the lens beyond clinical waste to the recycling duties that now apply to every English care home: Simpler Recycling.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON m.title = l.module_title AND c.slug = 'care-home-clinical-waste-management'
WHERE NOT EXISTS (SELECT 1 FROM lessons existing WHERE existing.module_id = m.id AND existing.title = l.title);
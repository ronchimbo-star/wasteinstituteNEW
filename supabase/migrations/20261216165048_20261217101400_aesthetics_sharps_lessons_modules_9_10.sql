/*
# Populate lessons for Aesthetics Sharps course modules 9-10

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 9 and 10 of the
   "Sharps Safety and Disposal for Aesthetic Practices" course.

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
  ('Internal Sharps Audit: Monitoring, Documentation, and Continuous Improvement',
   'The Internal Audit: What to Check', 20, 1,
'<h2>Why Audit</h2>
<p>Compliance is not a one-time achievement. It is a continuous process of monitoring, documenting, and improving. Environmental Health Officers increasingly expect aesthetic practices to demonstrate documented compliance — audit trails, training records, and evidence that procedures are actually followed. The internal audit is the engine of that evidence.</p>

<h3>The Five Check Domains</h3>
<table>
<thead>
<tr><th>Domain</th><th>What to Check</th><th>Pass Looks Like</th></tr>
</thead>
<tbody>
<tr><td>Fill levels</td><td>Every container against the fill line</td><td>All below the line; no compression of contents</td></tr>
<tr><td>Colour-code compliance</td><td>Visual check at temporary closure: correct streams only</td><td>No toxin possibility in yellow; no medicinal items in orange</td></tr>
<tr><td>Container assembly</td><td>Lids locked, assembly dates and initials present</td><td>Every container traceable to assembly</td></tr>
<tr><td>Storage security</td><td>Sealed containers locked away from all client access</td><td>Named location, locked, keys held by clinical staff</td></tr>
<tr><td>Documentation</td><td>Consignment notes complete and retained; training records current</td><td>Any note retrievable in minutes; three-year archive intact</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>How to Look Without Unsealing</h3>
<p>Never open a temporary closure to inspect contents directly. Check streams visually through the aperture with the closure partially engaged during active use windows, or rely on observation during treatments. If contamination is suspected, photograph what is visible, quarantine the container, and involve your contractor — do not dig.</p>
</div>

<h3>The Audit Walk-Through</h3>
<p>A full audit takes fifteen minutes once practised:</p>
<ol>
<li>Enter each treatment room: check fill levels, closures engaged, assembly dates visible, stream poster displayed</li>
<li>Check trolleys and surfaces: no sharps resting anywhere</li>
<li>Visit storage: containers upright, locked, stock of spares adequate</li>
<li>Open the documentation file: latest consignment note, training record dates, near-miss log</li>
<li>Interview one team member informally: "Which stream does this go in?" with a real item from the week</li>
</ol>

<h3>Recording Findings</h3>
<p>Use a simple, repeatable format per audit:</p>
<ul>
<li>Date and auditor</li>
<li>Each domain: pass or finding</li>
<li>For findings: what was seen, immediate fix, root cause, and the action owner and deadline</li>
<li>Sign-off, and review of previous findings closed</li>
</ul>
<p>The sample audit checklist at the end of this module adapts directly to your practice — copy it, trim it to your room count and streams, and use it every month.</p>

<h3>Frequency</h3>
<ul>
<li><strong>Monthly</strong> for busy aesthetic clinics — the rhythm inspectors and insurers recognise</li>
<li><strong>More often</strong> during expansion, new treatment introductions, or after any incident or near-miss</li>
<li><strong>Light weekly version:</strong> fill levels and closures only, built into the Friday reset</li>
</ul>

<h3>Practical Exercise</h3>
<p>Run your first audit this week using the checklist below, even if everything passes. The baseline record is itself an asset — it starts your documented compliance trail and surfaces the small things before an inspector does.</p>

<h3>Sample Audit Checklist</h3>
<ul>
<li>[ ] All containers below fill line</li>
<li>[ ] Temporary closures engaged between appointments</li>
<li>[ ] Assembly dates and initials present on every container</li>
<li>[ ] No sharps resting on trolleys, trays, or couches</li>
<li>[ ] Stream quick-reference poster displayed at every disposal point</li>
<li>[ ] Purple container used exclusively for toxin-contact sharps</li>
<li>[ ] Yellow container free of any cytotoxic possibility</li>
<li>[ ] Storage location locked, upright, access-controlled</li>
<li>[ ] Latest consignment note complete and filed</li>
<li>[ ] Training records current for all staff</li>
<li>[ ] Near-miss log reviewed; previous actions closed</li>
</ul>'),

  ('Internal Sharps Audit: Monitoring, Documentation, and Continuous Improvement',
   'From Findings to Fixes', 15, 2,
'<h2>The Fix Loop</h2>
<p>An audit that produces findings without fixes is theatre. Every finding must close the loop: immediate fix, root cause, corrective action, owner, deadline, and verification at the next audit.</p>

<h3>Root Causes Behind Common Findings</h3>
<table>
<thead>
<tr><th>Finding</th><th>Usual Root Cause</th><th>System Fix</th></tr>
</thead>
<tbody>
<tr><td>Container above fill line</td><td>Collection interval mismatched to volume</td><td>Resize container or increase collection frequency</td></tr>
<tr><td>Needle on tray or trolley</td><td>Container too far from treatment position</td><td>Reposition container within arm''s reach; add wall bracket</td></tr>
<tr><td>Assembly date missing</td><td>No marker at the point of assembly</td><td>Permanent marker tethered to container stock; add to setup step</td></tr>
<tr><td>Temporary closure left open</td><td>No reset habit between clients</td><td>Add closure to the cross-client reset checklist</td></tr>
<tr><td>Stream confusion on a new product</td><td>Quick-reference not updated</td><td>Stream-check rule for every new product before first use</td></tr>
<tr><td>Consignment note gaps</td><td>Filing happens "later"</td><td>File each note the day of collection; five-minute rule</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Fix the System, Not the Person</h3>
<p>If the same finding recurs across different team members, the cause is almost never carelessness — it is the system inviting the error. A bin too far away will produce surface rests from every injector; moving the bin fixes it for everyone at once.</p>
</div>

<h3>Prioritising Findings</h3>
<p>Not all findings carry equal risk. Fix in this order:</p>
<ol>
<li><strong>Injury risk now:</strong> overfilled containers, sharps on surfaces, unlocked storage</li>
<li><strong>Contamination risk:</strong> stream misclassification, cytotoxic items in wrong stream</li>
<li><strong>Documentation risk:</strong> missing dates, unfilled notes, training gaps</li>
<li><strong>Optimisation:</strong> sizing, scheduling, and cost items</li>
</ol>

<h3>Feeding Audit Data Forward</h3>
<ul>
<li>Track findings by domain over the year — recurring fill-line issues point to scheduling; recurring stream issues point to training</li>
<li>Let audit data justify spend: a pattern of near-full containers is the business case for a collection-frequency change</li>
<li>Bring one audit theme to each team huddle — audit feeds the culture Module 8 built</li>
</ul>

<h3>The Improvement Record</h3>
<p>Keep a simple improvement log: date, finding, action, owner, verification date. Over a year this becomes your strongest inspection asset — it demonstrates not just compliance but <strong>managed, improving</strong> compliance, which is precisely what modern EHO inspection looks for.</p>

<h3>Practical Exercise</h3>
<p>Take your first audit''s findings and complete a full fix loop for each: immediate fix done, root cause written, action with owner and date. Book the verification into next month''s audit before you close the notebook.</p>'),

  ('Internal Sharps Audit: Monitoring, Documentation, and Continuous Improvement',
   'Common Audit Failures in Aesthetic Practices', 15, 3,
'<h2>The Failures We See Most</h2>
<p>Drawn from operational experience across aesthetic practices, these are the audit findings that recur most often — and each is entirely preventable:</p>

<h3>1. The Overfilled Purple Bin</h3>
<p>Botulinum toxin clinics generate volume spikes that standard collection schedules miss. The purple container reaches the fill line mid-clinic, and the improvised response — pressing down, "just one more needle" — creates exactly the injury risk the fill line exists to prevent. <strong>Fix:</strong> match purple container size to toxin-day volume; keep a spare purple container in stock.</p>

<h3>2. Preparation Sharps on the Tray</h3>
<p>Draw-up needles resting on the preparation tray between vial and injection. The needle has contacted the product — it is already a waste item and already a hazard. <strong>Fix:</strong> build disposal into the preparation workflow; the draw-up needle goes to the container the moment it leaves the vial.</p>

<h3>3. Missing Assembly Dates</h3>
<p>Containers in use with no date or initials recorded. Individually trivial; collectively it destroys the container lifecycle record an inspection expects. <strong>Fix:</strong> tether a permanent marker to the container stock and add dating to the assembly step.</p>

<h3>4. The Documentation Gap After a Quiet Quarter</h3>
<p>Low-volume quarters produce few collections, and filing lapses. The inspection request arrives in a busy month and the notes cannot be found. <strong>Fix:</strong> file each consignment note the day it arrives — five minutes, no exceptions.</p>

<h3>5. Stream Confusion After a New Product Launch</h3>
<p>A new skin booster or collagen stimulator arrives; nobody re-checks which stream its sharps belong in; the yellow bin quietly collects items that should be elsewhere — or the purple bin misses a toxin-adjacent sharp. <strong>Fix:</strong> the stream-check rule for new products (Module 2), enforced at the point of ordering.</p>

<h3>6. Storage That Drifted</h3>
<p>The locked cupboard became the unlocked cupboard when keys were inconvenient. Storage is only secure when it is secure every day. <strong>Fix:</strong> key control named to individuals; storage check in the weekly light audit.</p>

<div class="callout callout-info">
<h3>The Pattern</h3>
<p>Notice that every failure above is a <strong>system design</strong> failure, not a carelessness failure. The practices that pass audits are not more careful — they are arranged so the careful action is the easy action.</p>
</div>

<h3>Preparing for the EHO Specifically</h3>
<p>EHOs typically want to see: containers in use and in storage, your documentation file, training records, and your sharps policy. They may ask staff informal questions about streams and first aid. A practice that runs monthly audits, files promptly, and trains annually will find the inspection short and unremarkable — which is the goal.</p>

<h3>Practical Exercise</h3>
<p>Score your practice against the six failures above, honestly. Any that could describe your practice today go straight onto this month''s fix loop with owners and dates.</p>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You now have the audit system: domains, checklists, fix loops, and the failure patterns to pre-empt. Module 10 assembles everything into inspection readiness and long-term sustainability.</p>
</div>'),

  ('Inspection Readiness and Sustainable Sharps Practices',
   'The Pre-Inspection Checklist', 20, 1,
'<h2>Inspection Readiness Is a State, Not an Event</h2>
<p>A practice that runs the systems in Modules 1–9 is always inspection-ready. This module packages that state into a checklist you can run before any inspection — announced or not — and shows you how the inspection itself will feel when the groundwork is done.</p>

<h3>The Pre-Inspection Walk-Through</h3>
<h4>Treatment rooms</h4>
<ul>
<li>[ ] Correct containers present for the treatments performed, within arm''s reach</li>
<li>[ ] All below fill line; temporary closures engaged between appointments</li>
<li>[ ] Assembly dates and initials on every container</li>
<li>[ ] Stream quick-reference poster displayed at each disposal point</li>
<li>[ ] No sharps resting on any surface</li>
</ul>

<h4>Storage</h4>
<ul>
<li>[ ] Named, lockable location away from all client access — and locked right now</li>
<li>[ ] Containers upright; only a small number of sealed containers waiting</li>
<li>[ ] Keys held by named clinical staff</li>
</ul>

<h4>Documentation file</h4>
<ul>
<li>[ ] Sharps policy, current, acknowledged by all staff</li>
<li>[ ] Training records: everyone, dated, topics listed</li>
<li>[ ] Competency checks: annual, observed</li>
<li>[ ] Consignment notes: complete, chronological, three-year retention intact</li>
<li>[ ] Carrier registration evidence, verified this year</li>
<li>[ ] Accident book and near-miss log, with visible fix loops</li>
<li>[ ] Internal audit records: monthly, findings closed</li>
</ul>

<h4>The team</h4>
<ul>
<li>[ ] Every team member can state the needlestick first-aid sequence</li>
<li>[ ] Every team member can classify ten common sharps correctly</li>
<li>[ ] No recapping behaviour under observation</li>
</ul>

<div class="callout callout-info">
<h3>What the Inspector Sees</h3>
<p>An inspector forms a picture in the first five minutes: containers correct and closed, no sharps in sight on surfaces, a staff member who answers stream questions without hesitation, and documents produced promptly. Every item above feeds that picture. Practices with this groundwork routinely describe inspections as "ten minutes and a chat".</p>
</div>

<h3>Questions Inspectors Typically Ask</h3>
<ol>
<li>"Which bin does a Botox needle go in — and why?"</li>
<li>"Show me where sealed containers are stored."</li>
<li>"Who collects your waste, how often, and can I see a consignment note?"</li>
<li>"How do you train staff, and where are the records?"</li>
<li>"What happens if someone gets a needlestick injury here?"</li>
<li>"What do you do with the draw-up needles during preparation?"</li>
</ol>
<p>Rehearse clear, specific answers. "It goes in purple because botulinum toxin is cytotoxic under HTM 07-01" is a passing answer; "the purple one, I think" is not.</p>

<h3>During the Inspection</h3>
<ul>
<li>Answer questions directly; volunteer the document before it is asked for when relevant</li>
<li>If a finding is raised, note it, agree the fix on the spot where possible, and close it fast — inspectors respond well to immediate corrective action</li>
<li>Keep your improvement log handy: showing a managed, improving system is the strongest position there is</li>
</ul>'),

  ('Inspection Readiness and Sustainable Sharps Practices',
   'Sustainable Sharps: Reducing Volume and Cost', 15, 2,
'<h2>Compliance First, Then Efficiency</h2>
<p>Sharps containers must be incinerated or treated — the treatment route is fixed. Sustainability in sharps practice is therefore about <strong>right-sizing, contamination prevention, and volume reduction</strong>, not diversion. Done well, it also reduces cost.</p>

<h3>Right-Sizing Containers</h3>
<ul>
<li>Match container size to weekly volume so containers fill within your collection interval</li>
<li>Avoid oversized containers that pay to incinerate air-space</li>
<li>Review sizing after any treatment-menu change — new streams change volumes</li>
</ul>

<h3>Preventing Contamination Saves Twice</h3>
<p>Every misclassified item risks a rejected load — returned waste, re-classification costs, and repeat collections. The colour-code discipline in Module 2 is simultaneously your compliance measure and your cost-avoidance measure.</p>

<h3>Reducing Unnecessary Clinical Waste Volumes</h3>
<ul>
<li>Keep sharps out of general and offensive waste completely — every escape is both a safety event and a volume error</li>
<li>Do not place pharmaceutical vials or packaging inside sharps containers; they fill the container without being sharps and follow their own route</li>
<li>Review whether all items currently going incineration-route genuinely require it — with your contractor, not by guesswork</li>
</ul>

<h3>Collection Scheduling</h3>
<ul>
<li>Base frequency on a month of fill-rate data, not habit</li>
<li>Combine streams in one scheduled visit where your contractor supports it</li>
<li>Book surge collections ahead of known busy periods rather than paying emergency rates</li>
</ul>

<h3>Reusable Containers: An Option to Evaluate</h3>
<p>Reusable sharps containers to BS EN ISO 23907-2 are used in some healthcare settings and may be available from your contractor. They require exchange and reprocessing protocols. For most small aesthetic clinics, single-use containers remain simpler and more practical — but if your contractor offers a reusable service with proper protocols, evaluate it against your volume and sustainability goals.</p>

<div class="callout callout-warning">
<h3>Never Trade Safety for Savings</h3>
<p>The savings in this lesson come from data and design — sizing, scheduling, contamination prevention. They never come from delaying collections past the fill line, squeezing containers, or downgrading streams. Those "savings" convert directly into injury risk and compliance exposure.</p>
</div>

<h3>The Efficiency File</h3>
<p>Add a short efficiency section to your audit records: fill-rate data, collection frequency, sizing decisions, and contamination events. Over a year it shows the trend — and gives you the evidence base to adjust contracts confidently.</p>

<h3>Practical Exercise</h3>
<p>Pull last month''s fill-rate data. Compare container sizes and collection frequency against actual fill. One adjustment — size or frequency — usually pays for the review within a quarter.</p>'),

  ('Inspection Readiness and Sustainable Sharps Practices',
   'Communicating Your Practice and Final Assessment', 15, 3,
'<h2>Your Sharps System as a Trust Signal</h2>
<p>A practice that manages sharps impeccably has something worth saying — and clients, referrers, and licensing teams are listening.</p>

<h3>Telling Clients</h3>
<p>A simple statement in your clinic or on your website demonstrates professionalism and builds trust:</p>
<blockquote>"We use colour-coded sharps containers and licensed carriers to ensure safe disposal of all clinical waste, in line with HTM 07-01."</blockquote>
<p>Place it on your treatment information page, your consent-form back sheet, or your clinic''s standards display. For practices that have made measurable improvements — reduced collections, audited streams, trained teams — this becomes a marketing asset, not just a compliance statement.</p>

<h3>Telling Insurers and Licensing Teams</h3>
<ul>
<li>At renewal, offer your documentation file summary: policy, training, audits, consignment archive</li>
<li>For licensing applications and renewals, attach the same summary — proactive evidence shortens conversations</li>
<li>Where local authority special-treatment licensing applies, your sharps file answers the waste questions before they are asked</li>
</ul>

<h3>Telling Referrers and Collaborators</h3>
<p>Prescribers and partner clinics increasingly check the compliance posture of practices they work with. A one-page summary of your sharps system — streams, containers, training, audit rhythm — is a professional courtesy that also differentiates you.</p>

<h3>The Complete System, Reviewed</h3>
<p>Across ten modules you have built:</p>
<table>
<thead>
<tr><th>Module</th><th>What You Can Now Do</th></tr>
</thead>
<tbody>
<tr><td>1. Legal framework</td><td>State your duties as a waste producer and evidence them</td></tr>
<tr><td>2. Colour coding</td><td>Classify every aesthetic sharp into the correct stream</td></tr>
<tr><td>3. Containers</td><td>Select, assemble, label, and monitor compliant containers</td></tr>
<tr><td>4. Point of use</td><td>Eliminate recapping and handle every drop and spill scenario</td></tr>
<tr><td>5. Needlestick protocol</td><td>Respond, assess, document, and report injuries correctly</td></tr>
<tr><td>6. Pharmaceutical streams</td><td>Run purple, yellow, and orange streams in a busy clinic</td></tr>
<tr><td>7. Storage and documentation</td><td>Store securely and prove every transfer with retained notes</td></tr>
<tr><td>8. Team and culture</td><td>Train, check competency, and build a reporting culture</td></tr>
<tr><td>9. Internal audit</td><td>Monitor monthly and close every finding with a fix loop</td></tr>
<tr><td>10. Inspection readiness</td><td>Welcome inspection from a permanently ready state</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Final Assessment</h3>
<p>The final assessment is a scenario-based quiz testing your ability to apply the Sharps Regulations 2013, HTM 07-01 colour coding, and the needlestick protocol to real aesthetic practice situations. On successful completion, you receive your Certificate of Completion in Sharps Safety and Disposal for Aesthetic Practices — suitable for display in your clinic and for demonstrating compliance to EHOs, insurers, and local authority licensing teams.</p>
</div>

<div class="callout callout-info">
<h3>Course Complete</h3>
<p>You now hold a complete, practical system for sharps safety and disposal that meets UK regulatory standards — from legal foundations through daily practice to inspection readiness. Keep the file current, keep the audits monthly, and the inspection will take care of itself.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-aesthetic-practices'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

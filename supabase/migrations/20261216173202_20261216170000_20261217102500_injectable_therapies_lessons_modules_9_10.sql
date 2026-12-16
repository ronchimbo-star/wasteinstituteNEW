/*
# Populate lessons for Injectable Therapies course modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "Safe Waste Protocols for Injectable Therapies" course, matching the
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
  ('Internal Audit: Monitoring Injectable Waste Compliance',
   'What to Check: The Five Audit Domains', 20, 1,
'<h2>Compliance Is a Process, Not an Event</h2>
<p>An audit is a scheduled look at your own system with the same eyes an inspector would use. Environmental Health Officers increasingly expect injectable clinics to demonstrate not just compliance but <strong>documented</strong> compliance — audit trails, training records, and evidence that procedures are actually followed. Your internal audit produces exactly that evidence.</p>

<h3>The Five Audit Domains</h3>
<table>
<thead>
<tr><th>Domain</th><th>What You Check</th><th>What Good Looks Like</th></tr>
</thead>
<tbody>
<tr><td>Stream separation</td><td>Visible contents of purple and yellow containers</td><td>No toxin items in yellow; no filler items in purple; no vials or gloves in sharps containers</td></tr>
<tr><td>Fill levels</td><td>Every container against its fill line</td><td>Nothing above the line; containers replaced at the line</td></tr>
<tr><td>Labelling and dating</td><td>Assembly dates, clinic name, temporary closures</td><td>Every container labelled, dated at assembly, closed between appointments</td></tr>
<tr><td>Storage security</td><td>The locked area holding sealed containers</td><td>Locked, staff-only access, upright containers, clean, hand hygiene station</td></tr>
<tr><td>Documentation</td><td>Register: consignment notes + consignee returns</td><td>Complete, chronological, three years retained, retrievable in five minutes</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Audit Cadence</h3>
<p>Monthly checks are recommended for busy injectable clinics — with more frequent checks while the practice is expanding, adding rooms, or introducing new products. A new system should be audited weekly for its first month.</p>
</div>

<h3>Method: Eyes and Evidence</h3>
<p>Walk the audit physically. Open the locked store; look at the containers at eye level; pull the last three consignment notes and their returns. An audit conducted at the desk from memory is not an audit — the failures you are looking for are physical and visible.</p>

<h3>Scoring Without Blame</h3>
<p>Score each domain simply: pass, minor finding, or major finding. A <strong>minor finding</strong> is a one-off (a single unlabelled container). A <strong>major finding</strong> is a pattern (toxin items in the yellow bin twice) or anything touching the cytotoxic boundary. Majors trigger a corrective action plan; minors trigger a same-day fix.</p>

<h3>Who Audits</h3>
<ul>
<li>The clinic lead audits monthly in a small clinic</li>
<li>In larger clinics, rotate auditors — fresh eyes catch drift that familiar eyes miss</li>
<li>Never let a person audit the work they alone perform; pair up</li>
</ul>

<h3>Practical Exercise</h3>
<p>Run your first audit this week using the five domains above. Write down every finding, however small — the value of a first audit is the baseline it establishes for every audit after it.</p>'),

  ('Internal Audit: Monitoring Injectable Waste Compliance',
   'The Injectable Waste Audit Checklist and Findings Log', 15, 2,
'<h2>Your Monthly Checklist</h2>
<p>Adapt this to your clinic, print it, and file each completed copy — completed checklists are themselves compliance evidence.</p>

<h3>Section 1: Treatment Rooms</h3>
<ol>
<li>Purple and yellow containers present in every injectable room</li>
<li>Fixed positions unchanged since last audit</li>
<li>Fill lines respected — nothing above the line</li>
<li>Labels and assembly dates present and legible</li>
<li>Temporary closures engaged between appointments</li>
<li>Decision poster and item-by-item table current at each disposal point</li>
<li>Visible contents match the streams (spot-check at eye level)</li>
</ol>

<h3>Section 2: Storage</h3>
<ol>
<li>Sealed containers in a locked, staff-only area</li>
<li>Nothing accessible to patients or visitors</li>
<li>Containers upright, bags no more than two-thirds full and labelled</li>
<li>Area clean; spill kit present and in date</li>
<li>Hand hygiene station available</li>
</ol>

<h3>Section 3: Documentation</h3>
<ol>
<li>Last three consignment notes retrievable within five minutes</li>
<li>Each note has a matching consignee return</li>
<li>Full written descriptions and EWC codes present on notes</li>
<li>Register retained three years; retention dates diarised</li>
<li>Carrier registration verified and the verification dated</li>
</ol>

<h3>Section 4: People and Incidents</h3>
<ol>
<li>Training records current for every role, including reception and cleaning</li>
<li>Drills and refreshers running to calendar</li>
<li>Incident log reviewed: any open corrective actions closed?</li>
<li>Any contractor rejections this month? Cause and resolution recorded?</li>
</ol>

<div class="callout callout-warning">
<h3>The Findings Log</h3>
<p>Every finding gets a line: date, domain, what was found, who found it, corrective action, owner, and a close-by date. An audit without a findings log is a walk with a clipboard. The log is what turns findings into improvement — and it is the document an inspector is most impressed to see, because it proves your system self-corrects.</p>
</div>

<h3>Feeding Findings Into Improvement</h3>
<ul>
<li><strong>Repeat minors:</strong> escalate — a repeated minor is a system issue wearing a minor''s clothes</li>
<li><strong>Training gaps:</strong> findings that cluster on one person or shift route to targeted retraining, not blanket re-training</li>
<li><strong>Equipment gaps:</strong> findings like "no wall bracket in room 2" become purchase requests with dates</li>
<li><strong>Trends:</strong> chart majors and minors over six months; a rising line means the system, not the people, needs work</li>
</ul>

<h3>Practical Exercise</h3>
<p>Create your findings log as a simple table today and enter your first audit''s findings. Assign an owner and a close-by date to each — unsigned findings never close.</p>'),

  ('Internal Audit: Monitoring Injectable Waste Compliance',
   'The Mock Inspection: Common Failures and How to Beat Them', 15, 3,
'<h2>Rehearse the Real Thing</h2>
<p>The best preparation for an EHO inspection is a mock inspection you conduct on yourself, harsher than the real one. Walk your clinic as an inspector would: entering through the front door, following the waste from treatment room to store to paperwork.</p>

<h3>The Inspector''s Walk</h3>
<ol>
<li><strong>Treatment room:</strong> container colours correct and separated? Fill lines respected? Decision poster current? Anything questionable visible in any container?</li>
<li><strong>Ask a practitioner:</strong> "Where does a Botox needle go, and why?" — a confident, immediate answer is worth ten policies</li>
<li><strong>Storage:</strong> locked? Clean? Labelled? Accessible to patients at any point?</li>
<li><strong>Documentation request:</strong> "Show me your last three consignment notes and the returns." Five-minute test.</li>
<li><strong>Training records:</strong> every role covered? Dated? Refreshers evident?</li>
</ol>

<h3>The Most Common Failures in Injectable Clinics</h3>
<table>
<thead>
<tr><th>Failure</th><th>Root Cause</th><th>Fix</th></tr>
</thead>
<tbody>
<tr><td>Incomplete register — notes without consignee returns</td><td>Returns never chased</td><td>Tick off returns on arrival; chase at 2 weeks</td></tr>
<tr><td>Toxin items in the yellow stream</td><td>Room setup or sequencing, not knowledge</td><td>Fixed positions, disposal-at-use rule, drills</td></tr>
<tr><td>Unlabelled or undated containers</td><td>Label-at-assembly step skipped</td><td>Assembly checklist including label and date</td></tr>
<tr><td>Training records missing non-injector roles</td><td>"Waste is the injectors'' job" assumption</td><td>Train all roles; audit the records for coverage</td></tr>
<tr><td>Storage not secure or clean</td><td>No named owner for the store</td><td>Assign ownership; daily check; audit monthly</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Documentation Gap</h3>
<p>Across hundreds of clinic visits, the most common failure is not visible mishandling — it is missing or incomplete documentation. Practices that handle waste correctly every day still fail because they cannot prove it on paper. Your register, training records, and findings log are the proof.</p>
</div>

<h3>Scoring Your Mock</h3>
<p>Score each step pass/fail. Every fail becomes a logged finding with an owner and date — the mock inspection feeds the same findings log as your monthly audit. Repeat the mock quarterly; your scores should flatline at pass.</p>

<h3>Practical Exercise</h3>
<p>Book 30 minutes this week and run the walk above — ideally with a colleague from outside the clinic whose fresh eyes find what yours skip. Record every finding.</p>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You now operate a complete monitoring system: monthly audits across five domains, a findings log that closes loops, and a quarterly mock inspection. Module 10 finishes the course — inspection readiness as a permanent state, and sustainable practice that saves money.</p>
</div>'),

  ('Inspection Readiness and Sustainable Injectable Waste Practices',
   'Living in a State of Readiness', 20, 1,
'<h2>Ready Is a State, Not a Sprint</h2>
<p>Clinics that scramble before inspections have a system problem, not a timing problem. The goal of this course is that any inspector could arrive tomorrow and the answer would be: nothing to prepare — the file is current, the rooms are correct, the team is trained. This lesson makes that state permanent.</p>

<h3>The Pre-Inspection Baseline (Which Is Also the Daily Standard)</h3>
<ol>
<li>Rooms: purple/yellow pairs present, fixed, correctly filled, labelled, dated</li>
<li>Disposal points: item-by-item tables current; decision cards visible</li>
<li>Storage: locked, clean, labelled, staff-only, hand hygiene station</li>
<li>Register: complete with consignee returns, three years retained, five-minute retrieval</li>
<li>Training: all roles current, refreshers calendared, records filed</li>
<li>Audits: monthly checks and quarterly mocks on the findings log, loops closed</li>
<li>Contractor: registration verified and dated; contract file complete</li>
</ol>

<h3>What Inspectors Typically Ask About Injectable Waste</h3>
<ul>
<li>"Which waste streams do you produce and how do you segregate them?" — answer from your item-by-item table, out loud, confidently</li>
<li>"Where does botulinum toxin waste go?" — purple stream, incineration, and why</li>
<li>"Show me your consignment notes." — produced in minutes, complete with returns</li>
<li>"Who trained your staff and when?" — records produced, every role covered</li>
<li>"What happens if something goes in the wrong bin?" — incident process, contractor notification, retraining</li>
</ul>

<div class="callout callout-info">
<h3>Answer From Evidence, Not Memory</h3>
<p>The strongest answers show a document: "Here is our item-by-item table", "Here is the register entry for that collection", "Here is the training record for that staff member". Confidence backed by paper is what inspectors write down.</p>
</div>

<h3>When an Inspector Finds Something</h3>
<ul>
<li>Thank them for the finding; do not argue or explain it away</li>
<li>Write it into your findings log in front of them if appropriate — it demonstrates your system works</li>
<li>Correct it promptly and record the correction; most findings never escalate when the response is visible and documented</li>
<li>Feed the finding into training and the next audit — closing the loop is the difference between advice and enforcement</li>
</ul>

<h3>Practical Exercise</h3>
<p>Score your clinic against the seven-point baseline above today. Anything below pass gets an owner and a date on the findings log. That is your readiness plan — and after this module, it should converge to zero and stay there.</p>'),

  ('Inspection Readiness and Sustainable Injectable Waste Practices',
   'Sustainable Practice: Less Waste, Lower Cost, Same Compliance', 15, 2,
'<h2>Compliance and Sustainability Are Not Rivals</h2>
<p>Once segregation is right, the next frontier is producing less waste and spending less managing it — without compromising a single rule. The NHS Clinical Waste Strategy encourages sustainable procurement and application of the waste hierarchy: reduce at source, reuse where possible, recycle where appropriate. Private aesthetic clinics can apply the same thinking.</p>

<h3>Reduce at Source</h3>
<ul>
<li><strong>Inventory management:</strong> the shortest-dated-first discipline from Module 4 directly reduces expired-product disposal — every expired vial is paid-for waste twice</li>
<li><strong>Order against demand:</strong> match stock to real treatment volume; promotional bulk buys become purple- and yellow-stream disposal costs</li>
<li><strong>Right-size containers:</strong> containers matched to actual volume avoid paying to incinerate half-empty bins and avoid overfill risk</li>
<li><strong>Packaging awareness:</strong> keep outer packaging clean and in general waste — every wrapper kept out of the clinical stream saves incineration cost</li>
</ul>

<h3>Reuse Where the Rules Allow</h3>
<p>Reusable sharps containers exist (manufactured to BS EN ISO 23907-2) and are used in some healthcare settings. Whether they suit your clinic depends on your contractor''s offering and your workflow. Evaluate honestly: for most small injectable clinics, single-use containers remain simpler — but ask your contractor, and ensure any reusable system meets the standards for cytotoxic and medicinal waste.</p>

<h3>The Cost Map</h3>
<table>
<thead>
<tr><th>Cost Driver</th><th>Sustainable Fix</th></tr>
</thead>
<tbody>
<tr><td>Rejected collections and re-classification</td><td>Segregation discipline — Modules 2, 3 and 7</td></tr>
<tr><td>Expired stock disposal</td><td>Weekly pharmaceutical review and shortest-dated-first</td></tr>
<tr><td>Over-frequent or under-frequent collections</td><td>Six-monthly volume review with your contractor</td></tr>
<tr><td>Clinical waste carrying clean packaging</td><td>General-waste discipline at the disposal point</td></tr>
<tr><td>Half-empty large containers collected</td><td>Container right-sizing per room volume</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Boundary</h3>
<p>Never economise on compliance. Cytotoxic waste is incinerated because it must be; medicinal sharps follow the yellow stream because they must. Sustainability savings come from <strong>volume, timing, and clean general waste</strong> — never from re-routing regulated waste.</p>
</div>

<h3>Practical Exercise</h3>
<p>Calculate your current monthly waste spend and split it by driver: collections, containers, rejections, expired-stock disposal. Circle the single largest driver and write one action from the table above against it. Sustainability, like compliance, improves one decision at a time.</p>'),

  ('Inspection Readiness and Sustainable Injectable Waste Practices',
   'Communicating Your Standards and Course Wrap-Up', 15, 3,
'<h2>Compliance as a Trust Signal</h2>
<p>By this point your waste system is correct, documented, and audited. The final step costs nothing and returns reputation: telling clients what you do.</p>

<h3>Ways to Communicate</h3>
<ul>
<li>A short line on your website: "We segregate cytotoxic and medicinal waste into colour-coded containers and use licensed carriers for incineration"</li>
<li>A framed certificate and a poster in the clinic visible to clients</li>
<li>A sentence in your consultation script for the growing number of clients who ask about safety and sustainability</li>
<li>Sharing improvements internally and externally when they are real — audited systems make credible claims</li>
</ul>

<h3>Claims That Hold</h3>
<p>Only communicate what you can evidence. "We follow HTM 07-01 colour coding and retain full consignment documentation" is defensible because you can show it. Vague green claims are worse than silence — they invite the scrutiny you cannot satisfy.</p>

<div class="callout callout-info">
<h3>Your Complete Injectable Waste System</h3>
<p>Ten modules, one system:</p>
<ol>
<li><strong>Legal foundation:</strong> waste producer status, Duty of Care, cytotoxic/medicinal distinction</li>
<li><strong>Purple stream:</strong> every Botox item mapped and routed</li>
<li><strong>Yellow stream:</strong> fillers, boosters, cannulas — classified and hosted correctly</li>
<li><strong>Product waste:</strong> unused, expired, and partially used stock sealed, labelled, recorded</li>
<li><strong>Rooms:</strong> compliant containers, fixed positions, point-of-use disposal, no recapping</li>
<li><strong>Downstream:</strong> secure storage, consignment notes, the three-year register, a good contractor</li>
<li><strong>Streams defended:</strong> item-by-item routing, most-hazardous-component rule, drills</li>
<li><strong>People:</strong> trained roles, competency ladder, leadership by example</li>
<li><strong>Monitoring:</strong> monthly audits, findings log, mock inspections</li>
<li><strong>Beyond compliance:</strong> readiness as a state, sustainable cost reduction, client-facing trust</li>
</ol>
</div>

<h3>Your 30-Day Action Plan</h3>
<ol>
<li>Week 1: complete the product-and-stream list; fix any room setup gaps; label and date every container</li>
<li>Week 2: run the first monthly audit; open the findings log; verify carrier registration and record it</li>
<li>Week 3: train every role including reception and cleaning; book the drill calendar</li>
<li>Week 4: run the mock inspection; chase any missing consignee returns; publish your client-facing statement</li>
</ol>

<h3>Final Assessment Preparation</h3>
<p>The final assessment is scenario-based: classification decisions under time pressure, container and storage rules, documentation requirements, and incident response. If you can pass the drills in Modules 7 and 9, you are ready.</p>

<div class="callout callout-info">
<h3>Module 10 Complete — Course Complete</h3>
<p>You have built a complete, documented, sustainable injectable waste system: every stream classified, every room compliant, every person trained, every document retrievable. Complete the final assessment to earn your Certificate of Completion in Safe Waste Protocols for Injectable Therapies.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'safe-waste-protocols-injectable-therapies'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

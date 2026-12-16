/*
# Populate lessons for Injectable Therapies course modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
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
  ('Medicinal Waste: Dermal Fillers, Skin Boosters, and the Yellow-Lidded Stream',
   'The Yellow Stream: What Belongs and What Does Not', 20, 1,
'<h2>Defining the Yellow Stream</h2>
<p>Yellow-lidded sharps containers are for waste contaminated with medicinal products that are <strong>not cytotoxic or cytostatic</strong>. In injectable aesthetic practice, that means the majority of your product range: dermal fillers, collagen stimulators, skin boosters, and every needle or syringe that has contacted them. The yellow stream is destined for incineration at a suitably permitted facility.</p>

<div class="callout callout-info">
<h3>The Defining Question</h3>
<p>Did the item contact a pharmaceutical product other than botulinum toxin? Filler residue, booster residue, saline used as a filler diluent — all yellow. The container colour follows the pharmaceutical exposure, not the device or the room.</p>
</div>

<h3>The Full Yellow-Stream Inventory</h3>
<table>
<thead>
<tr><th>Item</th><th>Why It Is Yellow</th></tr>
</thead>
<tbody>
<tr><td>Used filler syringe</td><td>Pharmaceutical residue inside the barrel</td></tr>
<tr><td>Filler injection needle</td><td>Direct product contact</td></tr>
<tr><td>Cannula used for filler</td><td>Cannulas are sharps and contact the product directly</td></tr>
<tr><td>Skin booster needles and syringes</td><td>Medicinal product contact</td></tr>
<tr><td>Collagen stimulator syringes</td><td>Medicinal product contact</td></tr>
<tr><td>Saline draw-up needle (filler dilution)</td><td>Pharmaceutical diluent contact</td></tr>
<tr><td>Partially used syringes from a session</td><td>Residual medicine — never returned to stock</td></tr>
</tbody>
</table>

<h3>The Filler Needle Versus the Phlebotomy Needle</h3>
<p>This is the distinction that causes the most contamination events in aesthetic clinics:</p>
<ul>
<li>A <strong>filler needle</strong> has contacted a medicinal product — yellow stream, without exception</li>
<li>A <strong>phlebotomy needle</strong> used purely for a blood draw, with no medicine contact, may belong in the <strong>orange-lidded</strong> stream</li>
<li>But check your actual protocol: most PRP and blood-draw kits use <strong>additive tubes</strong> (anticoagulants, separating gels, activating agents). A needle that entered an additive tube contacted a chemical — which returns it to the yellow stream</li>
</ul>
<p>When your treatment menu includes both fillers and blood draws, this distinction must be explicit in your training, your posters, and your room setup. An orange container that keeps receiving yellow items is a symptom of unclear rules, not careless staff.</p>

<div class="callout callout-warning">
<h3>Cannulas Are Sharps</h3>
<p>The belief that cannulas are "not really sharps" persists and it is dangerous. A blunt-tip cannula is fully capable of causing percutaneous injury, and it carries the same pharmaceutical residue as a needle. Every cannula goes into the yellow-lidded container at the point of use.</p>
</div>

<h3>Before, During, and After the Appointment</h3>
<p>The yellow stream spans the whole treatment lifecycle. Before treatment, preparation materials that contact product (opened diluent ampoules, mixed products) are medicinal waste. During treatment, needles, syringes, cannulas, and contaminated gloves arise. After treatment, unused product, expired stock, and partially used syringes join the stream — Module 4 covers those in depth.</p>

<h3>Practical Exercise</h3>
<p>List every product on your menu. Mark each one yellow (medicinal), purple (cytotoxic), or "check with contractor". For every yellow product, confirm which specific container in your room receives its needles, syringes, and cannulas. Gaps in that mapping are your first fixes.</p>'),

  ('Medicinal Waste: Dermal Fillers, Skin Boosters, and the Yellow-Lidded Stream',
   'Scenario Drills: Classifying Real Yellow-Stream Items', 15, 2,
'<h2>Practice Under Pressure</h2>
<p>Classification is easy on paper and harder mid-appointment. This lesson runs through the scenarios that actually occur in busy clinics, so the correct answer is already formed before you need it.</p>

<h3>Worked Scenarios</h3>

<h4>A filler syringe with product left in it at the end of a session</h4>
<p>The residual product makes it medicinal waste. It goes straight into the yellow-lidded sharps container at the point of use. <strong>Never</strong> set it aside "to finish later" — partially used syringes left on trolleys are a contamination and injury risk.</p>

<h4>A cannula used for a filler revision</h4>
<p>Cannula = sharp + product contact = yellow container. Same rule as a needle, no exceptions.</p>

<h4>A needle used to draw up saline for a skin booster</h4>
<p>The needle contacted a pharmaceutical diluent. Yellow container.</p>

<h4>A PRP blood draw needle</h4>
<p>Depends entirely on the tube. Plain, additive-free tube: genuinely no medicine contact — orange stream (if your contractor supplies orange containers). Any additive tube — anticoagulant, gel, activating agent: chemical contact — yellow stream. Most kits use additive tubes. Check yours and write the answer into your policy.</p>

<h4>An empty filler syringe barrel with the plunger removed</h4>
<p>Pharmaceutical residue remains. Yellow container — the barrel is still a contaminated sharp-adjacent item; if in doubt, yellow is always the safe default for product-contacted plastic.</p>

<h4>Swabs used to wipe excess filler from the skin</h4>
<p>Medicinal product contact plus possible blood. Not a sharp — but not general waste either. Follow your contractor''s guidance for medicinal soft waste; never place product-contaminated swabs in the black bag.</p>

<div class="callout callout-warning">
<h3>When Genuinely Unsure</h3>
<p>The safe default for any product-contacted item you cannot classify confidently is the <strong>yellow stream</strong> — unless botulinum toxin was involved, in which case purple. Never place an uncertain pharmaceutical item in orange or general waste. Photograph the item, note the treatment, and confirm with your waste contractor before your next collection.</p>
</div>

<h3>The Team Decision Card</h3>
<p>Print this sequence at the disposal point:</p>
<ol>
<li><strong>Sharp?</strong> Needle, cannula, syringe with needle — sharps container, never a bag</li>
<li><strong>Toxin contact?</strong> Purple</li>
<li><strong>Other medicine or diluent contact?</strong> Yellow</li>
<li><strong>Blood only, no product?</strong> Orange (phlebotomy, plain tubes)</li>
<li><strong>Unsure?</strong> Yellow — and raise it at the next huddle</li>
</ol>

<h3>Building Accuracy Into the Routine</h3>
<ul>
<li>Run a weekly "three-item quiz": pick three items from the week''s treatments and ask a team member to classify each</li>
<li>Update the decision card whenever a new product, kit, or tube type enters the menu</li>
<li>Keep the purple and yellow bins in fixed positions — classification errors rise when container locations move between appointments</li>
</ul>'),

  ('Medicinal Waste: Dermal Fillers, Skin Boosters, and the Yellow-Lidded Stream',
   'Room Setup for the Yellow Stream: One Room, Two Streams', 15, 3,
'<h2>The Two-Container Standard</h2>
<p>Every room that hosts injectable treatments needs the pair: purple-lidded for toxin, yellow-lidded for everything else medicinal. A room with only one container guarantees contamination — the practitioner uses whichever bin exists.</p>

<h3>Positioning the Yellow Container</h3>
<ul>
<li><strong>Arm''s reach</strong> of the treatment couch, on the trolley or a wall bracket</li>
<li><strong>Side by side</strong> with the purple container, clearly separated — consistent positions build the muscle memory that prevents cross-classification</li>
<li><strong>Lid colour visible</strong> — no labels or stickers obscuring the yellow</li>
<li><strong>Temporary closure engaged</strong> between appointments</li>
<li>Never on the floor; never in a drawer that opens during treatment</li>
</ul>

<h3>Choosing the Right Size</h3>
<table>
<thead>
<tr><th>Practice Profile</th><th>Recommended Yellow Size</th><th>Rationale</th></tr>
</thead>
<tbody>
<tr><td>Low-volume, filler occasionally</td><td>1–2 litre</td><td>Compact; fills within its safe use window</td></tr>
<tr><td>Regular filler and booster menu</td><td>3–5 litre</td><td>The workhorse size for most treatment rooms</td></tr>
<tr><td>High-volume clinic, multiple rooms</td><td>3–5 litre per room</td><td>Per-room disposal eliminates cross-room carrying</td></tr>
</tbody>
</table>
<p>Avoid oversized containers: they sit half-full for weeks, which means expired containers, wasted disposal capacity, and a temptation to overfill.</p>

<div class="callout callout-info">
<h3>Assembly and Dating</h3>
<p>Every container is assembled per the manufacturer''s instructions, labelled, and signed/dated at assembly. An undated container is a documentation gap an inspector can spot in seconds — and it makes fill-line tracking impossible.</p>
</div>

<h3>The Daily Yellow-Stream Checklist</h3>
<ol>
<li>Yellow container present, correctly positioned, within arm''s reach</li>
<li>Purple partner present beside it — no room hosts injectables with one bin</li>
<li>Fill line checked; container replaced at the line, not above it</li>
<li>Every filler, booster, and cannula went in at the point of use</li>
<li>No pharmaceutical items found in orange or general waste during your end-of-day glance</li>
<li>Any misclassification logged as an incident and addressed at the next huddle</li>
</ol>

<h3>Common Setup Failures</h3>
<ul>
<li>One shared yellow bin in the corridor "for the whole clinic" — guarantees recapping and cross-room carrying</li>
<li>Yellow bin tucked behind the practitioner — out of sight becomes out of habit</li>
<li>Orange container added "just in case" without a written rule for what goes in it — becomes a general dumping bin</li>
<li>Containers swapped between rooms mid-week — muscle memory breaks, errors follow</li>
</ul>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now define, classify, and physically host the yellow stream correctly, alongside its purple partner. Module 4 tackles the waste most clinics overlook entirely: unused, expired, and partially used product.</p>
</div>'),

  ('Unused, Expired, and Partially Used Product: Managing Pharmaceutical Waste',
   'Unused and Expired Product: Botox and Filler Stock', 20, 1,
'<h2>The Stream Nobody Plans For</h2>
<p>Sharps get containers, bags get colour codes — but the vial in the fridge that passed its reconstitution window gets forgotten. Unused and expired pharmaceutical product is a regulated waste stream of its own, and it is where many otherwise-compliant clinics quietly fail.</p>

<h3>Unused and Expired Botulinum Toxin</h3>
<p>Once a vial is reconstituted, it has a limited shelf life — the product monograph defines the window, and your own SOP should state it in hours, not guesses. When reconstituted toxin is not used within that window:</p>
<ol>
<li>Do not pour it away, flush it, or place it in any bag</li>
<li>The remaining product is <strong>cytotoxic waste</strong></li>
<li>Dispose of the vial and its contents through the purple stream route, as directed by your contractor — typically sealed within the appropriate container for incineration</li>
<li>Record the disposal: product, batch, quantity, date, and reason (expired shelf life)</li>
</ol>

<h3>Expired Filler and Booster Stock</h3>
<p>Unopened but out-of-date filler syringes are medicinal waste and require yellow-stream disposal — incineration, not returns bins and not general waste. Partially used syringes from a treatment session follow the same rule: residual product makes them medicinal waste, and they must never be returned to stock or saved "for touch-ups".</p>

<div class="callout callout-warning">
<h3>Never Downgrade Product Waste</h3>
<p>Expired cytotoxic product in the yellow stream — or any medicinal product in general waste — contaminates the receiving stream and breaches your Duty of Care. When in doubt, classify <strong>upward</strong>: the more hazardous stream is always the safe default.</p>
</div>

<h3>The Blue Stream: When It Applies</h3>
<p>Blue-lidded containers are for waste medicines <strong>excluding</strong> cytotoxic and cytostatic products. In hospital pharmacy this stream is routine; in aesthetic practice it is occasional. It may apply where your contractor directs non-sharp medicinal waste (for example, unused non-cytotoxic medicines or their packaging with residue) into a dedicated blue-lidded route rather than the sharps container. Practical guidance:</p>
<ul>
<li>Ask your waste contractor explicitly: "Where do you want unused non-cytotoxic medicines and medicinal soft waste?"</li>
<li>Write the answer into your waste policy with the container colour they specify</li>
<li>If your clinic produces only sharps-contaminated medicinal waste, the yellow stream may cover you — but confirm, do not assume</li>
</ul>

<h3>Inventory Discipline Prevents the Problem</h3>
<ul>
<li>Track batch numbers and expiry dates; use shortest-dated stock first</li>
<li>Label reconstituted vials with the date and time of reconstitution</li>
<li>Set a reminder before each reconstitution window closes</li>
<li>Order against real demand — expired stock is paid-for waste twice over: once at purchase, once at incineration</li>
</ul>

<h3>Practical Exercise</h3>
<p>Open your product storage now. Identify anything expired, anything reconstituted past its window, and any partially used syringes held over from previous sessions. Dispose of each through its correct stream this week and record the disposals.</p>'),

  ('Unused, Expired, and Partially Used Product: Managing Pharmaceutical Waste',
   'Sealing, Labelling, and Recording Pharmaceutical Disposal', 15, 2,
'<h2>The Three Steps for Every Product Disposal</h2>
<p>Whether it is a reconstituted Botox vial or an expired filler syringe, pharmaceutical waste disposal follows the same three steps: <strong>seal, label, record</strong>.</p>

<h3>Step 1: Seal</h3>
<ul>
<li>Sharps (needles, syringes with needles): into the correct colour-lidded sharps container at the point of decision — purple for toxin, yellow for other medicinal</li>
<li>Non-sharp product items: into the route your contractor specifies, sealed and intact — never decanted, never rinsed</li>
<li>Containers closed with the temporary closure immediately after the item goes in</li>
</ul>

<h3>Step 2: Label</h3>
<ul>
<li>Every sealed container labelled with your <strong>clinic name</strong> and the <strong>date of sealing</strong></li>
<li>Hazardous waste bags and containers carry the appropriate identification and danger symbols per your contractor''s specification</li>
<li>Labels written at the moment of sealing — "I''ll label it before collection" is how unlabelled waste reaches an inspection</li>
</ul>

<h3>Step 3: Record</h3>
<p>Hazardous waste consignment notes must include a <strong>full written description of the waste</strong>: the correct EWC code, the segregation method, and the quantities. For a typical injectable clinic, the descriptions you will encounter include the healthcare waste EWC codes (18 01 xx series) for waste arising from medical and cosmetic treatments — your contractor will confirm the exact codes they expect on your notes.</p>

<table>
<thead>
<tr><th>Record Element</th><th>What It Looks Like</th><th>Retention</th></tr>
</thead>
<tbody>
<tr><td>Consignment note</td><td>Full written description, EWC code, quantity, premises details</td><td>3 years at the producing premises</td></tr>
<tr><td>Consignee return</td><td>Confirms the waste reached its permitted destination</td><td>Filed with the matching note; part of your register</td></tr>
<tr><td>Internal disposal log</td><td>Product, batch, quantity, reason (expired/expired-after-reconstitution), stream</td><td>Your policy; supports audits and stock control</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Register Rule</h3>
<p>You must keep your hazardous waste records — the register — for <strong>three years</strong> at the premises that produced or stored the waste. The register includes consignment notes <em>and</em> consignee returns. A note without its consignee return is an incomplete register.</p>
</div>

<h3>A Template Internal Disposal Log</h3>
<ol>
<li>Date and time of disposal</li>
<li>Product name, batch number, and expiry</li>
<li>Quantity disposed (vials, syringes, ml)</li>
<li>Reason: expired / past reconstitution window / session remainder</li>
<li>Stream and container used (purple, yellow, contractor-directed)</li>
<li>Who performed and who witnessed the disposal</li>
<li>Consignment note reference once collected</li>
</ol>

<h3>Practical Exercise</h3>
<p>Build the log above as a simple spreadsheet or paper sheet. Backfill it with your last three pharmaceutical disposals if you can reconstruct them — and if you cannot, that gap is exactly why the log exists. Start it today.</p>'),

  ('Unused, Expired, and Partially Used Product: Managing Pharmaceutical Waste',
   'Stock Control Drills and the End-of-Week Pharmaceutical Review', 15, 3,
'<h2>Prevention Beats Disposal</h2>
<p>The cheapest pharmaceutical waste to manage is the waste you never create. This lesson turns stock discipline into a routine, so expired product never reaches the point of being a disposal problem.</p>

<h3>The End-of-Week Pharmaceutical Review</h3>
<p>Fifteen minutes, same day each week, same person:</p>
<ol>
<li><strong>Check dates:</strong> pull every product with an expiry inside the next 8 weeks to the front; flag anything already expired for disposal this week</li>
<li><strong>Check reconstitutions:</strong> no vial held beyond its window — anything past it is disposed through the purple route and logged</li>
<li><strong>Check session remainders:</strong> no partially used syringes in storage — any found are disposed as medicinal waste and the session-record reviewed</li>
<li><strong>Check the log:</strong> every disposal this week is recorded with batch, quantity, reason, and stream</li>
<li><strong>Sign it off:</strong> the reviewer signs; the record becomes part of your audit trail</li>
</ol>

<div class="callout callout-info">
<h3>Why Inspectors Like This Routine</h3>
<p>An EHO asking "how do you manage expired medicines?" hears a far better answer from a signed weekly review log than from "we keep an eye on it". The routine itself is evidence of documented compliance.</p>
</div>

<h3>Drill: The Expired Botox Vial</h3>
<p>Run this as a team walkthrough until it is automatic:</p>
<ol>
<li>Identify: vial reconstituted at 10:00 yesterday, window closed</li>
<li>Handle: gloves on; vial intact — never opened, never poured</li>
<li>Dispose: purple-stream route per contractor direction</li>
<li>Label: container labelled with clinic name and date at sealing</li>
<li>Record: log entry with batch, quantity, reason, witness</li>
</ol>

<h3>Drill: The Found Half-Syringe</h3>
<ul>
<li>A partially used filler syringe is discovered in the treatment-room drawer</li>
<li>It cannot re-enter stock — residual product makes it medicinal waste</li>
<li>It goes into the yellow-lidded container at the point of decision</li>
<li>The incident is noted: how did a used syringe end up in storage? Check the session records and close the gap</li>
</ul>

<h3>Drill: The New Product Question</h3>
<p>Whenever a product joins your menu, answer before its first use: which stream does its waste go in? What container receives its sharps? Where does its unused product go? Write the answers into your product-and-stream list — the one you built in Module 1 — before the first appointment, not after the first mistake.</p>

<h3>Your Stock Control Checklist</h3>
<ul>
<li>Shortest-dated stock used first, verified weekly</li>
<li>Reconstitution times labelled on every vial</li>
<li>No partially used syringes held between sessions — ever</li>
<li>Weekly review signed and filed</li>
<li>Product-and-stream list updated before any new product''s first use</li>
</ul>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>You now manage the invisible half of injectable waste: unused, expired, and partially used product, with sealing, labelling, recording, and stock discipline in place. Module 5 returns to the treatment room — containers, positioning, and point-of-use disposal.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'safe-waste-protocols-injectable-therapies'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

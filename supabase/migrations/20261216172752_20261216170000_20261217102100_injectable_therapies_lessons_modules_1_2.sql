/*
# Populate lessons for Injectable Therapies course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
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
  ('The Injectable Waste Landscape: Classification, Regulations, and Your Legal Duties',
   'You Are a Waste Producer: What the Law Requires', 20, 1,
'<h2>Your Legal Status</h2>
<p>Every practitioner who injects botulinum toxin, dermal filler, or a skin booster is legally a <strong>waste producer</strong> under the Environmental Protection Act 1990. This status is not optional and cannot be delegated. From the moment a needle is used, a vial is opened, or a syringe is emptied, the law holds you responsible for that item — through segregation, storage, transfer, and final disposal.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Section 34 of the Environmental Protection Act 1990 imposes a <strong>Duty of Care</strong> on everyone who produces, keeps, carries, or disposes of controlled waste. Hiring a licensed waste contractor discharges part of that duty — it never transfers it.</p>
</div>

<h3>The Regulatory Framework</h3>
<p>Injectable waste sits under four overlapping layers of law and guidance. You need to understand what each one governs:</p>

<table>
<thead>
<tr><th>Instrument</th><th>What It Governs</th><th>Why It Matters to You</th></tr>
</thead>
<tbody>
<tr><td>Environmental Protection Act 1990, s.34</td><td>The Duty of Care for all waste producers</td><td>The foundation of every other obligation</td></tr>
<tr><td>Controlled Waste Regulations 2012</td><td>Defines clinical waste to include waste arising from cosmetic procedures</td><td>Confirms your waste is legally "clinical", not ordinary rubbish</td></tr>
<tr><td>Hazardous Waste Regulations 2005 (as amended)</td><td>Classification, consignment notes, and the three-year register</td><td>Cytotoxic and most medicinal waste is hazardous waste</td></tr>
<tr><td>HTM 07-01</td><td>The colour-coding and segregation standard for healthcare waste</td><td>The system your containers, bags, and contracts must follow</td></tr>
</tbody>
</table>

<h3>Why Injectable Waste Is Uniquely Demanding</h3>
<p>Unlike a phlebotomy room or a dental surgery, an aesthetic clinic routinely produces <strong>multiple pharmaceutical streams in a single appointment</strong>. A combined Botox and filler session generates cytotoxic waste and non-cytotoxic medicinal waste simultaneously, each with its own container, its own colour code, and its own disposal route. This is why injectable practices fail segregation audits more often than any other aesthetic setting.</p>

<h3>What the Duty of Care Requires in Practice</h3>
<ul>
<li><strong>Classify</strong> every item your treatments produce — correctly, not conveniently</li>
<li><strong>Segregate</strong> waste into the correct container at the point of production</li>
<li><strong>Store</strong> sealed containers securely, away from patient and public access</li>
<li><strong>Transfer</strong> waste only to registered carriers, with the right documentation</li>
<li><strong>Retain</strong> consignment notes and consignee returns for three years</li>
</ul>

<div class="callout callout-warning">
<h3>The Cost of Getting It Wrong</h3>
<p>Failure to segregate cytotoxic medicines from other medicinal waste means the <strong>entire medicinal waste stream must be reclassified as hazardous</strong>. One Botox needle in a yellow bin can turn a routine collection into rejected waste, re-classification costs, and a regulatory investigation. Misclassification is also an environmental risk: botulinum toxin is a potent paralysing agent, and releasing it through incorrect disposal is a serious concern.</p>
</div>

<h3>Practical Exercise</h3>
<p>Before the next lesson, list every injectable product your practice currently uses. Against each, write whether it is cytotoxic (botulinum toxin) or medicinal (fillers, boosters, collagen stimulators). Keep the list — Module 2 and Module 3 build directly on it.</p>'),

  ('The Injectable Waste Landscape: Classification, Regulations, and Your Legal Duties',
   'Cytotoxic or Medicinal? The Distinction That Defines Your Practice', 15, 2,
'<h2>One Question, Two Streams</h2>
<p>Almost every classification decision in injectable waste comes down to a single question: <strong>has the item contacted botulinum toxin?</strong> If yes, it is cytotoxic/cytostatic waste and belongs in the purple-lidded stream. If it has contacted another pharmaceutical product — filler, booster, collagen stimulator — it is medicinal waste for the yellow-lidded stream. If it has contacted no medicine at all, other rules apply, covered in later modules.</p>

<h3>The Two Streams Compared</h3>
<table>
<thead>
<tr><th>Attribute</th><th>Cytotoxic/Cytostatic Stream</th><th>Medicinal Stream</th></tr>
</thead>
<tbody>
<tr><td>Trigger products</td><td>Botulinum toxin and its diluent</td><td>Dermal fillers, skin boosters, collagen stimulators</td></tr>
<tr><td>Container colour</td><td>Purple lid</td><td>Yellow lid</td></tr>
<tr><td>Disposal route</td><td>Incineration at a suitably permitted facility</td><td>Incineration at a suitably permitted facility</td></tr>
<tr><td>Legal classification</td><td>Hazardous waste</td><td>Hazardous waste (when contaminated with medicines)</td></tr>
<tr><td>Effect of contamination</td><td>Forces the whole medicinal stream to be treated as hazardous</td><td>Rejected collections if mixed with cytotoxic items</td></tr>
</tbody>
</table>

<h3>Worked Examples</h3>
<h4>A needle used to inject botulinum toxin</h4>
<p>Direct cytotoxic contact. <strong>Purple stream.</strong></p>
<h4>A needle used to draw up saline for reconstituting Botox</h4>
<p>The saline itself is not cytotoxic, but the needle entered the toxin vial and contacted the reconstituted product. <strong>Purple stream.</strong></p>
<h4>A dermal filler syringe, emptied during treatment</h4>
<p>Pharmaceutical residue, non-cytotoxic. <strong>Yellow stream.</strong></p>
<h4>A skin booster needle</h4>
<p>Medicinal product contact, no cytotoxic element. <strong>Yellow stream.</strong></p>

<div class="callout callout-warning">
<h3>The Asymmetry That Catches Clinics Out</h3>
<p>The streams are not equally weighted. A cytotoxic item in the yellow stream upgrades <strong>everything</strong> in that bin to hazardous cytotoxic waste — with cost and compliance consequences. A yellow-stream item accidentally in the purple bin is less catastrophic, but still a segregation failure your contractor will record. Train your team to treat the purple/yellow boundary as a hard edge, not a judgement call.</p>
</div>

<h3>Where the Confusion Comes From</h3>
<ul>
<li><strong>"It''s just a needle."</strong> No — the container colour follows the pharmaceutical exposure, not the device type</li>
<li><strong>"Blood makes it orange."</strong> Blood alone does not determine the stream in injectable practice; product contact does</li>
<li><strong>"One bin for the room is simpler."</strong> Simplicity is how streams get contaminated. Two bins, clearly positioned, is the compliant setup</li>
</ul>

<h3>Practical Exercise</h3>
<p>Take your product list from Lesson 1. For each product, write the answer to: "Which container does the used needle go in, and why?" If any answer is uncertain, note it and confirm with your waste contractor before your next collection.</p>'),

  ('The Injectable Waste Landscape: Classification, Regulations, and Your Legal Duties',
   'Building Your Injectable Waste Legal File', 15, 3,
'<h2>Why Documentation Wins Inspections</h2>
<p>In our operational experience, injectable clinics rarely fail inspections because someone mishandled a needle. They fail because they <strong>cannot prove on paper</strong> that their waste is managed correctly. Your legal file is the evidence base for your Duty of Care — and building it is the final step of this module.</p>

<h3>What Your File Must Contain</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Frequency</th></tr>
</thead>
<tbody>
<tr><td>Product and stream list</td><td>Every injectable product mapped to purple, yellow, or other streams</td><td>On any product change</td></tr>
<tr><td>Waste policy</td><td>Written procedures covering classification through collection</td><td>Annually</td></tr>
<tr><td>Waste contract</td><td>Carrier registration details, collection schedule, container supply</td><td>On change; verify registration periodically</td></tr>
<tr><td>Consignment notes</td><td>Every hazardous waste transfer, with full written description and EWC codes</td><td>Every collection; retained 3 years</td></tr>
<tr><td>Register</td><td>Chronological record including consignee returns</td><td>Kept at the premises for 3 years</td></tr>
<tr><td>Training records</td><td>Who was trained, on what, and when</td><td>On induction + annually</td></tr>
<tr><td>Incidents</td><td>Spills, rejected collections, near-misses, and corrective actions</td><td>On occurrence</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Chain of Custody</h3>
<p>If your waste is mismanaged downstream and traced back to your clinic, <strong>you</strong> are the person interviewed. A complete file is your proof that you discharged your duties — its absence is treated as evidence that you did not.</p>
</div>

<h3>The Five-Minute Test</h3>
<p>A good legal file passes one test: can you produce any requested document within five minutes? Set yours up so the answer is always yes:</p>
<ol>
<li>File consignment notes chronologically, most recent on top</li>
<li>Keep consignee returns attached to their matching notes</li>
<li>Store a digital scan as backup — inspectors accept copies, but the originals must exist</li>
<li>Diarise the three-year retention dates so nothing is destroyed early</li>
<li>Review the whole file annually and record that you reviewed it</li>
</ol>

<h3>Common File Failures</h3>
<ul>
<li>Notes exist but are scattered across drawers and inboxes</li>
<li>Missing consignee returns — the register is incomplete without them</li>
<li>No record of who verified the carrier''s registration, or when</li>
<li>Training records that omit reception or cleaning staff who touch waste</li>
<li>No written policy at all — the single most common gap in small clinics</li>
</ul>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You now hold the legal foundation: your status as a waste producer, the cytotoxic/medicinal distinction, and the documentation architecture that proves compliance. Module 2 turns to the highest-consequence stream in your clinic — botulinum toxin and the purple-lidded system.</p>
</div>'),

  ('Cytotoxic Waste: Botulinum Toxin and the Purple-Lidded Stream',
   'Inside a Botox Appointment: Every Item, Every Stream', 20, 1,
'<h2>The Full Waste Profile</h2>
<p>A single botulinum toxin appointment can involve 20–40 injection points, each generating a needle contaminated with a cytotoxic substance. But the needles are only part of the story. To manage the purple stream correctly, you must see the <strong>whole appointment</strong> as a waste-producing event.</p>

<h3>Every Item a Botox Appointment Generates</h3>
<table>
<thead>
<tr><th>Item</th><th>Contamination</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Injection needles</td><td>Cytotoxic (direct product contact)</td><td>Purple sharps container</td></tr>
<tr><td>Reconstitution syringe</td><td>Cytotoxic (held the diluted toxin)</td><td>Purple sharps container</td></tr>
<tr><td>Draw-up needle (saline into vial)</td><td>Cytotoxic (entered the vial)</td><td>Purple sharps container</td></tr>
<tr><td>Empty toxin vial</td><td>Cytotoxic residue — not a sharp</td><td>Purple stream route per your contractor</td></tr>
<tr><td>Gloves worn during injection</td><td>Cytotoxic if traces of product contacted them</td><td>Purple stream route per your contractor</td></tr>
<tr><td>Inner packaging in direct contact with the vial</td><td>Potential cytotoxic contact</td><td>Purple stream route per your contractor</td></tr>
<tr><td>Outer box, leaflets, unopened wrapping</td><td>No product contact</td><td>General waste</td></tr>
<tr><td>Alcohol swabs used on intact skin before injection</td><td>Typically no blood or product contact</td><td>Confirm with your contractor; often offensive or general</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why the Science Matters</h3>
<p>Botulinum toxin is a cytostatic substance — it blocks cell activity, paralysing muscle by interrupting nerve signals. Beneficial in the treatment room, dangerous if released into the environment. That pharmacological reality is why incineration at a suitably permitted facility is the only appropriate disposal route, and why the purple stream exists at all.</p>
</div>

<h3>The Item Practitioners Get Wrong Most: Gloves</h3>
<p>Gloves are the classic blind spot. They are not sharps, so they never go in a sharps container — but if they have visible or likely traces of the toxin, they are cytotoxic waste and follow the purple stream as directed by your contractor. Uncontaminated gloves from a Botox appointment can typically go in ordinary waste routes. The habit that keeps clinics safe: change gloves between the toxin draw-up and other products, and never let Botox-session gloves drift into the yellow medicinal route.</p>

<h3>Why Vials Are Never Sharps</h3>
<p>An empty vial is glass, not a sharp — placing it inside a sharps container damages the container''s integrity and creates injuries at collection. Handle vials intact through your cytotoxic waste procedure as directed by your contractor, and train the team so nobody "tidies" a vial into the wrong container.</p>

<h3>Practical Exercise</h3>
<p>Run your next Botox appointment with the table above in the room. Tick each item as it is produced and confirm it went to the correct route. Note anything your current setup does not yet capture — that list becomes your action plan for Lessons 2 and 3.</p>'),

  ('Cytotoxic Waste: Botulinum Toxin and the Purple-Lidded Stream',
   'The Purple Bin Decision Tree: Ten Common Botox Waste Items', 15, 2,
'<h2>A Three-Question Decision Tree</h2>
<p>For any item produced during or around a botulinum toxin treatment, ask three questions in order:</p>
<ol>
<li><strong>Is it a sharp?</strong> Needle, syringe with needle attached, or anything that could pierce skin — if yes, it goes in a sharps container, never a bag</li>
<li><strong>Did it contact botulinum toxin or its reconstituted diluent?</strong> If yes — purple container (or purple waste route for non-sharps)</li>
<li><strong>Is it a non-sharp with cytotoxic residue?</strong> Vials, contaminated gloves, contaminated packaging — purple waste route as directed by your contractor</li>
</ol>
<p>Anything answering "no medicine contact" falls outside the purple stream entirely — general or other streams depending on the item.</p>

<h3>The Ten Most Common Botox Waste Items</h3>
<table>
<thead>
<tr><th>Item</th><th>Decision</th></tr>
</thead>
<tbody>
<tr><td>Needle used for injection</td><td>Purple sharps container</td></tr>
<tr><td>Needle used to draw up diluted toxin</td><td>Purple sharps container</td></tr>
<tr><td>Syringe used to reconstitute toxin</td><td>Purple sharps container</td></tr>
<tr><td>Empty toxin vial</td><td>Purple waste route (not a sharps container)</td></tr>
<tr><td>Gloves with visible product traces</td><td>Purple waste route</td></tr>
<tr><td>Gloves with no product contact</td><td>General waste route</td></tr>
<tr><td>Saline ampoule, unopened and unused</td><td>Check expiry handling with your contractor</td></tr>
<tr><td>Vial tray in direct contact with the vial</td><td>Purple waste route</td></tr>
<tr><td>Outer packaging and leaflets</td><td>General waste</td></tr>
<tr><td>Dropped, unused needle from a fresh pack</td><td>Orange or general per contractor policy — never returned to the sterile pack</td></tr>
</tbody>
</table>

<h3>Worked Scenarios</h3>
<h4>Scenario: combined Botox and filler session</h4>
<p>Two containers sit side by side at the couch. Every toxin needle goes straight into purple; every filler syringe goes straight into yellow. The rule that saves you: <strong>dispose at the moment of use</strong>, so no item ever waits on the trolley where it can be picked up by the wrong hand.</p>
<h4>Scenario: a filler needle dropped into the purple bin</h4>
<p>It happens. Do not retrieve it — retrieving is how needlestick injuries occur. Record the incident, and note that the purple bin now contains a medicinal item: the load is still compliant (the more hazardous classification governs), but log it as a segregation error and retrain if it recurs.</p>
<h4>Scenario: a toxin needle in the yellow bin</h4>
<p>This is the serious one. The entire yellow stream must now be treated as cytotoxic-contaminated. Inform your waste contractor immediately, follow their instructions for reclassification or rejection, and treat it as a reportable internal incident with corrective training.</p>

<div class="callout callout-danger">
<h3>The Unforgivable Shortcut</h3>
<p>Never place a cytotoxic sharp in a general waste bag, and never decant sharps between containers. Both actions put waste handlers, cleaners, and the public at direct risk of needlestick injury from a potent biological agent.</p>
</div>

<h3>Make the Tree Visible</h3>
<p>Print the three questions as a one-page poster at your disposal point. New team members follow the tree; experienced injectors use it as a spot-check. Update the poster whenever you add a new product to the menu.</p>'),

  ('Cytotoxic Waste: Botulinum Toxin and the Purple-Lidded Stream',
   'Running the Purple Stream Day to Day: Containers, Training, Drills', 15, 3,
'<h2>How Many Purple Containers Do You Need?</h2>
<p>Volume drives the answer, not aspiration:</p>
<ul>
<li><strong>Toxin-only practice, one room:</strong> one purple-lidded container per treatment room, plus a small spare in storage</li>
<li><strong>Combined injectable menu:</strong> one purple and one yellow container per treatment room, positioned side by side</li>
<li><strong>Multi-room clinic:</strong> replicate the pair in every room — carrying sharps between rooms is the behaviour you are engineering out</li>
</ul>
<p>Sizes: 1–2 litre containers suit low-volume rooms; 3–5 litre is the workhorse for most clinics. Oversized containers sit half-full for weeks and encourage overfilling — a purple bin should be replaced routinely, not stockpiled.</p>

<h3>Positioning That Prevents Error</h3>
<ul>
<li>Within <strong>arm''s reach of the treatment couch</strong> — on the trolley or a wall bracket</li>
<li>Purple and yellow <strong>side by side but clearly separated</strong>, with consistent positions that build muscle memory</li>
<li>Temporary closure engaged between appointments</li>
<li>Never on the floor, never behind the practitioner, never under a shelf</li>
</ul>

<div class="callout callout-warning">
<h3>Fill-Line Discipline</h3>
<p>Replace a container when it reaches the manufacturer''s fill line — never above. An overfilled purple container holding cytotoxic sharps is an injury waiting for a hand. Seal, label with your clinic name and the date, and move it to secure storage for collection.</p>
</div>

<h3>Training the Team to Recognise Cytotoxic Contamination</h3>
<ol>
<li><strong>Show:</strong> demonstrate a full toxin appointment end-to-end, naming each item''s stream as it is produced</li>
<li><strong>Ask:</strong> hold up a vial, a glove, a needle — the team member names the stream and the container</li>
<li><strong>Observe:</strong> watch one real appointment per new starter and correct in the moment</li>
<li><strong>Audit:</strong> weekly glance test — any yellow items in the purple bin, or vice versa?</li>
</ol>

<h3>Scenario Drills</h3>
<p>Run these as five-minute team huddles, one per week:</p>
<ul>
<li><strong>The knock-over:</strong> a purple container tips during a session. Nobody reaches in. Gloves on, upright the container, check for spilled sharps, use tongs if any are loose, record the incident</li>
<li><strong>The wrong bin:</strong> a toxin needle is spotted in the yellow bin. No retrieval. Contractor notified, stream quarantined pending advice, incident logged, training refreshed</li>
<li><strong>The damaged container:</strong> a cracked lid is found at opening. Seal it inside a secondary rigid container, label it, and arrange collection — never decant</li>
</ul>

<h3>Your Daily Purple-Stream Checklist</h3>
<ol>
<li>Both containers present, correctly positioned, closures engaged between clients</li>
<li>Fill lines checked — nothing above the line</li>
<li>Every toxin item produced went to the purple route at the point of use</li>
<li>Gloves from toxin sessions routed correctly</li>
<li>Any incident logged, however minor</li>
</ol>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now map every item of a Botox appointment to its stream, run the decision tree under pressure, and operate the purple stream day to day. Module 3 turns to the yellow stream — dermal fillers, skin boosters, and the medicinal waste they generate.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'safe-waste-protocols-injectable-therapies'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

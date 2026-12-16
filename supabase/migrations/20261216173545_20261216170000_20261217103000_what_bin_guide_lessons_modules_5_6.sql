/*
# Populate lessons for What Bin Guide course modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
   the "What Bin Does It Go In? Waste Segregation Guide for Salons & Clinics"
   course, matching the established lesson HTML conventions.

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
  ('Packaging, Wrappers, and General Waste: What Can Go in the Black Bag?',
   'The Black Bag: Your Cheapest and Most Abused Stream', 20, 1,
'<h2>Not Everything Is Clinical Waste</h2>
<p>A significant proportion of salon and clinic waste is general municipal waste — items that have never been contaminated with blood, bodily fluids, or medicines. Getting these items <strong>out</strong> of the clinical streams saves real money and reduces unnecessary incineration. Getting them <strong>wrong</strong> sends contaminated waste into the public waste chain.</p>

<div class="callout callout-info">
<h3>The Disqualifying Rule</h3>
<p>An item belongs in the black bag <strong>only if</strong> it has never been contaminated with blood, bodily fluids, or medicines. One drop of blood disqualifies it. The test is contact, not quantity.</p>
</div>

<h3>What Belongs in the Black Bag</h3>
<table>
<thead>
<tr><th>Item</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Needle wrappers (uncontaminated)</td><td>Empty sterile packaging; no contact with blood or product</td></tr>
<tr><td>Sterile supply packaging and pouches</td><td>Unopened-from-patient perspective; clean outer packaging</td></tr>
<tr><td>Uncontaminated couch roll</td><td>Used as clean barrier, no fluids</td></tr>
<tr><td>Empty product boxes, tubs, and leaflets</td><td>Outer packaging only</td></tr>
<tr><td>Clean gloves worn over intact skin</td><td>No fluid contact</td></tr>
<tr><td>Reception rubbish and staff-room waste</td><td>Ordinary commercial waste</td></tr>
</tbody>
</table>

<h3>What Never Goes in the Black Bag</h3>
<ul>
<li>Anything with visible blood or bodily fluids — tiger bag or orange bag</li>
<li>Anything that contacted a medicine — the medicinal streams</li>
<li>Any sharp — a sharps container, always</li>
<li>Saturated or visibly soiled items where offence could be caused — tiger bag</li>
</ul>

<h3>The Needle Wrapper Question</h3>
<p>The most common confusion in injectable practice. A needle wrapper is an <strong>empty container</strong> — sterile packaging that contacted nothing. It goes in the black bag. Putting uncontaminated wrappers in clinical waste is the single most common (and most profitable to fix) over-classification error: a busy injectable clinic can generate hundreds of wrappers a week, each costing clinical-waste prices in the wrong bin.</p>

<div class="callout callout-warning">
<h3>The Exception</h3>
<p>A wrapper is only black-bag waste while it is clean. A wrapper used as a working surface that collects product residue or blood is contaminated — it follows the two questions like any other item. Train the difference: the wrapper is packaging until you treat it as equipment.</p>
</div>

<h3>Why This Stream Deserves Discipline</h3>
<ul>
<li><strong>Cost:</strong> clinical waste costs multiples of general waste per kilogram</li>
<li><strong>Sustainability:</strong> unnecessary incineration is a real environmental cost</li>
<li><strong>Safety:</strong> a black-bag discipline that stays clean makes contamination in it immediately visible — contamination hiding in a chaotic bag is invisible</li>
</ul>

<h3>Practical Exercise</h3>
<p>Take one day''s waste from your black bags and inspect it (gloves on). Separate everything you find into "correct" and "should not be here". Whatever you find misplaced is exactly what your contractors are charging you extra for.</p>'),

  ('Packaging, Wrappers, and General Waste: What Can Go in the Black Bag?',
   'Over-Classification: The Expensive Habit', 15, 2,
'<h2>The Opposite Failure</h2>
<p>Under-classification (contaminated items in the black bag) is a compliance breach. Over-classification (clean items in clinical bags) is not a breach — but it is a slow, expensive leak that most salons do not notice because it hides inside a quarterly invoice.</p>

<h3>Calculate Your Over-Classification</h3>
<p>A simple test with real numbers:</p>
<ol>
<li>List what went into your clinical/offensive bags last week that was genuinely clean: wrappers, outer packaging, clean couch roll, clean gloves, clean pads</li>
<li>Estimate the volume: how many bags is it?</li>
<li>Multiply by your clinical waste cost per collection and compare to general waste rates</li>
</ol>
<p>For many salons the answer is one to two clinical bags per week that should have been general — a meaningful annual cost, entirely recoverable by better segregation.</p>

<h3>Why Teams Over-Classify</h3>
<table>
<thead>
<tr><th>Cause</th><th>Fix</th></tr>
</thead>
<tbody>
<tr><td>"To be safe" culture — nobody wants to make the decision</td><td>The two-question card makes the decision explicit and safe</td></tr>
<tr><td>Only one bin present (a clinical one)</td><td>Black bag in every room, beside the clinical bins</td></tr>
<tr><td>Uncertainty about wrappers and packaging</td><td>Explicit training: empty sterile packaging is general waste</td></tr>
<tr><td>Old habits from hospital-style training</td><td>Salon-specific poster showing <strong>your</strong> streams</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Correct Does Not Mean Aggressive</h3>
<p>The goal is not to shrink clinical waste to zero — it is for every item to be in the right bin. When you fix over-classification, double-check the boundary: bloodied items must still never appear in black bags. Cost discipline and compliance discipline point the same way when the decision card is followed.</p>
</div>

<h3>Worked Examples</h3>
<h4>Empty dermal filler boxes and leaflets</h4>
<p>Outer packaging, never near the client — <strong>black bag</strong>, every time.</p>
<h4>Couch roll used as a clean barrier under clean hands</h4>
<p><strong>Black bag.</strong> The same roll with fluid marks is tiger bag.</p>
<h4>The inner pouch from a sterile needle pack</h4>
<p>If it stayed sealed around the sterile item until disposal and touched nothing — <strong>black bag</strong>. If it was opened, handled, or used as a surface — apply the two questions.</p>

<h3>Practical Exercise</h3>
<p>Run the "clean bag challenge" for one week: nominate one team member daily to check black bags for contamination (safety) and clinical bags for clean items (cost). Report both numbers at the huddle — the two sides of the same discipline.</p>'),

  ('Packaging, Wrappers, and General Waste: What Can Go in the Black Bag?',
   'The General Waste Checklist and Contractor Rules', 15, 3,
'<h2>Black Bag Rules That Hold Up</h2>
<p>General waste is simple — which is why it is rarely managed deliberately. These are the rules that keep it clean, cheap, and inspection-proof.</p>

<h3>Your General Waste Checklist</h3>
<ol>
<li>Black bag present in <strong>every</strong> room, including reception and staff areas</li>
<li>Nothing visible in any black bag that carries blood, fluids, product, or sharps</li>
<li>No sharps in the black bag — ever — including "unused" dropped needles</li>
<li>Wrappers and packaging land in the black bag by habit, not by exception</li>
<li>Bags changed before overfull; tied and moved to your commercial waste arrangement</li>
<li>Commercial waste arrangement in place with a registered carrier where required, with waste transfer notes retained per the legal retention period for non-hazardous transfers (typically two years — confirm your arrangement)</li>
</ol>

<h3>Domestic-Style Rules for Salon Waste</h3>
<p>Some local authority and industry guidance permits carefully double-bagged, non-contaminated waste (including needle wrappings) to be disposed of as commercial waste — provided it is genuinely uncontaminated. Your contractor''s position governs: ask them explicitly, in writing, how they want clean packaging handled, and put the answer in your policy.</p>

<div class="callout callout-warning">
<h3>Contamination Found Downstream</h3>
<p>If your general waste is inspected by your commercial contractor and found to contain clinical items, the load can be refused, traced back to you, and reported. The Duty of Care follows every kilogram of your waste — including the black bags. A weekly two-minute black-bag check is cheap insurance.</p>
</div>

<h3>Positioning for the Habit</h3>
<ul>
<li>Black bag within a step of every workstation — wrappers should travel less than one metre</li>
<li>Label-free is fine for general bins, but a simple "general waste" tag prevents confusion</li>
<li>Empty packaging cleared at the end of each appointment, not hoarded on trolleys</li>
</ul>

<h3>Practical Exercise</h3>
<p>Ask your commercial waste contractor today: "How do you want clean, uncontaminated packaging handled, and what documentation do you provide?" Record the answer in your waste policy. Ambiguity in the black bag stream is where over-classification breeds.</p>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>The black bag is now a managed stream with a clear boundary: nothing contaminated, nothing sharp, everything else. Module 6 covers the regulated end of the spectrum — medicinal and cytotoxic waste.</p>
</div>'),

  ('Medicinal and Cytotoxic Waste: Botox, Fillers, and Unused Product',
   'The Medicinal Streams in Salon and Clinic Practice', 20, 1,
'<h2>When Salons Become Prescribers of Waste</h2>
<p>Salons and clinics offering injectable treatments produce medicinal waste — the most heavily regulated stream in your premises. Botulinum toxin, dermal fillers, skin boosters, and unused medicines each have a specific container and disposal route, and mixing them contaminates entire streams.</p>

<h3>The Three Medicinal Containers</h3>
<table>
<thead>
<tr><th>Container</th><th>Receives</th><th>Examples</th></tr>
</thead>
<tbody>
<tr><td>Yellow-lidded sharps</td><td>Sharps contaminated with non-cytotoxic medicines</td><td>Filler needles and syringes; booster needles</td></tr>
<tr><td>Purple-lidded sharps</td><td>Sharps contaminated with cytotoxic/cytostatic medicines</td><td>Botox needles, draw-up needles, reconstitution syringes</td></tr>
<tr><td>Blue-lidded container</td><td>Waste medicines excluding cytotoxic/cytostatic</td><td>Unused or expired non-cytotoxic medicines and vials</td></tr>
</tbody>
</table>

<h3>The Classification Question</h3>
<p>For every sharp: <strong>what has it contacted?</strong></p>
<ul>
<li>Botulinum toxin or its reconstituted diluent → <strong>purple</strong></li>
<li>Any other medicine, filler, booster, or additive → <strong>yellow</strong></li>
<li>Genuinely nothing medicinal → orange (where arranged) or per your contractor</li>
</ul>
<p>For non-sharp medicinal items — unused vials, expired product, packaging with residue — follow your contractor''s direction: typically the blue-lidded stream for non-cytotoxic medicines and a contractor-directed route for cytotoxic items. Vials are never placed inside sharps containers.</p>

<div class="callout callout-warning">
<h3>The Asymmetric Risk</h3>
<p>One Botox needle in a yellow container forces the entire yellow stream to be treated as cytotoxic-contaminated — rejected collections, reclassification costs, and a documented incident. Train the purple/yellow boundary as a hard edge with a one-second verbal check ("toxin — purple") for every toxin item.</p>
</div>

<h3>Unused and Expired Product</h3>
<ul>
<li><strong>Expired reconstituted Botox:</strong> cytotoxic waste — purple-stream route per your contractor; never poured away, never binned</li>
<li><strong>Expired unopened filler:</strong> medicinal waste — yellow-stream disposal route per your contractor</li>
<li><strong>Partially used syringes:</strong> never returned to stock; residual product makes them waste — correct stream at the point of decision</li>
</ul>

<h3>Documentation</h3>
<p>Medicinal waste is hazardous waste: every transfer needs a consignment note with a full written description, correct EWC codes (the healthcare 18 01 xx series as your contractor specifies), and quantities. Records — consignment notes and consignee returns — are retained three years at your premises. Module 8 covers the storage and collection process in full.</p>

<h3>Practical Exercise</h3>
<p>List every medicinal product on your premises. For each: which container receives its sharps, and where does unused/expired product go? Any "don''t know" is a call to your contractor this week.</p>'),

  ('Medicinal and Cytotoxic Waste: Botox, Fillers, and Unused Product',
   'The Blue Stream and the Salons That Need It', 15, 2,
'<h2>Understanding the Blue Stream</h2>
<p>Blue-lidded containers are for waste medicines <strong>excluding</strong> cytotoxic and cytostatic products. In hospital pharmacy this stream is routine; in salon and clinic practice it is occasional but real — and many operators have never decided where their unused medicines actually go.</p>

<h3>When the Blue Stream Applies to You</h3>
<ul>
<li><strong>Unused non-cytotoxic medicines:</strong> vials or ampoules of non-cytotoxic medicines that expire or go unused</li>
<li><strong>Medicinal residues in packaging:</strong> containers with residual medicine where your contractor directs the blue route rather than general or sharps</li>
<li><strong>Sharps are never blue:</strong> a needle goes in a sharps container (yellow or purple by contamination), never a blue-lidded medicines bin</li>
</ul>

<h3>The Decision Process</h3>
<ol>
<li>Inventory every medicine on site and mark each: cytotoxic (Botox) or non-cytotoxic</li>
<li>Ask your contractor: "Where do you want unused non-cytotoxic medicines? Do you supply blue-lidded containers?"</li>
<li>Write the answer into your waste policy with the container colour they specify</li>
<li>If you generate no unused non-cytotoxic medicines, document that the stream does not arise — a deliberate decision beats an accidental gap</li>
</ol>

<div class="callout callout-info">
<h3>Why the Explicit Decision Matters</h3>
<p>Inspectors ask about waste medicines in any premises offering injectables. "We decided with our contractor that unused non-cytotoxic medicines go [route], and here is the policy line" is a pass. "We have never really had any" is not.</p>
</div>

<h3>Worked Scenarios</h3>
<h4>An unopened, expired lidocaine vial</h4>
<p>Non-cytotoxic medicine → blue-lidded stream where supplied, or your contractor''s directed alternative. Never the black bag, never the sharps container.</p>
<h4>A reconstituted Botox vial past its window</h4>
<p>Cytotoxic → purple-stream route per contractor direction. The blue stream explicitly excludes cytotoxic products.</p>
<h4>A filler syringe with residual product</h4>
<p>It is a sharp (needle attached) with medicinal contact → yellow-lidded sharps container. Not the blue stream.</p>

<h3>Pharmacy-Return Rules Do Not Apply to You</h3>
<p>Human users of human medicines may be familiar with "return unused medicines to a pharmacy". Commercial premises producing waste medicines operate under producer Duty of Care rules instead: your waste is classified, consigned, and collected through your waste contract. Do not send clinic waste medicines home with staff or to retail pharmacies.</p>

<h3>Practical Exercise</h3>
<p>Write the one-paragraph "waste medicines" section of your policy today: which products arise, which stream each follows, which container colours you hold, and the contractor confirmation behind it.</p>'),

  ('Medicinal and Cytotoxic Waste: Botox, Fillers, and Unused Product',
   'Drills: Toxin, Filler, and the Mixed Appointment', 15, 3,
'<h2>Practising the Hard Moments</h2>
<p>The medicinal streams are learned by rehearsal. Run these drills as short huddles — five minutes each, rotating who leads.</p>

<h3>Drill 1: The Combined Appointment</h3>
<p>A client books Botox and filler together. Walk the room: purple and yellow containers side by side, fixed positions. Practise the sequence — every toxin item to purple <em>at the moment of use</em>, every filler item to yellow the same way. Nothing waits on the trolley where the next hand can misroute it.</p>

<h3>Drill 2: The Expired Vial</h3>
<p>Present an expired reconstituted toxin vial (or a replica). Team walks the steps: gloves on, vial intact, never poured, purple-stream route per contractor, container labelled and dated, disposal logged with product, batch, quantity, and witness.</p>

<h3>Drill 3: The Wrong Bin Discovery</h3>
<p>"You spot a toxin needle in the yellow container." Team states the response: <strong>no retrieval</strong> — record the event, notify the contractor (cytotoxic contamination forces reclassification of the yellow stream), quarantine per their instruction, log and retrain. Retrieving is how needlestick injuries happen.</p>

<h3>Drill 4: The New Product</h3>
<p>A new skin booster joins the menu. Before first use: which container receives its sharps? Where does unused product go? Does the posted decision table need a new row? The poster is amended before the first appointment.</p>

<div class="callout callout-danger">
<h3>The Drill That Saves a Load</h3>
<p>Drill 3 is the highest-value five minutes in this course. The reflex it builds — do not retrieve, record and report — protects hands, loads, and your compliance record simultaneously.</p>
</div>

<h3>Your Medicinal Waste Checklist</h3>
<ol>
<li>Purple and yellow containers present wherever injectables are performed — fixed positions, arm''s reach</li>
<li>Every toxin item goes to purple at the point of use; every other medicinal sharp to yellow</li>
<li>No vials inside sharps containers — non-sharp medicinal items follow the contractor-directed route</li>
<li>Unused/expired product: correct stream, logged, witnessed</li>
<li>Decision table current for every product on the menu</li>
<li>Consignment documentation in place for every medicinal waste collection</li>
<li>Any misclassification logged, reported, and retrained within the week</li>
</ol>

<h3>Practical Exercise</h3>
<p>Run Drill 1 at your next team huddle and Drill 3 the week after. Rotate the leader — the person explaining the rules learns them twice.</p>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can now classify and route every medicinal item your premises produces — sharps to the right colour container, unused medicines to the right stream, and the mixed appointment under control. Module 7 covers the tiger bag in depth.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'what-bin-does-it-go-in-guide-salons-clinics'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

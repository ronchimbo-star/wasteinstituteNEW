/*
# Populate lessons for Clinical Waste Management for Beauty Professionals, modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
   the "Clinical Waste Management for Beauty Professionals" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Module 7 covers waxing, nail, and chemical waste; module 8 covers injectable
     waste including cytotoxic (purple) streams.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Waxing, Nail, and Chemical Waste: Specific Streams for Specific Treatments',
   'Wax Pots, Liners, and Waxing Waste', 20, 1,
'<h2>The Used Wax Pot Problem</h2>
<p>Waxing produces some of the bulkiest and most confusing waste in the salon. A used wax pot, a strip, a spatula, and a degradable liner each follow different rules — and because waxing is one of the highest-volume services, small errors multiply across hundreds of appointments.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The classification question for waxing waste is: <strong>did the item contact blood or bodily fluid?</strong> Wax itself, clean strips, and unused spatulas are not clinical waste. Items with blood or fluid contamination move to the orange stream; everything else follows hygiene or general waste rules.</p>
</div>

<h3>The Waxing Waste Map</h3>
<table>
<thead>
<tr><th>Item</th><th>Typical Condition</th><th>Correct Stream</th></tr>
</thead>
<tbody>
<tr><td>Used wax strips, no blood</td><td>Wax residue, hair, skin cells</td><td>General waste (or hygiene waste where your contractor prefers)</td></tr>
<tr><td>Used wax strips with blood specks (skin lifted)</td><td>Blood present</td><td>Orange clinical, EWC 18-01-03*</td></tr>
<tr><td>Disposable wooden spatulas, no fluid contact</td><td>Wax residue only</td><td>General waste</td></tr>
<tr><td>Spatulas used on broken or bleeding skin</td><td>Blood or serous fluid</td><td>Orange clinical</td></tr>
<tr><td>Roll-on cartridge heads</td><td>Wax residue</td><td>General waste (or hygiene where agreed)</td strips></tr>
<tr><td>Wax pot with solidified used wax</td><td>Product waste, non-hazardous</td><td>General waste — never pour melted wax down drains</td></tr>
<tr><td>Filament / degradable pot liners</td><td>Wax residue, no fluids</td><td>General waste unless fluid-contaminated</td></tr>
</tbody>
</table>

<h3>Used Wax Pots and Liners</h3>
<p>A pot of solidified used wax is non-hazardous product waste. Let it cool and solidify fully, then dispose of the whole pot (or its contents) in <strong>general waste</strong> — unless blood contamination is visible, in which case the contaminated portions go to orange clinical. Filament and degradable liners follow the same logic: they reduce plastic use and some are compostable in principle, but once they hold used wax they are contaminated product waste, and <strong>your waste contractor decides whether they can enter a composting or recycling route</strong>. Most contractors take used liners with general or hygiene waste. Check with your waste contractor before advertising any liner as recyclable or compostable — the claim must match the actual disposal route.</p>

<h3>Skin Trauma and Blood Specks</h3>
<p>Waxing frequently lifts skin, particularly with strong waxes, retinoid users, and thin or sun-damaged skin. The rule from the previous module applies directly: <strong>any strip, spatula, or pad with blood goes to orange clinical at the couch, immediately.</strong> Because blood specks are common, keep an orange bag in every waxing room — not a shared corridor bin.</p>

<h3>Never Do This</h3>
<ul>
<li>Never pour melted wax down sinks or drains — it solidifies in pipework and breaches your trade effluent obligations</li>
<li>Never double-dip a spatula on a client, regardless of waste classification — this is an infection control failure under your salon''s hygiene procedures</li>
<li>Never bag bloodied strips with clean strips to "save space" — one bloodied item condemns the whole mixture to the orange stream at best, or misdescribes it at worst</li>
</ul>

<h3>Practical Exercise</h3>
<p>Empty one wax pot tonight. Count and categorise everything in the surrounding bin: clean strips, bloodied strips, spatulas, liners. Which stream did each go into, and which should it have gone into? The gap between the two columns is your training list.</p>'),

  ('Waxing, Nail, and Chemical Waste: Specific Streams for Specific Treatments',
   'Nail Bar Waste: Dust, Acetone, and Sharp Tools', 15, 2,
'<h2>Four Distinct Problems, One Workstation</h2>
<p>A nail bar produces waste streams that salons without nail services never see: fine dust, solvent-contaminated wipes, sharp metal tools, and chemical bottles. Each has its own rules.</p>

<h3>Nail Dust</h3>
<p>Filed nail material and acrylic dust is <strong>general waste</strong> — it is keratin and product debris with no infection risk in normal use. It must not be swept or blown into the salon air: use a <strong>dust extractor or downdraft table</strong> during filing, and bag collected dust directly. Nail dust in volume is a respiratory irritant; the waste issue is easy, the occupational hygiene issue is not — ventilate and extract.</p>

<h3>Solvent and Chemical Waste</h3>
<table>
<thead>
<tr><th>Item</th><th>Condition</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Acetone-soaked wipes and pads</td><td>Saturated with solvent</td><td>Dedicated chemical route — check with your waste contractor; never general waste</td></tr>
<tr><td>Lightly damp solvent wipes (small volumes)</td><td>Minor residue</td><td>Often hygiene waste, contractor-dependent — check with your waste contractor</td></tr>
<tr><td>Empty acetone, monomer, and primer bottles</td><td>Empty, traces only</td><td>General waste once empty and dry; rinsing is discouraged — let residues evaporate in a ventilated area if safe to do so</td></tr>
<tr><td>Unused or expired products (monomer, primer, gels)</td      >Unopened or part-used chemicals</td><td>Hazardous waste — Hazardous Waste Regulations 2005 apply; consignment notes required. Check with your waste contractor</td></tr>
<tr><td>Primer and acid-based products</td><td>Corrosive</td><td>Hazardous waste, consignment notes required</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Part-Used Chemicals Are the Trap</h3>
<p>Empty bottles are simple. <strong>Part-used or expired liquids — old monomer, thickened gels, discoloured primers — are hazardous waste</strong> under the Hazardous Waste Regulations 2005. They need correct classification (EWC 06-02-05* or similar depending on composition), consignment notes, and an authorised treatment route. Never decant them into general waste or down the drain. If you accumulate them, store them in original containers with labels intact, and call your waste contractor for a one-off hazardous collection.</p>
</div>

<h3>Metal Tools and Sharps-Adjacent Items</h3>
<p>Reusable metal files, nippers, and cuticle pushers are not waste — they are reprocessed between clients under your decontamination procedures. Items that become waste:</p>
<ul>
<li><strong>Single-use files and buffers</strong> — product residue, no fluids in normal use: <strong>general waste</strong> (or hygiene where blood contamination from over-filing occurs — then orange)</li>
<li><strong>Broken or damaged metal tools</strong> — sharp metal waste should be disposed of in a rigid container, not loose in a sack; if blood-contaminated, orange stream; if clean, general waste in a puncture-resistant box so nothing protrudes</li>
<li><strong>Nail tips and form</strong> plastic offcuts — general waste</li>
</ul>

<h3>Worked Example: The Full Nail Appointment</h3>
<ol>
<li>Filing dust captured by extractor — <strong>general waste</strong></li>
<li>Acetone removal pads — <strong>solvent route per contractor agreement</strong>, or hygiene if lightly damp</li>
<li>Single-use file used on healthy nails — <strong>general waste</strong></li>
<li>File used until it bled a client''s nail fold — <strong>orange clinical</strong></li>
<li>Wipes cleaned with blood from a hangnail — <strong>orange clinical</strong></li>
<li>Empty top-coat bottle — <strong>general waste</strong> once dry</li>
<li>Thickened old gel pot — <strong>hazardous waste, contractor collection</strong></li>
</ol>

<h3>Practical Exercise</h3>
<p>Audit your nail station bins for one day. List every item disposed and its actual destination versus its correct destination. Pay particular attention to acetone wipes — they are the item most likely to be sitting in the wrong bin right now.</p>'),

  ('Waxing, Nail, and Chemical Waste: Specific Streams for Specific Treatments',
   'Chemical Waste Streams and Your Chemical Inventory', 15, 3,
'<h2>Beauty Chemicals as Hazardous Waste</h2>
<p>Beyond nail products, salons hold a wider chemical inventory: lash and brow tinting products (oxidisers), perming and straightening solutions, sterilising concentrates, and expired retail stock. When these become waste, the Hazardous Waste Regulations 2005 decide their route.</p>

<h3>What Makes Salon Chemical Waste Hazardous</h3>
<table>
<thead>
<tr><th>Product Type</th><th>Hazard</th><th>Waste Route</th></tr>
</thead>
<tbody>
<tr><td>Hair bleach / oxidisers (hydrogen peroxide based)</td><td>Oxidising</td><td>Hazardous waste, consignment notes</td></tr>
<tr><td>Perm and relaxer solutions</td><td>Corrosive / irritant</td><td>Hazardous waste, consignment notes</td></tr>
<tr><td>Lash / brow tints (aniline derivatives)</td<      ><td>Harmful, sensitising</td><td>Hazardous waste, consignment notes</td></tr>
<tr><td>Sterilising concentrates (e.g. baricide-style solutions)</td><td>Corrosive when concentrated</td><td>Hazardous waste; diluted spent solution may be acceptable to drain per manufacturer instructions — check the SDS</td></tr>
<tr><td>Aerosols (sprays, solvents)</td><td>Pressurised</td><td>General waste only when completely empty; full or part-full aerosols are hazardous — contractor collection</td>
</tbody>
</table>

<div class="callout callout-info">
<h3>The SDS Rule</h3>
<p>The Safety Data Sheet for each product tells you its hazard classification, and therefore whether the waste is hazardous. Keep an SDS file for every professional product on site. When a product expires, check its SDS before deciding the waste route — and when the SDS does not map cleanly onto a waste stream, check with your waste contractor.</p>
</div>

<h3>Storage Before Collection</h3>
<ul>
<li>Keep part-used and expired chemicals in their <strong>original labelled containers</strong> — never decant into drink bottles or unlabelled pots</li>
<li>Store in a bunded or drip-contained area away from public access, heat, and sunlight</li>
<li>Keep incompatible chemicals separated (oxidisers away from solvents and organics)</li>
<li>Liquid waste containers are filled to no more than about three-quarters capacity and sealed</li>
</ul>

<h3>Your Chemical Inventory Checklist</h3>
<ol>
<li>An up-to-date inventory of every professional chemical held, with quantities</li>
<li>An SDS file accessible to all staff</li>
<li>A designated shelf or store for "awaiting disposal" chemicals, labelled and dated</li>
<li>A record of the last hazardous collection, with consignment notes retained for three years</li>
<li>A named person responsible for deciding when stock expires</li>
</ol>

<div class="callout callout-danger">
<h3>The Drain Is Not a Waste Route</h3>
<p>Pouring concentrates, solvents, or unused chemical products down sinks or into outside gullies can breach trade effluent consent and water quality regulations, and it leaves no documentation trail. Diluted spent rinse solutions per manufacturer instructions may be acceptable; concentrated products are not. When in doubt — check with your waste contractor and your water company.</p>
</div>

<h3>Putting It Together</h3>
<p>Waxing, nail, and chemical waste follow the same core logic as every other module: classify by what contacted the item, decide at the point of use, and document unusual routes. You now hold the full treatment-specific rulebook. The next module applies it to the highest-stakes stream a salon can offer: injectable waste.</p>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>You can classify wax pot and liner waste, nail dust, solvent wipes, and part-used chemicals, and you know when the Hazardous Waste Regulations 2005 apply. Module 8 covers injectable waste — Botox, fillers, and the purple cytotoxic stream.</p>
</div>'),

  ('Injectable Waste: Botox, Fillers, and Cytotoxic Streams',
   'Aesthetics in a Salon: What Changes When You Inject', 20, 1,
'<h2>The Highest-Stakes Stream in the Salon</h2>
<p>Increasingly, salons offer botulinum toxin and dermal filler alongside beauty services. Injectables change your waste profile completely: they introduce pharmaceutical waste, cytotoxic waste, and sharps streams that ordinary salon waste rules do not cover. If your salon offers injectables — or you plan to — this module is the legal minimum you must know.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Botulinum toxin is treated as a <strong>cytotoxic medicine</strong> for waste purposes. Everything that contacted it — needles, syringes, vials, gloves, draw-up items — belongs in the <strong>purple</strong> stream. Fillers and other non-cytotoxic pharmaceuticals go to <strong>yellow</strong>.</p>
</div>

<h3>The Injectable Waste Inventory</h3>
<table>
<thead>
<tr><th>Item</th><th>Stream</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Botox injection needles</td><td>Purple-lidded sharps</td><td>Cytotoxic medicine contact</td></tr>
<tr><td>Needles that drew up diluted toxin</td><td>Purple-lidded sharps</td><td>Cytotoxic contact</td></tr>
<tr><td>Filler syringes and needles</td><td>Yellow-lidded sharps</td><td>Medicinal residue</td></tr>
<tr><td>Saline draw-up needles (for filler)</td><td>Yellow-lidded sharps</td><td>Pharmaceutical diluent contact</td></tr>
<tr><td>Empty toxin vials</td><td>Purple-stream route per contractor (not a sharp — never inside a sharps bin)</td><td>Cytotoxic residue</td></tr>
<tr><td>Empty filler syringe wrappers and packaging</td><td>General waste</td><td>No product contact</td></tr>
<tr><td>Gloves worn for toxin prep</td><td>Purple-stream soft waste per contractor</td><td>Cytotoxic contact</td></tr>
<tr><td>Gloves worn for filler procedures</td><td>Yellow-stream soft waste per contractor</td><td>Medicinal contact</td></tr>
<tr><td>Leftover toxin or filler in syringes</td><td>Purple / yellow as above — never expel into general waste</td><td>Medicinal waste, EWC 18-01-08* / 18-01-09</td></tr>
</tbody>
</table>

<h3>Why Purple Exists</h3>
<p>HTM 07-01 segregates cytotoxic and cytostatic contamination into a dedicated purple stream because these medicines require dedicated high-temperature incineration and must not contaminate other incinerator loads. One toxin needle in a yellow bin is a stream contamination event: the yellow load may be rejected at the treatment facility, returned to you, and investigated — with re-classification costs on your contract.</p>

<h3>The Legal Frame</h3>
<p>Injectable waste sits inside the same legal structure as the rest of this course, but with every obligation sharpened:</p>
<ul>
<li><strong>EPA 1990 Section 34</strong> — Duty of Care, accurate waste description on every transfer</li>
<li><strong>Hazardous Waste Regulations 2005</strong> — medicinal and cytotoxic wastes are hazardous; consignment notes required; three-year retention</li>
<li><strong>Sharps Regulations 2013</strong> — puncture-resistant containers at point of use, no recapping, training, injury follow-up</li>
<li><strong>HTM 07-01</strong> — colour-coded segregation; purple for cytotoxic, yellow for other medicinal</li>
</ul>

<h3>Practical Exercise</h3>
<p>If you offer injectables, photograph every waste item produced across one treatment day and write the correct stream next to each. If you do not offer injectables, write down which two items in your current salon setup most closely resemble injectable waste (hint: chemical part-useds and any sharps-adjacent metal tools) and confirm their streams. Both versions of the exercise feed directly into the decision rules in the next lesson.</p>'),

  ('Injectable Waste: Botox, Fillers, and Cytotoxic Streams',
   'Decision Rules: Every Injectable Item, Every Time', 15, 2,
'<h2>The Two-Question Sequence</h2>
<p>For any injectable waste item: <strong>(1) Is it a sharp?</strong> If yes, it goes into a sharps container — never a bag, never general waste. <strong>(2) Did it contact botulinum toxin?</strong> If yes, purple. Other medicine contact, yellow. The sequence matters — a correct colour decision is worthless if the item enters a sack instead of a container.</p>

<h3>Worked Examples</h3>

<h4>A needle used to inject botulinum toxin</h4>
<p>Sharp, cytotoxic contact. <strong>Purple-lidded sharps container.</strong></p>

<h4>A syringe with residual filler, needle removed</h4>
<p>The syringe barrel carries medicinal residue. Place the whole syringe in the yellow-lidded sharps container if the needle remains attached; if the needle is detached and the barrel alone remains, follow your contractor''s soft medicinal waste route. <strong>Never discharge residual product into any bin or sink.</strong></p>

<h4>A cannula used for filler</h4>
<p>Cannulas are sharps. Medicinal contact. <strong>Yellow-lidded sharps container.</strong></p>

<h4>The needle that drew up saline to reconstitute toxin</h4>
<p>It entered the toxin vial and contacted the reconstituted cytotoxic product. <strong>Purple.</strong></p>

<h4>An empty botulinum toxin vial</h4>
<p>Not a sharp — never inside a sharps container. Cytotoxic residue. <strong>Purple-stream route as directed by your contractor</strong>, typically handled within the purple waste collection.</p>

<h4>Alcohol wipes used to prep injection sites</h4>
<p>No medicine vial contact. <strong>Hygiene waste</strong> in a normal treatment context.</p>

<h4>Gauze used to press an injection site that bled</h4>
<p>Blood present, no medicine contact. <strong>Orange clinical, EWC 18-01-03*.</strong></p>

<h4>Gloves worn while drawing up toxin</h4>
<p>Cytotoxic contact on soft waste. <strong>Purple-stream soft waste per your contractor''s agreement.</strong></p>

<div class="callout callout-warning">
<h3>The Mixed-Treatment Problem</h3>
<p>Salons commonly deliver toxin and filler in one appointment. Keep purple and yellow containers side by side at the trolley, and complete each product''s disposal <strong>before opening the next</strong> — sequential disposal prevents the cross-contamination that turns a compliant appointment into a rejected load.</p>
</div>

<h3>Uncertainty Default</h3>
<p>If an item may have contacted toxin but you cannot confirm it — for example, an unlabelled needle found on the trolley after a busy session — the safe default is <strong>purple</strong>. Purple contamination of yellow is a load rejection; yellow containment of purple is also a failure, but an item of unknown history must go to the stricter stream. Raise every uncertain case at your next team huddle and with your contractor if it recurs.</p>

<h3>Team Drill</h3>
<p>Run this drill monthly: lay out (photographs or clean samples of) a toxin needle, a filler syringe, an empty toxin vial, a saline draw-up needle, an alcohol wipe, and a bloodied gauze square. Ask each team member to name the stream for each in under 30 seconds. Log results; retrain on any item that any team member misses.</p>'),

  ('Injectable Waste: Botox, Fillers, and Cytotoxic Streams',
   'Setting Up the Injectable Room: Containers, Storage, and Records', 15, 3,
'<h2>The Injectable Waste Station</h2>
<p>An injectable treatment room needs a complete waste station before its first client — not after. Set it up in this order:</p>

<h3>Container Provision</h3>
<table>
<thead>
<tr><th>Container</th><th>Quantity</th><th>Position</th></tr>
</thead>
<tbody>
<tr><td>Purple-lidded sharps container</td><td>1 per room</td><td>Arm''s reach of the treatment couch, wall bracket or trolley mount</td></tr>
<tr><td>Yellow-lidded sharps container</td><td>1 per room</td><td>Beside the purple container, clearly separated</td></tr>
<tr><td>Orange clinical bag</td><td>1 holder per room</td><td>For bloodied gauze and pads from injection sites</td></tr>
<tr><td>Purple / yellow soft waste route</td><td>Per contractor agreement</td><td>Confirm the exact container and labelling your contractor supplies for cytotoxic and medicinal soft waste</td></tr>
<tr><td>Hygiene waste bin</td><td>1 per room</td><td>Alcohol wipes, packaging, general treatment waste</td></tr>
</tbody>
</table>

<h3>Assembly and Labelling</h3>
<ul>
<li>Assemble sharps containers correctly, sign and date at assembly, and engage temporary closures between clients</li>
<li>Every container labelled with your premises details as required for consignment documentation</li>
<li>Containers are changed at the fill line — never pressed down, never above three-quarters full</li>
</ul>

<h3>Storage Before Collection</h3>
<p>Sealed containers are stored <strong>securely, upright, away from public access</strong> — a lockable store or dedicated lockable cabinet. You remain legally responsible for waste on your premises; an accessible sealed sharps bin in a shared corridor is a liability under both the Sharps Regulations 2013 and your Duty of Care.</p>

<h3>Documentation for Injectable Waste</h3>
<ol>
<li><strong>Hazardous waste consignment notes</strong> for every collection — medicinal and cytotoxic wastes are hazardous under the Hazardous Waste Regulations 2005</li>
<li>Notes retained for <strong>three years</strong></li>
<li>Your premises may need to be <strong>notified as a hazardous waste producer</strong> (registration requirement depends on your nation and quantities — confirm with your regulator or contractor)</li>
<li>Pharmaceutical waste carries EWC codes 18-01-08* (cytotoxic) and 18-01-09 (other medicinal) — confirm the codes on your consignment notes match what your contractor collects</li>
</ol>

<div class="callout callout-danger">
<h3>Never on the Trolley, Never in a Pocket</h3>
<p>Most injectable sharps injuries happen between use and disposal: the needle set down on the trolley "for a second", or carried across the room. The Sharps Regulations 2013 require disposal at the point of use. The container must come to the couch — the needle must never travel to the container.</p>
</div>

<h3>Pre-First-Client Checklist</h3>
<ol>
<li>Purple and yellow sharps containers assembled, dated, positioned at the couch</li>
<li>Orange clinical bag holder stocked</li>
<li>Soft medicinal / cytotoxic routes confirmed in writing with your contractor</li>
<li>Consignment note process confirmed — who fills it in, where notes are filed</li>
<li>Staff trained on the two-question sequence from the previous lesson</li>
<li>Spillage kit and incident reporting procedure available</li>
</ol>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>You can now classify every injectable waste item, apply the two-question sequence under pressure, and set up a compliant injectable waste station with the correct documentation. Module 9 moves from what to discard to how: point-of-use disposal and safe handling.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-beauty-professionals'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
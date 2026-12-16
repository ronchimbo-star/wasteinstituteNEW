/*
# Populate lessons for Clinical Waste Management for Beauty Professionals, modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
   the "Clinical Waste Management for Beauty Professionals" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Modules 1-4 already carry 12 lessons; this migration covers modules 5 (PPE)
     and 6 (cotton pads, wipes, gauze, and dressings) only.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'Why PPE Causes More Bin Errors Than Any Other Salon Waste', 20, 1,
'<h2>The PPE Problem</h2>
<p>Ask any salon waste contractor which stream causes the most contamination callbacks, and the answer is almost always personal protective equipment. Gloves, aprons, and masks are used constantly, disposed of dozens of times a day, and every single one must go somewhere. Because PPE sits at the boundary between <strong>healthcare waste</strong> and <strong>general waste</strong>, staff guess — and guessing is what creates mixed streams, rejected collections, and compliance exposure under the Environmental Protection Act 1990 Section 34.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>PPE is classified by <strong>what has contaminated it</strong>, not by what it is made of. A nitrile glove is not inherently clinical waste and not inherently general waste — its stream is decided by what touched it during the treatment.</p>
</div>

<h3>The Contamination Ladder</h3>
<p>HTM 07-01 and the Controlled Waste Regulations 2012 effectively sort used PPE into four levels of contamination. Learn this ladder and most PPE decisions become automatic:</p>

<table>
<thead>
<tr><th>Contamination Level</th><th>Typical Source</th><th>Correct Stream</th><th>EWC Code</th></tr>
</thead>
<tbody>
<tr><td>Uncontaminated, no fluid or product contact</td><td>Front-of-house mask, clean handling</td><td>General (municipal) waste</td><td>20-03-01</td></tr>
<tr><td>Hair, product residue, cosmetics — no fluids, no infection risk</td><td>Colouring gloves, waxing apron (no blood)</td><td>Offensive / hygiene waste (tiger stripe)</td><td>18-01-04</td></tr>
<tr><td>Blood or bodily fluids, but no medicine or chemical contact</td><td>Gloves after an infected or bleeding treatment</td><td>Orange — infectious clinical waste</td><td>18-01-03*</td></tr>
<tr><td>Medicine, chemical, or cytotoxic contact</td><td>Gloves used during botulinum toxin preparation</td><td>Yellow (or purple for cytotoxic)</td><td>18-01-09 / 18-01-08*</td></tr>
</tbody>
</table>

<h3>Why This Matters Legally</h3>
<p>Under EPA 1990 Section 34, your Duty of Care requires you to describe your waste accurately on transfer documentation. If orange clinical waste bags are full of gloves that were never contaminated with fluids, you are paying hazardous-treatment prices for waste that did not need them, and your documentation describes a waste you did not actually produce. Conversely, if bloodied gloves go into a hygiene-waste sack, you have misdescribed infectious waste — the downstream facility receives waste it was not permitted or prepared to treat, and the failure traces back to you.</p>

<h3>The Three Most Common Salon Errors</h3>
<ul>
<li><strong>Everything goes in the clinical bin</strong> — the safe-looking default that inflates your clinical waste volumes, your costs, and your carbon footprint</li>
<li><strong>Everything goes in general waste</strong> — the cheap default that puts fluid-contaminated PPE into the municipal stream, a clear Duty of Care breach</li>
<li><strong>Stream confusion after product changes</strong> — the salon introduces a peel, a chemical treatment, or an injectable service and nobody re-writes the PPE rules</li>
</ul>

<div class="callout callout-warning">
<h3>The Cost of the Safe-Looking Default</h3>
<p>A three-room salon that places every used glove in the orange stream can easily double its clinical waste tonnage. Because infectious waste is the most expensive stream to treat, the error can add hundreds of pounds per month — and it makes the segregation data in your transfer notes inconsistent with what an inspector observes.</p>
</div>

<h3>Practical Exercise</h3>
<p>List every PPE item used in your salon across one full day: gloves, aprons, masks, caps, shoe covers. For each item, write which treatments it touches, whether fluids, chemicals, or medicines are ever involved, and where it currently goes. This list becomes your working draft for the decision rules in the next lesson.</p>'),

  ('Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'Decision Rules: Which Bin for Every PPE Item', 15, 2,
'<h2>The One-Question Test</h2>
<p>For any piece of used PPE, ask: <strong>"What is the worst thing this item touched?"</strong> The answer — nothing, product, fluid, or medicine — determines the bin. Work through the examples until the logic is second nature.</p>

<h3>Worked Examples</h3>

<h4>Nitrile gloves worn for a standard waxing treatment, no bleeding</h4>
<p>No fluids, no medicine, but the gloves contacted wax, pre-wax oil, and skin during a treatment where infection risk cannot be excluded. <strong>Offensive / hygiene waste (tiger stripe).</strong> This is the correct home for the majority of beauty PPE.</p>

<h4>Gloves worn during a colour or bleach application</h4>
<p>Chemical product contact, but cosmetic chemicals are not medicines and the glove poses no infection risk. <strong>Offensive / hygiene waste</strong> — unless your waste contractor advises a dedicated chemical route for heavily saturated items, which some do for perming and straightening products. If saturated, check with your waste contractor.</p>

<h4>Gloves used when treating a client with a known infection, or a treatment that draws blood</h4>
<p>Fluid contamination with infection risk. <strong>Orange — infectious clinical waste, EWC 18-01-03*.</strong></p>

<h4>Gloves used to prepare or clean up after botulinum toxin or filler</h4>
<p>Medicine and, for toxin, cytotoxic contact. <strong>Yellow for general medicinal contact; purple for cytotoxic contact</strong>, following the same stream logic as the sharps they accompany.</p>

<h4>A disposable apron worn for a massage or spray tan</h4>
<p>No fluid or product contamination of concern. <strong>General waste</strong> is defensible; <strong>hygiene waste</strong> is the conservative choice if your salon produces any aprons after treatments involving sweat or product overspray. Most salons standardise on hygiene waste for all treatment aprons to keep the rule simple for staff.</p>

<h4>Face masks worn at reception all day</h4>
<p>No treatment contact at all. <strong>General (municipal) waste.</strong></p>

<div class="callout callout-warning">
<h3>The Saturation Rule</h3>
<p>If a PPE item is <strong>dripping, saturated, or heavy with fluid</strong>, it moves up a stream regardless of the original treatment. A lightly soiled glove may be offensive waste; a blood-soaked glove is orange-stream infectious waste. When in doubt, treat saturation as the deciding factor and confirm unusual cases with your waste contractor.</p>
</div>

<h3>The Salon PPE Decision Table</h3>
<table>
<thead>
<tr><th>Item</th><th>Worst Contact</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Waxing gloves (no bleeding)</td><td>Product, skin</td><td>Tiger stripe hygiene</td></tr>
<tr><td>Colouring gloves</td><td>Cosmetic chemical</td><td>Tiger stripe hygiene</td></tr>
<tr><td>Gloves after a bleeding or infected-client treatment</td><td>Blood / fluid</td><td>Orange clinical</td></tr>
<tr><td>Gloves after toxin or filler prep</td><td>Medicine / cytotoxic</td><td>Yellow / purple</td></tr>
<tr><td>Treatment apron</td><td>Product, sweat</td><td>Tiger stripe hygiene</td></tr>
<tr><td>Reception mask</td><td>Nothing</td><td>General waste</td></tr>
<tr><td>Couch roll used without fluids</td><td>Nothing</td><td>General waste</td></tr>
<tr><td>Couch roll with blood or fluid</td><td>Fluid</td><td>Orange clinical</td></tr>
</tbody>
</table>

<h3>Drill: Staff Spot Checks</h3>
<p>Once a week, pick three used PPE items at the point of disposal (before they enter a sack) and ask a team member which bin each belongs in. Log the results. Two consecutive weeks of correct answers across the team is your evidence of effective training; wrong answers identify exactly which rule needs re-teaching.</p>'),

  ('Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'Setting Up PPE Disposal at Every Workstation', 15, 3,
'<h2>Design So the Right Bin Is Always Closest</h2>
<p>PPE is disposed of dozens of times a day at multiple points in the salon. Compliance is not achieved by teaching staff a table — it is achieved by <strong>placing the right bins where each type of PPE is actually removed</strong>, so the correct choice is also the easy choice.</p>

<h3>Mapping PPE Removal Points</h3>
<ul>
<li><strong>Styling and colour stations</strong> — gloves and capes removed here; a hygiene-waste pedal bin at each station pair removes walk-across-the-salon carrying</li>
<li><strong>Waxing and treatment rooms</strong> — hygiene waste plus an orange clinical bag holder for the rare fluid-contaminated item; side by side, clearly labelled</li>
<li><strong>Aesthetics or injectable room (if applicable)</strong> — yellow and purple containers plus sharps bins, per the injectable modules later in this course</li>
<li><strong>Reception</strong> — general waste only; no clinical bins at reception, so nothing fluid-contaminated is ever carried there</li>
</ul>

<h3>Labelling That Survives a Busy Day</h3>
<table>
<thead>
<tr><th>Bin</th><th>Label Text</th><th>Colour Cue</th></tr>
</thead>
<tbody>
<tr><td>Hygiene waste</td><td>"Gloves and aprons from treatments — NO blood, NO chemicals"</td><td>Tiger stripe bag or lid</td></tr>
<tr><td>Orange clinical</td><td>"Blood or fluid contaminated items ONLY"</td><td>Orange bag, orange lid</td></tr>
<tr><td>General waste</td><td>"Nothing used in treatments"</td><td>Black / standard</td></tr>
<tr><td>Yellow / purple</td><td>"Medicinal / cytotoxic — injectables only"</td><td>Yellow / purple lid</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Consistency Beats Sophistication</h3>
<p>It is better for every station to use the same two-bin arrangement (hygiene plus clinical where needed) than for each room to have a bespoke setup. Staff move between stations all day; identical layouts prevent the muscle-memory errors that cause most mis-sorts.</p>
</div>

<h3>The Weekly PPE Audit</h3>
<ol>
<li>Open the top of each hygiene sack and check for orange-stream items (bloodied PPE, saturated dressings)</li>
<li>Check each orange clinical bag for clean gloves and uncontaminated aprons that belong in hygiene waste</li>
<li>Check general waste bins at stations for any treatment-used PPE</li>
<li>Record findings, correct the bin labels or positions where errors cluster, and re-brief the team member involved</li>
</ol>
<p>Five minutes a week prevents contamination callbacks, rejected collections, and the inflated clinical waste volumes that mis-sorted PPE causes.</p>

<h3>Your PPE Setup Checklist</h3>
<ul>
<li>Every treatment station has a pedal-operated bin within arm''s reach of PPE removal</li>
<li>Bin labels state what goes in and — equally important — what does not</li>
<li>Orange clinical bags appear only in rooms where fluids can genuinely occur</li>
<li>A laminated copy of the PPE decision table is displayed at each disposal point</li>
<li>The weekly audit is logged with date, findings, and corrective action</li>
</ul>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You can now classify every PPE item by contamination level, assign it to the correct stream, and position bins so the right choice is automatic. Module 6 applies the same logic to the most voluminous waste in any salon: cotton pads, wipes, gauze, and dressings.</p>
</div>'),

  ('Cotton Pads, Wipes, Gauze, and Dressings: Bloodied vs. Non-Bloodied',
   'The Volume Champions: Classifying Your Biggest Waste Stream', 20, 1,
'<h2>Why These Items Deserve Their Own Module</h2>
<p>Cotton pads, wipes, gauze, tissues, and dressings are used in larger quantities than any other consumable in a beauty salon — and they generate more segregation errors than any other waste category. A single facial can use five to ten items; a waxing appointment can use more. Get this stream right and your clinical waste volumes drop, your costs fall, and your documentation becomes accurate. Get it wrong and you either pay clinical-waste prices for general waste or send infectious items to landfill.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The decisive question is always: <strong>is there blood or bodily fluid present, and could the item pose an infection risk?</strong> Not "was it used on a client" — that would make every cotton pad clinical waste, which the law does not require.</p>
</div>

<h3>The Classification Map</h3>
<table>
<thead>
<tr><th>Item and Use</th><th>Contamination</th><th>Stream</th><th>EWC Code</th></tr>
</thead>
<tbody>
<tr><td>Cotton pad used for toner or cleanser</td><td>Cosmetic product only</td><td>General or hygiene waste</td><td>20-03-01 / 18-01-04</td></tr>
<tr><td>Wipe used to remove make-up</td><td>Cosmetics, skin cells</td><td>General or hygiene waste</td><td>20-03-01 / 18-01-04</td></tr>
<tr><td>Cotton pad with blood specks after extraction</td><td>Blood present</td><td>Orange clinical</td><td>18-01-03*</td></tr>
<tr><td>Gauze used on a broken or grazed skin</td><td>Blood or serous fluid</td><td>Orange clinical</td><td>18-01-03*</td></tr>
<tr><td>Dressing applied after waxing on broken skin</td><td>Blood / exudate</td><td>Orange clinical</td><td>18-01-03*</td></tr>
<tr><td>Wipe used on equipment after a fluid spillage</td><td>Blood / fluid</td><td>Orange clinical</td><td>18-01-03*</td></tr>
<tr><td>Wipe soaked in disinfectant or acetone</td><td>Chemical</td><td>Check with your waste contractor — small volumes often hygiene; saturated chemical wipes may need a dedicated route</td><td>18-01-06*</td></tr>
</tbody>
</table>

<h3>The Extraction Problem</h3>
<p>Facials with comedone extraction are the classic grey area. A pad with a tiny blood speck after extraction is technically blood-contaminated and belongs in the orange stream. Two practical responses:</p>
<ul>
<li><strong>Manage the decision at the couch</strong> — the practitioner knows whether blood was drawn; a small orange bag or bin in the treatment room catches these items immediately</li>
<li><strong>Standardise the rule</strong> — some salons adopt a blanket rule that all post-extraction pads go to orange. This is compliant and simple, at the cost of slightly higher clinical volumes. Choose the rule your team can execute consistently</li>
</ul>

<h3>What the Law Requires</h3>
<p>Under EPA 1990 Section 34 you must classify and describe your waste correctly; under the Hazardous Waste Regulations 2005, infectious clinical waste (EWC 18-01-03*) is hazardous waste requiring consignment notes and authorised treatment. The Controlled Waste Regulations 2012 determine which salon wastes are controlled at all. The practical consequence: <strong>blood-contaminated dressings must never enter general waste or a hygiene sack</strong>, and clean consumables do not need to be downgraded into the clinical stream just because they were used on a client.</p>

<h3>Practical Exercise</h3>
<p>For one week, place a tally sheet in each treatment room. Each time an item is disposed, tick one column: general, hygiene, or orange clinical. At the end of the week you will know your true stream mix — most salons are surprised how small the orange column really is, and how large the hygiene column could be if staff stopped defaulting everything into the clinical bin.</p>'),

  ('Cotton Pads, Wipes, Gauze, and Dressings: Bloodied vs. Non-Bloodied',
   'Decision Rules and Worked Examples', 15, 2,
'<h2>The Blood Test</h2>
<p>One question decides almost every item in this category: <strong>"Is there blood or bodily fluid on it?"</strong> If yes, and the item came from a treatment context, it goes to orange clinical. If no, it goes to hygiene waste (tiger stripe) — or general waste for front-of-house items with no treatment contact.</p>

<h3>Worked Examples</h3>

<h4>A cotton pad used to apply toner before a facial</h4>
<p>Cosmetic residue, no blood. <strong>Hygiene waste</strong> — or general waste if your contractor confirms they accept beauty consumables in the municipal stream. Hygiene is the consistent salon standard.</p>

<h4>A pad with a small blood speck after an extraction</h4>
<p>Blood present, infection risk cannot be excluded. <strong>Orange clinical, EWC 18-01-03*.</strong></p>

<h4>Gauze used to press a waxing area after a strip was removed from broken skin</h4>
<p>Serous fluid or blood. <strong>Orange clinical.</strong></p>

<h4>A dressing removed at the client''s next appointment, wound healed</h4>
<p>Assess the dressing itself: exudate or blood staining means <strong>orange</strong>; a clean, dry dressing on intact healed skin is <strong>hygiene waste</strong>.</p>

<h4>A manicure wipe soaked in acetone</h4>
<p>Chemical contact. Small, dry-ish wipes in modest daily volumes are typically accepted in hygiene waste, but heavily saturated chemical wipes may require a dedicated chemical route. <strong>Check with your waste contractor</strong> — never place solvent-soaked waste in general waste.</p>

<h4>A disinfectant wipe used to clean a couch after a normal treatment (no spillage)</h4>
<p>Chemical residue, no fluids. <strong>Hygiene waste.</strong></p>

<h4>A wipe used after cleaning up spilled blood</h4>
<p>Blood contamination. <strong>Orange clinical</strong> — and the spillage itself should have been managed under your blood and body fluid spillage procedure.</p>

<div class="callout callout-warning">
<h3>The Grey Zone: "It Might Have Blood On It"</h3>
<p>Staff often cannot tell whether a faint stain is blood or product. The safe default is <strong>orange clinical</strong> — but if your orange volumes balloon because of uncertainty, tighten the process instead: extract over gauze, use a fresh pad the moment blood appears, and place the item straight into the orange bag at the couch. Deciding at the point of use eliminates the guesswork at the bin.</p>
</div>

<h3>The Team Decision Tree</h3>
<p>Display this at every disposal point:</p>
<ol>
<li><strong>Is there blood or bodily fluid on the item?</strong> — if yes, orange clinical</li>
<li><strong>No fluids, but used in a treatment?</strong> — hygiene waste (tiger stripe)</li>
<li><strong>Never used in a treatment?</strong> — general waste</li>
<li><strong>Saturated with chemicals (acetone, solvents, perming agents)?</strong> — do not bin it in general waste; use the agreed chemical route or hold for contractor advice</li>
<li><strong>Still unsure?</strong> — orange clinical, and note the case for your next team huddle</li>
</ol>

<h3>Training the Decision at the Couch</h3>
<ul>
<li>Blood-contaminated items go directly into the orange bag <strong>while the practitioner is still gloved</strong> — never set them on the trolley to sort later</li>
<li>The orange bag lives on a wall bracket or stand inside the treatment room, not in a corridor</li>
<li>New starters shadow three facials and three waxing appointments, disposing every item themselves under supervision</li>
</ul>'),

  ('Cotton Pads, Wipes, Gauze, and Dressings: Bloodied vs. Non-Bloodied',
   'Streamlining Disposal: Checklists and Volume Reduction', 15, 3,
'<h2>Reducing Volume Without Reducing Safety</h2>
<p>Once classification is correct, the next win is <strong>volume reduction</strong>. Salons that segregate properly typically find their orange clinical waste falls by half or more, and hygiene waste becomes the main treatment stream. Both matter: clinical waste costs several times more per kilogram than hygiene waste, and lower incineration volumes reduce your environmental footprint.</p>

<h3>Practical Volume Controls</h3>
<ul>
<li><strong>Use only what the treatment needs</strong> — a pad per step, not a pad per wipe of habit</li>
<li><strong>Decant products</strong> rather than wiping from full-size bottles, reducing over-saturated pads</li>
<li><strong>Choose washable couch covers and gowns</strong> for non-fluid treatments, reserving disposables for clinical contexts</li>
<li><strong>Right-size your bags</strong> — an orange bag in every room "just in case" invites overfilling of the wrong stream; keep orange bags only where fluids genuinely occur</li>
</ul>

<h3>Your Daily Disposal Checklist</h3>
<ol>
<li>Every treatment room has hygiene waste and (where relevant) an orange clinical bag, both pedal-operated</li>
<li>Blood-contaminated items enter the orange bag at the couch, never on the trolley</li>
<li>No dressings, gauze, or pads in any general waste bin at treatment stations</li>
<li>Bags are tied and replaced before overfilling — never compressed down</li>
<li>The weekly stream audit (check the tops of sacks for mis-sorted items) is logged</li>
</ol>

<h3>A Worked Volume Example</h3>
<table>
<thead>
<tr><th>Weekly Items</th><th>All-Orange Default</th><th>Correctly Segregated</th></tr>
</thead>
<tbody>
<tr><td>Cotton pads and wipes (clean use)</td><td>Orange clinical</td><td>Hygiene waste</td></tr>
<tr><td>Post-extraction pads with blood</td><td>Orange clinical</td><td>Orange clinical</td></tr>
<tr><td>Reception tissues and paper</td><td>Orange clinical</td><td>General waste</td></tr>
<tr><td>Typical stream mix</td><td>~100% clinical</td><td>~15% clinical, ~60% hygiene, ~25% general</td></tr>
</tbody>
</table>
<p>The correctly segregated salon pays clinical waste prices on a fraction of its treatment waste — typically saving hundreds of pounds per month at three-room scale.</p>

<div class="callout callout-danger">
<h3>The One Error That Attracts Enforcement</h3>
<p>Blood-contaminated dressings found in general waste or a council hygiene collection is the finding most likely to trigger a formal Duty of Care investigation. It is visible, it is unambiguous, and it demonstrates that infectious waste left your premises undescribed and untreated. Make the couch-side orange bag non-negotiable in every treatment room.</p>
</div>

<h3>Practical Exercise: Baseline Your Streams</h3>
<p>Weigh or estimate your waste volumes for one week: general, hygiene, and orange clinical. Record the figures and your collection costs. Then apply the decision rules from this module for a month and re-measure. The difference is your proof of improvement — and the first real waste data your salon has ever produced, which is exactly the habit the later modules on documentation and carrier management build on.</p>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can now classify every cotton pad, wipe, gauze square, and dressing in your salon, decide at the point of use, and reduce clinical volumes safely. Module 7 turns to the streams with the most specific rules of all: waxing, nail, and chemical waste.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-beauty-professionals'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
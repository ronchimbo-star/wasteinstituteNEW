/*
# Populate lessons for Best Practice Tattoo Studio course modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
   the "Best Practice Tattoo Studio Clinical Waste Setup" course, matching the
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
  ('Ink, Pigment, and Chemical Waste: Managing Leftover Ink and Contaminated Consumables',
   'How Tattoo Ink Becomes Regulated Waste', 20, 1,
'<h2>The Moment Ink Changes Category</h2>
<p>A sealed bottle of tattoo ink sitting in your cupboard is a product. The moment ink leaves that bottle — into a cap, onto a mixing pot, onto the client''s skin, or back-contaminated by a used tool — it stops being a product and starts being <strong>waste</strong>. That change of status is the single most misunderstood point in studio waste management, and it is where most ink-related compliance failures begin.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Ink that has been <strong>poured into caps, mixed, contacted equipment or skin, or back-dipped</strong> cannot be returned to its bottle. It is clinical waste contaminated with a chemical product. Never decant leftover ink back into the supply bottle — one contaminated bottle can turn an entire stock into waste.</p>
</div>

<h3>The Three Ink Situations</h3>
<table>
<thead>
<tr><th>Situation</th><th>Status</th><th>Route</th></tr>
</thead>
<tbody>
<tr><td>Sealed, in-date, unopened bottle</td><td>Product</td><td>Stock — usable or keep as stock</td></tr>
<tr><td>Opened, but dispensed into a cap and unused</td><td>Waste</td><td>Clinical waste route (ink cap and all)</td></tr>
<tr><td>Opened bottle still usable but past date</td><td>Chemical waste</td><td>Contractor chemical route — never the bag, never the sink</td></tr>
</tbody>
</table>

<h3>Why Leftover Ink Is a Real Hazard</h3>
<ul>
<li>Pigments and carriers are <strong>chemical substances</strong> — under COSHH 2002 you must assess the risks of exposure to them, including at disposal</li>
<li>Leftover ink is contaminated with skin flora and, during a session, blood — making it both a chemical and an infection risk</li>
<li>Poured down the sink, pigments and carriers enter the water system — water companies prohibit disposal of chemical waste to drains, and pigments can pass through treatment works</li>
<li>Crushed in general waste, ink can splatter onto waste handlers — the people your Duty of Care exists to protect</li>
</ul>

<h3>What the Byelaws and Guidance Expect</h3>
<p>Local authority byelaws require all waste arising from treatment to go into suitable covered, leak-proof receptacles — and that includes liquid waste like ink. Leftover ink and used ink caps should be collected in a <strong>designated clinical waste container</strong> and disposed of through a licensed waste provider. Any unused ink that cannot be stored hygienically once opened should be treated as waste and disposed of in line with clinical waste rules.</p>

<h3>Your Ink Inventory Duties Under COSHH</h3>
<ul>
<li>Obtain and file <strong>safety data sheets (SDS)</strong> for every ink brand and pigment range you stock</li>
<li>Keep a simple inventory: brand, colour range, batch, expiry — so expired stock is caught before it is opened</li>
<li>Store inks away from heat and sunlight, sealed, off the floor, in their original containers with labels intact</li>
<li>Record how waste ink is handled — the COSHH assessment covers its disposal route too</li>
</ul>

<div class="callout callout-warning">
<h3>The Sink Temptation</h3>
<p>Rinsing ink caps and mixing pots at the washroom sink feels routine, but it puts pigment and carrier chemicals into the drain. Some contractors supply sealed waste ink containers precisely to avoid this. Check with your waste contractor what your service covers, and make the answer a written rule in your waste policy.</p>
</div>

<h3>Practical Exercise</h3>
<p>Walk your ink cupboard today. List every opened bottle and every out-of-date bottle. Decide, item by item: keep (sealed, in date), chemical waste (expired or unusable), or clinical waste rule going forward (dispense only what the session needs). That list drives the storage decisions in the next lesson.</p>'),

  ('Ink, Pigment, and Chemical Waste: Managing Leftover Ink and Contaminated Consumables',
   'Handling Waste Ink, Expired Stock, and Contaminated Consumables', 15, 2,
'<h2>The Daily Ink Routine</h2>
<p>Ink waste is managed at two moments: <strong>at the station during and after each session</strong>, and <strong>in the cupboard when stock expires</strong>. Get both routines written down and the whole stream becomes routine.</p>

<h3>At the Station: After Each Session</h3>
<ol>
<li><strong>Used ink caps</strong> — caps with residual ink go whole into the clinical waste bag or a designated waste container. Never rinse and reuse caps; single-use caps are cheap, cross-contamination is not</li>
<li><strong>Unused dispensed ink</strong> — cap it, bag it, done. It is waste now</li>
<li><strong>Mixing pots and stirrers</strong> — single-use pots and disposable stirrers go into the clinical waste stream with the ink residue inside</li>
<li><strong>Bottles of ink opened for the session</strong> — wipe the neck, cap tightly, return to the cupboard. If the bottle itself has been contaminated (dripped cap, contact with used tools), treat the bottle as waste ink and dispose of it via the clinical or chemical route per your contractor''s guidance</li>
</ol>

<h3>In the Cupboard: Expired and Unwanted Stock</h3>
<ul>
<li><strong>Expired unopened bottles</strong> are <strong>chemical waste</strong>, not clinical — they are unused chemical products. Collect them in a dedicated container and arrange disposal through your contractor. Never bin them, never pour them out</li>
<li><strong>Discontinued colours or brands</strong> you will never use follow the same chemical waste route while sealed</li>
<li><strong>Partially used bottles you will not finish</strong> — ask your contractor whether they want them in the chemical stream with the residue inside; practices vary, so confirm and write the answer down</li>
</ul>

<div class="callout callout-warning">
<h3>Never These Three Things</h3>
<p>No waste ink, expired ink, or pigment concentrate ever goes: <strong>1)</strong> down any drain, <strong>2)</strong> into any colour bag or general waste, <strong>3)</strong> back into a supply bottle. If you catch yourself doing any of the three, stop and check with your waste contractor before your next collection.</p>
</div>

<h3>Contaminated Consumables: The Supporting Cast</h3>
<table>
<thead>
<tr><th>Item</th><th>Why It Is Contaminated</th><th>Route</th></tr>
</thead>
<tbody>
<tr><td>Ink caps and mixing pots</td><td>Residual pigment contacting session tools and skin</td><td>Clinical waste</td></tr>
<tr><td>Stencil paper (used)</td><td>Contacted client skin</td><td>Clinical waste</td></tr>
<tr><td>Green soap bottles/spray heads (unreclaimable)</td><td>Contaminated during session use</td><td>Clinical waste — confirm with contractor</td></tr>
<tr><td>Aftercare sachets opened at the chair</td><td>Contacted hands or skin during application</td><td>Clinical waste if contaminated; unopened spares are stock</td></tr>
<tr><td>Barrier film and couch roll (used)</td><td>Ink and skin contact during the session</td><td>Clinical waste</td></tr>
<tr><td>Autoclave bags/pouches (used)</td><td>Processed reusables inside are reprocessed; the empty pouch outer is clean</td><td>Pouch outer to municipal; contents per reprocessing SOP</td></tr>
</tbody>
</table>

<h3>Worked Example: A Full Day''s Ink Waste</h3>
<p>A two-chair studio running two long sessions produces: roughly 8–15 used ink caps, 2–4 mixing pots, leftover dispensed colour from custom mixes, and one partially used green soap spray. The compliant end-of-day picture: all caps, pots, and mixed leftovers in clinical waste; the green soap bottle wiped and returned (or replaced if contaminated); zero ink in any drain; zero ink in any black bag; nothing returned to a supply bottle. That is the standard your written procedure should describe.</p>

<h3>Practical Exercise</h3>
<p>Write your studio''s one-page ink waste procedure covering: caps and pots at the station, opened bottles, expired stock, and the three nevers (drain, bag, pour-back). Date and sign it, and file it in your waste management file.</p>'),

  ('Ink, Pigment, and Chemical Waste: Managing Leftover Ink and Contaminated Consumables',
   'Setting Up Your Ink Waste System: Containers, Storage, and Checks', 15, 3,
'<h2>Containers for the Ink Stream</h2>
<p>Depending on what your waste contractor supports, waste ink is managed in one of two ways:</p>
<table>
<thead>
<tr><th>Approach</th><th>How It Works</th><th>Best For</th></tr>
</thead>
<tbody>
<tr><td>Caps and pots in clinical waste</td><td>Used caps, pots, and wipes with residual ink go into the yellow clinical stream with everything else contaminated</td><td>Most small studios — simplest compliant default</td></tr>
<tr><td>Designated waste ink container</td><td>A sealed contractor-supplied container collects waste ink/liquid; collected separately, often with consignment paperwork</td><td>Higher-volume studios, heavy custom mixing</td></tr>
</tbody>
</table>
<p>Ask your contractor which model your contract supports. Whichever applies, the rules are identical: sealed containers, correct labelling, and never any drain or pour-back.</p>

<h3>Storage Rules for Ink and Chemicals</h3>
<ul>
<li>Store all inks and chemical products <strong>in original labelled containers</strong>, upright, with lids closed</li>
<li>Keep them <strong>off the floor</strong> and away from direct sunlight and heat sources</li>
<li>Separate chemical storage (expired stock awaiting collection, concentrates) from working stock — a small lockable box or cabinet is enough</li>
<li>Keep safety data sheets filed where staff can find them, with the inventory</li>
</ul>

<div class="callout callout-info">
<h3>COSHH Basics for Studios</h3>
<p>The Control of Substances Hazardous to Health Regulations 2002 require you to assess the risks from hazardous substances you use — tattoo inks, green soap, disinfectants, and cleaning chemicals all count. Your assessment should cover storage, use, and <strong>disposal</strong> of each. Keep the assessment with the SDS file and review it when you change brands.</p>
</div>

<h3>Your Ink Waste Setup Checklist</h3>
<ol>
<li>Decision made with your contractor: clinical-stream caps vs designated waste ink container — recorded in your waste policy</li>
<li>Used caps and pots go to the correct stream at every station — no rinsing, no reusing</li>
<li>A chemical storage point exists for expired and unused sealed stock</li>
<li>SDS file and inventory are current — every brand you stock is covered</li>
<li>The three nevers (no drain, no bag, no pour-back) are written and displayed</li>
<li>Waste ink handling is included in your COSHH assessment</li>
<li>Expiry check of the ink cupboard is scheduled — quarterly is plenty for most studios</li>
</ol>

<h3>Practical Drill</h3>
<p>Run a five-minute end-of-day drill with your team this week: everyone clears their station ink waste to the correct stream while a second person observes against the checklist. Log the result. Repeat monthly until it is boring — boring is the goal.</p>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>Your ink and chemical waste now has a compliant home: caps and pots into the clinical stream, expired stock into the chemical route, and no drain, bag, or pour-back anywhere in the studio. Module 6 turns to the biggest bag in your waste stream — the contaminated consumables.</p>
</div>'),

  ('Gloves, Wipes, Paper Towels, and Barriers: The Contaminated Consumables Stream',
   'What Goes in the Yellow Bag — and Why', 20, 1,
'<h2>The Biggest Bag in the Studio</h2>
<p>By weight, contaminated consumables are your largest clinical waste stream: gloves, wipes, gauze, paper towels, couch roll, barriers, aprons. Because the items are ordinary, artists treat them casually — and that is exactly where classification failures creep in. The rule never changes: <strong>the item''s contact history decides, not the item itself</strong>.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Gloves, wipes, cotton pads, and paper towels that have contacted <strong>blood, bodily fluid, ink, or the client''s skin during treatment</strong> are clinical waste and must be kept separate from general refuse in yellow bags. Mixing them with household or business waste breaks waste regulations and exposes cleaners, waste handlers, and the public to risk.</p>
</div>

<h3>The Consumables Inventory</h3>
<table>
<thead>
<tr><th>Item</th><th>Typical Contact</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Gloves worn while tattooing</td><td>Blood, ink, skin</td><td>Clinical</td></tr>
<tr><td>Gloves worn for cleaning only (no blood/ink)</td><td>Disinfectant, surfaces</td><td>Clinical if contaminated during cleaning of treatment areas; otherwise confirm with contractor</td></tr>
<tr><td>Wipes used on the tattoo site</td><td>Blood, ink</td><td>Clinical</td></tr>
<tr><td>Wipes used on sealed clean surfaces</td><td>Disinfectant only</td><td>Confirm with contractor — often clinical by studio policy</td></tr>
<tr><td>Paper towels dabbing the site</td><td>Blood, ink</td><td>Clinical</td></tr>
<tr><td>Paper towels drying clean hands</td><td>Water only</td><td>Municipal</td></tr>
<tr><td>Couch roll under the client</td><td>Skin and ink contact</td><td>Clinical</td></tr>
<tr><td>Barrier film / couch covers (used)</td><td>Skin, ink, occasional blood</td><td>Clinical</td></tr>
<tr><td>Aprons/sleeves worn during tattooing</td><td>Ink and blood spatter</td><td>Clinical</td></tr>
<tr><td>Gauze from the setup tray</td><td>Sterile packaging contact until used</td><td>Municipal until used at the site; clinical after</td></tr>
</tbody>
</table>

<h3>Why the Separation Matters So Much</h3>
<ul>
<li><strong>Legal:</strong> the Controlled Waste Regulations 2012 and your Duty of Care require correct classification; bag contents are described on your transfer documentation</li>
<li><strong>Human:</strong> everyone who touches your black bags — cleaners, porters, sorters — trusts that they hold no bloodied items. One bloodied glove in general waste breaks that trust</li>
<li><strong>Financial:</strong> over-filling yellow bags with genuinely clean waste inflates a much more expensive disposal route</li>
<li><strong>Investigative:</strong> if your general waste is inspected and clinical items are found in it, the enforcement conversation starts badly and continues for months</li>
</ul>

<h3>The Volume Reality</h3>
<p>A busy two-chair studio fills a clinical waste bag well within a working day. This is why the byelaws require receptacles to be emptied or bags changed <strong>at least once every working day</strong>. Plan your bag and bin inventory around daily change — not "when it looks full".</p>

<h3>Practical Exercise</h3>
<p>Tomorrow, watch one full session from setup to breakdown and list every consumable in order of use, marking each clinical or municipal the moment it is used. Most artists find two or three items they had been bagging wrong. Add corrections to your written decision list.</p>'),

  ('Gloves, Wipes, Paper Towels, and Barriers: The Contaminated Consumables Stream',
   'Bin Placement, Bag Discipline, and the Daily Change Routine', 15, 2,
'<h2>Bins at the Workstation</h2>
<p>Every station needs a <strong>lidded, foot-pedal-operated bin</strong> lined with a yellow bag, positioned like the sharps container: within reach, so used gloves and wipes drop straight in without walking across the room.</p>

<h3>Bin Standards</h3>
<ul>
<li><strong>Pedal operated</strong> — hands that just handled contaminated items must never lift a bin lid</li>
<li><strong>Lidded</strong> — a covered receptacle is a byelaw requirement, not a preference</li>
<li><strong>Washable</strong> — smooth surfaces that can be cleaned and disinfected between bag changes</li>
<li><strong>Right size</strong> — big enough for a day''s session waste, small enough to force daily emptying</li>
<li><strong>Distinct from every other bin</strong> — a yellow-lined pedal bin should never be adjacent to an identical black-lined one; colour and position must make misreach impossible</li>
</ul>

<h3>Bag Discipline</h3>
<ol>
<li>Line the bin with a yellow clinical waste bag, folded over the rim so the bag stays visible and openable by pedal</li>
<li><strong>Never overfill</strong> — seal when roughly three-quarters full</li>
<li>Seal with a <strong>swan-neck twist</strong> and secure with tape or a cable tie as your contractor requires</li>
<li>Label the sealed bag with the studio name at the moment of sealing</li>
<li>Replace the liner immediately; wipe and disinfect the bin if the bag leaked or the interior is soiled</li>
</ol>

<div class="callout callout-warning">
<h3>The Daily Rule Is Legal, Not Cosmetic</h3>
<p>The byelaws require receptacles to be emptied, or bags changed, at least once every working day. A bag left sitting half-full overnight is a byelaw breach even if nothing went wrong — and a full bin at closing time that "can wait until tomorrow" is exactly how Monday-morning overflow reaches a general waste bin. Daily change is the standard: build it into the closing routine like locking the door.</p>
</div>

<h3>The Closing Routine</h3>
<ol>
<li>Seal and label every clinical waste bag from the day, at every station and washroom</li>
<li>Carry sealed bags — by hand, tied, never dragged — to the secure storage area</li>
<li>Replace liners, wipe down bins and pedal surfaces</li>
<li>Check sharps containers (fill level, temporary closure) — Module 3''s checklist</li>
<li>Confirm the storage area is locked and the biohazard sign is in place</li>
</ol>

<h3>Common Bag Failures</h3>
<table>
<thead>
<tr><th>Failure</th><th>Fix</th></tr>
</thead>
<tbody>
<tr><td>Clinical items found in black bags</td><td>Re-brief the team; move municipal bins away from stations so there is no "closest bin" error</td></tr>
<tr><td>Bags overfilled and splitting</td><td>Change at three-quarters; size bins to a day''s volume</td></tr>
<tr><td>Bags unlabelled at collection</td><td>Label at sealing, not at pickup; keep markers at each station</td></tr>
<tr><td>Hand-lifted lids used at dirty stations</td><td>Replace with pedal bins — no exceptions at treatment stations</td></tr>
<tr><td>Bag left overnight in the treatment room</td><td>Daily change rule enforced in the written closing routine</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Print the closing routine as a laminated checklist and run it verbatim for a full week. Score each day honestly. Any repeated miss is a design problem (wrong bin size, wrong location), not a discipline problem — fix the design.</p>'),

  ('Gloves, Wipes, Paper Towels, and Barriers: The Contaminated Consumables Stream',
   'Cleaning Waste, Spills, and Module Drills', 15, 3,
'<h2>The Cleaning Grey Zone</h2>
<p>Cleaning produces its own waste, and it is the most argued-over stream in any studio. The governing question is unchanged: <strong>what did the item contact?</strong></p>
<ul>
<li><strong>Wipes and cloths used on treatment surfaces, chairs, or armrests between clients</strong> — these surfaces carry skin contact and occasional blood/ink, so the wipes are <strong>clinical</strong></li>
<li><strong>Wipes used on general areas (door handles, front desk, bathroom)</strong> — typically municipal unless visibly soiled; <strong>confirm with your contractor</strong> and set one written rule</li>
<li><strong>Disinfectant wipes from sealed canisters used per instructions</strong> — follow your written rule; consistency matters more than the precise line, as long as bloodied items never leave the clinical stream</li>
</ul>

<div class="callout callout-info">
<h3>Set the Rule Once</h3>
<p>Grey-zone items cause failures because each artist decides independently, day by day. Decide once with your waste contractor, write the answer into your waste policy, and display it at the bins. Consistency is the compliance outcome inspectors actually look for.</p>
</div>

<h3>Blood and Ink Spills</h3>
<p>Spills from tattooing are common and manageable with a prepared kit:</p>
<ol>
<li><strong>Cordon and warn</strong> — keep clients and colleagues away</li>
<li><strong>Gloves and apron on</strong> before touching anything</li>
<li>Cover the spill with absorbent granules or disposable cloths (a commercial spill kit is easiest)</li>
<li>Apply disinfectant effective against bloodborne viruses, per the product''s contact time</li>
<li>Remove all contaminated material as <strong>clinical waste</strong> — wipes, granules, gloves, and apron all go in the yellow stream</li>
<li>Clean and dry the area; document the spill and any cause (overfilled bin, leaking bag, dropped container)</li>
</ol>
<p>Keep a spill kit at the washroom: absorbent granules or cloths, a bloodborne-virus-effective disinfectant, gloves and apron, scoop and scraper, and clinical waste bags. Check it monthly.</p>

<h3>Drills for the Consumables Stream</h3>
<ul>
<li><strong>Weekly five-point check:</strong> pedals working, liners correct colour, bags under three-quarters, labels stocked, no clinical items spotted in any black bag</li>
<li><strong>Monthly bag audit:</strong> open one municipal bag (gloved, with tongs) and scan for clinical items — ten seconds of checking catches months of drift</li>
<li><strong>Quarterly spill drill:</strong> run the spill procedure end-to-end on a simulated spill; time it and log it</li>
<li><strong>Induction rule:</strong> no artist works a paid session until they have demonstrated the bin and bag routine</li>
</ul>

<h3>Your Consumables Setup Checklist</h3>
<ol>
<li>Pedal bin with yellow liner at every station and treatment-area washroom</li>
<li>Municipal bins physically separated from clinical bins — never side by side</li>
<li>Cleaning-waste rule written, displayed, and followed</li>
<li>Spill kit stocked and checked monthly</li>
<li>Daily closing routine includes bag sealing, labelling, and storage move</li>
</ol>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>Your studio''s biggest waste stream now runs on rails: correct classification, pedal bins at every station, daily sealed and labelled bags, and a practiced spill response. Module 7 moves from consumables to layout — designing waste stations into the studio itself.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'best-practice-tattoo-studio-clinical-waste-setup'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
/*
# Populate lessons for Managing Hazardous Waste (Tattoo & Piercing Studios) modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
   the "Managing Hazardous Waste in Tattoo & Piercing Studios" course, matching the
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
   'How Tattoo Ink Becomes Regulated Chemical Waste', 20, 1,
'<h2>The Moment Ink Changes Category</h2>
<p>A sealed bottle of ink in your cupboard is a product under COSHH 2002. The moment ink leaves the bottle — into a cap, a mixing pot, onto skin, or back-contaminated by a used tool — it becomes <strong>waste</strong>: a chemical substance contaminated with biological material. The hazardous-waste studio manages both halves of that status: the chemical (COSHH, storage, disposal route) and the biological (clinical stream discipline).</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Ink poured into caps, mixed, or back-dipped can never return to the bottle. It is contaminated waste. Never decant leftover ink back into supply — one contaminated bottle converts a stock into a chemical waste problem.</p>
</div>

<h3>The Four Ink Situations</h3>
<table>
<thead>
<tr><th>Situation</th><th>Status</th><th>Route</th></tr>
</thead>
<tbody>
<tr><td>Sealed, in-date, unopened</td><td>Product</td><td>Stock</td></tr>
<tr><td>Dispensed into caps/pots, unused</td><td>Waste (chemical + biological)</td><td>Clinical stream, cap and all</td></tr>
<tr><td>Opened bottle, expired or unwanted</td><td>Chemical waste</td><td>Contractor chemical route — possibly hazardous with consignment note</td></tr>
<tr><td>Contaminated bottle (dripped cap, tool contact)</td><td>Waste</td><td>Clinical or chemical route per contractor — confirm in writing</td></tr>
</tbody>
</table>

<h3>Why Ink Waste Is Genuinely Hazardous</h3>
<ul>
<li>Pigments and carriers are <strong>chemical substances</strong> — COSHH requires assessment of exposure risks, including at disposal</li>
<li>Waste ink carries skin flora and blood — chemical plus infection risk in one item</li>
<li>Drain disposal introduces pigments and carriers to the water system — water companies prohibit chemical waste to drains, and pigments can pass through treatment works into watercourses</li>
<li>General waste disposal splatters crushed ink onto handlers — the people your Duty of Care exists to protect</li>
</ul>

<h3>COSHH Duties for Your Ink Cupboard</h3>
<ul>
<li><strong>Safety data sheets (SDS)</strong> on file for every brand and pigment range stocked</li>
<li><strong>Inventory:</strong> brand, colour range, batch, expiry — expired stock caught before opening</li>
<li><strong>Storage:</strong> original labelled containers, upright, sealed, off the floor, away from heat and sunlight</li>
<li><strong>Assessment:</strong> the COSHH assessment covers storage, use, and <strong>disposal</strong> — including waste ink handling and the chemical route for expired stock</li>
</ul>

<div class="callout callout-warning">
<h3>The Sink Temptation</h3>
<p>Rinsing ink caps and pots at the washroom sink puts pigment and carrier chemicals into the drain — a water-company problem, a COSHH problem, and a contract problem if your contractor audits your practices. Many contractors supply sealed waste ink containers precisely to avoid drain disposal. Confirm what your service covers, and write the rule into your policy.</p>
</div>

<h3>Practical Exercise</h3>
<p>Walk the ink cupboard today. List every opened bottle and every expired bottle. Decide item by item: keep (sealed, in date), chemical waste (expired/unwanted), clinical-stream rule going forward (dispense per session only). The list drives your chemical storage layout in the next lesson.</p>'),

  ('Ink, Pigment, and Chemical Waste: Managing Leftover Ink and Contaminated Consumables',
   'Handling Waste Ink, Expired Stock, and Chemical Storage', 15, 2,
'<h2>At the Station: After Each Session</h2>
<ol>
<li><strong>Used ink caps</strong> — whole into the clinical waste stream or designated waste container. Never rinsed and reused</li>
<li><strong>Unused dispensed ink</strong> — it is waste now; cap and bag it, done</li>
<li><strong>Mixing pots and stirrers</strong> — single-use, into the clinical stream with residue inside</li>
<li><strong>Session bottles</strong> — wipe the neck, cap tightly, return to stock. If the bottle itself is contaminated (dripped cap, tool contact), it becomes waste via the route your contractor confirms</li>
</ol>

<h3>In the Cupboard: Expired and Unwanted Stock</h3>
<ul>
<li><strong>Expired sealed bottles</strong> — chemical waste, never clinical, never bags, never drain. Dedicated container, contractor collection</li>
<li><strong>Discontinued colours/brands</strong> — same chemical route while sealed</li>
<li><strong>Part-used bottles you will not finish</strong> — ask your contractor whether they take them with residue; record the answer</li>
<li><strong>Contaminated bottles</strong> — clinical or chemical per the written rule from Module 2''s confirmations</li>
</ul>

<div class="callout callout-warning">
<h3>The Three Nevers — Hard Rules</h3>
<p>No waste ink, expired ink, or pigment concentrate ever: <strong>1)</strong> down any drain, <strong>2)</strong> into any bag (yellow, tiger, or black), <strong>3)</strong> back into a supply bottle. Catch yourself doing any of the three — stop, and check with your waste contractor before the next collection.</p>
</div>

<h3>Chemical Storage Under COSHH</h3>
<table>
<thead>
<tr><th>Rule</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Original labelled containers only</td><td>Labels and SDS match; decanted unlabelled chemicals are a COSHH and emergency-response failure</td></tr>
<tr><td>Upright, sealed, off the floor</td><td>Leak containment and damage prevention</td></tr>
<tr><td>Away from heat, sunlight, ignition sources</td><td>Pigment carriers and solvents degrade or volatilise</td></tr>
<tr><td>Incompatible substances separated</td><td>Disinfectants, solvents, and oxidisers must not share spill space — check SDS storage sections</td></tr>
<tr><td>Secondary containment for concentrates</td><td>A drip tray or bunded box catches the bottle that fails</td></tr>
<tr><td>Lockable, staff-only access</td><td>Chemical storage is not client-facing storage</td></tr>
</tbody>
</table>

<h3>The Chemical Waste Collection Point</h3>
<ul>
<li>A contractor-supplied sealed container (or drum/box per their specification) at a fixed, labelled location</li>
<li>Expired bottles logged as they enter — brand, size, reason (expired/discontinued/contaminated)</li>
<li>Container labelled with contents description matching the consignment note language</li>
<li>Collected on the schedule your contractor sets — often less frequent than clinical, but never left to accumulate beyond their storage guidance</li>
</ul>

<h3>Worked Example: Quarterly Cupboard Clear-Out</h3>
<p>A two-chair studio reviews its ink cupboard quarterly: three expired bottles (chemical route, logged), one contaminated bottle (written rule applied), two discontinued colours sealed and fine (keep or chemical route — your choice, recorded), everything else in date (keep). Total drain disposal: zero. Total bag disposal of chemicals: zero. That is the compliant end state your procedure should describe.</p>

<h3>Practical Exercise</h3>
<p>Write your studio''s one-page ink and chemical procedure: caps and pots at the station, opened bottles, expired stock, the three nevers, and the chemical storage rules above. Date and sign it; file it in your hazardous waste file.</p>'),

  ('Ink, Pigment, and Chemical Waste: Managing Leftover Ink and Contaminated Consumables',
   'Spill Response, Drain Protection, and Ink System Checks', 15, 3,
'<h2>Ink and Chemical Spills</h2>
<p>Spills of ink and chemical products are managed differently from blood spills — the hazard is chemical as well as biological:</p>
<ol>
<li><strong>Gloves (and apron for larger spills) on</strong> before touching anything</li>
<li><strong>Contain the spread</strong> — absorbent granules, disposable cloths, or paper towels around the perimeter first</li>
<li><strong>Absorb, do not wash:</strong> soak the spill up; never hose or rinse it toward a drain</li>
<li><strong>Disinfect the surface afterwards</strong> with your normal product, per contact time</li>
<li><strong>All absorbent material → clinical waste</strong> (it contacted used ink); if the spill was pure unused product in quantity, your contractor may want it in the chemical route — decide per your written rule</li>
<li><strong>Log the spill:</strong> what, how much, cause, fix</li>
</ol>
<p>Keep a spill kit with both capabilities: blood spills (BBV-effective disinfectant, gloves, apron, scoop, clinical bags) and chemical absorbency (granules or cloths). Check it monthly.</p>

<div class="callout callout-danger">
<h3>The Drain Is the Worst Destination</h3>
<p>Every spill response and every cleaning routine in your studio should be checked against one question: <strong>where does the liquid end up?</strong> Rinse water carrying pigment goes to the same pipes as deliberate dumping — water companies sample the network, and repeated pigment discharges from commercial premises get traced. Absorb first, drain last, and only ever final rinse water under your written rule.</p>
</div>

<h3>Protecting Drains by Design</h3>
<ul>
<li>No sinks inside treatment rooms — cleaning happens at the designated washroom under the written rule</li>
<li>Waste ink containers (where your contractor supplies them) live at the washroom, not near the sink</li>
<li>Gauze-capture routine before any rinse: solid residue goes to gauze (clinical), not down the plughole</li>
<li>Absorbent granules stocked at the washroom for the "catch it before it runs" moment</li>
</ul>

<h3>Your Ink and Chemical System Checklist</h3>
<ol>
<li>Contractor decision recorded: caps in clinical stream vs designated waste ink container</li>
<li>Chemical storage point set up per COSHH table — labelled, lockable, incompatible-separated</li>
<li>SDS file and inventory current for every product stocked</li>
<li>The three nevers written, displayed, and trained</li>
<li>Spill kit covers blood and chemical scenarios; checked monthly</li>
<li>Drain-protection routines written: gauze capture, no sinks in treatment rooms, absorb-first response</li>
<li>Quarterly cupboard review in the compliance calendar</li>
</ol>

<h3>Practical Drill</h3>
<p>Run a simulated ink spill drill this month: absorb, disinfect, correct stream, log. Time it, log it, and fix whatever the drill exposes (missing granules, unclear rule, no apron). Repeat quarterly.</p>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>Ink and chemicals now have a complete governed path: station routine, chemical storage under COSHH, the three nevers, spill response, and drain protection. Module 6 turns to the biggest bag in the studio — contaminated consumables.</p>
</div>'),

  ('Gloves, Wipes, Paper Towels, and Barriers: The Contaminated Consumables Stream',
   'What Goes in the Yellow Bag — and Why', 20, 1,
'<h2>The Biggest Bag in the Studio</h2>
<p>Contaminated consumables are your largest clinical stream by volume: gloves, wipes, gauze, paper towels, couch roll, barriers, aprons. Because the items are ordinary, they attract casual handling — and that is exactly where classification failures live. The rule never changes: <strong>the item''s contact history decides, not the item itself</strong>.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Gloves, wipes, cotton pads, and paper towels that have contacted <strong>blood, bodily fluid, ink, or the client''s skin during treatment</strong> are clinical waste and must be kept separate from general refuse in yellow bags. Mixing them with household or business waste breaks the regulations and puts cleaners, handlers, and the public at risk.</p>
</div>

<h3>The Consumables Inventory</h3>
<table>
<thead>
<tr><th>Item</th><th>Typical Contact</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Gloves worn while tattooing/piercing</td><td>Blood, ink, skin</td><td>Clinical</td></tr>
<tr><td>Gloves from treatment-area cleaning</td><td>Blood/ink residue on surfaces</td><td>Clinical</td></tr>
<tr><td>Gloves from bathroom cleaning</td><td>No blood/ink</td><td>Offensive (tiger) per your written rule</td></tr>
<tr><td>Wipes used on the tattoo/piercing site</td><td>Blood, ink</td><td>Clinical</td></tr>
<tr><td>Wipes on treatment surfaces between clients</td><td>Skin/blood/ink residue</td><td>Clinical</td></tr>
<tr><td>Paper towels dabbing the site</td><td>Blood, ink</td><td>Clinical</td></tr>
<tr><td>Paper towels drying clean hands</td><td>Water only</td><td>Municipal</td></tr>
<tr><td>Couch roll under the client</td><td>Skin and ink</td><td>Clinical</td></tr>
<tr><td>Barrier film / bed covers (used)</td><td>Skin, ink, occasional blood</td><td>Clinical</td></tr>
<tr><td>Aprons worn during procedures</td><td>Ink/blood spatter</td><td>Clinical</td></tr>
</tbody>
</table>

<h3>Why the Separation Matters</h3>
<ul>
<li><strong>Legal:</strong> correct classification is required by the Controlled Waste Regulations 2012 and your Duty of Care; bag contents are described on transfer documentation</li>
<li><strong>Human:</strong> everyone touching your black bags trusts they hold no bloodied items — one glove breaks that trust</li>
<li><strong>Financial:</strong> clinical disposal costs multiples of municipal; clean waste in yellow bags inflates cost</li>
<li><strong>Investigative:</strong> clinical items found in general waste during an inspection start the worst possible conversation</li>
</ul>

<h3>The Offensive Stream in Hazardous-Course Studios</h3>
<p>With a tiger stream established (Module 2–3), the consumables rule set gains a middle lane: <strong>non-bloodied, non-inky hygiene items</strong> — bathroom and staff-area cleaning gloves, paper towels from clean tasks — may go to tiger bags under your written rule. The lane only works when it is written, trained, and audited; without that, everything defaults to clinical.</p>

<h3>Practical Exercise</h3>
<p>Watch one full session from setup to breakdown and list every consumable in order of use, marking each clinical, offensive, or municipal the moment it is used. Most teams find two or three items bagged wrong. Add corrections to the written decision list.</p>'),

  ('Gloves, Wipes, Paper Towels, and Barriers: The Contaminated Consumables Stream',
   'Bin Placement, Bag Discipline, and the Daily Change Routine', 15, 2,
'<h2>Bins at the Workstation</h2>
<p>Every station needs a <strong>lidded, pedal-operated bin</strong> lined with a yellow bag, positioned for point-of-use disposal — same rules as the sharps container: within reach, no walking, no laying items down.</p>

<h3>Bin Standards</h3>
<ul>
<li><strong>Pedal operated</strong> — hands that handled contaminated items never lift a lid</li>
<li><strong>Lidded and washable</strong> — byelaw standard; cleanable surfaces between bag changes</li>
<li><strong>Right size</strong> — a day''s session waste, small enough to force daily emptying</li>
<li><strong>Colour-distinct</strong> — yellow, tiger, and black bins must be distinguishable at a glance; never identical bins side by side with different liners</li>
</ul>

<h3>Bag Discipline</h3>
<ol>
<li>Line with the correct colour bag, folded over the rim</li>
<li><strong>Never overfill</strong> — seal at roughly three-quarters</li>
<li>Seal with a swan-neck twist; secure with tape or tie per contractor</li>
<li>Label with the studio name at the moment of sealing</li>
<li>Replace liner immediately; disinfect the bin interior if soiled</li>
</ol>

<div class="callout callout-warning">
<h3>The Daily Rule Is Legal</h3>
<p>Byelaws require receptacles to be emptied, or bags changed, at least once every working day — more frequently as necessary. A bag sitting overnight is a breach even if nothing went wrong. The busy studio''s failure mode is Friday: make the Friday closing routine airtight before every weekend.</p>
</div>

<h3>The Closing Routine</h3>
<ol>
<li>Seal and label every bag from the day, every station and washroom</li>
<li>Carry sealed bags by hand — never dragged — to secure storage</li>
<li>Replace liners; wipe pedal surfaces</li>
<li>Sharps container check (fill line, temporary closure, label)</li>
<li>Chemical containers checked — sealed, labelled, logged if anything added</li>
<li>Storage locked, biohazard sign in place</li>
</ol>

<h3>Common Bag Failures</h3>
<table>
<thead>
<tr><th>Failure</th><th>Fix</th></tr>
</thead>
<tbody>
<tr><td>Clinical items in black bags</td><td>Separate bins physically; re-brief; monthly bag audit</td></tr>
<tr><td>Tiger bags filling with clinical items</td><td>The tiger lane is being abused — retrain or narrow the rule</td></tr>
<tr><td>Bags overfilled and splitting</td><td>Seal at three-quarters; right-size bins</td></tr>
<tr><td>Unlabelled bags at collection</td><td>Label at sealing; markers at every station</td></tr>
<tr><td>Hand-lifted lids at dirty stations</td><td>Pedal bins only — no exceptions</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Print the closing routine as a laminated checklist and run it verbatim for a week. Any repeated miss is a design problem — fix the bin, the size, or the position, not just the reminder.</p>'),

  ('Gloves, Wipes, Paper Towels, and Barriers: The Contaminated Consumables Stream',
   'Cleaning Waste, Spills, and Module Drills', 15, 3,
'<h2>The Cleaning Grey Zone — Decided Once</h2>
<p>Cleaning waste is the most argued-over stream in any studio. In this course you have a three-lane system, so the rule is written once and never re-litigated daily:</p>
<table>
<thead>
<tr><th>Cleaning Task</th><th>Wipe/Glove Contact</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Treatment couch, armrest, trolley between clients</td><td>Skin/blood/ink residue</td><td>Yellow (clinical)</td></tr>
<tr><td>Piercing room surfaces after procedures</td><td>Blood residue</td><td>Yellow (clinical)</td></tr>
<tr><td>General studio surfaces (desk, door handles)</td><td>No blood/ink</td><td>Tiger or black per your written rule</td></tr>
<tr><td>Bathroom and staff-area cleaning</td><td>No blood/ink</td><td>Tiger (offensive)</td></tr>
<tr><td>Spill clean-up (blood or ink)</td><td>Contaminated</td><td>Yellow (clinical)</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Consistency Beats Precision</h3>
<p>Grey-zone lines can shift between contractors and councils — what inspectors actually look for is a <strong>consistent, written, followed</strong> rule with no bloodied item ever leaving the clinical stream. Decide with your contractor, write it, display it at the bins, train it.</p>
</div>

<h3>Blood and Ink Spills</h3>
<ol>
<li><strong>Cordon and warn</strong> — clients and colleagues away</li>
<li><strong>Gloves and apron on</strong></li>
<li><strong>Cover and absorb</strong> — granules or disposable cloths; never wash toward a drain</li>
<li><strong>Disinfect</strong> with a BBV-effective product, per contact time</li>
<li><strong>All contaminated material → clinical waste</strong> — absorbent, gloves, apron, all of it</li>
<li><strong>Clean, dry, log</strong> — cause and fix recorded</li>
</ol>

<h3>Drills for the Consumables Stream</h3>
<ul>
<li><strong>Weekly five-point check:</strong> pedals working, liners correct, bags under three-quarters, labels stocked, no clinical items in black or tiger bags</li>
<li><strong>Monthly bag audit:</strong> open one municipal bag (gloved, tongs) and scan for clinical items; open one tiger bag and scan for clinical items — drift hides in the middle lane</li>
<li><strong>Quarterly spill drill:</strong> full spill procedure, timed and logged</li>
<li><strong>Induction gate:</strong> no artist works a paid session without demonstrating the bin and bag routine</li>
</ul>

<h3>Your Consumables Setup Checklist</h3>
<ol>
<li>Pedal bin with yellow liner at every station and treatment washroom</li>
<li>Tiger-lined bins where your rule places them; black bins physically separated</li>
<li>Three-lane cleaning rule written, displayed, followed</li>
<li>Spill kit (blood + chemical capability) stocked, checked monthly</li>
<li>Daily closing routine covers sealing, labelling, storage move for every stream</li>
</ol>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>Your largest stream now runs on a three-lane system: clinical, offensive, municipal — with consistent grey-zone rules, daily sealed and labelled bags, and practiced spill response. Module 7 takes on the stream most studios misjudge: the tiger bag and the 7kg rule.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'managing-hazardous-waste-tattoo-piercing-studios'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
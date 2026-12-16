/*
# Populate lessons for Managing Hazardous Waste (Tattoo & Piercing Studios) modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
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
  ('The HTM 07-01 Colour-Coding System for Tattoo Studios: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'The Six Colours and What Each Stream Means', 20, 1,
'<h2>Why Colour Coding Is Legally Binding</h2>
<p>The HTM 07-01 colour-coding system is the UK standard for healthcare waste segregation. For tattoo and piercing studios it is not optional guidance: following it is part of your Duty of Care, and waste carriers rely on the colours to route your waste to the correct treatment facility. Every item in a wrong-coloured container contaminates a stream — potentially rejected collections, re-classification costs, and regulatory attention.</p>

<div class="callout callout-info">
<h3>The Core Rule</h3>
<p>The container is decided by <strong>what the item has contacted</strong> — not by what it looks like, and not by which room it came from. Colour is a language your whole supply chain reads; keeping it accurate is keeping your paperwork honest.</p>
</div>

<h3>The Six Colours</h3>
<table>
<thead>
<tr><th>Colour</th><th>Stream</th><th>Disposal Route</th><th>Studio Examples</th></tr>
</thead>
<tbody>
<tr><td><strong>Yellow</strong> bag/bin</td><td>Clinical/infectious waste (blood, fluid contaminated)</td><td>Authorised treatment or incineration</td><td>Bloodied gloves, wipes, gauze, used ink caps, couch roll</td></tr>
<tr><td><strong>Orange</strong></td><td>Infectious waste requiring alternative treatment — also the standard colour for <strong>sharps containers</strong> where no medicinal contamination applies</td><td>Alternative treatment (e.g. autoclave) then disposal</td><td>Studio sharps without medicine contact; contractor-dependent</td></tr>
<tr><td><strong>Tiger</strong> (yellow/black stripe)</td><td>Offensive/hygiene waste — non-infectious, may offend</td><td>Deep landfill or municipal energy recovery</td><td>Non-bloodied cleaning PPE, staff/client hygiene waste</td></tr>
<tr><td><strong>Purple</strong></td><td>Cytotoxic/cytostatic contaminated waste</td><td>Specialised incineration</td><td>Rare in studios — only if cytotoxic medicines are ever present (e.g. certain medically-adjacent services)</td></tr>
<tr><td><strong>Blue</strong></td><td>Medicinal waste (non-cytotoxic, unused/out-of-date medicines)</td><td>Incineration</td><td>Generally not applicable to studios — used where medicinal products apply per contractor</td></tr>
<tr><td><strong>Black/opaque</strong></td><td>Municipal/trade waste — non-contaminated</td><td>Landfill or energy recovery via trade contract</td><td>Wrappers, clean packaging, clean paper towels</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Which Sharps Colour Applies to You?</h3>
<p>Sharps container lid colour follows contamination: yellow-lidded for sharps contaminated with medicines or chemicals, orange-lidded for sharps with blood only and no medicinal/chemical contact. Studios rarely use medicinal products, so most contractors supply <strong>yellow or orange-lidded containers for sharps and yellow bags for soft clinical waste</strong> — but the assignment is the contractor''s, based on your procedures. <strong>Confirm your colour scheme with your waste contractor and record it in your policy.</strong> What never changes: blood- and ink-contaminated soft waste is never black-bagged, and sharps are never in any bag.</p>
</div>

<h3>Reading Contamination Correctly</h3>
<ul>
<li><strong>Blood or ink contact = clinical (yellow)</strong> in studio practice — the ink question matters because pigment contacting skin/equipment makes the item contaminated even where blood is minimal</li>
<li><strong>Blood alone, no product</strong> — still clinical for soft waste in most studio protocols; sharps without product contact may be orange-lidded per your contractor</li>
<li><strong>No blood, no ink, no skin contact</strong> — municipal (black) or offensive (tiger) for hygiene items</li>
<li><strong>Chemical product, unused</strong> — chemical/hazardous route, not any bag</li>
</ul>

<h3>Quick Reference: The Ten Most Common Studio Items</h3>
<table>
<thead>
<tr><th>Item</th><th>Colour</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Used tattoo cartridge</td><td>Sharps container (lid per contractor)</td><td>Blood contact; sharps never bagged</td></tr>
<tr><td>Bloodied glove</td><td>Yellow</td><td>Blood contamination</td></tr>
<tr><td>Wipe used on tattoo site</td><td>Yellow</td><td>Blood/ink contact</td></tr>
<tr><td>Ink cap with residual ink</td><td>Yellow</td><td>Used pigment</td></tr>
<tr><td>Bathroom cleaning glove</td><td>Tiger</td><td>Offensive, non-infectious</td></tr>
<tr><td>Paper towel drying clean hands</td><td>Black</td><td>No contamination</td></tr>
<tr><td>Needle wrapper (clean)</td><td>Black</td><td>No contamination</td></tr>
<tr><td>Expired sealed ink bottle</td><td>Chemical route</td><td>Unused chemical product — no bag</td></tr>
<tr><td>Used stencil paper</td><td>Yellow</td><td>Skin contact</td></tr>
<tr><td>Autoclave pouch outer (clean)</td><td>Black</td><td>No contamination</td></tr>
</tbody>
</table>

<h3>The Cost of Contaminating a Stream</h3>
<p>One bloodied glove in a black bag can reclassify the bag as clinical and expose every handler downstream. One ink bottle in a yellow bag contaminates a load and can trigger rejection at the treatment facility. Contaminated loads cost money, time, and — in repeat cases — a documented compliance history your inspector will read.</p>'),

  ('The HTM 07-01 Colour-Coding System for Tattoo Studios: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'Decision Rules for Difficult Items', 15, 2,
'<h2>The Two Questions That Decide Everything</h2>
<p>For any uncertain item, ask in order: <strong>"Is this a sharp or a chemical product?"</strong> If yes, it bypasses bags entirely — sharps container or chemical route. Then: <strong>"Did it contact blood, used ink, or the client''s skin?"</strong> Yes → yellow. No → tiger or black, decided by offensiveness and your written rules.</p>

<h3>Worked Examples</h3>

<h4>A tattoo needle used with standard ink — no medicines involved</h4>
<p>Sharps container. Lid colour (yellow vs orange) follows your contractor''s scheme — most studios use the contractor''s standard studio sharps container. The decisive point is <strong>never a bag</strong>, whatever the lid colour.</p>

<h4>A wipe used to clean spilled ink off the trolley</h4>
<p>The ink had contacted session equipment and skin-adjacent surfaces. <strong>Yellow.</strong> If the ink was a fresh spill from an unopened bottle onto a clean surface, some contractors allow black — but the safe studio rule is yellow, decided once and written down.</p>

<h4>Gauze used to capture residue before rinsing reusable grips</h4>
<p>Blood-contaminated. <strong>Yellow.</strong> The rinse water question is separate (Module 2''s grey zone) — the gauze itself is never in doubt.</p>

<h4>Piercing receiving tubes and clamps (single-use)</h4>
<p>Sharps container after use — they puncture bags reliably. Reusable steel goes to reprocessing, with any pre-clean gauze in the yellow stream.</p>

<h4>A half-used bottle of surface disinfectant being replaced</h4>
<p>Chemical product, partially used. <strong>Chemical route</strong> per contractor — some accept it with residue, some want it emptied via their protocol. Never the drain, never the bag.</p>

<h4>A tiger bag that has accidentally received a bloodied wipe</h4>
<p>The bag is now <strong>contaminated clinical waste</strong> — reclassify it in practice by treating the whole bag as clinical (re-bag into yellow or label as clinical per your contractor) and log the event. A single wrong item moves the whole bag upstream; do not pick it out and pretend.</p>

<h4>An expired bottle of green soap concentrate</h4>
<p>Unused chemical product. <strong>Chemical route.</strong> Concentrates are stronger hazards than in-use dilutions — never pour out, never bag.</p>

<div class="callout callout-warning">
<h3>When Genuinely Unsure</h3>
<p>Safe defaults: sharp → sharps container; product or container of product → chemical route; skin/blood/ink contact → yellow; everything else → your written tiger/black rules. Never default an uncertain item to black. Photograph it, note the procedure, confirm with your contractor, and add the answer to the studio decision list.</p>
</div>

<h3>Staff Decision Tree</h3>
<p>Print this six-step check at every waste point:</p>
<ol>
<li><strong>Is it a sharp?</strong> — sharps container, never a bag</li>
<li><strong>Is it a chemical product or its residue?</strong> — chemical route, never a bag or drain</li>
<li><strong>Blood, fluid, used ink, or client skin contact?</strong> — yellow</li>
<li><strong>Offensive but clean of blood/ink?</strong> — tiger</li>
<li><strong>Clean and dry?</strong> — black</li>
<li><strong>Unsure?</strong> — yellow (or chemical for product items), and raise it at the next team catch-up</li>
</ol>

<h3>Keeping the Colours Honest</h3>
<ul>
<li>Colour-code posters at every disposal point, not one shared wall</li>
<li>New starters shadow an experienced artist for their first week of disposal</li>
<li>Monthly spot-check: three real items from the week, everyone calls the colour</li>
<li>Update the quick-reference table when you add a product, service, or contractor change</li>
</ul>'),

  ('The HTM 07-01 Colour-Coding System for Tattoo Studios: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'Equipping the Studio: Containers, Posters, and Consistency', 15, 3,
'<h2>How Many Containers Do You Need?</h2>
<p>Volume and services drive the answer. Baseline for a two-chair studio with piercing:</p>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Quantity</th></tr>
</thead>
<tbody>
<tr><td>Sharps</td><td>Contractor-standard sharps container (3–5 L)</td><td>One per workstation</td></tr>
<tr><td>Clinical soft waste</td><td>Yellow-lined pedal bins</td><td>One per workstation + washroom</td></tr>
<tr><td>Offensive</td><td>Tiger-lined pedal bins</td><td>Bathrooms/staff areas per your rule</td></tr>
<tr><td>Chemical</td><td>Contractor chemical containers</td><td>One at the chemical storage point</td></tr>
<tr><td>Municipal</td><td>Black-lined bin</td><td>One, physically separated</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Point-of-Use Principle</h3>
<p>Each station needs its own containers within arm''s reach. Shared bins across a room guarantee carrying and closest-bin errors — the two behaviours behind most studio waste failures. Module 9 revisits point-of-use behaviour in depth.</p>
</div>

<h3>Positioning for Colour Visibility</h3>
<ul>
<li>Yellow and tiger bins <strong>side by side but clearly differentiated</strong> — consistent positions build muscle memory</li>
<li>Black bin out of the disposal zone entirely — artists should have to <em>choose</em> to walk to it</li>
<li>Sharps container mounted, aperture facing the artist, fill line unobstructed</li>
<li>Lid colours never covered by stickers, cloths, or bags draped over rims</li>
</ul>

<h3>Posters and Labels</h3>
<ul>
<li>Laminated colour-code poster at every disposal point — item/colour/why, your studio''s actual items</li>
<li>Bag rolls and container stocks colour-separated in the storeroom so a yellow liner can never be grabbed from a black roll by mistake</li>
<li>Chemical containers labelled with contents and studio name from first use</li>
<li>Storage area signed with the biohazard symbol and a stream summary</li>
</ul>

<h3>Training the Colour System</h3>
<ol>
<li>Induction: walk all six colours at the real bins, with real (safe, spent) example items</li>
<li>Monthly: three-item colour quiz at handover — sixty seconds, logged</li>
<li>Quarterly: full segregation drill against the quick-reference table</li>
<li>On any change: new product, new contractor colour scheme, new service — re-brief the same week</li>
</ol>

<h3>Your Colour System Checklist</h3>
<ol>
<li>Contractor''s colour scheme for your studio confirmed and written in the policy</li>
<li>Every stream has its correct container at every point of use</li>
<li>Colour posters displayed at every disposal point</li>
<li>Bag stocks physically separated by colour</li>
<li>Chemical containers labelled from first use</li>
<li>Monthly colour quiz in the compliance calendar</li>
</ol>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now read and operate the full HTM 07-01 colour system in a studio context — yellow, orange, tiger, purple, blue, black — and know exactly which colours your contractor assigns to your streams. Module 4 builds the sharps container system itself: selection, positioning, and fill-line management.</p>
</div>'),

  ('Sharps Containers for Tattoo Studios: Selection, Positioning, and Fill-Line Management',
   'Choosing Compliant Sharps Containers', 20, 1,
'<h2>The Non-Negotiable Standard</h2>
<p>Needles — tattoo and piercing — must go after use into <strong>separate, covered, leak-proof, puncture-resistant boxes designed for the purpose</strong>. In practice: sharps containers conforming to BS 7320 / BS EN ISO 23907 — rigid, puncture-resistant, with a temporary closure, a permanent lock, a marked fill line, and a leak-proof base. Improvised containers fail byelaws and inspections alike.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The container protects everyone downstream of the artist: colleagues, cleaners, waste handlers, treatment facility staff. A used piercing needle can carry bloodborne viruses; one protruding needle in a bag is a realistic exposure event. The container is the control measure — everything else is support.</p>
</div>

<h3>What a Compliant Container Must Have</h3>
<table>
<thead>
<tr><th>Feature</th><th>Why It Matters</th></tr>
</thead>
<tbody>
<tr><td>Rigid, puncture-resistant walls</td><td>Needles must never penetrate sides or base — piercing needles are heavier-gauge than most</td></tr>
<tr><td>Temporary closure</td><td>Closes the aperture between sessions so nothing falls out or can be reached in</td></tr>
<tr><td>Permanent lock</td><td>Once sealed for collection, it cannot reopen safely</td></tr>
<tr><td>Manufacturer''s fill line</td><td>The visible limit beyond which the container must not be used</td></tr>
<tr><td>Leak-proof base and seams</td><td>Blood and ink residue must not escape in storage or transport</td></tr>
<tr><td>Label panel</td><td>Studio name and date of first use — ties it to your transfer paperwork</td></tr>
<tr><td>Stable base or bracket</td><td>A knocked-over container with piercing needles is a far more serious spill event</td></tr>
</tbody>
</table>

<h3>Sizing for Tattoo + Piercing Volume</h3>
<ul>
<li><strong>1–2 litre:</strong> single low-volume stations; fills fast with piercing needles and tools</li>
<li><strong>3–5 litre:</strong> the workhorse for tattoo stations and piercing rooms alike</li>
<li><strong>Larger:</strong> risk sitting half-full for months — hygiene and labelling problems of their own</li>
</ul>

<h3>The Piercing Factor</h3>
<p>Piercing changes the sharps calculation:</p>
<ul>
<li><strong>Volume:</strong> piercing needles, receiving tubes, and clamps add up fast — containers turn over quicker</li>
<li><strong>Gauge:</strong> piercing needles are heavier and longer; deep apertures and rigid walls matter more</li>
<li><strong>Tools:</strong> forceps and clamps, if single-use, are sharps-container items; reusable ones go to reprocessing after pre-clean gauze goes to clinical</li>
</ul>

<div class="callout callout-warning">
<h3>The Overfilling Problem</h3>
<p>Never fill past the manufacturer''s fill line, and never wait until the container is full or hard to close. Overfilled containers are the classic cause of studio sharps injuries — needles protruding through the aperture catch gloves, fingers, and clothing. Right-size containers so they turn over before the line, not after.</p>
</div>

<h3>Practical Exercise</h3>
<p>Check every container in your studio against the seven-feature table. Note anything improvised, missing a temporary closure, unlabelled, or past its fill line. That list is your replacement order — write it today, order tomorrow.</p>'),

  ('Sharps Containers for Tattoo Studios: Selection, Positioning, and Fill-Line Management',
   'Positioning Containers at the Point of Use', 15, 2,
'<h2>The Point-of-Use Principle</h2>
<p>Every station needs its own container within <strong>arm''s reach</strong> of where the sharp is used — the tattoo chair, the piercing room, the setup bench. The safe sequence is sharp-out-of-skin straight into the container, with no walking, no recapping, no laying down. Distance converts safe disposal into injury risk.</p>

<h3>Placement Rules</h3>
<ul>
<li>Within arm''s reach of the working position — bench mount or wall bracket beside the chair/bed</li>
<li>Visible from the working position without turning away from the client</li>
<li>Stable surface or fixed mount — never the floor, never a drawer that opens mid-session</li>
<li>Temporary closure engaged whenever the station is not in active use</li>
<li>Out of reach of clients, children, and visitors in semi-public spaces</li>
</ul>

<div class="callout callout-info">
<h3>One Container Per Station</h3>
<p>A shared container between two chairs — or between the tattoo chair and the piercing room — means used sharps travel. Carrying a contaminated sharp across a room is a recognised injury mechanism and, after an incident, a recognised system failure. Buy one per station.</p>
</div>

<h3>Assembly and Start-Up</h3>
<ol>
<li>Assemble per manufacturer''s instructions — push-fit lids click home under firm pressure</li>
<li>Write the <strong>studio name</strong> and <strong>date of first use</strong> on the label panel</li>
<li>Engage temporary closure</li>
<li>Log the container: start date, station, expected change date</li>
</ol>

<h3>Common Positioning Failures</h3>
<table>
<thead>
<tr><th>Failure</th><th>Consequence</th></tr>
</thead>
<tbody>
<tr><td>Container on the floor</td><td>Kicked, spilled, reachable by children; awkward disposal posture</td></tr>
<tr><td>Container behind the artist</td><td>Sharps laid down "temporarily"; two-handed fumbling</td></tr>
<tr><td>One container shared across rooms</td><td>Cross-room carrying; queueing with a sharp in hand</td></tr>
<tr><td>Container on a movable trolley</td><td>Station moves mid-session with an open container aboard</td></tr>
<tr><td>Aperture open between clients</td><td>Retrieval risk; contamination of the surround</td></tr>
</tbody>
</table>

<h3>Positioning Checklist</h3>
<ol>
<li>One assembled, labelled container per station, within arm''s reach</li>
<li>Mounted so it cannot be knocked during a session</li>
<li>Temporary closure engaged between clients and at close</li>
<li>Fill line visible — never covered</li>
<li>"Dispose at point of use" notice displayed beside it</li>
</ol>

<h3>Practical Exercise</h3>
<p>Sit at each chair and lie on each piercing bed; rehearse finishing a procedure. Can the sharp reach the container without standing, turning your back, or setting it down? Any "no" gets a mount, a bracket, or a move — today.</p>'),

  ('Sharps Containers for Tattoo Studios: Selection, Positioning, and Fill-Line Management',
   'Fill Lines, Closure, Damage, and the Container Lifecycle', 15, 3,
'<h2>The Container Lifecycle</h2>
<p>Every container passes five stages, each with a rule: <strong>assemble and label</strong> → <strong>use to the fill line</strong> → <strong>close and lock</strong> → <strong>store securely</strong> → <strong>hand to the registered carrier with paperwork</strong>.</p>

<h3>Managing the Fill Line</h3>
<ul>
<li>Check fill levels at close of day — ten seconds per station</li>
<li>Change at the manufacturer''s fill line — typically around three-quarters full</li>
<li>Never shake down, press contents, or retrieve anything — ever</li>
<li>Approaching the line mid-session: finish the session with it, change before the next client</li>
</ul>

<div class="callout callout-warning">
<h3>The Retrieval Rule</h3>
<p>Reaching into or shaking down a sharps container — to "make room" or retrieve a dropped item — has no safe version. If recovery is essential (client property), the container is treated as compromised: seal it, secondary containment, contact your contractor. Piercing needles and clamps make an overfilled container significantly more dangerous than tattoo cartridges alone.</p>
</div>

<h3>Closing and Storing Full Containers</h3>
<ol>
<li>Engage temporary closure away from the working zone</li>
<li>Lock the lid permanently — confirm it cannot reopen</li>
<li>Record the closure date in your waste log</li>
<li>Move to secure storage: above floor level, locked room/cabinet, out of client reach</li>
</ol>

<h3>Damaged Containers</h3>
<ul>
<li>Never transfer contents to another container</li>
<li>Seal inside a secondary rigid container if possible; label clearly</li>
<li>Contact your waste contractor for guidance</li>
<li>Document the incident and the positioning failure behind it</li>
</ul>

<h3>Frequency Planning</h3>
<table>
<thead>
<tr><th>Studio Profile</th><th>Container Size</th><th>Typical Cadence</th></tr>
</thead>
<tbody>
<tr><td>Tattoo only, two chairs</td><td>3–5 L</td><td>2–4 weeks</td></tr>
<tr><td>Tattoo + piercing, two operators</td><td>3–5 L per station</td><td>1–3 weeks</td></tr>
<tr><td>Piercing-heavy studio</td><td>3–5 L per room</td><td>1–2 weeks</td></tr>
</tbody>
</table>
<p>Match collection frequency to this cadence with your contractor — enough capacity in secure storage for the longest realistic gap, without containers queueing for months.</p>

<h3>Practical Exercise</h3>
<p>Add "sharps container check" to your closing routine: fill level, temporary closure, label, log. Run it for a week and review the log. Containers that never reach the line before hygiene becomes a concern are a signal to downsize.</p>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>Your sharps system is specified, positioned, and lifecycle-managed. Module 5 tackles the stream this course exists for: ink, pigment, and chemical waste under COSHH.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'managing-hazardous-waste-tattoo-piercing-studios'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
/*
# Populate lessons for Managing Hazardous Waste (Tattoo & Piercing Studios) modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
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
  ('Offensive Hygiene Waste: The Tiger Bag Stream and the 7kg Rule',
   'The Tiger Bag Stream: What Qualifies and What Never Does', 20, 1,
'<h2>The Middle Lane of Studio Waste</h2>
<p>Offensive/hygiene waste sits between clinical and municipal: <strong>non-infectious waste that may cause offence due to appearance or odour</strong>. It travels in the tiger bag — yellow with a black stripe — and is disposed of at lower cost than clinical waste, usually by deep landfill or energy recovery. Used correctly, it saves money and keeps the clinical stream honest. Used wrongly, it becomes a hiding place for contaminated items.</p>

<div class="callout callout-info">
<h3>The Defining Test</h3>
<p>Offensive waste is <strong>non-infectious</strong>. The moment an item has contacted blood, bodily fluid from a procedure, used ink, or the client''s skin during treatment, it is clinical. Offensive is for the genuinely clean-but-unpleasant: hygiene waste, non-bloodied cleaning PPE, items that would offend if seen.</p>
</div>

<h3>What Qualifies in a Studio Context</h3>
<table>
<thead>
<tr><th>Item</th><th>Qualifies?</th><th>Reasoning</th></tr>
</thead>
<tbody>
<tr><td>Gloves from bathroom/staff-area cleaning</td><td>Yes</td><td>No blood/ink contact</td></tr>
<tr><td>Paper towels from clean tasks</td><td>Yes</td><td>No contamination</td></tr>
<tr><td>Staff and client washroom hygiene waste</td><td>Yes</td><td>Offensive by nature, non-infectious</td></tr>
<tr><td>Mop heads/sponges from general cleaning</td><td>Yes, when discarded</td><td>General dirt, no blood</td></tr>
<tr><td>Gloves from treatment-area cleaning</td><td>No</td><td>Blood/ink residue possible — clinical</td></tr>
<tr><td>Anything from an active procedure</td><td>No</td><td>Skin/blood/ink contact — clinical</td></tr>
<tr><td>Spill clean-up material</td><td>No</td><td>Contaminated — clinical</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Adulterated Bag Rule</h3>
<p>One bloodied wipe in a tiger bag adulterates the whole bag: it is now clinical waste and must be handled as such — re-bagged into yellow or managed per your contractor''s instruction, and logged. Never pick the item out and continue; the point of the tiger lane is that its contents are <strong>verifiably</strong> non-infectious.</p>
</div>

<h3>Whether Your Studio Should Run a Tiger Stream at All</h3>
<p>The tiger lane only pays where it has genuine volume. Ask your contractor to assess your studio: a busy studio with daily bathroom cleaning and staff use can generate meaningful offensive waste; a one-room studio may produce so little that everything goes clinical for simplicity. <strong>The decision is written, with the contractor, and defines exactly which tasks feed the tiger bag.</strong></p>

<h3>The Volume Question and the 7kg Rule</h3>
<p>Offensive waste guidance commonly uses <strong>7kg per bag</strong> as a practical handling limit — bags heavier than around 7kg are awkward, tear-prone, and a manual-handling risk to carriers. Practical implications:</p>
<ul>
<li>Choose bin sizes so a <strong>full bag stays under 7kg</strong> — hygiene waste is dense and surprisingly heavy</li>
<li>Seal and change bags at three-quarters full or at 7kg, whichever comes first — never wait for the bin to be crammed</li>
<li>Tiger bags follow the same daily-change byelaw standard as clinical where they hold treatment-premises waste</li>
<li>If your contractor specifies a different weight or size limit, <strong>their number governs</strong> — write it into the policy</li>
</ul>

<h3>Practical Exercise</h3>
<p>Weigh one of your current waste bags — clinical or general — on bathroom scales. If it approaches 7kg, your bin size is wrong for bag weight. Check each stream and note the bin-size changes needed; that list feeds the setup in the next lesson.</p>'),

  ('Offensive Hygiene Waste: The Tiger Bag Stream and the 7kg Rule',
   'Setting Up and Managing the Tiger Stream', 15, 2,
'<h2>Containers for the Tiger Stream</h2>
<table>
<thead>
<tr><th>Element</th><th>Standard</th></tr>
</thead>
<tbody>
<tr><td>Bin</td><td>Lidded pedal bin, sized so a full bag stays under the weight limit (7kg unless your contractor says otherwise)</td></tr>
<tr><td>Bag</td><td>Genuine tiger bags (yellow with black stripe) — never yellow bags marked with marker, never black bags with a yellow tie</td></tr>
<tr><td>Placement</td><td>Bathrooms, staff areas, general cleaning points — <strong>not</strong> at treatment stations</td></tr>
<tr><td>Signage</td><td>Small notice: "Offensive waste only — no blood or ink contaminated items"</td></tr>
<tr><td>Labelling</td><td>Studio name at sealing, same as clinical</td></tr>
</tbody>
</table>

<h3>The Placement Rule That Protects the Lane</h3>
<p>Tiger bins live <strong>away from treatment stations</strong>. If a tiger bin sits beside a tattoo chair, contaminated items will end up in it — proximity defeats classification. The tiger stream feeds from cleaning tasks and washrooms, not from procedures. Clinical bins own the treatment areas.</p>

<h3>Bag Discipline</h3>
<ol>
<li>Line the bin, fold over the rim</li>
<li>Seal at three-quarters or the weight limit — swan-neck, tape or tie</li>
<li>Label with the studio name at sealing</li>
<li>Change at least once every working day where the bin is in treatment-premises use — the byelaw standard</li>
<li>Never decant between bags; if a bag is adulterated, the whole bag reclassifies</li>
</ol>

<div class="callout callout-info">
<h3>The Audit That Keeps the Lane Honest</h3>
<p>Monthly, open one sealed tiger bag (gloved, tongs) and scan: any bloodied or inky item means the whole bag reclassifies — and the rule or the bin position gets fixed. Ten seconds of checking catches months of drift. Log the check.</p>
</div>

<h3>Documentation for the Tiger Stream</h3>
<ul>
<li>Offensive waste moves under your <strong>waste transfer note</strong> system — two-year retention</li>
<li>Descriptions on notes must say what the bags are: "offensive hygiene waste" not "mixed waste"</li>
<li>Confirm with your contractor how they code offensive collections — coding varies between contractors</li>
<li>Tiger-stream records live in the same waste file, same chronological filing</li>
</ul>

<h3>Cost Logic — and Its Limits</h3>
<p>Offensive disposal typically costs less than clinical. The savings are real <strong>only when the lane stays pure</strong> — the moment clinical items migrate into tiger bags, you have misdescribed a transfer (a compliance failure) to save pennies. If purity cannot be maintained in your studio, collapse the lane and go all-clinical. Simplicity that survives inspection beats a saving that fails it.</p>

<h3>Practical Exercise</h3>
<p>If you run a tiger stream, audit it today against this lesson''s table: bin placement, bag stock, signage, sealing routine, monthly scan. If you do not run one, ask your contractor whether it would pay — and record either answer in the waste policy.</p>'),

  ('Offensive Hygiene Waste: The Tiger Bag Stream and the 7kg Rule',
   'Manual Handling, Hygiene, and Module Drills', 15, 3,
'<h2>Manual Handling Basics for Waste Bags</h2>
<p>Waste bags are one of the studio''s recurring manual-handling tasks — and the 7kg guidance exists precisely because heavy bags hurt people:</p>
<ul>
<li><strong>Lift close to the body,</strong> bend the knees, keep the back straight</li>
<li><strong>Never drag</strong> a bag — dragging stresses seams (split bags = spill events) and your back</li>
<li><strong>Carry by the tied neck,</strong> against your hip, one bag at a time</li>
<li><strong>Never cradle a bag against your torso</strong> — a leaking bag against clothing is an exposure event</li>
<li><strong>Stairs:</strong> one bag at a time, free hand on the rail; never stack bags on steps</li>
<li>Gloves on for carrying; hands washed after</li>
</ul>

<div class="callout callout-info">
<h3>The Weight Limit Is a Health-and-Safety Control</h3>
<p>Treat the 7kg limit (or your contractor''s figure) as a manual-handling control, not just a disposal convention. Right-sized bins make the limit automatic — the artist physically cannot overfill a correctly sized bin. That is system design doing the work reminders cannot.</p>
</div>

<h3>Hygiene Around Waste Handling</h3>
<ul>
<li>Gloves for all waste handling; wash hands after every handling episode — before eating, drinking, or touching your face</li>
<li>Any bag leak or bin soiling: disinfect the surface per your cleaning procedure and log it</li>
<li>Cuts or broken skin on hands: cover with waterproof dressings before any waste handling</li>
<li>Keep waste handling out of food prep areas entirely — no bags through the kitchen</li>
</ul>

<h3>Drills for the Tiger Stream</h3>
<ul>
<li><strong>Monthly purity scan:</strong> one sealed tiger bag opened and checked, logged</li>
<li><strong>Quarterly weight check:</strong> weigh a sealed bag before collection; confirm under the limit</li>
<li><strong>Induction gate:</strong> new artists walked through the three-lane system — yellow, tiger, black — with the purity rule explicit</li>
<li><strong>After any adulteration event:</strong> full re-brief within a week; bin moved or rule narrowed</li>
</ul>

<h3>Your Tiger Stream Checklist</h3>
<ol>
<li>Contractor decision recorded: tiger stream defined, tasks listed, weight limit stated</li>
<li>Tiger bins placed away from treatment stations, correctly signed</li>
<li>Genuine tiger bags stocked and colour-separated in storage</li>
<li>Sealing, labelling, and daily-change routines cover the tiger lane</li>
<li>Monthly purity scan and quarterly weight check in the compliance calendar</li>
<li>Manual handling rules displayed at the storage area</li>
</ol>

<h3>Practical Drill</h3>
<p>This month: run the purity scan and the weight check in the same week. Log both. If either fails, fix the system cause — bin size, bin position, or rule clarity — before the next collection.</p>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>Your tiger stream is defined, pure, weight-limited, and audited. Module 8 turns to the course''s chemical heart: solvents, disinfectants, and hazardous substances under full COSHH discipline.</p>
</div>'),

  ('Chemical Waste and COSHH: Solvents, Disinfectants, and Hazardous Substances',
   'Your Chemical Inventory Under COSHH', 20, 1,
'<h2>What COSHH Covers in a Studio</h2>
<p>The Control of Substances Hazardous to Health Regulations 2002 require you to assess and control exposure to hazardous substances. In a tattoo and piercing studio, that inventory is wider than most owners expect:</p>
<table>
<thead>
<tr><th>Substance</th><th>Hazard Profile</th><th>COSHH Attention</th></tr>
</thead>
<tbody>
<tr><td>Tattoo inks and pigments</td><td>Chemical (carriers, pigments); biological once used</td><td>SDS on file; assessment covers use and disposal</td></tr>
<tr><td>Green soap concentrate</td><td>Irritant when concentrated</td><td>Dilution per label; concentrate storage rules</td></tr>
<tr><td>Disinfectants (surface, instrument)</td><td>Irritant/corrosive concentrates; fumes in enclosed rooms</td><td>Contact times, dilution, ventilation, storage separation</td></tr>
<tr><td>Solvents and cleaning alcohols</td><td>Flammable, volatile</td><td>Quantity limits, ignition sources, ventilated storage</td></tr>
<tr><td>Ultrasonic cleaning solutions</td><td>Enzymatic/alkaline concentrates</td><td>Handling, splash protection, disposal route</td></tr>
<tr><td>Stencil products and fixatives</td><td>Chemical irritants</td><td>SDS, ventilation, disposal route</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Three COSHH artefacts You Must Hold</h3>
<p><strong>1)</strong> Safety data sheets for every product stocked — obtainable from every reputable supplier. <strong>2)</strong> A written assessment per product (or product group) covering storage, use, and disposal. <strong>3)</strong> Evidence the assessment is implemented — trained staff, correct storage, the written disposal routes. All three live in the hazardous waste file, available for inspection.</p>
</div>

<h3>Reading an SDS for Waste Purposes</h3>
<p>Section 13 of every safety data sheet covers <strong>disposal considerations</strong>. For your studio the key readings are:</p>
<ul>
<li><strong>Section 8 (exposure controls):</strong> what PPE handling the product requires — including when disposing of it</li>
<li><strong>Section 7 (handling and storage):</strong> incompatibilities — what must never share storage space</li>
<li><strong>Section 9 (physical properties):</strong> flammability and volatility — drives storage quantity limits</li>
<li><strong>Section 13 (disposal):</strong> the manufacturer''s guidance — your contractor confirms the practical route and code</li>
</ul>

<h3>The Solvent and Alcohol Reality</h3>
<p>Studios holding flammable cleaning alcohols and solvents should:</p>
<ul>
<li>Keep quantities <strong>minimal</strong> — buy sizes that get used within weeks, not stockpiles</li>
<li>Store away from ignition sources and direct sunlight; a metal cabinet is ideal</li>
<li>Never decant into unlabelled bottles — decanted solvent is a COSHH and emergency-response failure</li>
<li>Dispose of unwanted solvent through the <strong>chemical route</strong> — never the drain (fire risk in pipes as well as pollution), never a bag</li>
</ul>

<h3>Practical Exercise</h3>
<p>Build your chemical inventory tonight: every product under the sink and in the cupboards, with its SDS obtained or requested. Note which products have no SDS on file — those requests go out this week. The inventory is the spine of your COSHH assessment.</p>'),

  ('Chemical Waste and COSHH: Solvents, Disinfectants, and Hazardous Substances',
   'Storage, Segregation, and Disposal Routes for Chemicals', 15, 2,
'<h2>Chemical Storage Rules</h2>
<table>
<thead>
<tr><th>Rule</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Original labelled containers</td><td>Labels tie product to SDS; unlabelled decants fail assessments and emergency response</td></tr>
<tr><td>Upright, sealed, off the floor</td><td>Leak containment; damage prevention</td></tr>
<tr><td>Incompatible products separated</td><td>SDS Section 7 lists incompatibilities — bleach-based and acid-based cleaners, oxidisers and solvents must never share spill space</td></tr>
<tr><td>Flammables away from ignition and heat</td><td>Vapour accumulation is the risk; quantity minimisation is the control</td></tr>
<tr><td>Secondary containment for concentrates</td><td>Drip trays/bunded boxes catch the failing bottle</td></tr>
<tr><td>Lockable, ventilated, staff-only</td><td>Chemical storage is not client-facing; ventilation manages vapour build-up</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Bleach Clause</h3>
<p>Many studios hold bleach-based cleaners alongside other products. Bleach plus acids (some limescale and toilet cleaners) releases <strong>chlorine gas</strong>; bleach plus ammonia-based products is similarly dangerous. Check your SDS Section 7 for every product, and physically separate bleach-based storage from acids and ammonia products. This is the most common real chemical-storage hazard in small commercial premises.</p>
</div>

<h3>Disposal Routes by Substance</h3>
<table>
<thead>
<tr><th>Substance</th><th>Route</th><th>Never</th></tr>
</thead>
<tbody>
<tr><td>Expired/unused ink (sealed or part-used)</td><td>Chemical route via contractor; possibly hazardous with consignment note</td><td>Drain, any bag, pour-back</td></tr>
<tr><td>Unwanted disinfectant concentrate</td><td>Chemical route per contractor</td><td>Drain in quantity, general waste</td></tr>
<tr><td>Solvents and alcohols</td><td>Chemical route per contractor</td><td>Drain (fire + pollution), evaporation "airing"</td></tr>
<tr><td>Ultrasonic solution past use</td><td>Chemical route per contractor guidance</td><td>Drain in quantity</td></tr>
<tr><td>Empty ink bottles (rinsed or not)</td><td>Contractor guidance — some want them chemical, some allow municipal once cleaned</td><td>Assume municipal without the written answer</td></tr>
<tr><td>In-use dilutions and final rinse water</td><td>Per your written drain rule with the contractor</td><td>Quantity discharge</td></tr>
</tbody>
</table>

<h3>Working With Your Contractor on Chemicals</h3>
<ol>
<li>Send the inventory: products, quantities, states (sealed/part-used/empty)</li>
<li>Get back: which items they collect, in what containers, on what schedule, with which codes and notes (transfer vs consignment)</li>
<li>Write the answers into the waste policy — the routes table above becomes studio-specific</li>
<li>Re-confirm whenever the inventory changes materially</li>
</ol>

<h3>Practical Exercise</h3>
<p>Map your chemical cupboard against the storage table today. Photograph it, note failures (products sharing spill space, unlabelled decants, flammables near sockets), fix what you can immediately, and log the rest as audit actions with owners and dates.</p>'),

  ('Chemical Waste and COSHH: Solvents, Disinfectants, and Hazardous Substances',
   'Chemical Spills, Exposures, and Module Drills', 15, 3,
'<h2>Chemical Spill Response</h2>
<p>Chemical spills differ from blood spills — the priority shifts from biological containment to protecting skin, eyes, and airways:</p>
<ol>
<li><strong>Ventilate</strong> — open doors/windows for fuming products</li>
<li><strong>PPE on</strong> — gloves (chemical-rated for concentrates), apron for larger spills</li>
<li><strong>Contain and absorb</strong> — granules or cloths from the perimeter inward; never wash toward drains</li>
<li><strong>Neutralise only if your SDS/procedure says so</strong> — improvising neutralisation makes things worse</li>
<li><strong>Dispose per the route table</strong> — absorbent from chemical spills may be chemical or clinical depending on the product; your written rule decides</li>
<li><strong>Log:</strong> product, quantity, cause, exposure check, fix</li>
</ol>

<h3>Exposure Response</h3>
<table>
<thead>
<tr><th>Exposure</th><th>Immediate Action</th><th>Follow-Up</th></tr>
</thead>
<tbody>
<tr><td>Skin contact with concentrate</td><td>Rinse under running water 10+ minutes; remove contaminated clothing</td><td>Check SDS Section 4; seek medical advice if irritation persists; log</td></tr>
<tr><td>Eye contact/splash</td><td>Irrigate eyes at the eyewash 10+ minutes</td><td>Urgent medical attention for chemical eye splashes — always</td></tr>
<tr><td>Inhalation of fumes</td><td>Fresh air immediately; leave the room ventilating</td><td>Medical advice if symptoms persist; review storage ventilation</td></tr>
<tr><td>Accidental mixing (e.g. bleach + acid)</td><td>Evacuate the room immediately; do not attempt to intervene; ventilate from outside</td><td>Call for advice (999 if symptoms); the studio does not re-enter until aired and assessed</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>Gas Generation Is an Evacuation Event</h3>
<p>If bleach has met acid or ammonia, the room produces chlorine or chloramine gas. Nobody re-enters to "check" or to clean up. Leave, ventilate from outside if safe, and take advice. This is the one studio chemical scenario where the correct response feels like overreaction — and is not.</p>
</div>

<h3>Equipment Your COSHH Setup Needs</h3>
<ul>
<li><strong>Eyewash station</strong> — in-date, accessible, everyone trained on it</li>
<li><strong>Chemical-rated gloves</strong> for concentrate handling (nitrile is fine for inks/dilutes; SDS Section 8 confirms for concentrates)</li>
<li><strong>Spill kit</strong> with chemical absorbency alongside the blood kit</li>
<li><strong>SDS file</strong> — physical, at the storage point, not only on a phone</li>
</ul>

<h3>Drills for the Chemical Stream</h3>
<ul>
<li><strong>Quarterly spill drill:</strong> simulate a disinfectant concentrate spill; full response, timed, logged</li>
<li><strong>Annual storage audit:</strong> full re-photograph and re-check against the storage table; SDS file completeness verified against the inventory</li>
<li><strong>Induction gate:</strong> new artists shown the chemical storage, the SDS file location, and the eyewash before their first solo session</li>
<li><strong>After any exposure event:</strong> re-brief the whole team within a week; fix the system cause</li>
</ul>

<h3>Your COSHH Checklist</h3>
<ol>
<li>Inventory complete; SDS on file for every product</li>
<li>Written assessments covering storage, use, and disposal per product/group</li>
<li>Storage to standard: separated, contained, locked, ventilated</li>
<li>Disposal routes written and contractor-confirmed</li>
<li>Eyewash, chemical gloves, and spill kit in place and checked</li>
<li>Spill and exposure drills in the compliance calendar</li>
</ol>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Your chemical system now runs under full COSHH discipline: inventory, assessments, storage segregation, contractor-confirmed disposal routes, spill and exposure response. Module 9 returns to behaviour — point-of-use disposal and safe handling across every stream you now manage.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'managing-hazardous-waste-tattoo-piercing-studios'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
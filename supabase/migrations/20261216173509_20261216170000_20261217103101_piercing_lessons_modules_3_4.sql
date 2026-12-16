/*
# Populate lessons for Piercing Aftercare course modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
   the "Cleaning & Disinfection Protocols for Piercing Aftercare" course, matching
   the established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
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
  ('Environmental Cleaning: Surfaces, Floors, Couches, and Treatment Areas',
   'The Byelaw Cleaning Standard for Your Premises', 20, 1,
'<h2>The Room Is Part of the Procedure</h2>
<p>Byelaws governing skin piercing treat the physical premises as an extension of the aseptic technique. The requirements sound simple — clean, in good repair, fit for purpose — but they are enforceable, inspected, and the most common cause of visible non-compliance in an otherwise careful studio.</p>
<p>The core premises requirements:</p>
<ul>
<li>Internal walls, doors, windows, partitions, floors, floor coverings, and ceilings must be kept clean and in such good repair that they can be <strong>cleaned effectively</strong></li>
<li>All furniture and fittings must be kept clean and in good repair</li>
<li>The treatment area must be used <strong>solely for giving treatment</strong> — not as a stockroom, break room, or office</li>
<li>Clients must have access to soap, warm water, and drying facilities</li>
</ul>

<div class="callout callout-info">
<h3>"Good Repair" Is a Cleaning Requirement</h3>
<p>A peeling patch on a wall, a torn couch cover, a cracked floor tile near the couch — these are not cosmetic issues. Damaged surfaces cannot be disinfected reliably: microorganisms shelter in cracks and seams. Byelaws link repair and cleaning because one depends on the other. Inspectors check the room for damage with exactly this logic.</p>
</div>

<h3>The Frequency Schedule</h3>
<p>Your cleaning regime must be written down, scheduled, and evidenced. The baseline frequencies:</p>
<table>
<thead>
<tr><th>Surface</th><th>Frequency</th><th>Method</th></tr>
</thead>
<tbody>
<tr><td>Couch and treatment furniture</td><td>Disinfect immediately after each client; full clean at end of day</td><td>Hot soapy water, dry thoroughly, then disinfect; disposable paper sheet changed per client</td></tr>
<tr><td>Work surfaces and trolleys</td><td>Between clients when soiled; disinfect at end of day</td><td>Detergent clean, then bleach solution (1000 ppm)</td></tr>
<tr><td>Floors</td><td>Daily</td><td>Mop with water and detergent</td></tr>
<tr><td>Hand wash basins and sinks</td><td>Daily</td><td>Standard detergent</td></tr>
<tr><td>Non-high-risk surfaces (handles, ledges, switches)</td><td>At least daily</td><td>General-purpose detergent</td></tr>
</tbody>
</table>

<h3>Dedicated Equipment, Clean Direction</h3>
<p>Two professional habits distinguish a compliant studio:</p>
<ul>
<li><strong>Colour-coded or dedicated cleaning equipment:</strong> cloths and mops used in the treatment area must not be the same ones used in the toilet or reception. Cross-contamination between zones via cleaning equipment is a classic hidden failure.</li>
<li><strong>Clean-to-dirty direction:</strong> always clean from cleanest areas toward dirtier ones, and never return to a cleaned area with a soiled cloth.</li>
</ul>

<div class="callout callout-warning">
<h3>The Storage Question</h3>
<p>Where your cleaning equipment lives matters. Mops and cloths stored damp in a bucket by the couch become their own microbial reservoir — and an inspection finding. Store cleaning equipment dry, off the floor, in a separate designated space, and launder or replace cloths on a schedule.</p>
</div>

<h3>What Inspectors Look For in the Room</h3>
<p>When an Environmental Health Officer walks into your treatment area, they are scanning for a predictable list:</p>
<ol>
<li>Is the couch impervious, intact, and equipped with a paper roll?</li>
<li>Is there visible debris, dust, or staining on surfaces that should be clean?</li>
<li>Are the waste bins closed, correctly coloured, and not overfilled?</li>
<li>Is the treatment area free of stock, personal items, and food?</li>
<li>Are cleaning products stored away from the treatment zone?</li>
<li>Is there a written cleaning schedule — and does the room match it?</li>
</ol>
<p>The last point is the decisive one. A schedule that says "floors mopped daily" in a studio whose floor fails the white-sock test suggests the schedule is decorative. The room itself is your evidence.</p>

<h3>Practical Exercise</h3>
<p>Perform a "client-eye" audit of your treatment area: sit in the client''s chair and look around from their eye line. List everything you can see that is dusty, damaged, cluttered, or inconsistent with a treatment-only space. That list is your premises repair and cleaning priority list.</p>'),

  ('Environmental Cleaning: Surfaces, Floors, Couches, and Treatment Areas',
   'The Between-Clients Procedure, Step by Step', 15, 2,
'<h2>Twelve Minutes, In Order</h2>
<p>The between-clients reset is the highest-frequency cleaning task in your studio and the one where sequence matters most. Done in the wrong order, you recontaminate surfaces you just cleaned. Learn this as a fixed routine so it survives busy days.</p>

<h3>The Standard Reset Sequence</h3>
<ol>
<li><strong>Remove and dispose of the paper couch sheet</strong> — roll it inward as you go so contaminated surfaces face in, and place it directly into the clinical waste bag. Never shake or fold it.</li>
<li><strong>Remove used consumables</strong> — gauze, cotton buds, gloves worn during the procedure — into the clinical waste bag. Check the couch seam, floor around the couch, and the client''s exit path for dropped items.</li>
<li><strong>Clean the couch</strong> with hot, soapy water and dry thoroughly. If blood or fluid was present, disinfect with bleach solution after cleaning and allow the required contact time.</li>
<li><strong>Disinfect the trolley and work surfaces</strong> with bleach solution (1000 ppm). Leave wet for the full contact time, then dry.</li>
<li><strong>Reassemble the sterile field</strong> — fresh paper couch sheet, fresh couch roll (if used), replenish consumable stock from sealed packs only.</li>
<li><strong>Remove gloves and apron</strong> — snap them off into the clinical waste bag without touching the outer surfaces.</li>
<li><strong>Wash hands</strong> — the last action, always.</li>
</ol>

<div class="callout callout-warning">
<h3>The Hand-Wash Rule That Gets Broken</h3>
<p>Hand washing after the reset feels redundant ("I had gloves on"). It is not. Gloved hands touch waste, bins, and contaminated surfaces throughout the reset; microorganisms reach the glove surface and transfer to everything you touch next — including the fresh sterile packaging you handle while setting up. Wash <strong>after</strong> glove removal, every time, before touching anything clean.</p>
</div>

<h3>Variations by Scenario</h3>
<table>
<thead>
<tr><th>Scenario</th><th>What Changes</th></tr>
</thead>
<tbody>
<tr><td>Heavy bleeding during the procedure</td><td>Treat couch and floor soil as a spillage: contain, apply disinfectant granules or 10,000 ppm solution, then follow the spillage protocol (Lesson 3)</td></tr>
<tr><td>Visible ink, wax, or product residue</td><td>Remove the soil with detergent first — disinfectants cannot penetrate residue</td></tr>
<tr><td>Client with a known or suspected infection</td><td>Full reset plus enhanced disinfection of all touch surfaces; consider longer downtime before the next client</td></tr>
<tr><td>End of the working day</td><td>Full reset plus: floors mopped, sinks cleaned, all bins sealed and moved to storage, couch disinfected end-to-end</td></tr>
</tbody>
</table>

<h3>Replenishment Discipline</h3>
<p>The reset is also your stock check. Running out mid-procedure forces improvisation — and improvisation breaks aseptic technique. During each reset, confirm you have: sterile needles in your working sizes, sterile jewellery sealed and in date, gauze, cotton buds, gloves in your size, aprons, disinfectant wipes or fresh bleach solution, and clinical waste bags. Anything below "restock" threshold gets replenished before the next client, from sealed stock only, with clean or washed hands.</p>

<h3>Practical Drill</h3>
<p>Time yourself on the full reset sequence, twice. The first run finds the gaps; the second run should flow without hesitation. If your reset takes more than about ten minutes or requires leaving the room, your layout (Module 7) needs adjustment — consumables and waste containers should come to you, not the reverse.</p>'),

  ('Environmental Cleaning: Surfaces, Floors, Couches, and Treatment Areas',
   'Blood Spillages: The Protocol You Practise Before You Need It', 15, 3,
'<h2>Blood Changes the Rules</h2>
<p>Ordinary cleaning does not apply to blood spills. Blood can carry bloodborne viruses, which survive outside the body longer than most bacteria. The protocol exists to contain that risk for both you and the environment — and because a badly handled spill spreads contamination far beyond the original drop.</p>

<div class="callout callout-danger">
<h3>The Universal Rule</h3>
<p>Blood spills are contained with <strong>disinfectant granules</strong> or a chlorine solution at <strong>10,000 ppm available chlorine</strong> — ten times the routine-strength 1000 ppm. Never attempt to wipe a blood spill with a general cloth or a mop first. And never use mops to clean up blood at all.</p>
</div>

<h3>The Full Protocol, In Order</h3>
<ol>
<li><strong>Prevent access</strong> — keep clients and staff away from the area until it is decontaminated.</li>
<li><strong>Put on PPE</strong> — disposable apron and gloves before you approach the spill.</li>
<li><strong>Contain</strong> — apply disinfectant granules to congeal the spill, or make up disinfectant solution at 10,000 ppm available chlorine and apply it.</li>
<li><strong>Wait</strong> — leave for at least two minutes.</li>
<li><strong>Remove</strong> — use a scoop and scraper, or disposable paper towels, to lift the congealed material. Place it directly into the appropriate (clinical) waste bag.</li>
<li><strong>Clean</strong> — clean the area thoroughly with disinfectant solution and dry.</li>
<li><strong>Dispose of PPE</strong> — remove gloves and apron into the waste bag, without touching contaminated surfaces.</li>
<li><strong>Finish</strong> — damp-mop the affected area with detergent; wash hands.</li>
</ol>

<h3>Your Spillage Kit</h3>
<p>A compliant kit is assembled once and checked monthly:</p>
<table>
<thead>
<tr><th>Item</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td>Disinfectant granules</td><td>Immediate containment of wet spills</td></tr>
<tr><td>Chlorine tablets or concentrate (to 10,000 ppm)</td><td>Alternative containment and disinfection</td></tr>
<tr><td>Disposable aprons and gloves</td><td>PPE for the responder</td></tr>
<tr><td>Scoop and scraper</td><td>Lifting congealed material without hand proximity</td></tr>
<tr><td>Disposable paper towels</td><td>Absorbing and lifting residual material</td></tr>
<tr><td>Clinical waste bags</td><td>Containment of all contaminated material</td></tr>
</tbody>
</table>
<p>Everything used during the response — towels, PPE, scoop if disposable — goes into the clinical waste stream, never general waste.</p>

<h3>Special Cases</h3>
<ul>
<li><strong>Spill on carpet or fabric:</strong> fabric cannot be reliably disinfected. Contain and lift per protocol, then arrange professional deep cleaning or replacement. Discard or professionally clean any couch coverings involved.</li>
<li><strong>Spill onto waste bags or bins:</strong> double-bag the affected bag and disinfect the bin exterior.</li>
<li><strong>Large volume spill:</strong> restrict the area, follow the same protocol, and consider closing the treatment room until fully dry and disinfected.</li>
<li><strong>Spill during a procedure on the couch itself:</strong> pause the procedure, manage the spill, replace the paper sheet, re-disinfect, then resume with fresh gloves and washed hands.</li>
</ul>

<div class="callout callout-info">
<h3>Practise the Protocol</h3>
<p>Reading a protocol is not knowing it. Run a timed drill with your team every quarter: fake spill (water with red food colouring), full response, kit restock. Document the drill. When a real spill happens on a busy Saturday, muscle memory — not memory — is what protects you.</p>
</div>

<h3>After the Spill</h3>
<ul>
<li>Restock the spillage kit the same day</li>
<li>Note the incident in your records if it involved injury or a client contact</li>
<li>If you or a colleague were exposed (skin contact, splash to eyes), follow the needlestick/exposure protocol: wash, seek urgent medical advice, report and document</li>
</ul>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>Your premises, your between-clients routine, and your spillage response now form one coherent cleaning system with named owners and written frequencies. Module 4 moves from the room to the metal: jewellery, sterilisation, and what happens to used jewellery.</p>
</div>'),

  ('Jewellery Handling, Sterilisation, and Waste: What Happens to Used Jewellery',
   'Sterility Requirements for Piercing Jewellery', 20, 1,
'<h2>What Goes Into the Wound Must Be Sterile</h2>
<p>A fresh piercing is a surgical wound in miniature, and the jewellery is a foreign body left inside it for weeks or months. The byelaw position is therefore strict and simple: any jewellery used for cosmetic piercing must be sterile at the point of insertion, and where jewellery is sterilised on the premises rather than bought pre-sterilised, you must be able to <strong>demonstrate the efficacy of your sterilisation process</strong>.</p>

<h3>Your Two Legal Routes to Sterile Jewellery</h3>
<table>
<thead>
<tr><th>Route</th><th>What It Requires</th><th>Evidence You Hold</th></tr>
</thead>
<tbody>
<tr><td>Pre-sterilised packaged jewellery</td><td>Buy sterile, single-packaged items; store sealed; check integrity and expiry before use</td><td>Supplier documentation showing sterilisation method and batch</td></tr>
<tr><td>On-site sterilisation</td><td>Validated autoclave process, packaging, cycle records, periodic verification</td><td>Autoclave logs, validation certificates, cycle printouts</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>"Demonstrate Efficacy" Means Paperwork</h3>
<p>Buying an autoclave is not demonstrating efficacy. Inspectors ask for cycle logs, chemical and biological indicator results, and service records. If you sterilise on-site, your autoclave file is as important as the machine itself — build it from day one, not before the inspection.</p>
</div>

<h3>Single-Use Versus Reusable Jewellery</h3>
<p>The distinction drives both handling and waste decisions:</p>
<ul>
<li><strong>Single-use jewellery</strong> — supplied sterile in sealed packaging (typical for hygienic piercing instruments) — is used once. If it is opened and not used, it cannot be returned to stock "for next time": once the seal is broken, sterility cannot be assumed. Unused opened jewellery is discarded; if contaminated with blood or fluid, it is clinical waste.</li>
<li><strong>Reusable jewellery</strong> — typically metal pieces used in healed piercings or for fitting — must be cleaned and sterilised between clients, exactly like an instrument. It can never move from one client to another on the strength of a wipe.</li>
</ul>

<h3>Handling Until Insertion</h3>
<p>Sterile jewellery has a use-by clock that starts the moment you handle it. Rules that keep sterility intact:</p>
<ul>
<li>Open packaging only when the insertion is imminent and the sterile field is prepared</li>
<li>Handle only with sterile gloves or sterile instruments — a wiped-down gloved hand is not sterile</li>
<li>Set the jewellery on the sterile part of the field, never on a bare trolley surface</li>
<li>If it touches anything non-sterile — trolley edge, client skin, your glove''s wrist — it is contaminated. Start again with a fresh sterile piece.</li>
</ul>

<div class="callout callout-warning">
<h3>The Fitting-Trap</h3>
<p>Clients want to hold and approve the jewellery before insertion. Letting them handle sterile jewellery contaminates it irrecoverably. The compliant pattern: show the piece in its sealed packaging, confirm the choice, then open and insert with sterile handling. If the client must handle it (for a healed-piercing change), the piece is cleaned and sterilised before insertion.</p>
</div>

<h3>Storage Before Use</h3>
<ul>
<li>Sealed sterile stock stored clean, dry, and away from contamination sources — not loose in a drawer with used tools</li>
<li>Stock rotated so older batches are used first; expired items discarded</li>
<li>Damaged or wet packaging treated as compromised: the contents are no longer certifiably sterile</li>
</ul>

<h3>Practical Exercise</h3>
<p>Audit your jewellery handling end to end: where stock is stored, how it reaches the sterile field, what happens to opened-but-unused pieces, and what documentation exists for your sterilisation route. Write down every point where sterility depends on habit rather than system — those are the points that fail under pressure.</p>'),

  ('Jewellery Handling, Sterilisation, and Waste: What Happens to Used Jewellery',
   'The Autoclave Cycle: Cleaning, Packaging, Loading, Logging', 15, 2,
'<h2>Sterilisation Is a Process, Not a Machine</h2>
<p>An autoclave sterilises only what it is given in the right condition. A bloodied clamp run through a cycle emerges looking clean — and still contaminated, because organic residue insulates organisms from steam. The process has four stages, and skipping any of them invalidates the rest.</p>

<h3>Stage 1: Clean</h3>
<p>Remove all visible soil before any sterilisation run:</p>
<ul>
<li>Rinse items as soon as possible after use — dried blood is far harder to remove</li>
<li>Clean with detergent and warm water, using a brush for hinges, threads, and seams</li>
<li>Inspect under good light: any remaining residue means the item goes back to cleaning</li>
<li>Ultrasonic baths can assist, but they clean — they do not sterilise and do not replace the inspection step</li>
</ul>

<h3>Stage 2: Inspect, Dry, Package</h3>
<ul>
<li>Dry items fully — wet items can compromise packaging and cycle efficacy</li>
<li>Discard any instrument with pitting, cracks, or damaged surfaces; they can no longer be cleaned reliably</li>
<li>Package in validated sterilisation pouches, sealed properly, labelled with the load date</li>
<li>Never overload pouches; steam must reach every surface</li>
</ul>

<h3>Stage 3: Load and Run</h3>
<ul>
<li>Arrange pouches so steam circulates — not flat-stacked, not touching chamber walls</li>
<li>Use the correct cycle for the load per the manufacturer''s guidance</li>
<li>Never open the chamber mid-cycle; a broken cycle means repackaging and rerunning</li>
</ul>

<h3>Stage 4: Store and Log</h3>
<ul>
<li>Let pouches dry fully in the chamber or on a clean rack before handling</li>
<li>Check each pouch''s chemical indicator changed colour — no change, no use; reprocess the item</li>
<li>Store packaged sterile items in a clean, dry, dedicated space</li>
<li>Record every load: date, contents, cycle parameters, indicator results, operator</li>
</ul>

<div class="callout callout-info">
<h3>Chemical Indicators vs Biological Validation</h3>
<p>Chemical indicators on pouches confirm the pouch experienced the cycle conditions. Periodic biological or validated verification confirms the machine actually kills spores. Both belong in your file: indicators every load, validation on the schedule your equipment manufacturer and local authority expect.</p>
</div>

<h3>Waste Generated by the Cycle</h3>
<p>The sterilisation process itself produces waste with its own routing:</p>
<ul>
<li><strong>Old pouches and packaging from used instruments</strong> — clean (they held instruments before use, not after): general waste. If a pouch held an instrument contaminated with blood, it is clinical waste.</li>
<li><strong>Damaged instruments discarded at inspection</strong> — if contaminated with blood, clinical waste; otherwise general waste. Sharp metal fragments, however, are sharps: they go in the sharps container.</li>
<li><strong>Expired sterile stock</strong> — sealed and uncontaminated: general waste.</li>
</ul>

<h3>Common Autoclave Failures</h3>
<ul>
<li>Skipping cleaning because "it''s going in the autoclave anyway" — the most serious error in this module</li>
<li>Pouches opened by tearing across the sterile item instead of peeling</li>
<li>Indicators not checked, or pouches stored before drying</li>
<li>Logs filled in at the end of the week from memory</li>
<li>No service or validation records</li>
</ul>

<h3>Practical Exercise</h3>
<p>Perform a full cycle following the four stages with a checklist in hand. Mark every step you completed from memory rather than the checklist. Those steps are the ones that will be skipped on a busy day — convert them to fixed habit before you sterilise for a real client.</p>'),

  ('Jewellery Handling, Sterilisation, and Waste: What Happens to Used Jewellery',
   'Used Jewellery and the Jewellery Waste Decision Tree', 15, 3,
'<h2>Five Fates for Every Piece of Jewellery</h2>
<p>Jewellery moves through your studio in many states — sealed, opened, inserted, removed, dropped, rejected. Each state has exactly one compliant destination. Ambiguity here is where contamination enters the system.</p>

<h3>The Decision Tree</h3>
<ol>
<li><strong>Sealed, sterile, in date:</strong> stock. Store clean and dry; use before expiry.</li>
<li><strong>Sealed but expired or damaged packaging:</strong> sterility cannot be assured. If it will be inserted, it cannot be used. Discard: uncontaminated → general waste.</li>
<li><strong>Opened and not used, not contaminated:</strong> discard — sterility is lost once the seal is broken. General waste if clean; clinical waste if it contacted the client or anything bloodied.</li>
<li><strong>Inserted into a fresh piercing:</strong> it leaves the sterile system permanently. It is now the client''s property in their body.</li>
<li><strong>Removed by you during or after a procedure, contaminated with blood or fluid:</strong> it cannot be returned to a client or re-sterilised for another client without full reprocessing; most removed jewellery from fresh piercings is disposed of as <strong>clinical waste</strong>.</li>
<li><strong>Dropped during a procedure:</strong> contaminated. Clinical waste. Never pick up, wipe, and continue.</li>
</ol>

<div class="callout callout-warning">
<h3>The "Wipe and Reuse" Temptation</h3>
<p>The cost of a lost jewellery piece is trivial; the cost of inserting wiped-down jewellery into a fresh wound is an infection claim. If jewellery leaves the sterile field for any reason — dropped, touched, client-handled — it either goes through full cleaning and sterilisation before any future use, or it is discarded. For fresh-piercing insertion, discarded is the only answer.</p>
</div>

<h3>Packaging and Presentation Waste</h3>
<table>
<thead>
<tr><th>Item</th><th>Stream</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Sealed jewellery packaging opened cleanly, no contact</td><td>General waste</td><td>Never contaminated</td></tr>
<tr><td>Packaging that contacted a bloodied glove or the site</td><td>Clinical waste</td><td>Contaminated by association</td></tr>
<tr><td>Cotton buds or wipes used to clean jewellery during a procedure</td><td>Clinical waste</td><td>Contacted the site or blood</td></tr>
<tr><td>Clamps and tools (reusable) after a procedure</td><td>Not waste: decontaminate and sterilise</td><td>Designed for reprocessing</td></tr>
<tr><td>Single-use piercing needles after use</td><td>Sharps container (orange lid, non-medicinal)</td><td>Sharps stream, Module 6</td></tr>
</tbody>
</table>

<h3>Setting Up a Jewellery Handling Station</h3>
<p>Keep clean and contaminated physically separated at the point of work:</p>
<ul>
<li><strong>Clean side:</strong> sealed sterile stock, opened only onto the sterile field</li>
<li><strong>Working side:</strong> the sterile field itself — fresh surface, sterile instruments and jewellery only</li>
<li><strong>Dirty side:</strong> used instruments awaiting decontamination (in a rigid, closed transport container, never loose), and the clinical waste and sharps containers</li>
<li>Flow must be one-directional: clean → working → dirty. Never walk a used instrument back across the sterile field.</li>
</ul>

<h3>Client Take-Home Jewellery</h3>
<p>When a client keeps removed jewellery (for instance a healed-piercing change), send it home clean — cleaned and sterilised if you handled it — in a small sealed bag. Advise storage away from moisture. The piece leaving in the client''s pocket is not waste; the piece you remove with blood on it is.</p>

<h3>Practical Drill</h3>
<p>Sort drill: collect (or name) ten jewellery-related items in various states — sealed expired stud, opened unused ring, used clamp, dropped ball, clean packaging, bloodied wipe used on a ball, sealed in-date barbell, removed bloodied CBR, fresh cassette, pouch from a used instrument. Team members call the destination for each. Any hesitation marks a training gap.</p>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>Jewellery now has a controlled lifecycle in your studio: sterile in, sterile handling throughout, and a single correct destination out. Module 5 addresses the largest waste stream by volume — the contaminated consumables that flow through every single procedure.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'cleaning-disinfection-protocols-piercing-aftercare'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

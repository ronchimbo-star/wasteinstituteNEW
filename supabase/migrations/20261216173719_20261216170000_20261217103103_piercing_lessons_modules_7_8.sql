/*
# Populate lessons for Piercing Aftercare course modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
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
  ('Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'The Anatomy of a Compliant Waste Station', 20, 1,
'<h2>Design for the Busiest Day</h2>
<p>A waste station is not a bin. It is a designed arrangement — containers, positions, and flow — that makes correct disposal the fastest action available to the practitioner. The test of a good station is not how it looks at 9am on Monday; it is whether a piercer five hours into a walk-in-heavy Saturday still sorts everything correctly without thinking.</p>

<h3>The Specification</h3>
<table>
<thead>
<tr><th>Component</th><th>Requirement</th><th>Common Failure</th></tr>
</thead>
<tbody>
<tr><td>Sharps container</td><td>UN 3291/BS 7320, wall bracket or stable surface, point of use, temporary closure engaged</td><td>On the floor; on a wobbly trolley; across the room</td></tr>
<tr><td>Clinical waste pedal bin</td><td>Foot-operated, lined, within arm''s reach of the working side</td><td>Hand-lid bin; positioned behind the piercer</td></tr>
<tr><td>General waste bin</td><td>Present but outside the procedure zone</td><td>Placed closer than the clinical bin</td></tr>
<tr><td>Spillage kit</td><td>Accessible within the room, sealed and stocked</td><td>Stored in another room; empty</td></tr>
<tr><td>Colour-code signage</td><td>Visible at the station</td><td>Sign on the office wall only</td></tr>
</tbody>
</table>

<h3>Positioning Principles</h3>
<ul>
<li><strong>Working-side placement:</strong> the clinical bin and sharps container go on the side of the couch where you actually work. Left-handed piercers need mirrored layouts — a right-handed station forces a left-hander to cross their own sterile field.</li>
<li><strong>Stability:</strong> the sharps container on a bracket or a fixed surface it cannot be knocked off. A container that tips once will be trusted less forever — and a tipped container is an injury scene.</li>
<li><strong>Height:</strong> sharps aperture around chest height for the practitioner using it; never at floor level, never above comfortable reach.</li>
<li><strong>No cross-over:</strong> the waste containers sit so that disposing never moves your hand across the sterile field or the client''s face.</li>
</ul>

<div class="callout callout-info">
<h3>Distance Is a Policy Tool</h3>
<p>Use distance deliberately: the clinical bin close, the general bin far. Clean packaging can survive a short walk to the far bin; a bloodied wipe cannot. When the general bin is the nearest container, packaging migrates into clinical waste (cost) and — worse — contaminated items wander into general waste (compliance).</p>
</div>

<h3>Multi-Practitioner Stations</h3>
<p>Shared stations fail through diffusion of responsibility. Fix it with named rotation:</p>
<ul>
<li><strong>Opening practitioner:</strong> checks sharps fill level, engages closures, verifies liner present and clinical bag below three-quarters, confirms spillage kit stocked</li>
<li><strong>Closing practitioner:</strong> seals and labels any bag at three-quarters, replaces liners, restocks consumables, wipes bin exteriors if splashed</li>
<li><strong>Weekly rotation:</strong> the duties rotate by name on a posted rota — not by whoever notices first</li>
</ul>

<h3>Mobile Piercers and Guest Artists</h3>
<p>If you pierce away from your home studio — guest spots, conventions, client homes — you own a portable version of the same system:</p>
<ul>
<li>A portable sharps container meeting the same UN 3291/BS 7320 standards, lockable for transport</li>
<li>Clinical waste bags in a rigid, closable container — never loose bags in a case</li>
<li>A plan made <em>before</em> the session: where the waste goes at the end of the day (your base? the host studio''s stream — with their written agreement?), and who collects it</li>
<li>Never leaving waste, and above all sharps, at a venue without explicit permission and correct documentation</li>
</ul>

<h3>Practical Exercise</h3>
<p>Photograph each of your waste stations from the piercer''s seated position. Check every row of the specification table against the photo. Rearranging a station costs an afternoon; the specification table is the checklist.</p>'),

  ('Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'Flow, Stocking, and the Daily Checklist', 15, 2,
'<h2>The Station Has a Daily Life Cycle</h2>
<p>Stations degrade — liners vanish, bags creep past three-quarters, the spillage kit gets raided for towels. A two-minute structured check at open and close keeps the station at specification. This lesson gives you that check, plus the stocking discipline that prevents mid-procedure improvisation.</p>

<h3>Start-of-Shift Checklist (2 minutes)</h3>
<ol>
<li>Sharps container: below fill line, temporary closure engaged, labels legible</li>
<li>Clinical pedal bin: liner present, bag below three-quarters, lid mechanism clean and working</li>
<li>General bin: liner present, lid closed</li>
<li>Spillage kit: sealed, granules/tablets present, PPE present</li>
<li>Consumables: procedure gloves, wipes, gauze, cotton buds, fresh sterile stock</li>
<li>Signage: colour-code chart visible and undamaged</li>
</ol>

<h3>End-of-Shift Checklist (3 minutes)</h3>
<ol>
<li>Seal any clinical bag at or above two-thirds full; apply point-of-origin label</li>
<li>Replace all liners</li>
<li>Wipe bin exteriors with disinfectant if any splash</li>
<li>Restock consumables from sealed stock</li>
<li>Move sealed bags to the secure storage area</li>
<li>Confirm nothing sharp is in any bag (visual check of the open liner before tying)</li>
</ol>

<div class="callout callout-warning">
<h3>The Liner Check That Prevents Injuries</h3>
<p>Most needles found in waste bags got there during "just this once" moments. A one-second visual into the open liner before sealing catches a stray needle while it can still be retrieved safely with tongs — not when a bag rips in storage or at the waste facility, where it becomes someone else''s needlestick. The check is part of the closing practitioner''s duty, every day.</p>
</div>

<h3>Stocking Discipline</h3>
<ul>
<li><strong>Par levels:</strong> define a minimum quantity for every consumable; when the count touches par, restock immediately, not at end of day</li>
<li><strong>Sealed stock only</strong> enters the treatment area — no loose gauze from an opened pack carried in a pocket</li>
<li><strong>Restock before, not during:</strong> if something runs out mid-procedure, complete with what you have, dispose correctly, and restock between clients — never reach into cupboards mid-procedure with procedure gloves</li>
<li><strong>Storage separation:</strong> clean stock never stored in the same drawer or shelf space as used tools or waste</li>
</ul>

<h3>Layout Walkthrough: A Full Procedure Mapped</h3>
<p>Trace one procedure against your layout to find friction points:</p>
<ol>
<li>Setup: stock arrives from clean storage to the trolley — no crossing the waste side</li>
<li>Procedure: wipes drop into the pedal bin at arm''s reach; needle into the sharps bracket at point of use</li>
<li>Consumables replenished mid-procedure? Should never be necessary — par levels prevent it</li>
<li>Glove removal: snap-off directly into the pedal bin</li>
<li>Reset: paper sheet into the clinical bin, couch cleaned, new sheet</li>
<li>End of day: seal, label, store — Module 8 handles what happens next</li>
</ol>
<p>Any step that forces you to stand, walk, or stretch to dispose is a friction point. Fix the layout, not the habit — habits erode; layouts persist.</p>

<h3>Practical Exercise</h3>
<p>Run both checklists once today, as written. Note every item that failed or required a judgement call. Each failed item is a specification gap to fix before your next shift; each judgement call is an ambiguity to resolve by updating the checklist itself.</p>'),

  ('Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'Multiple Rooms, Small Studios, and the Space-Constrained Station', 15, 3,
'<h2>Every Layout Constraint Has a Standard Answer</h2>
<p>Studios are not perfect rectangles with roomy couches. This lesson solves the three most common layout constraints: multiple treatment rooms, very small single rooms, and shared/multi-use spaces.</p>

<h3>Multiple Treatment Rooms</h3>
<p>Each room needs its own point-of-use containers — a shared "waste corner" down the corridor recreates the cross-room carrying risk that causes most needlestick injuries:</p>
<ul>
<li>Sharps container in every room where needles are used — no exceptions, no "we mostly use room 2"</li>
<li>Clinical pedal bin in every room</li>
<li>General bin can be shared outside the rooms if genuinely out of the procedure zones</li>
<li>Storage area (Module 8) is the one shared point — sealed, labelled containers from all rooms converge there</li>
<li>Room-by-room duty rota: the opening/closing checks happen per room, per practitioner</li>
</ul>

<h3>The Small Room</h3>
<p>Space-constrained studios get the same standard with smaller equipment:</p>
<table>
<thead>
<tr><th>Constraint</th><th>Solution</th></tr>
</thead>
<tbody>
<tr><td>No floor space beside the couch</td><td>Wall-mounted sharps bracket; wall-hung or slimline pedal bin</td></tr>
<tr><td>Couch against two walls</td><td>Mount containers on the open working side; mirror the rota checks</td></tr>
<tr><td>One room doubles as consultation space</td><td>Cover or remove waste containers whenever the room is used for non-treatment purposes; never leave sharps accessible in a client-facing meeting space</td></tr>
<tr><td>Home studio</td><td>Identical rules apply: business waste is never household waste; separate sealed storage away from domestic areas; licensed carrier collection</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Consultation-Mode Trap</h3>
<p>A room used for client consultations in the morning and piercings in the afternoon must be reset between modes: waste containers covered or out of reach, couch freshly sheeted, sterile field cleared. An inspector visiting during "consultation hours" applies the same standards — and so does a curious client waiting.</p>
</div>

<h3>Multi-Use and Shared Studios</h3>
<p>Where several artists share a space, ambiguous ownership is the failure mode. The fixes are contractual as much as spatial:</p>
<ul>
<li><strong>Written responsibility map:</strong> who owns each container, each rota line, each collection — named individuals, not "the studio"</li>
<li><strong>Per-practitioner waste:</strong> colour-tagged bags or a simple log so each artist''s waste is traceable; some studios bill waste costs per artist on volume — traceability enables fairness</li>
<li><strong>Guest-artist induction:</strong> a one-page brief covering your station layout, colour codes, fill-line rule, and who to tell when a container is full. Fifteen minutes, signed, kept on file</li>
<li><strong>The chair-renter rule:</strong> whoever produces the waste is legally a co-producer under Duty of Care; "the studio handles it" is not a defence for the individual artist</li>
</ul>

<h3>Guest and Mobile Setup Checklist</h3>
<ul>
<li>Portable sharps container: certified, lockable, labelled with point of origin and assembly date</li>
<li>Rigid closable container lined with clinical waste bags</li>
<li>Small pedal bin or lidded clinical container for soft waste at point of use</li>
<li>Written agreement with the host studio or your own base plan for end-of-day disposal</li>
<li>Spillage kit scaled to travel</li>
<li>Consignment/transfer documentation route confirmed before the first session</li>
</ul>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>Your stations are now designed objects with owners, checklists, and answers for every layout constraint. Module 8 follows the sealed containers out of the room — to storage, labelling, collection, and the paperwork that proves it all.</p>
</div>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Labelling: The Identity Tags of Your Waste', 20, 1,
'<h2>A Labelled Bag Can Be Traced; an Unlabelled Bag Is a Liability</h2>
<p>Everything your studio discards in the clinical stream must be identifiable — to your carrier, to the treatment facility, and to any inspector who opens your storage area. Labelling is not clerical decoration: it is how Duty of Care is proven on every single item of waste.</p>

<h3>The Labelling Rules</h3>
<table>
<thead>
<tr><th>Container</th><th>Required Marking</th><th>When</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste bag</td><td>Point of origin — your studio name and address; sealed securely</td><td>Before removal from the room</td></tr>
<tr><td>Sharps container</td><td>Point of origin (name of person or premises) and description of waste content; assembly date; sealing date</td><td>Assembly, then sealing</td></tr>
<tr><td>Bags in bins (coded tags)</td><td>Tags identifying the source room or station</td><td>Point of use, if multiple rooms</td></tr>
<tr><td>Waste storage area</td><td>Clear signage identifying it as clinical waste storage, not publicly accessible</td><td>Permanent</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Point of Origin, Explained</h3>
<p>Waste facilities and regulators need to know where waste came from when something goes wrong — a rejected load, a spill in transport, a fly-tipped bag. The point-of-origin marking on your bags and containers is the thread that leads back to you. It is also, practically, the first thing an inspector checks in your storage area: bags marked with the business name and address, or the finding is instant.</p>
</div>

<h3>What Happens Without Labelling</h3>
<ul>
<li>Carriers can refuse collection — an unlabelled clinical bag has no provenance, and reputable contractors will not take it</li>
<li>Rejections cascade: waste sits in your storage past safe volumes, forcing emergency collections</li>
<li>In an incident investigation, unlabelled waste is presumed yours unless you can prove otherwise — the burden reverses onto you</li>
<li>Insurance and licensing questions ask for traceable waste records; unlabelled waste undermines all of them</li>
</ul>

<h3>Making Labelling Effortless</h3>
<p>The reason labels go missing is friction. Remove it:</p>
<ul>
<li>Pre-printed stickers or tags with your studio name and address, kept in a dispenser at each station</li>
<li>A marker tied to the bin or wall bracket, replaced when dry</li>
<li>Labels applied at sealing time as part of the closing checklist — not "later in the office"</li>
<li>Sharps containers labelled at assembly, before first use, so the step is never skipped under pressure</li>
</ul>

<h3>Labels and Transfer Notes Must Agree</h3>
<p>Your carrier''s paperwork describes your waste: types, quantities, EWC codes, origin. The descriptions must match what is actually in the containers. If your bags say "clinical waste" but contain mixed streams because of station errors, the paperwork is wrong too — and mismatches surface at exactly the wrong moment (an audit, an incident trace, a licence renewal). Labelling discipline at the station is what keeps the document trail honest.</p>

<h3>Practical Exercise</h3>
<p>Inspect the last five bags and one sealed sharps container currently in your storage. Check: point of origin present and legible? Sealing dates present? Content description accurate? Any gaps are the labelling fix list for this week.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'The Storage Room: Secure, Vermin-Proof, Documented', 15, 2,
'<h2>Your Storage Area Is Part of Your Compliance</h2>
<p>Between your station and the collection van, waste sits in your care — sometimes days, sometimes longer in a small studio with infrequent collections. The law treats that period as active custody: you are responsible for the waste until the carrier takes it. The storage standard exists to make that custody safe.</p>

<h3>The Storage Requirements</h3>
<table>
<thead>
<tr><th>Requirement</th><th>What It Means in Practice</th></tr>
</thead>
<tbody>
<tr><td>Rigid-sided, fire-retardant holders</td><td>Bagged waste in wheelie bins or rigid lidded containers, not loose stacked bags</td></tr>
<tr><td>Foot-operated lids</td><td>No hand contact with bin lids</td></tr>
<tr><td>Lockable or secure</td><td>Locked room, lockable bins, or restricted-access area — children, clients, and the public must not reach waste</td></tr>
<tr><td>Vermin-proof</td><td>No gaps, gnaw marks, or evidence of pests; check the door seals</td></tr>
<tr><td>Impervious, well-drained hard standing</td><td>Washable floor; no soil, no carpet</td></tr>
<tr><td>Wash-down facilities</td><td>Access to water for cleaning the area and bins</td></tr>
<tr><td>Sharps above floor level</td><td>Sealed sharps containers stored up, secured from tipping, never loose on the floor</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Most Common Storage Failures</h3>
<p>In practice, inspectors most often find: bags stored loose (not in rigid holders), sharps containers on the floor of a corridor, storage areas shared with client-accessible stock, and no wash-down provision. Every one of these is fixable in a week — a rigid lockable bin, a wall shelf, a reorganisation, a tap and drain assessment.</p>
</div>

<h3>Volume Management</h3>
<p>Storage that overflows pushes waste into unsafe improvised spaces — corridors, back rooms, under counters. Prevent it:</p>
<ul>
<li>Know your weekly clinical waste volume and your storage capacity in bags</li>
<li>Set the collection frequency so storage never exceeds about 80% full</li>
<li>If volume spikes (event weeks, guest artists), book an interim collection rather than stacking</li>
<li>Never store clinical waste in the treatment room overnight beyond the day''s sealed bags</li>
</ul>

<h3>Security and Access</h3>
<ul>
<li>Keys or access limited to staff who handle waste — not on a hook by the door</li>
<li>Sharps containers never in areas where clients may have open access, including waiting areas adjacent to the storage</li>
<li>If the storage is external: locked, covered, and lit; check for pest access seasonally</li>
<li>Hand hygiene station or washbasin at or near the storage area — recommended and increasingly expected</li>
</ul>

<h3>Housekeeping Rhythm</h3>
<ul>
<li><strong>Weekly:</strong> check bin exteriors, floors, and drains; wash down as needed</li>
<li><strong>Monthly:</strong> pest check (droppings, gnawing, smells), door seal check, lock check</li>
<li><strong>Quarterly:</strong> deep clean of the area and holders; review stored documentation (Lesson 3 and Module 10)</li>
</ul>

<h3>Practical Exercise</h3>
<p>Audit your storage area against the table above, row by row, in writing. Photograph it. The photo is your "before" — and after your fixes, the "after" you present at inspection with quiet confidence.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Collections, Contracts, and Rejected Loads', 15, 3,
'<h2>From Storage to the Licensed Carrier</h2>
<p>The final leg of your waste''s journey is contractual. Waste must be collected on a regular basis by a licensed waste management contractor, and the collection must be documented. This lesson covers choosing the carrier, right-sizing the schedule, and surviving the one event nobody plans for: the rejected load.</p>

<h3>Your Contract Checklist</h3>
<table>
<thead>
<tr><th>Question</th><th>Why It Matters</th></tr>
</thead>
<tbody>
<tr><td>Is the carrier registered with the Environment Agency?</td><td>Handing waste to an unregistered carrier is an offence — verify the registration yourself, not just their claim</td></tr>
<tr><td>Which streams does the contract cover?</td><td>Clinical soft waste, sharps, offensive if used — the contract must match your actual streams</td></tr>
<tr><td>What containers do they supply?</td><td>Certified UN 3291/BS 7320 sharps containers and approved bags</td></tr>
<tr><td>What documentation accompanies each collection?</td><td>Waste transfer notes (and consignment notes where applicable) — retained per the legal period</td></tr>
<tr><td>What is the response time for extra collections?</td><td>Volume spikes must not become storage overflows</td></tr>
<tr><td>What happens on a rejected load?</th><td>The process should be defined: notification, cause, re-collection terms</td></tr>
</tbody>
</table>

<h3>Right-Sizing the Schedule</h3>
<ul>
<li>Base frequency on <strong>actual volume</strong>: count bags and sharps containers filled per week for a month before committing</li>
<li>Storage must never exceed roughly 80% capacity between collections</li>
<li>Sharps containers are changed at the fill line, not at the collection — so your container size and collection frequency work together</li>
<li>Review the schedule seasonally: busy summer walk-in peaks and quiet winters may need different frequencies</li>
</ul>

<div class="callout callout-info">
<h3>Documentation You Retain</h3>
<p>Keep every waste transfer note and consignment note from every collection, filed chronologically and available for inspection. Retention periods run to years for hazardous/consignment documentation — confirm the exact period for your streams with your carrier and local authority, then exceed it. Missing paperwork is treated as non-compliance even when the waste itself was handled perfectly.</p>
</div>

<h3>When a Load Is Rejected</h3>
<p>Rejection happens when waste does not match what the paperwork or the facility expects — contamination across streams, unlabelled bags, sharps in bags, overfilled containers. The recovery sequence:</p>
<ol>
<li><strong>Do not relabel and resubmit the same waste.</strong> Fix the actual cause first.</li>
<li>Ask the carrier for the specific rejection reason in writing</li>
<li>Re-sort or re-classify as advised — some contaminated loads can be re-routed at cost; others require on-site correction</li>
<li>Trace the cause to your stations: which room, which habit, which gap in the checklists</li>
<li>Retrain the specific failure (Modules 5–7 drills) and document the training</li>
<li>File the incident with your audit records — it is evidence your system self-corrects</li>
</ol>

<h3>Contract Review Rhythm</h3>
<ul>
<li><strong>Annually:</strong> verify the carrier''s registration again (registrations lapse), review pricing against volume, review the schedule</li>
<li><strong>On any change:</strong> new treatments added (new streams?), studio expansion, new rooms</li>
<li><strong>On any rejection:</strong> an unplanned review of both your stations and the contract terms</li>
</ul>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Your waste now leaves your studio traceable, secure, and documented. Module 9 turns the lens inward — the ten mistakes studios actually make, in the scenarios where they actually make them.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'cleaning-disinfection-protocols-piercing-aftercare'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

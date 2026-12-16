/*
# Populate lessons for Mobile Podiatry course modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 (patient
   permission and the domestic bin rule for domiciliary visits) and 6 (transport
   and vehicle storage) of the "Mobile Podiatry: Managing Waste Safely on the Go"
   course.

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
  ('Patient Permission: Domiciliary Waste Disposal and the Domestic Bin Rule',
   'What Permission Covers — and What It Never Can', 20, 1,
'<h2>Two Different Permissions, One Hard Limit</h2>
<p>Domiciliary visits involve two separate permissions that practitioners frequently conflate. The professional standards state: registrants must follow the correct guidelines when disposing of clinical waste when working domiciliary and have permission (verbal or written) from the client to use their facilities appropriately. The second rule admits no permission at all: <strong>clinical waste and sharps must never go in domestic bins</strong> — not with verbal consent, not with written consent, not ever.</p>

<div class="callout callout-info">
<h3>The Boundary in One Sentence</h3>
<p>Client permission may cover sensible use of their facilities — handwashing, a work surface, a sensible spot for your kit — but it can never convert clinical waste into household waste, because waste classification is set by law, not by the host''s goodwill.</p>
</div>

<h3>What Permission Does Cover</h3>
<table>
<thead>
<tr><th>Facility Use</th><th>With Permission</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td>Handwashing at the sink</td><td>Yes — the norm</td><td>Standard infection control; ask politely, accept refusals gracefully</td></tr>
<tr><td>Use of a work surface or table</td><td>Yes</td><td>Covered with your own barrier; surfaces are cleaned after use</td></tr>
<tr><td>A sensible position for your kit and waste side</td><td>Yes</td><td>Keeps waste away from walkways, pets, and children</td></tr>
<tr><td>Rinsing a reusable item before packing it</td><td>Generally yes for clean items</td><td>Contaminated liquids are absorbed and carried, not poured to the drain</td></tr>
<tr><td>Disposing of treatment waste in household bins</td><td><strong>Never</strong></td><td>Prohibited regardless of permission — clinical and sharps waste travels with you</td></tr>
</tbody>
</table>

<h3>Why the Domestic Bin Rule Is Absolute</h3>
<ul>
<li>Household waste is not treated as clinical waste — it goes to landfill or energy recovery, exposing refuse workers and the public</li>
<li>Your Duty of Care under EPA 1990 s.34 follows every item until final disposal; a bin at a client''s home is not a disposal, it is abandonment into an unauthorised route</li>
<li>Clinical waste found in household collections can be traced — through bag contents, collection rounds, and visit records — and has led to enforcement against practitioners</li>
<li>The client''s own household members are exposed: bins are handled by families, cleaners, and guests with no protection or warning</li>
</ul>

<div class="callout callout-warning">
<h3>The Well-Meaning Client</h3>
<p>The most common pressure is kind, not careless: "oh just put it in the bin, love." Declining politely is part of professional practice. A ready phrase helps: "Thank you — everything clinical comes away with me, that''s the rule for everyone''s home." Reframing it as universal practice, not distrust of their home, keeps the relationship warm and the waste lawful.</p>
</div>

<h3>Recording Permission</h3>
<p>Verbal permission is acceptable under the standards, but it must be real — asked, not assumed. Record in each client''s visit notes: that facility use was discussed and agreed (e.g. "sink and table use agreed"), with the date. Clients who decline facilities still receive treatment; the kit simply carries more of the load (gel hand hygiene, your own surface coverings).</p>

<h3>Practical Exercise</h3>
<p>Review your next five domiciliary clients'' notes. For each, can you show that facility permission was requested and recorded? If permission has been assumed rather than asked, start asking this week — and record the answer either way.</p>'),

  ('Patient Permission: Domiciliary Waste Disposal and the Domestic Bin Rule',
   'The Domiciliary Visit, End to End', 15, 2,
'<h2>A Full Visit Walk-Through</h2>
<p>This lesson runs one complete domiciliary visit with the permission rules, kit discipline, and waste decisions in sequence — the mobile equivalent of a clinic turnover procedure.</p>

<h3>Before You Knock</h3>
<ul>
<li>Kit load check complete (Module 2): sharps container, clinical bags in rigid holder, general pocket, hygiene and spill kit</li>
<li>Vehicle box secured; nothing waste-related loose in the cabin</li>
<li>Notes open: any recorded facility permissions or access notes (keysafes, carers present, pets)</li>
</ul>

<h3>On Arrival</h3>
<ol>
<li><strong>Greet and set the scene:</strong> confirm where you will work and that you''ll use the sink for handwashing — the natural moment to obtain or reconfirm permission.</li>
<li><strong>Choose the waste side:</strong> a spot away from walkways, pets, and children; kit bag on the clean side, waste containers on the waste side.</li>
<li><strong>Set the sharps container</strong> within arm''s reach of the treatment position on a stable, elevated surface.</li>
<li><strong>Open the clinical bag in its holder;</strong> general pocket stays zipped in the kit until unwrapping happens.</li>
</ol>

<h3>During Treatment</h3>
<ul>
<li>Blades and sharps: point-of-use deposit, temporary closure after each deposit (Module 3 sequence)</li>
<li>Soiled swabs and towels: straight into the clinical bag as used</li>
<li>Gloves and apron at the end: glove-to-glove removal, into the clinical bag</li>
<li>Clean wrappers: general pocket, immediately at unwrapping — never on the treatment surface</li>
</ul>

<h3>Worked Examples</h3>
<table>
<thead>
<tr><th>Situation</th><th>Correct Handling</th></tr>
</thead>
<tbody>
<tr><td>Client offers their outside bin "for the towels"</td><td>Decline politely; soiled towels are clinical waste and travel with you</td></tr>
<tr><td>Client''s bathroom unavailable; permission declined for facilities</td><td>Gel hand hygiene from the kit; surface work with your own coverings; note the declined permission</td></tr>
<tr><td>A carer is present and manages the client''s dressings bin</td><td>Your waste still travels with you — the carer''s bin is part of the household stream, not yours</td></tr>
<tr><td>Small flat, no spare surface</td><td>Treatment on your own portable tray; waste side is the kit bag''s rigid holder on the floor-free chair — never the floor</td></tr>
<tr><td>Clients with pets loose in the room</td><td>Request the pet be elsewhere or settle it with the family; if refused, elevate all waste containers and keep the aperture closed between deposits</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Leaving No Trace</h3>
<p>The standard for a domiciliary exit: the home looks exactly as you found it, plus one happy client. The "look" from Module 2 — a slow scan of floor and furniture before packing — catches dropped swabs and wrappers. Every item that entered the home as clean stock leaves it either used by the client or sealed in your kit. Nothing is left behind, and nothing entered their bins.</p>
</div>

<h3>The Exit Sequence</h3>
<ol>
<li>Tie the clinical bag; place in the rigid carrier</li>
<li>Lock the sharps container lid for transport</li>
<li>General pocket zipped</li>
<li>The look: floor, chairs, under the table</li>
<li>Hands washed or gelled; thanks and goodbye</li>
<li>Vehicle load check (Module 2), then drive on</li>
</ol>

<h3>Practical Drill</h3>
<p>Run this full sequence on your next three visits, counting the beats aloud or on a card: permission → waste side → container set → treatment deposits → breakdown → the look → exit. By the third visit the sequence should run without the card. That automaticity is what keeps compliance intact on the winter afternoon when everything else goes wrong.</p>'),

  ('Patient Permission: Domiciliary Waste Disposal and the Domestic Bin Rule',
   'Special Cases: Hoarded Homes, Shared Houses, and Vulnerable Settings', 15, 3,
'<h2>When the Home Is Not a Clinic</h2>
<p>Most domiciliary visits are straightforward. The exceptions teach the rules best, because they stress the boundary between your waste system and an uncontrolled environment.</p>

<h3>Cluttered or Hoarded Environments</h3>
<p>Treatment space is limited; surfaces are unavailable; floor routes are narrow.</p>
<ul>
<li>Treat on your own portable tray — clean stock and waste containers on your tray, elevated wherever possible</li>
<li>Sharps container: the most stable elevated spot within arm''s reach; aperture closed between deposits; never on the floor in a cluttered room</li>
<li>Clinical bag stays in the rigid holder on your side; tied and transferred to the vehicle box immediately at breakdown — in a cluttered home, waste left unattended for even a minute is waste at risk</li>
<li>The look matters double here: dropped items vanish into clutter and become someone else''s hazard</li>
</ul>

<h3>Shared Houses and Multiple Occupancy</h3>
<p>Other residents, housemates, or support workers move through shared spaces.</p>
<ul>
<li>Use the client''s own room rather than shared lounges where possible; permission is sought from the client (and house rules observed)</li>
<li>Waste never enters shared household bins — the absolute rule is doubled by the number of uninvolved people handling them</li>
<li>Kit breakdown happens in the room, not in the hallway or kitchen; the vehicle box receives sealed bags at the door</li>
</ul>

<h3>Clients with Cognitive Impairment</h3>
<p>Permission conversations adapt, but the waste rules do not.</p>
<ul>
<li>Facility permission is sought from the client and/or their carer as appropriate, and recorded in the notes</li>
<li>Waste containers stay out of reach — confusion and curiosity make aperture covers essential, and the kit should favour smaller containers that can sit higher, closer, and less conspicuously</li>
<li>Family and carers are allies: a single sentence — "everything clinical comes away with me" — sets the expectation that protects everyone</li>
</ul>

<div class="callout callout-warning">
<h3>The Carer''s Bin Confusion</h3>
<p>In supported settings, dressing wastes and clinical materials produced by carers enter the household''s own authorised clinical collection — many councils provide one for residents with ongoing care needs. Do not confuse streams: <strong>their</strong> waste in <strong>their</strong> collection is their arrangement; <strong>your</strong> practice waste is yours and travels with you. Never add your bags to a resident''s home clinical collection, and never direct a carer to place your waste anywhere.</p>
</div>

<h3>Worked Example: The Sheltered Housing Round</h3>
<p>Four flats in one block, a communal lounge available, each client in their own flat. Best practice: treat in each flat (permission per client recorded), waste side per flat, kit breakdown per flat, all waste to the vehicle box between flats. The communal lounge is used only where a flat cannot accommodate treatment — and its bins are never used, for anything, ever.</p>

<h3>Practical Exercise</h3>
<p>Identify the most difficult home on your current round — clutter, pets, shared space, or cognitive impairment. Write a one-page visit plan for it using this lesson''s adaptations: where you will treat, where the waste side sits, how permission is obtained and recorded, and how the exit sequence runs. A written plan converts your hardest visit into your most controlled one.</p>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You can now run domiciliary visits with permission properly obtained and recorded, the domestic bin rule held absolutely, and special settings adapted without breaking a single rule. Module 6 returns to the vehicle — the link between every visit on the round.</p>
</div>'),

  ('Transport and Vehicle Storage: Keeping Waste Safe Between Visits',
   'The Vehicle as a Compliant Waste Store', 20, 1,
'<h2>Hours of Legal Responsibility on Wheels</h2>
<p>Your round may put eight hours between waste production and base storage. For those hours the vehicle is your clinic''s waste room — and every storage rule a clinic room obeys must be reproduced in miniature, in a moving box, at any temperature, on any road.</p>

<h3>What the Law Expects in Transit</h3>
<ul>
<li><strong>Duty of Care continues:</strong> EPA 1990 s.34 makes you responsible for the waste you carry until it reaches an authorised route — a vehicle is a "keep", not a gap in responsibility</li>
<li><strong>Sharps must be secured:</strong> lockable-lid containers, transported upright in a rigid lidded box</li>
<li><strong>Clean and waste separate:</strong> clinical supplies and equipment never share a surface or compartment with waste</li>
<li><strong>Public never exposed:</strong> waste out of sight or secured against opportunistic access; vehicle locked at every stop</li>
</ul>

<h3>The Vehicle Waste Setup</h3>
<table>
<thead>
<tr><th>Element</th><th>Standard</th><th>Failure It Prevents</th></tr>
</thead>
<tbody>
<tr><td>Dedicated rigid waste box, lidded</td><td>Boot or load area, secured so it cannot slide</td><td>Tipping containers, crushed bags, mixing with shopping or equipment</td></tr>
<tr><td>Locked sharps container(s)</td><td>Upright inside the box, lids locked every leg</td><td>Sharp escape under braking; injury at the next unboxing</td></tr>
<tr><td>Tied clinical bags inside the box</td><td>Never loose in the cabin or footwell</td><td>Spill under braking; exposure at the client''s door when retrieving equipment</td></tr>
<tr><td>Clean compartment</td><td>Separate box or permanently divided area for sterile stock and instruments pending decontamination</td><td>Cross-contamination of clean supplies</td></tr>
<tr><td>Spill kit location</td><td>Reachable without opening the waste box</td><td>A spill response that itself creates exposure</td></tr>
<tr><td>Cab discipline</td><td>Nothing waste-related rides in the cab, ever</td><td>Driver exposure, passenger exposure, access via open windows at stops</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why Upright Matters</h3>
<p>A sharps container on its side relies entirely on its closures; upright, gravity helps every seal and the aperture sits away from any pooled material. Upright in a rigid box, gravity and engineering both work for you. It costs nothing to place it correctly and everything to place it wrongly.</p>
</div>

<h3>Temperature and Time</h3>
<p>Clinical waste degrades, and odours develop, with time and heat. The operating rules:</p>
<ul>
<li>Waste returns to base storage at the end of every working day as standard</li>
<li>Multi-day rounds (remote areas, block bookings away) are planned with the shortest practical holds and written into your waste route</li>
<li>Never leave waste in a hot vehicle overnight; parked vehicles in summer exceed safe holding conditions within hours</li>
<li>The vehicle''s waste box is cleaned and disinfected on a schedule, and replaced when cracked, stained, or odorous</li>
</ul>

<h3>Practical Exercise</h3>
<p>Photograph your vehicle''s current arrangement — boot open, everything as it rides. Compare against the setup table. Re-arrange what fails, and photograph again. The corrected photo goes in your compliance file as evidence of your transport standard.</p>'),

  ('Transport and Vehicle Storage: Keeping Waste Safe Between Visits',
   'Spills, Accidents, and Security Incidents on the Road', 15, 2,
'<h2>Three Road Events You Must Rehearse</h2>
<p>Mobile waste risks resolve into three incident types: a spill inside the vehicle, a road traffic collision while carrying waste, and theft or tampering while parked. Each has a script; scripts rehearsed today become calm responses later.</p>

<h3>Script 1: The In-Vehicle Spill</h3>
<ol>
<li><strong>Stop safely</strong> at the first appropriate place; handbrake on; assess before opening anything</li>
<li><strong>Gloves on</strong> from the cab kit; keep clients and public away from the work area</li>
<li><strong>Contain, then clean:</strong> absorbent material over liquids; contaminated items lifted with tools or gloves, never hands</li>
<li><strong>Everything generated goes into clinical waste bags</strong> — absorbents, gloves, wipes; the spill kit''s dedicated bag is used, then sealed into the main clinical bag</li>
<li><strong>Disinfect the affected surface</strong> of the vehicle and the waste box; replace anything permanently contaminated</li>
<li><strong>Record the incident</strong> — cause, clean-up, and the container or bag that failed</li>
<li><strong>Root cause:</strong> a spill is a setup failure — re-check locks, ties, and box arrangement before the next leg</li>
</ol>

<div class="callout callout-danger">
<h3>Spill First Principles</h3>
<p>Never wipe a spill with a dry towel bare-handed; never rinse vehicle surfaces at the client''s home or a public drain; never continue the round with contaminated surfaces untreated. Contain at the roadside or a safe stop, clean with your kit, record at base. If a sharps container is breached and sharps are loose in the box, the response is slower and more careful: tool-based retrieval into a replacement container, gloves doubled, no hand searching.</p>
</div>

<h3>Script 2: The Road Traffic Collision</h3>
<ol>
<li><strong>People first:</strong> injuries, emergency services, the standard collision duties — the waste question waits until people are safe</li>
<li><strong>Then secure the load:</strong> if safe to do so, check the waste box; upright any tipped containers; do not open a damaged sharps container at the roadside</li>
<li><strong>Warn responders:</strong> tell attending police/fire that clinical waste and locked sharps containers are aboard and where they sit — this is the sentence that prevents a responder injury</li>
<li><strong>Arrange recovery of the waste</strong> in a controlled way; damaged containers transfer inside secondary rigid packaging</li>
<li><strong>Record and report:</strong> the collision, the waste condition, and any release — plus any RIDDOR assessment if injury occurred</li>
</ol>

<h3>Script 3: Theft or Tampering While Parked</h3>
<ul>
<li>A locked vehicle with a secured, out-of-sight box makes casual tampering unlikely — prevention is the whole script</li>
<li>If the box is interfered with: do not handle contents bare-handed; photograph; inspect containers with gloves; replace any container whose closure no longer seals; record the event</li>
<li>If waste is stolen: report to police (crime number), notify your waste contractor, and record in the compliance file — your Duty of Care is discharged by evidence that the waste was secured when taken</li>
</ul>

<h3>The Rehearsal Drill</h3>
<p>Once a quarter, talk through all three scripts at base — five minutes each, aloud, with the kit in front of you. Touch the gloves you would wear, find the spill kit, name where the accident book lives. Rehearsed scripts are the difference between an incident and a story.</p>'),

  ('Transport and Vehicle Storage: Keeping Waste Safe Between Visits',
   'The Transport Audit and Route Planning', 15, 3,
'<h2>Auditing the Link in Your Chain</h2>
<p>The vehicle links every visit to your base and carrier. This closing lesson of Module 6 makes that link auditable — because a chain is only as strong as its least-inspected part.</p>

<h3>Monthly Transport Audit</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th><th>Pass / Fail</th></tr>
</thead>
<tbody>
<tr><td>Waste box integrity</td><td>Rigid, lidded, undamaged, cleaned on schedule</td><td></td></tr>
<tr><td>Box securing</td><td>Cannot slide, tip, or open under braking</td><td></td></tr>
<tr><td>Sharps transport</td><td>Lockable lids functional; containers ride upright and locked</td><td></td></tr>
<tr><td>Bag discipline</td><td>All bags tied before transport; none loose in the cabin</td><td></td></tr>
<tr><td>Clean/waste separation</td><td>Sterile stock and decontamination transport physically separated</td><td></td></tr>
<tr><td>Spill kit</td><td>Complete, in date, reachable without opening the waste box</td><td></td></tr>
<tr><td>Cab discipline</td><td>No waste items in the cab</td><td></td></tr>
<tr><td>Hold times</td><td>Waste reaches base daily; no overnight hot-vehicle holds</td><td></td></tr>
<tr><td>Vehicle security</td><td>Locked at every stop; box out of sight or secured</td><td></td></tr>
<tr><td>Scripts rehearsed</td><td>Quarterly script drill logged</td><td></td></tr>
</tbody>
</table>

<h3>Planning the Round Around the Waste</h3>
<p>Round design is waste design. The questions that keep holds short and kits right-sized:</p>
<ul>
<li><strong>Volume per visit:</strong> a heavy debridement list fills containers faster than a nail-cutting round — pack accordingly</li>
<li><strong>Round length vs container size:</strong> full-day rounds need the larger portable container or a mid-round swap at base</li>
<li><strong>Care home blocks:</strong> schedule before long domiciliary legs so authorised on-site disposal lightens the vehicle load</li>
<li><strong>Return-to-base points:</strong> build mid-day base returns on long days — emptying the box at lunch halves the risk you carry</li>
</ul>

<div class="callout callout-info">
<h3>The Route Note</h3>
<p>Write your standard round pattern — typical visits, typical volumes, base return points, maximum hold times — as a one-page route note in the compliance file. It justifies your container sizes, your collection frequency, and your daily emptying routine to any inspector, and it keeps your kit planning honest as the round evolves.</p>
</div>

<h3>Practical Exercise</h3>
<p>Run the transport audit this month, then write (or refresh) your route note. End with the photograph: the corrected, riding-ready waste box, filed beside the vehicle setup photo from Lesson 1. Your transport standard is now documented from two angles — and Module 7 picks up exactly where the box stops: the return to base and the handover to your registered carrier.</p>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can now specify, secure, audit, and plan around vehicle transport of clinical waste — with rehearsed scripts for the three road incidents that matter. Module 7 completes the chain: end-of-day disposal at base and the transfer to your waste carrier.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'mobile-podiatry-managing-waste-safely'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

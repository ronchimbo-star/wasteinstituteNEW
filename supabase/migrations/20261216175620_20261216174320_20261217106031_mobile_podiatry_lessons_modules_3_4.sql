/*
# Populate lessons for Mobile Podiatry course modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 (sharps
   management on the move) and 4 (care home authorisation) of the "Mobile Podiatry:
   Managing Waste Safely on the Go" course.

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
  ('Sharps Management on the Move: Portable Containers and Safe Handling',
   'Sharps at the Chair: The Portable Disposal Standard', 20, 1,
'<h2>The Same Rules, No Fixed Bin</h2>
<p>Sharps are the highest-risk stream in any podiatry setting, and mobile work removes every piece of infrastructure that usually protects you: the wall bracket, the dedicated room, the collection schedule. What remains is the container, your hands, and the sequence between them. This lesson rebuilds the clinic standard for the chair side.</p>

<h3>What Counts as a Sharp in Podiatry</h3>
<ul>
<li><strong>Scalpel blades</strong> — the highest-volume sharp in routine practice</li>
<li><strong>Single-use nail nippers and forceps</strong> where disposed rather than decontaminated</li>
<li><strong>Burrs and drill bits</strong> (single-use or removed for disposal)</li>
<li><strong>Needles</strong> — local anaesthetic injections where your practice includes POM-A</li>
<li><strong>Single-use razors</strong> and any skin-planning blade</li>
<li><strong>Broken glass or ampoules</strong> — medicine-contact items are yellow-stream</li>
</ul>

<div class="callout callout-danger">
<h3>The Blade Habit That Causes Injuries</h3>
<p>Blades are often removed from the handle at the end of debridement, not at the point of use — which means a used blade sits on the work surface through the final minutes of treatment. Every blade injury in mobile practice follows this pattern. The standard is: blade off the handle <strong>at the moment its use ends</strong>, and straight into the container, using a removal tool or the container''s blade-remover if fitted — never fingers.</p>
</div>

<h3>The Portable Container Standard</h3>
<table>
<thead>
<tr><th>Feature</th><th>Requirement</th><th>Mobile-Specific Reason</th></tr>
</thead>
<tbody>
<tr><td>Puncture resistance and rigidity</td><td>Recognised container standard (BS EN ISO 23907 lineage)</td><td>Survives vehicle movement and accidental compression</td></tr>
<tr><td>Leak-proof base and sides</td><td>Mandatory</td><td>Rides at angles, in heat, over bumps</td></tr>
<tr><td>Temporary closure</td><td>Engaged whenever not actively depositing</td><td>Container moves between rooms with you</td></tr>
<tr><td>Lockable lid</td><td>Engaged for every transport leg</td><td>Vehicle carriage of sharps requires it</td></tr>
<tr><td>Stable base</td><td>Sits level on any side table</td><td>Client homes have no brackets — stability must come from the container</td></tr>
<tr><td>Assembly label</td><td>Practitioner name and assembly date written on</td><td>Chain of custody without a fixed premises</td></tr>
</tbody>
</table>

<h3>Which Colour Container</h3>
<p>Routine podiatry sharps — blades, single-use nippers, razors — are blood-contaminated but medicine-free: <strong>orange-lidded</strong>. If you administer local anaesthetic, needles and cartridges that contacted the medicine are <strong>yellow-lidded</strong>. Confirm both streams with your contractor in writing and record the answer in your compliance file.</p>

<h3>Point-of-Use Deposit Sequence</h3>
<ol>
<li>Finish the cut or debridement stroke.</li>
<li>Blade or sharp moves directly to the container — one hand, one motion, no set-down.</li>
<li>Use the blade remover or deposit the blade by the handle-side technique; fingers never approach the edge.</li>
<li>Temporary closure engages immediately after deposit.</li>
<li>Container returns to the waste side, aperture visible for the next use.</li>
</ol>

<h3>Practical Exercise</h3>
<p>Run your next three domiciliary visits with a simple self-audit: at every moment, where is the current sharp? If the honest answer is ever "on the towel" or "in my other hand while I did something else", that moment is your training target. Sharps discipline is a rhythm, and rhythm is built by counting.</p>'),

  ('Sharps Management on the Move: Portable Containers and Safe Handling',
   'Worked Examples and the Difficult Situations', 15, 2,
'<h2>Decision Rules for Mobile Sharps</h2>
<p>The fixed-clinic decision tree still governs — but mobile practice adds situations clinics never see. Work through each example and note which rule decides it.</p>

<table>
<thead>
<tr><th>Situation</th><th>Reasoning</th><th>Correct Handling</th></tr>
</thead>
<tbody>
<tr><td>Scalpel blade used on an infected nail</td><td>Sharp, blood/infected material contact, no medicine</td><td>Orange-lidded container, point-of-use deposit</td></tr>
<tr><td>Needle and cartridge from LA injection</td><td>Medicine contact</td><td>Yellow-lidded container (if you carry one); otherwise a dedicated section of your round plan</td></tr>
<tr><td>Reusable nippers, bloodied</td><td>Not waste — equipment pending decontamination</td><td>Sealed decontamination transport, never the sharps container</td></tr>
<tr><td>Container knocked over mid-visit by a pet</td><td>Temporary closure held it; check for any protruding items</td><td>Inspect, reposition on a higher stable surface, continue; if a sharp escaped, treat as a spill</td></tr>
<tr><td>Container at the fill line mid-round</td><td>Hard stop — no above-line deposits</td><td>Lock the lid, place in the vehicle box, switch to the spare container (always carried)</td></tr>
<tr><td>Client offers their kitchen bin for a wrapper that touched blood</td><td>Clinical waste can never enter domestic bins</td><td>Clinical bag in your kit; the client''s bins receive nothing from treatment</td></tr>
<tr><td>Child in the room during treatment</td><td>Exposure risk to the aperture</td><td>Container moved out of reach while remaining arm''s-reach for you — higher table, waste side only</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Spare Container Rule</h3>
<p>Mobile rounds cannot pause for a bin change, so the spare container is not optional equipment — it is the mechanism that makes the fill line a hard stop. A locked full container plus a fresh one in the boot means the round continues lawfully; no spare means the round pauses. Carry the spare every working day.</p>
</div>

<h3>The Needlestick Sequence for the Road</h3>
<ol>
<li><strong>Immediate first aid:</strong> encourage gentle bleeding under running water; wash with soap and water; do not scrub or suck; dry and cover with a waterproof dressing.</li>
<li><strong>Seek urgent medical advice</strong> — time-sensitive post-exposure assessment matters, wherever you are on the round.</li>
<li><strong>Record</strong> the injury in your accident book at the end of the visit, including the setting and the sharp involved.</li>
<li><strong>Review</strong> the disposal moment that failed — every mobile needlestick traces to a sequence break: container too far, aperture not visible, blade set down "just for a second".</li>
</ol>

<h3>Drill: The Blade Discipline Reset</h3>
<p>For one full week, run this sequence at every single blade change, spoken aloud or counted silently: use ends → blade remover or tool engaged → blade into container → temporary closure closed → container repositioned. Five beats, every time. Practitioners who run this drill report the sequence becomes automatic within days — which is precisely the point, because automatic beats careful under time pressure.</p>

<h3>Care Home Rounds: Container Management Across Rooms</h3>
<p>In a multi-resident block, one container serves the whole round: it travels on your trolley between rooms, temporary closure engaged, positioned at arm''s reach in each treatment space. Waste bags travel with it. Only at the end of the block is the bag tied and the container locked for transport — one authorisation, one round, one sealed outcome.</p>'),

  ('Sharps Management on the Move: Portable Containers and Safe Handling',
   'The Sharps Audit and Incident Readiness for Mobile Practice', 15, 3,
'<h2>Auditing a System That Moves</h2>
<p>A fixed clinic audits its sharps system in place; a mobile practitioner audits the kit that moves. The monthly audit below takes ten minutes at base and catches every drift this module has described.</p>

<h3>Monthly Mobile Sharps Audit</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th><th>Pass / Fail</th></tr>
</thead>
<tbody>
<tr><td>Container standard</td><td>Rigid, puncture-resistant, leak-proof, temporary and lockable closures all functional</td><td></td></tr>
<tr><td>Assembly labels</td><td>Name and date written on every container in service and in stock</td><td></td></tr>
<tr><td>Colour streams</td><td>Orange (and yellow where POM-A) confirmed in writing by contractor</td><td></td></tr>
<tr><td>Fill-line discipline</td><td>No container above the line; spare container in the boot</td><td></td></tr>
<tr><td>Blade discipline</td><td>Observed deposits at point of use; no blades set down on surfaces</td><td></td></tr>
<tr><td>Transport</td><td>Locked container rides in the rigid box, upright, lidded</td><td></td></tr>
<tr><td>Clean/waste separation</td><td>Decontamination transport never shares space with the waste kit</td></tr>
<tr><td>Accident readiness</td><td>Accident book in the kit; needlestick first-aid steps on a card; vaccination record current</td><td></td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Decontamination Boundary</h3>
<p>Reusable podiatry instruments are not waste — but between use and the autoclave they are contaminated sharps in transit. They travel in a rigid, sealed, labelled decontamination container, physically separated from the waste kit, and they are processed on the decontamination pathway your infection control policy defines. The sharps container is for disposal only: instruments that might yet be cleaned must never enter it, because retrieval is prohibited.</p>
</div>

<h3>Incident Readiness Pack</h3>
<p>Carried in the kit at all times:</p>
<ul>
<li>Accident book or incident forms</li>
<li>Needlestick first-aid card with the four steps</li>
<li>Current hepatitis B vaccination record (or declaration of non-vaccination and its risk assessment)</li>
<li>Spill kit with a dedicated contaminated-waste bag</li>
<li>Emergency contact card: your GP/occupational health route, your waste contractor''s incident line</li>
</ul>

<h3>Practical Exercise</h3>
<p>Run the audit this week at base, then stage a five-minute tabletop drill: "blade dropped on the client''s carpet mid-visit." Walk the response aloud — retrieve safely (tool, not fingers), treat the carpet spot per your spill protocol, the blade goes into the container, the wipe and gloves go into the clinical bag, the event is recorded. Rehearsed once, the real event becomes a sequence instead of a panic.</p>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now run clinic-grade sharps management from a portable container: point-of-use deposits, blade discipline, transport locks, fill-line stops with a spare aboard, and a rehearsed road-side needlestick sequence. Module 4 turns to the paperwork that makes care home rounds lawful — authorisation.</p>
</div>'),

  ('Care Home Authorisation: Getting Permission and Documenting Compliance',
   'Why Written Authorisation Is Non-Negotiable', 20, 1,
'<h2>The Rule That Defines Care Home Rounds</h2>
<p>Care homes are the backbone of many mobile podiatry practices — and the setting with the most specific waste rule in the profession. The professional standards are explicit: <strong>all registrants must have authorisation in writing from care homes when wishing to dispose of clinical waste on-site</strong>. Not a nod at reception. Not a habit the home has tolerated for years. A written authorisation, current and specific.</p>

<div class="callout callout-info">
<h3>Why the Rule Exists</h3>
<p>A care home''s own waste contract is designed for its own clinical waste — produced by its own staff, under its own policies. When an external practitioner adds waste to that stream without authorisation, three things break: the home''s duty-of-care documentation no longer describes its own waste; the practitioner''s waste has no lawful route; and if anything goes wrong, neither party can prove compliance. Written authorisation repairs all three at once.</p>
</div>

<h3>What Lawful On-Site Disposal Looks Like</h3>
<table>
<thead>
<tr><th>Without Written Authorisation</th><th>With Written Authorisation</th></tr>
</thead>
<tbody>
<tr><td>Your waste joins the home''s bins by habit</td><td>Your waste enters the home''s stream under a documented agreement</td></tr>
<tr><td>No paper trail on either side</td><td>Letter held by both parties, dated and reviewed</td></tr>
<tr><td>An incident implicates both home and practitioner</td><td>Responsibilities allocated in writing</td></tr>
<tr><td>Compliance is unprovable</td><td>Compliance is one page in your file</td></tr>
</tbody>
</table>

<h3>Where the Waste Goes With Authorisation</h3>
<p>Authorisation typically means your clinical waste joins the home''s own clinical waste stream via their designated bins, under their waste contract. Your obligations do not transfer to the home — you still segregate correctly, bag and tie properly, and hand waste only into the authorised route. What changes is the destination, not your duties.</p>

<h3>The No-Authorisation Alternative</h3>
<p>If a home will not provide written authorisation, the lawful route is simple: <strong>you take your waste away with you</strong>. Every visit ends with the kit breakdown from Module 2 — tied bags, locked container — and the waste returns to your base route. Practically, this means your kit and vehicle box must be sized for the whole round without on-site disposal, which is exactly why the spare container rule from Module 3 exists.</p>

<h3>Practical Exercise</h3>
<p>List every care home you currently serve. Against each name, write: do I hold written authorisation for on-site clinical waste disposal, and when was it last reviewed? Any "no" or "I think so" is a round running on habit instead of paper — Module 4''s next lesson fixes each one.</p>'),

  ('Care Home Authorisation: Getting Permission and Documenting Compliance',
   'Obtaining, Structuring, and Maintaining Authorisations', 15, 2,
'<h2>Getting the Letter</h2>
<p>Most care homes will authorise on-site disposal readily — the request simply needs to be made formally. The process that works:</p>
<ol>
<li><strong>Write to the home manager</strong> (email is fine and keeps the record): state that you request authorisation in writing to dispose of your clinical waste on-site via the home''s designated clinical waste stream, describing the waste types and approximate volumes per visit.</li>
<li><strong>Offer the draft</strong>: a short letter the manager can sign, which is easier than asking them to compose one. Include both parties'' responsibilities.</li>
<li><strong>Record the signed letter</strong> in your compliance file; leave a copy with the home.</li>
<li><strong>Diary the review:</strong> annually, and on any change of manager, ownership, or waste contractor.</li>
</ol>

<h3>What a Good Authorisation Letter Contains</h3>
<table>
<thead>
<tr><th>Element</th><th>Why It Matters</th></tr>
</thead>
<tbody>
<tr><td>Names both parties (practitioner and home)</td><td>Identifies whose waste and whose route</td></tr>
<tr><td>Describes the waste (clinical waste from podiatry treatment, sharps in containers)</td><td>Accurate description is a Duty of Care requirement</td></tr>
<tr><td>States the route (home''s designated clinical waste bins/stream)</td><td>Pins the disposal to an authorised pathway</td></tr>
<tr><td>Allocates responsibilities (you segregate, bag, and hand over; home manages its stream)</td><td>No ambiguity when an incident or inspection occurs</td></tr>
<tr><td>Is dated and states a review cycle</td><td>Prevents indefinite reliance on stale permission</td></tr>
<tr><td>Is signed by the home manager</td><td>A named authority, not an informal okay</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Change-of-Manager Trap</h3>
<p>Authorisations survive managers rarely. A new manager knows nothing of the arrangement your letter describes, and an unannounced practitioner disposing into home bins looks — to them — like a serious breach of their own controls. Re-confirm the authorisation whenever management changes, and carry a copy of the current letter to every round. Five minutes at reception prevents the worst conversation in mobile practice.</p>
</div>

<h3>Worked Example: The Six-Home Round</h3>
<p>A podiatrist serves six homes weekly. Three hold current signed letters; one is "verbal, always fine"; one has a new manager; one lost its copy. The fix takes one afternoon: draft letters to all six, signed copies filed, home copies left at reception, reviews diarised for twelve months. The verbal home is treated as unauthorised until its letter returns — waste travels home with the podiatrist in the meantime, which the kit already supports.</p>

<h3>Your Authorisation Register</h3>
<p>Keep one summary page at the front of the authorisation section:</p>
<table>
<thead>
<tr><th>Home</th><th>Authorised?</th><th>Dated</th><th>Review Due</th><th>Copy in File?</th></tr>
</thead>
<tbody>
<tr><td>(per home)</td><td>Yes / Pending / No</td><td>Date signed</td><td>Month/year</td><td>Yes / No</td></tr>
</tbody>
</table>
<p>This register answers the compliance question about your whole round in ten seconds — and it tells you exactly which letter to chase next.</p>'),

  ('Care Home Authorisation: Getting Permission and Documenting Compliance',
   'Working the Authorised Round: At-Home Discipline and Record-Keeping', 15, 3,
'<h2>From Paper to Practice</h2>
<p>An authorisation letter makes on-site disposal lawful; your conduct at the home makes it demonstrably safe. This lesson runs the round as the paperwork describes it.</p>

<h3>Arriving at an Authorised Home</h3>
<ol>
<li><strong>Sign in</strong> and state the purpose: podiatry round, waste via the authorised stream.</li>
<li><strong>Use the designated route only</strong> — the home''s clinical waste bins or stream named in the letter. Never a general bin, never a domestic bag, never "wherever there''s space".</li>
<li><strong>Keep your kit discipline:</strong> sharps container at the chair, clinical bag in the holder, general pocket in the kit — exactly as any domiciliary visit.</li>
<li><strong>Hand over cleanly:</strong> tied clinical bags and (where the home agrees) sealed sharps containers enter their route at the end of the round or as collected — not left loose in sluices or on trolleys.</li>
</ol>

<div class="callout callout-info">
<h3>Sharps Containers: Hand Over or Carry Home?</h3>
<p>Your authorisation covers your waste entering the home''s stream — but a part-filled portable sharps container often still travels home with you, because you need it for the next visit. Both patterns are lawful; the choice is practical. If containers are handed to the home''s stream, agree it in the authorisation letter. If they travel with you, the lockable-lid transport rules from Module 3 govern.</p>
</div>

<h3>Record-Keeping on the Round</h3>
<table>
<thead>
<tr><th>Record</th><th>When</th><th>Where It Lives</th></tr>
</thead>
<tbody>
<tr><td>Visit notes noting waste route used</td><td>Every visit</td><td>Practice management system / notes</td></tr>
<tr><td>Bags handed to the home''s stream</td><td>End of round or per collection</td><td>Round log</td></tr>
<tr><td>Sharps containers sealed or handed over</td><td>End of round</td><td>Round log</td></tr>
<tr><td>Any incident or near-miss</td><td>On occurrence</td><td>Accident book + incident record</td></tr>
<tr><td>Authorisation review</td><td>Annually / on change</td><td>Compliance file</td></tr>
</tbody>
</table>

<h3>The Round Drill</h3>
<ol>
<li>Authorisation current? (Register check before leaving base)</li>
<li>Kit complete? (Module 2 load check)</li>
<li>At each home: designated route used, nothing in domestic bins, nothing left behind</li>
<li>End of round: bags tied into the authorised route or carried home; container locked; round log completed</li>
</ol>

<h3>Practical Exercise</h3>
<p>Build your authorisation register this week and complete any missing letter before the next round. Then run one full round with the drill list above, logging the route used at each home. You now have the two halves of care home compliance — the paper and the practice — working as a system.</p>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>You can now obtain, structure, maintain, and work to written care home authorisations — the requirement that most distinguishes mobile podiatry compliance from its clinic cousin. Module 5 turns to the other permission setting: the client''s own home.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'mobile-podiatry-managing-waste-safely'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

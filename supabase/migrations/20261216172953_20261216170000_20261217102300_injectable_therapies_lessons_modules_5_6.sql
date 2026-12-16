/*
# Populate lessons for Injectable Therapies course modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
   the "Safe Waste Protocols for Injectable Therapies" course, matching the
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
  ('Container Selection and Point-of-Use Disposal for Injectable Clinics',
   'Choosing Compliant Containers for Two Hazardous Streams', 20, 1,
'<h2>Containers Are Equipment, Not Furniture</h2>
<p>In an injectable clinic, your purple and yellow containers are the most safety-critical equipment in the room. They must conform to the relevant standards for sharps containers, suit your treatment volume, and be positioned so that correct disposal is always the easiest action.</p>

<h3>Sharps Containers Versus Non-Sharps Waste</h3>
<table>
<thead>
<tr><th>Container</th><th>Receives</th><th>Never Receives</th></tr>
</thead>
<tbody>
<tr><td>Purple-lidded sharps container</td><td>Toxin-contaminated needles, syringes, cannulas</td><td>Vials, gloves, packaging — non-sharps follow the purple waste route per your contractor</td></tr>
<tr><td>Yellow-lidded sharps container</td><td>Filler/booster-contaminated needles, syringes, cannulas</td><td>Soft medicinal waste — follow your contractor''s direction</td></tr>
<tr><td>Contractor-directed medicinal bags/containers</td><td>Non-sharp medicinal waste (unused non-cytotoxic medicines, contaminated soft waste)</td><td>Sharps of any kind</td></tr>
<tr><td>General waste bin</td><td>Uncontaminated packaging, leaflets, outer boxes</td><td>Anything that contacted blood, product, or a patient</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Standard</h3>
<p>Sharps containers must meet the applicable British and international standards for puncture-resistant sharps containers, be used with the manufacturer''s locking lid assembly, and carry your clinic identification. If you inherit containers from a previous operator, do not use them — assemble fresh, label fresh.</p>
</div>

<h3>Assembly Done Right</h3>
<ol>
<li>Follow the manufacturer''s assembly sequence exactly — most assembly errors come from shortcuts</li>
<li>Engage the temporary closure immediately after assembly</li>
<li>Label at assembly: clinic name, start date, and the stream it serves</li>
<li>Position before first use — a container moved mid-session invites cross-room carrying</li>
</ol>

<h3>Size Selection</h3>
<ul>
<li><strong>1–2 litre:</strong> low-volume rooms and mobile practitioners; fills fast on toxin-heavy weeks</li>
<li><strong>3–5 litre:</strong> the standard workhorse for most treatment rooms</li>
<li><strong>Above 5 litre:</strong> rarely justified in aesthetic practice; half-full containers age on the shelf and encourage overfilling</li>
</ul>

<h3>The Two-Container Pair</h3>
<p>Every injectable room hosts the pair: purple and yellow, side by side, fixed positions. A third orange container is only added where genuinely non-medicinal phlebotomy occurs with plain, additive-free tubes — and only with a written rule for what goes in it.</p>

<h3>Practical Exercise</h3>
<p>Walk your treatment rooms now. For each room, record: containers present, sizes, assembly dates visible, labels complete, positions fixed. Anything missing from that list is this module''s action list.</p>'),

  ('Container Selection and Point-of-Use Disposal for Injectable Clinics',
   'Point-of-Use Disposal and the End of Recapping', 15, 2,
'<h2>The Needle Goes Straight In</h2>
<p>Point-of-use disposal is the single behaviour that eliminates most needlestick risk in injectable practice: the needle travels from the client''s skin directly into the correct container — <strong>no walking, no setting down, no recapping</strong>. Every deviation from that path is where injuries happen.</p>

<h3>Why Recapping Is Prohibited</h3>
<p>The Sharps Regulations 2013 prohibit recapping unless a risk assessment demonstrates it is necessary and a safe recapping device is used. In injectable practice there is almost never a legitimate reason to recap: the container is within arm''s reach, and recapping is the classic mechanism of self-injury — the dominant cause of needlestick incidents among practitioners who inject all day.</p>

<div class="callout callout-warning">
<h3>The "Careful Recap" Myth</h3>
<p>Skill does not make recapping safe — it makes it <strong>repeated</strong>. A practitioner who recaps forty needles a week performs the risky manoeuvre two thousand times a year. The regulation exists because repetition converts small risks into injuries. Design the room so recapping never feels necessary.</p>
</div>

<h3>Designing Recapping Out of the Room</h3>
<ul>
<li>Containers at <strong>arm''s reach of the couch</strong> — disposal without standing or turning</li>
<li>One-hand disposal technique: needle in, release, done</li>
<li>No intermediate surfaces: nothing on the trolley "just for a moment"</li>
<li>Temporary closure open only during the appointment itself</li>
</ul>

<h3>Cross-Room Carrying: The Other Classic Failure</h3>
<p>Carrying a used needle through a corridor to a shared bin exposes everyone you pass. The cure is structural: every room that hosts injectables has its own pair of containers. There is no scenario in a compliant clinic where a used needle leaves the room it was used in.</p>

<h3>Managing Two Streams at the Point of Use</h3>
<p>Combined Botox and filler sessions create the moment of highest error risk: two containers, mid-procedure, momentum carrying the practitioner. The habits that hold:</p>
<ul>
<li><strong>Dispose in the sequence you inject</strong> — never batch used sharps on the trolley</li>
<li>Fixed positions: purple always, say, left of the couch; yellow always right — and never swapped between rooms</li>
<li>A one-second verbal check for trainees: "toxin — purple" as the needle goes in</li>
</ul>

<h3>Scenario Drill</h3>
<p>A filler needle is used, and mid-session the phone rings. Correct sequence: needle into the yellow container <em>first</em>, then answer the call. The needle never waits on the trolley, in a gauze, or in a gloved hand. Rehearse this sequence with your team until it is reflexive.</p>'),

  ('Container Selection and Point-of-Use Disposal for Injectable Clinics',
   'Your Treatment Room Setup: Diagram, Checklist, and Habits', 15, 3,
'<h2>Mapping the Room</h2>
<p>A compliant injectable treatment room has a fixed waste geography. Sketch yours and check it against this reference layout:</p>
<table>
<thead>
<tr><th>Zone</th><th>What Sits There</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Beside the couch, practitioner side</td><td>Purple-lidded and yellow-lidded sharps containers, side by side</td><td>Arm''s reach disposal from the injection position</td></tr>
<tr><td>Trolley, lower shelf or side mount</td><td>Contractor-directed medicinal soft-waste container (if used)</td><td>Keeps soft waste out of the sharps containers</td></tr>
<tr><td>Room corner or outside the door</td><td>General waste bin</td><td>Packaging and uncontaminated waste, away from the disposal point</td></tr>
<tr><td>Wall at the disposal point</td><td>Colour-code quick-reference poster</td><td>The decision card, visible at the moment of choice</td></tr>
</tbody>
</table>

<h3>Positions Are Policy</h3>
<p>Once your layout is right, make it permanent. Containers taped or bracketed in position; rooms never re-arranged casually. Muscle memory is a compliance tool: the hand that knows where the purple lid is will not miss it under time pressure.</p>

<div class="callout callout-info">
<h3>The Visitor Test</h3>
<p>A first-time locum or covering nurse should be able to dispose of every item correctly using only what the room tells them: fixed positions, clear labels, a visible decision poster. If correct disposal requires asking someone, the room is not yet finished.</p>
</div>

<h3>The Daily Setup Checklist</h3>
<ol>
<li>Purple and yellow containers present, fixed, temporary closures engaged</li>
<li>Fill lines checked — nothing above the line; replace at the line</li>
<li>Labels and assembly dates present on every container</li>
<li>Decision poster in place and current for your product menu</li>
<li>General waste bin separate from the disposal point</li>
<li>End-of-day glance: correct classification across the room, any incident logged</li>
</ol>

<h3>Habit-Building for New Team Members</h3>
<ul>
<li>Week 1: shadow every disposal — name the stream out loud as each item goes in</li>
<li>Week 2: independent disposal observed once per session</li>
<li>Week 3: the three-item quiz — practitioner classifies three items from the week''s treatments</li>
<li>Ongoing: monthly spot-check, corrections delivered immediately and without drama</li>
</ul>

<h3>When the Setup Fails</h3>
<p>If misclassification appears in a room that was correct last month, the cause is usually physical: a container moved, a room re-organised, a poster removed for decorating. Audit the room before you retrain the person.</p>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>Your rooms now host compliant containers in fixed positions with point-of-use disposal as the default behaviour. Module 6 moves downstream: what happens after the container is sealed — storage, collection, and the documentation that proves it all.</p>
</div>'),

  ('Storage, Collection, and Hazardous Waste Documentation',
   'Secure Storage: The Rules After the Lid Closes', 20, 1,
'<h2>You Are Still the Waste Producer</h2>
<p>The moment a container is sealed, it does not stop being your responsibility — it starts the most inspection-visible phase of it. Sealed containers awaiting collection are hazardous waste held on your premises, and your Duty of Care covers every hour they sit there.</p>

<h3>The Storage Rules</h3>
<ul>
<li><strong>Secure, lockable area</strong> away from patient and public spaces — a locked storeroom, cabinet, or external bin store to which only staff hold keys</li>
<li>Containers <strong>never accessible</strong> to clients, visitors, or children at any point</li>
<li>Containers stored <strong>upright</strong>, never stacked in ways that stress lids, never overflowing</li>
<li>Bags and containers <strong>appropriately labelled or tagged</strong>; bags no more than <strong>two-thirds full</strong> before tying</li>
<li>A <strong>hand hygiene station</strong> at or near the storage area is recommended</li>
<li>Storage areas checked regularly for security, cleanliness, and correct labelling</li>
</ul>

<div class="callout callout-warning">
<h3>The Corridor Is Not a Store</h3>
<p>Sealed purple containers lined up in a treatment-room corner or a shared corridor fail every rule above. If your clinic has no lockable space, a lockable waste cabinet sized to your collection interval is the fix — discuss container sizes and frequency with your contractor so storage never becomes the bottleneck.</p>
</div>

<h3>Matching Storage to Collection Frequency</h3>
<table>
<thead>
<tr><th>Collection Frequency</th><th>Storage Demand</th><th>Planning Note</th></tr>
</thead>
<tbody>
<tr><td>Weekly</td><td>Modest; one or two sealed containers accumulate</td><td>Confirm container sizes allow a week of sealed containers within the locked area</td></tr>
<tr><td>Fortnightly to monthly</td><td>Higher; more containers accumulate</td><td>Size the locked space and the containers together; watch expiry of partially used stock</td></tr>
<tr><td>On-demand</td><td>Variable</td><td>Suited to low-volume clinics; never let sealed containers wait beyond reasonable periods</td></tr>
</tbody>
</table>

<h3>The Daily Storage Check</h3>
<ol>
<li>Store locked; keys held by staff only</li>
<li>Nothing stored upright-unlabelled or beyond the fill line</li>
<li>Bags tied at two-thirds, labelled, no leaks</li>
<li>Floor and surfaces clean; spill kit available and in date</li>
<li>Any anomaly — damaged container, unlabelled bag — resolved the same day</li>
</ol>

<h3>Spills in the Storage Area</h3>
<p>If a container leaks or a bag splits: clear the area, wear appropriate PPE, clean with a validated disinfectant per your infection control policy, re-package the waste correctly, and log the incident with the corrective action. A spill handled and recorded is a footnote; a spill ignored is an inspection finding.</p>

<h3>Practical Exercise</h3>
<p>Inspect your storage area today against the rules above and photograph it as your "compliant baseline". Use the photo in future audits to spot drift early.</p>'),

  ('Storage, Collection, and Hazardous Waste Documentation',
   'Consignment Notes, EWC Codes, and the Three-Year Register', 15, 2,
'<h2>The Paperwork That Is Your Compliance</h2>
<p>For hazardous waste, the consignment note is not an administrative extra — it <strong>is</strong> the legal record of your Duty of Care in action. Every transfer of hazardous waste from your clinic requires one, with a full written description of the waste.</p>

<h3>What a Complete Consignment Note Contains</h3>
<table>
<thead>
<tr><th>Element</th><th>Example Content</th></tr>
</thead>
<tbody>
<tr><td>Producer details</td><td>Your clinic name, address, and premises registration where applicable</td></tr>
<tr><td>Full written description</td><td>"Sharps contaminated with cytotoxic medicine — purple-lidded containers" / "Sharps contaminated with non-cytotoxic medicines — yellow-lidded containers"</td></tr>
<tr><td>EWC code</td><td>Healthcare waste codes from the 18 01 xx series, as your contractor specifies</td></tr>
<tr><td>Segregation method</td><td>How the waste was separated at source (colour-coded containers, bags)</td></tr>
<tr><td>Quantity</td><td>Number of containers/bags and their sizes</td></tr>
<tr><td>Carrier and consignee</td><td>Registered carrier details; the permitted facility receiving the waste</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Register</h3>
<p>Your register is the chronological file of all hazardous waste records, kept at the premises that produced or stored the waste for <strong>three years</strong>. It must include the consignment notes <strong>and</strong> the consignee returns — the confirmations that each load reached its permitted destination. An incomplete register is the most common documentation failure in aesthetic clinics.</p>
</div>

<h3>The Hazardous Waste Regulations 2005 in Daily Practice</h3>
<ul>
<li>Every hazardous transfer documented — no "small load" exemptions for cytotoxic or medicinal sharps</li>
<li>Descriptions honest and specific: "clinical waste" alone is not a full description</li>
<li>Consignee returns chased if they do not arrive — your contractor should supply them routinely</li>
<li>Retention diarised: three years from transfer, then and only then destruction</li>
</ul>

<h3>Keeping the File Inspection-Ready</h3>
<ol>
<li>File each consignment note on receipt, most recent on top</li>
<li>Attach the consignee return when it arrives; tick it off against the note</li>
<li>Keep a simple index: date, carrier, containers collected, note reference</li>
<li>Scan copies as backup; originals remain on the premises</li>
<li>Review the register quarterly for gaps — missing notes or returns surface now, not during an inspection</li>
</ol>

<h3>Verifying Your Carrier</h3>
<ul>
<li>Check the carrier''s registration before the first collection and re-verify periodically</li>
<li>Record when you checked and what you saw — an undocumented check did not happen</li>
<li>Re-verify after any change of vehicle, company rebrand, or contract renewal</li>
</ul>

<h3>Practical Exercise</h3>
<p>Pull your last three consignment notes and their consignee returns. Check each for: full written description, EWC code, quantities, and a matching return. Every gap you find is a gap an inspector would find too — fix the filing system, and chase the contractor for anything missing.</p>'),

  ('Storage, Collection, and Hazardous Waste Documentation',
   'Choosing a Contractor and Handling a Rejected Collection', 15, 3,
'<h2>Your Contractor Is a Compliance Partner</h2>
<p>The right waste contractor makes compliance easy; the wrong one makes every failure yours. Before signing, and at each renewal, evaluate them deliberately.</p>

<h3>Questions to Ask Before Signing</h3>
<ol>
<li>"Are you a registered waste carrier — and may I record your registration details?"</li>
<li>"How do you want my purple and yellow streams described on consignment notes?"</li>
<li>"Which EWC codes will you use for my waste?"</li>
<li>"What container sizes and types do you supply, and how often will you collect?"</li>
<li>"How and when will I receive consignee returns?"</li>
<li>"What happens if you reject a load — what is the process and who pays?"</li>
</ol>
<p>Write the answers into the contract file. A contractor who resists documenting these basics is telling you something.</p>

<h3>Right-Sizing Your Collections</h3>
<table>
<thead>
<tr><th>Practice Profile</th><th>Typical Pattern</th></tr>
</thead>
<tbody>
<tr><td>Low-volume injectables only</td><td>On-demand or monthly collections; small containers</td></tr>
<tr><td>Established clinic, weekly toxin sessions</td><td>Fortnightly or weekly collections; 3–5 litre containers</td></tr>
<tr><td>High-volume, multi-room</td><td>Weekly collections; per-room container supply</td></tr>
</tbody>
</table>
<p>Too-infrequent collections breed overfilled containers and storage problems; too-frequent waste your budget. Review volume every six months.</p>

<div class="callout callout-danger">
<h3>If a Collection Is Rejected</h3>
<p>Rejection means the contractor found contamination, overfilling, incorrect labelling, or missing documentation. The sequence:</p>
<ol>
<li><strong>Ask why</strong> — get the specific reason in writing</li>
<li><strong>Quarantine</strong> the affected containers; do not add to them</li>
<li><strong>Correct</strong> per their instruction: reclassification, re-packaging, or supplementary documentation</li>
<li><strong>Record</strong> the incident internally with the cause and corrective action</li>
<li><strong>Retrain</strong> if the cause was classification — a rejected collection is your audit system speaking</li>
</ol>
</div>

<h3>Learning From Rejections</h3>
<p>A rejection is costly feedback. Track rejections over time: one event is an incident; a pattern is a system failure — usually ambiguous room setup, unclear training, or an inconsistent contractor-standard. Fix the system, and rejections stop.</p>

<h3>Your Contractor File</h3>
<ul>
<li>Registration details with the date you verified them</li>
<li>Signed contract and agreed collection schedule</li>
<li>Agreed waste descriptions and EWC codes</li>
<li>Container supply arrangements</li>
<li>Record of every rejection and its resolution</li>
</ul>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You now run the full downstream journey: secure storage, documented transfers, a complete three-year register, and a contractor relationship that supports compliance. Module 7 confronts the most common failure left — cross-contamination between your two streams.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'safe-waste-protocols-injectable-therapies'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

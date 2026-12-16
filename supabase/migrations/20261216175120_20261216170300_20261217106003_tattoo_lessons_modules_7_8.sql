/*
# Populate lessons for Best Practice Tattoo Studio course modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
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
  ('Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'Anatomy of a Compliant Workstation', 20, 1,
'<h2>The Workstation Is the Waste System</h2>
<p>Studio waste compliance is won or lost at the chair. Every correct decision artists must make — sharp into container, wipe into yellow bag, ink cap not rinsed — is either made easy by the station layout or made hard by it. This module turns the standards from earlier modules into a physical layout you can build this week.</p>

<div class="callout callout-info">
<h3>Design Principle</h3>
<p><strong>Make the right action the easy action.</strong> If disposal takes longer than two seconds or requires standing, turning, or opening a drawer, artists will improvise — and improvisation is where injuries and misclassification are born.</p>
</div>

<h3>Every Workstation Needs</h3>
<table>
<thead>
<tr><th>Item</th><th>Placement</th><th>Rule</th></tr>
</thead>
<tbody>
<tr><td>Sharps container (3–5 L)</td><td>Bench mount or wall bracket, arm''s reach of the chair</td><td>Temporary closure engaged between clients; label panel completed</td></tr>
<tr><td>Clinical waste pedal bin (yellow-lined)</td><td>Adjacent to the trolley, reachable without standing</td><td>Pedal-operated, lidded, washable</td></tr>
<tr><td>Waste ink route</td><td>Caps/pots straight to the clinical bin, or designated waste ink container per contractor</td><td>No rinsing, no drain, no pour-back</td></tr>
<tr><td>Trolley surface zones</td><td>Clean/dirty split: sterile setup zone vs in-use zone</td><td>Never place a used sharp or soiled item on the clean zone</td></tr>
<tr><td>Classification notice</td><td>Displayed at the station facing the artist</td><td>Decision tree from Module 2, laminated</td></tr>
<tr><td>Spare bags and labels</td><td>Drawer or caddy at the station</td><td>Yellow liners, swan-neck tape, marker</td></tr>
</tbody>
</table>

<h3>Layout Mistakes That Create Risk</h3>
<ul>
<li><strong>Clinical and municipal bins side by side</strong> — the closest-bin error guarantees cross-bagging. Separate them physically</li>
<li><strong>Container on a movable surface</strong> — a wheeled trolley that gets pushed mid-session takes an open sharps container with it</li>
<li><strong>Sharps container behind the artist</strong> — the turn-and-bench moment is the classic drop-and-forget setup for a used cartridge</li>
<li><strong>One shared bin "for the room"</strong> — queues, carrying, and mixed waste follow. One of each container per chair, always</li>
<li><strong>Fill line hidden by stickers or cloths</strong> — you cannot manage what you cannot see</li>
</ul>

<h3>A Layout That Works</h3>
<p>The proven arrangement for a tattoo station: artist seated, client couch ahead; trolley at the working side holding the sterile setup zone; sharps container mounted at the <strong>end of the trolley on the artist''s sharps-hand side</strong>, aperture facing the artist; pedal bin tucked beside the trolley leg, same side. Every disposal motion — needle out, drop; wipe used, drop — completes without the artist standing or turning away from the client.</p>

<h3>Multi-Chair and Small Studios</h3>
<ul>
<li><strong>Open-plan studios:</strong> repeat the full station kit at each chair; never share a sharps container between two chairs, even adjacent ones</li>
<li><strong>Single-room studios:</strong> a wall-mounted sharps container and a slim pedal bin meet every standard — layout size is no excuse</li>
<li><strong>Private studios with a separate setup/clean room:</strong> still keep point-of-use disposal at the chair; the clean room handles reprocessing and restocking, not used sharps</li>
</ul>

<h3>Piercing Stations</h3>
<p>If your studio offers piercing, its stations carry the same kit as tattoo stations, plus the same rules for used needles, receiving tubes, and Forceps-style tools — all sharps go to the container at point of use, and all bloodied consumables to the yellow stream. Do not merge piercing waste handling with tattoo general bins.</p>

<h3>Practical Exercise</h3>
<p>Photograph each of your workstations from the artist''s seated position. Mark on the photo: sharps container, clinical bin, municipal bin (and its distance), ink route. Circle anything that violates the two-second rule. Those circles are your station rebuild list.</p>'),

  ('Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'Equipping, Stocking, and Maintaining Stations', 15, 2,
'<h2>The Station Setup Sequence</h2>
<p>Use this sequence whenever a station is newly built, deep-cleaned, or handed to a new artist:</p>
<ol>
<li><strong>Assemble and label</strong> the sharps container (studio name, date of first use) and engage temporary closure</li>
<li><strong>Line</strong> the clinical pedal bin with a yellow bag, folded over the rim</li>
<li><strong>Position</strong> per the point-of-use rules — no floor placement, no shared containers</li>
<li><strong>Mount</strong> the classification notice where the artist actually looks during disposal</li>
<li><strong>Stock</strong> the caddy: spare yellow liners, tape, marker, tongs/spill card</li>
<li><strong>Walk the disposal path</strong> from the chair — sharp to container, wipe to bin, ink cap to bin, all within arm''s reach</li>
<li><strong>Sign off</strong> the station in your waste log: date, who checked it, what is present</li>
</ol>

<h3>Stocking Levels</h3>
<table>
<thead>
<tr><th>Supply</th><th>Minimum at Each Station</th><th>Reorder Trigger</th></tr>
</thead>
<tbody>
<tr><td>Yellow clinical waste liners</td><td>2 spare bags</td><td>Fewer than 2 spares at any station</td></tr>
<tr><td>Spare sharps container</td><td>1 per studio, sealed stock</td><td>Stock container opened for use</td></tr>
<tr><td>Labels/markers</td><td>1 per station caddy</td><td>Marker dry or labels out</td></tr>
<tr><td>Tongs / scoop-and-sweep card</td recovery tool</td><td>1 per studio</td><td>Used for a recovery — replace immediately</td></tr>
<tr><td>Spill kit components</td><td>1 kit per studio, at washroom</td><td>Any component used</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Recovery Tool Rule</h3>
<p>Tongs and scoop cards exist so a dropped needle is never recovered by gloved fingers. They are single-use-after-recovery: once used to pick up a contaminated sharp, the tool itself goes into the sharps container with the needle. Replace the tool the same day. A studio without a working recovery tool will, eventually, use fingers.</p>
</div>

<h3>Maintaining Stations Over Time</h3>
<ul>
<li><strong>Daily (closing):</strong> fill-level check, temporary closures engaged, bags sealed/labelled/moved, bin wiped</li>
<li><strong>Weekly:</strong> station sign-off check — notice still displayed, caddy stocked, mounts firm, recovery tool present</li>
<li><strong>Monthly:</strong> bag audit of one municipal bin; spill drill; spot-check one disposal per artist</li>
<li><strong>Quarterly:</strong> review container sizes against actual fill rates; review the classification notice against any new products or services</li>
</ul>

<h3>Handling Refits, Renovations, and Guests</h3>
<ul>
<li><strong>Studio refit or deep clean:</strong> seal and remove all waste containers first; no container stays in a room being cleaned by outsiders</li>
<li><strong>New chair or station added:</strong> full kit before first paid session — not "once we see how busy it gets"</li>
<li><strong>Guest artists:</strong> walk them through the station, the five-step disposal routine, and the classification notice before their first session; note it in the guest agreement</li>
</ul>

<h3>Practical Exercise</h3>
<p>Build the station sign-off sheet for your studio: a one-page form listing every station, every required item, and a tick box per item. Run the first sign-off this week with every artist present. File completed sheets in your waste management file — they are inspection evidence.</p>'),

  ('Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'Flow, Storage Access, and the Studio-Level View', 15, 3,
'<h2>Waste Flow Through the Studio</h2>
<p>Individual stations are the first stage of a flow that ends at your secure storage area. Map it end to end:</p>
<ol>
<li><strong>Point of use (the chair):</strong> sharps to container, consumables to pedal bin</li>
<li><strong>Sealing point:</strong> bags swan-necked and labelled at three-quarters or day''s end; sharps containers locked at the fill line</li>
<li><strong>Transport within the studio:</strong> sealed bags carried by hand (never dragged); sharps containers carried upright by the handle</li>
<li><strong>Secure storage:</strong> locked, cleanable, biohazard-signed room or cabinet — Module 8 covers this in detail</li>
<li><strong>Collection:</strong> registered carrier, correct paperwork, retained copies in the waste file</li>
</ol>

<h3>Designing the Flow Into the Floorplan</h3>
<ul>
<li>The route from any station to the storage area should pass <strong>no client-facing space</strong> where practical — a back corridor beats walking a sealed bag through reception</li>
<li>Storage should be reachable without carrying waste through the kitchen or washroom</li>
<li>Keep a dedicated, clearly labelled spot for sealed sharps containers in storage — above floor level, on a stable shelf, never stacked loose</li>
<li>If the studio has an external collection point, keep it locked and shaded; never leave waste outside overnight where access is uncontrolled</li>
</ul>

<h3>Multi-Storey and Shared-Building Studios</h3>
<ul>
<li><strong>Stairs between floor and storage:</strong> carry sealed bags one at a time; never stack bags on stairs; sharps containers by the handle, upright</li>
<li><strong>Shared buildings:</strong> agree in writing with the landlord/building manager that your clinical waste never enters shared bins or communal waste areas — mixed building waste is a common trace-back trap</li>
<li><strong>No lift? No exception:</strong> the rules on carrying sealed bags apply the same on a mezzanine as on the ground floor</li>
</ul>

<div class="callout callout-info">
<h3>The One-Route Rule</h3>
<p>Waste takes exactly one route in your studio: station → sealing → storage → carrier. The moment a bag takes a shortcut — a reception bin, a shared skip, a "temporary" spot by the fire door — you have a second, uncontrolled waste system. Inspectors who find waste in the wrong place assume there are more problems than the one they can see.</p>
</div>

<h3>Your Studio-Level Checklist</h3>
<ol>
<li>Every station has the full kit, signed off in the waste log</li>
<li>One route from stations to storage, avoiding client-facing space where practical</li>
<li>Storage area locked, cleanable, biohazard-signed, with a dedicated sharps shelf</li>
<li>No waste ever enters shared building bins or external skips</li>
<li>Guest artists are walked through the station kit and routine before their first session</li>
<li>The waste map (stations → sealing → storage → collection point) is drawn and posted in the staff area</li>
</ol>

<h3>Practical Exercise</h3>
<p>Draw your studio''s waste flow map — stations, sealing points, transport route, storage, collection point — and mark anywhere waste could plausibly enter a second route (reception bin, shared skip, overnight pile). Eliminate each one: move a bin, lock a door, or remove an option. Post the finished map in the staff area.</p>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>Your stations are built, stocked, signed off, and connected by a single waste route to secure storage. Module 8 covers that storage in depth — security, labelling, the collection handover, and the paperwork that proves it all.</p>
</div>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Secure Storage: The Byelaw Standard', 20, 1,
'<h2>Your Responsibility Does Not Pause at the Bin</h2>
<p>Between the moment a bag is sealed and the moment your registered carrier drives away, the waste is still legally yours. Secure storage is where that responsibility is most visible — and most commonly failed. The byelaws and duty of care expectations are specific:</p>
<ul>
<li>Clinical waste sacks removed from holding containers must be stored in a <strong>locked, secure, easily cleansable area</strong> while awaiting collection</li>
<li>A <strong>biohazard sign</strong> must be clearly displayed on the door of the storage area</li>
<li>Sharps containers must be stored <strong>above floor level</strong> and safely out of reach of children and visitors</li>
<li>Storage areas should be checked daily to ensure they are secure, clean, and organised</li>
</ul>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Storage security is about people: clients, children, cleaners, couriers, contractors, and the curious. Every person who could access your waste without knowing the risk is a person your storage standard exists to protect — and every one of them is a reason an inspector treats a propped-open waste room as a serious finding.</p>
</div>

<h3>What a Compliant Storage Area Looks Like</h3>
<table>
<thead>
<tr><th>Element</th><th>Standard</th></tr>
</thead>
<tbody>
<tr><td>Access</td><td>Locked door or lockable cabinet; key held by staff only; never propped open "for the collection"</td></tr>
<tr><td>Signage</td><td>Biohazard sign on the door, clearly visible</td></tr>
<tr><td>Surfaces</td><td>Smooth, cleanable floors and walls; washable shelving</td></tr>
<tr><td>Sharps placement</td><td>Above floor level, stable shelf, never stacked loose, never on the floor</td></tr>
<tr><td>Bags</td><td>Sealed and labelled bags in a rigid holdall or lidded wheeled bin — never loose piles on the floor</td></tr>
<tr><td>Cleanliness</td><td>Checked daily; any spill cleaned per procedure; no residue build-up</td></tr>
<tr><td>Capacity</td><td>Enough room for the longest realistic gap between collections without stacking beyond safe limits</td></tr>
</tbody>
</table>

<h3>Small Studios and Home-Based Artists</h3>
<ul>
<li>A lockable metal or heavy-duty plastic cabinet in a staff-only area can satisfy every storage requirement in a small studio</li>
<li>Sharps containers on a high, stable shelf inside the lockable cabinet; bags in a lidded bin inside the same cabinet</li>
<li>Never store clinical waste in a porch, shed, vehicle, or anywhere with shared or public access</li>
<li>If you work mobile or rent a chair, agree a compliant storage arrangement with the studio owner <strong>before</strong> your first session — taking sealed waste home is not a compliant option</li>
</ul>

<div class="callout callout-warning">
<h3>The Propped Door</h3>
<p>The most common storage failure by far is the door propped open during a busy day "just for convenience". A single photograph of that in an inspection report is an enforcement conversation. Fit a self-closing door or a coded lock if the propping habit is entrenched — make the secure behaviour the lazy behaviour.</p>
</div>

<h3>Practical Exercise</h3>
<p>Inspect your storage area against the seven-element table today. Photograph it as it stands, note every element that fails, and fix the cheapest failure immediately (signage and shelf height are usually same-day fixes). Re-photograph after the fixes and keep both images in your waste file.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Labelling, Transfer Notes, and the Handover', 15, 2,
'<h2>Labelling: What Goes On What</h2>
<table>
<thead>
<tr><th>Item</th><th>Label Content</th><th>When</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste bag</td><td>Studio name (per your carrier''s preferred format)</td><td>At the moment of sealing</td></tr>
<tr><td>Sharps container</td><td>Studio name and date of first use; closure date added when locked</td><td>At assembly, updated at closure</td></tr>
<tr><td>Waste ink / chemical containers</td><td>Content description and studio name per contractor instruction</td><td>At first use of the container</td></tr>
<tr><td>Storage area</td><td>Biohazard sign; optionally a "clinical waste storage — authorised staff only" notice</td><td>Permanent</td></tr>
</tbody>
</table>

<h3>The Waste Transfer Note</h3>
<p>Every collection from your studio must be covered by documentation from your registered carrier:</p>
<ul>
<li>The <strong>waste transfer note</strong> identifies the type of waste, type of container, quantity, time and place of transfer, and the parties to the transfer</li>
<li><strong>Retain transfer notes for two years</strong> on the premises, available for inspection by authorised officers</li>
<li>Where any of your streams is classified as hazardous, <strong>hazardous waste consignment notes</strong> apply instead — retained for <strong>three years</strong>. Check with your waste contractor which streams need consignment notes</li>
<li>Keep records of sharps container collections and any incident reports alongside the notes</li>
</ul>

<div class="callout callout-info">
<h3>What the Note Proves</h3>
<p>The transfer note is your evidence that waste left your studio into a registered system. If your waste is ever dumped illegally and traced, your retained notes are the first document an Environment Agency officer asks for — and the absence of them converts you from a witness into a suspect.</p>
</div>

<h3>The Handover Routine</h3>
<ol>
<li><strong>Before collection day:</strong> confirm sealed bags and locked containers are staged in storage; check quantities match what you expect to hand over</li>
<li><strong>At handover:</strong> confirm the collector''s carrier registration is current (check the register periodically, not just at contract start)</li>
<li><strong>Get the note:</strong> complete, descriptive, signed by both parties — refuse vague descriptions like "mixed waste"</li>
<li><strong>File immediately:</strong> note filed chronologically in the waste file the same day; never "in a pile for later"</li>
<li><strong>Reconcile:</strong> check the quantity collected matches your log; investigate discrepancies the same week</li>
</ol>

<h3>Choosing and Checking a Carrier</h3>
<ul>
<li>Verify registration with the Environment Agency register before the first collection — a registration number on a van is not proof</li>
<li>Confirm which streams they accept: clinical, sharps, chemical/ink, and any offensive waste</li>
<li>Agree a collection frequency matched to your actual volume — a busy studio filling bags daily does not suit monthly collection</li>
<li>Put the registration details, schedule, and container inventory in your waste file and re-verify registration at least annually</li>
</ul>

<h3>Practical Exercise</h3>
<p>Check your last three transfer notes against this lesson''s requirements: complete descriptions, correct parties, retained on premises, filed chronologically. Then check your carrier''s registration on the public register today. Log both checks with the date — this is exactly what an inspector wants to see.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Collection Frequency, Missed Collections, and Incidents', 15, 3,
'<h2>Matching Collection Frequency to Volume</h2>
<table>
<thead>
<tr><th>Studio Profile</th><th>Typical Output</th><th>Sensible Cadence</th></tr>
</thead>
<tbody>
<tr><td>One chair, part-time hours</td><td>1–2 clinical bags/week, 1 sharps container/6 weeks</td><td>Fortnightly to monthly</td></tr>
<tr><td>Two chairs, full days</td><td>4–8 clinical bags/week, sharps fortnightly</td><td>Weekly to fortnightly</td></tr>
<tr><td>Three-plus chairs / piercing</td><td>8+ clinical bags/week, sharps weekly</td><td>Weekly</td></tr>
</tbody>
</table>
<p>Whatever the cadence, two hard rules hold: the byelaw daily-change rule applies to receptacles <em>in the studio</em> regardless of collection frequency, and sealed waste must be able to wait in secure storage without overflowing. Check with your waste contractor for the schedule that fits your volume at the right price.</p>

<h3>Missed and Problem Collections</h3>
<p>When a collection is missed or refused:</p>
<ol>
<li><strong>Do not</strong> top up storage beyond its safe capacity or move waste to another stream "to cope"</li>
<li>Call the contractor the same day; get a revised collection date in writing (email is fine)</li>
<li>If storage is at capacity, request an interim collection and note the failure in your waste file</li>
<li>If bags or containers were refused, ask why (labelling? classification? packaging?) and fix the root cause before the next attempt</li>
</ol>

<div class="callout callout-warning">
<h3>The Overflow Temptation</h3>
<p>The most dangerous moment in the waste lifecycle is a studio with a full storage area and no collection booked. Overflow decisions — double-stacking bags, moving bags to a shed, slipping extras into the general trade bin — are how producers end up in enforcement files. Always solve a capacity problem with a phone call to the contractor, never with a workaround.</p>
</div>

<h3>Incidents in the Storage Area</h3>
<ul>
<li><strong>Leaking or split bag discovered:</strong> gloves and apron on; clean the area per spill procedure; re-bag contents into new yellow bags; log the incident and the bag''s failure point</li>
<li><strong>Damaged sharps container in storage:</strong> do not move it unnecessarily; if it must be moved, secondary containment (rigid box); contact the contractor for guidance; log it</li>
<li><strong>Unauthorised access discovered:</strong> check what was disturbed, re-secure, log the event, and review access control (lock, keys, door closer) the same week</li>
</ul>

<h3>Your Storage and Collection Checklist</h3>
<ol>
<li>Storage area locked, signed, cleanable, checked daily</li>
<li>Sharps containers stored above floor level on a stable shelf</li>
<li>Sealed bags in rigid containment, never loose</li>
<li>Transfer notes filed same-day, retained two years (consignment notes three years where applicable)</li>
<li>Carrier registration verified, and re-verified at least annually</li>
<li>Collection frequency matched to actual volume; missed-collection procedure written</li>
<li>Incident log kept for storage-area events</li>
</ol>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Waste now leaves your studio the same way it was made: correctly, securely, and on paper. Module 9 zooms back out to the byelaws themselves — what EHOs actually check at a registered tattoo studio, and how to be ready for it.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'best-practice-tattoo-studio-clinical-waste-setup'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
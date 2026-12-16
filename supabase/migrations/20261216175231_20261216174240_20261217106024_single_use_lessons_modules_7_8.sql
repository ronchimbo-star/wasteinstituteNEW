/*
# Populate lessons for Single-Use Equipment Safety (Tattoo & Piercing) modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 (workstation
   disposal points and studio layout) and 8 (storage, labelling, and collection) of
   the "Single-Use Equipment Safety for Tattoo & Piercing" course.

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
  ('Setting Up Disposal Points at Each Workstation: Practical Studio Layout',
   'The Anatomy of a Compliant Workstation', 20, 1,
'<h2>One Station, Complete System</h2>
<p>Everything from Modules 2 through 6 converges on a single question: what does one workstation physically need? The answer is three containers, correctly positioned, plus the stock and signage that keep them working. Get the station right and compliance becomes the path of least resistance for every artist who sits down.</p>

<h3>The Workstation Specification</h3>
<table>
<thead>
<tr><th>Component</th><th>Specification</th><th>Function</th></tr>
</thead>
<tbody>
<tr><td>Sharps container</td><td>Orange-lidded (or per contractor), rigid, bracket-mounted or stable base, aperture visible, waist height, needle-side</td><td>Immediate needle and cartridge deposit at the point of use</td></tr>
<tr><td>Clinical waste bag in holder</td><td>Ring or frame holder keeping the mouth open, contaminated side of the trolley</td><td>One-handed deposit of gloves, wipes, caps, barriers mid-session</td></tr>
<tr><td>General waste bin</td><td>Physically separated position — clean side or station edge</td><td>Clean packaging and wrappers only</td></tr>
<tr><td>Clean stock shelf</td><td>Fresh wrap, barrier film, cord sleeves, caps, gloves — reachable without crossing the contaminated zone</td><td>Removal and re-covering in one continuous sequence</td></tr>
<tr><td>Quick-reference card</td><td>Eye level: which bin for the ten most common items</td><td>Apprentices and guest artists get it right on day one</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Flow Principle</h3>
<p>A station has a natural hygiene flow: clean stock → treatment → disposal. Containers should sit along that flow so waste moves <strong>away</strong> from the clean zone and never back across it. If an artist must reach across the trolley to reach the sharps bin, the layout is wrong — swap the bin to the needle side.</p>
</div>

<h3>Positioning Standards in Detail</h3>
<ul>
<li><strong>Sharps container:</strong> within arm''s reach of the needle drop point; never on the floor; never behind the artist''s back; aperture unobstructed and visible from the working position</li>
<li><strong>Clinical bag:</strong> beside the trolley on the contaminated side, mouth held open by its holder, never overfilled past three-quarters</li>
<li><strong>General bin:</strong> present and separate — its distance from the clinical bag is what prevents reflex mis-sorts</li>
<li><strong>Nothing on the floor:</strong> bags on the floor invite kicks and make deposit a bending action; both increase error</li>
</ul>

<h3>Shared vs Individual Stations</h3>
<p>Where artists rotate through shared stations, the containers belong to the <strong>station</strong>, not the person — and a named rotation of responsibility (start-of-shift checks, bag changes, fill-line checks) ensures no drift. Individual stations simplify accountability: one name per station per shift.</p>

<h3>Practical Exercise</h3>
<p>Draw your own station from memory: every container, the trolley, the stock shelf. Mark the flow direction of waste. Compare the drawing to the photo you took for Module 5. Where drawing and reality differ, or where flow crosses itself, you have found your first layout fix.</p>'),

  ('Setting Up Disposal Points at Each Workstation: Practical Studio Layout',
   'Shared Studios, Guest Artists, and Mobile Work', 15, 2,
'<h2>The Three Hard Cases</h2>
<p>Permanent single-artist stations are the easy version. Three situations break the standard model and need their own protocols: shared stations, guest artists, and mobile work.</p>

<h3>Shared Stations: Assign Everything</h3>
<p>A shared station fails when checks have no owner. Fix with a visible rotation:</p>
<ul>
<li><strong>Start-of-shift check (named artist):</strong> sharps below fill line and aperture clear; clinical bag present, open, under three-quarters; general bin serviceable; stock shelf full; card legible</li>
<li><strong>Between clients (the artist doing the turnover):</strong> bag replaced if over half full; nothing loose left on the trolley; barriers and wrap renewed</li>
<li><strong>End-of-shift check (named artist):</strong> receptacles emptied per the daily rule; bags tied and staged; sharps fill levels logged</li>
</ul>
<p>Put initials against each check on a laminated sheet. "Someone should check it" is how shared studios drift; initials end the diffusion.</p>

<h3>Guest Artists: The Host Studio''s Rules Prevail</h3>
<p>Guest artists bring their own habits — sometimes excellent, sometimes shaped by studios with weaker systems. The host studio sets expectations before the first needle opens:</p>
<ul>
<li>A five-minute orientation: station tour, the three-container rule, the studio''s waste map, the needlestick protocol</li>
<li>The guest signs the waste sheet confirming orientation — accountability without bureaucracy</li>
<li>The host checks the guest''s first turnover personally, correcting in real time</li>
</ul>
<div class="callout callout-warning">
<h3>Guest Artist Liability</h3>
<p>Under the Duty of Care, the studio whose premises generate the waste is answerable for how it is segregated — including by guests. An excellent guest artist with different habits can contaminate your stream and your compliance. Orientation plus first-turnover observation is the minimum control.</p>
</div>

<h3>Mobile and Event Work: The Portable Waste Kit</h3>
<p>Guest spots, conventions, and private bookings all need a compliant system that travels. The kit:</p>
<ul>
<li><strong>Portable sharps container</strong> — small, rigid, puncture-resistant, lockable for transport, compliant with BS EN ISO 23907 lineage standards</li>
<li><strong>Clinical waste bags plus a rigid holder or stand</strong> — a bag on a table is not a station; a folded-card holder that keeps the mouth open works in a hotel room</li>
<li><strong>Separate general waste bag</strong> — kept physically apart from the clinical bag exactly as at the studio</li>
<li><strong>Labelled transport</strong> — sealed clinical bags and locked sharps containers travel in rigid, secure boxes in the vehicle, never loose on a seat</li>
<li><strong>The return plan</strong> — waste generated away from base returns to your base storage and your registered carrier; it never goes in a venue''s bins, a client''s household waste, or a hotel bin</li>
</ul>

<h3>Worked Example: The Convention Booth</h3>
<p>A two-artist booth at a three-day convention. Setup: one sharps container per artist position, two clinical bag holders, one general bag, all on the booth table''s contaminated edge, stock on the clean edge. Daily close: bags tied, sharps locked, everything boxed for transport home. Day three: the full kit returns to base, is logged into base storage, and enters the normal collection cycle. Total system cost: one portable container and a dozen bags. Total compliance: identical to the studio.</p>'),

  ('Setting Up Disposal Points at Each Workstation: Practical Studio Layout',
   'The Daily Waste Station Checklist and Layout Audit', 15, 3,
'<h2>Checklists Make Layouts Permanent</h2>
<p>A perfect layout decays: bins migrate, bags get replaced with the wrong holder, stock runs out. The daily checklist is the maintenance schedule for your layout — thirty seconds at open, thirty at close, and drift gets caught the day it starts.</p>

<h3>The Opening Check (any artist, initialed)</h3>
<ol>
<li>Sharps container at every active station: correct colour, aperture clear, below the fill line, spares in stock</li>
<li>Clinical bag in holder at every station: present, mouth open, under three-quarters, spares stocked</li>
<li>General bin present and separated from the clinical bag at every station</li>
<li>Clean stock shelf: wrap, barrier film, cord sleeves, caps, gloves all present</li>
<li>Quick-reference card visible and legible at every station</li>
<li>Storage area accessible: locked, biohazard signage intact, nothing blocking</li>
</ol>

<h3>The Closing Check (named artist, initialed)</h3>
<ol>
<li>All station clinical bags tied and carried to the storage area</li>
<li>Sharps containers checked against fill lines; containers at the line locked and labelled for storage</li>
<li>General waste removed per your municipal arrangement</li>
<li>No waste left loose anywhere — trolleys, windowsills, washroom, floor</li>
<li>Storage door locked; keys accounted for</li>
</ol>

<div class="callout callout-info">
<h3>Why Two Checks, Not One</h3>
<p>The opening check guarantees the system is complete before the first client; the closing check guarantees the day''s waste is secured before the studio is empty. Skip the closing check and you leave sealed clinical waste accessible overnight — the scenario an insurer and an inspector both ask about after any incident.</p>
</div>

<h3>The Monthly Layout Audit</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th><th>Pass / Fail</th></tr>
</thead>
<tbody>
<tr><td>Container count</td><td>Three-container setup complete at every active station</td><td></td></tr>
<tr><td>Sharps positioning</td><td>Arm''s reach, waist height, aperture visible, off the floor</td><td></td></tr>
<tr><td>Clinical bag holders</td><td>Rigid holders keeping mouths open — no improvised holders</td><td></td></tr>
<tr><td>Bin separation</td><td>Clinical and general physically separated at every station</td><td></td></tr>
<tr><td>Flow direction</td><td>Waste moves away from the clean zone; no flow crossings</td><td></td></tr>
<tr><td>Stock levels</td><td>Spares for every consumable container held on site</td><td></td></tr>
<tr><td>Signage</td><td>Quick-reference cards current — updated for any new service or product</td><td></td></tr>
<tr><td>Checklist compliance</td><td>Opening/closing checks initialed daily for the last month</td><td></td></tr>
<tr><td>Storage area</td><td>Locked, signage intact, cleanable, above-floor sharps racking ready</td><td></td></tr>
<tr><td>Mobile kit</td><td>Complete, stocked, and sealed for any off-site work</td><td></td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Laminate the opening and closing checks and hang them where keys hang. Run both daily for two weeks with initials. At the end of the fortnight, run the monthly layout audit and file it. You now have fourteen days of behavioural evidence and a baseline audit — the exact documentation trail Module 8 builds into your storage and collection system.</p>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>You can design a three-container workstation, adapt it for shared studios and guest artists, replicate it as a portable kit, and hold the layout in place with daily checks and a monthly audit. Module 8 follows the waste after it leaves the station: storage, labelling, and collection.</p>
</div>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Labelling and Bag Standards', 20, 1,
'<h2>Every Bag Speaks for You</h2>
<p>The moment a bag leaves your studio, it is your name in the world — on the street, in the waste vehicle, at the treatment facility, and in front of any officer who traces it. Labelling is how a bag identifies its producer, its contents, and its legal route. Unlabelled waste is the single easiest enforcement finding in waste management.</p>

<h3>Labelling Requirements</h3>
<table>
<thead>
<tr><th>Container</th><th>Required Marking</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste sacks</td><td>Clearly identified with the source (studio name), appropriate danger/biohazard symbol, and the operator''s name per Duty of Care</td><td>Traceability: every handler must know what the bag holds and whose it is</td></tr>
<tr><td>Sharps containers</td><td>Source business name and address; date of assembly; hazard marking (usually pre-printed)</td><td>Proves chain of custody from assembly to disposal</td></tr>
<tr><td>Offensive waste bags (where used)</td><td>Source identification per contractor scheme</td><td>Keeps the offensive stream auditable separately</td></tr>
<tr><td>General waste</td><td>Per your municipal arrangement</td><td>Standard commercial requirements</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Duty of Care Connection</h3>
<p>Under Section 34 of the Environmental Protection Act 1990, your Duty of Care requires you to describe your waste accurately when transferring it, and to ensure it reaches a licensed disposal route. The label is the physical form of that description. A bag with your studio name and the correct hazard marking is a compliant transfer; an unmarked bag is an unattributed risk that any downstream handler treats as unknown waste.</p>
</div>

<h3>Bag Handling Standards</h3>
<ul>
<li><strong>Seal at the point of origin</strong> — bags are tied at the station or storage area, never carried open to "top up" elsewhere</li>
<li><strong>Never overfill</strong> — a bag past three-quarters cannot be tied safely and invites contact during handling</li>
<li><strong>No manual compression</strong> — pressing a clinical bag down risks contact with sharps that punctured into the bag''s wall</li>
<li><strong>Bag integrity</strong> — a leaking or torn bag is packaged inside a second bag at once, and the spill is cleaned and disinfected</li>
<li><strong>Sharp objects never in bags</strong> — if a sharp could be in a bag (a cartridge that missed the bin), the bag is handled as if it contains sharps, and the habit is corrected via training</li>
</ul>

<h3>Assembly Records for Sharps Containers</h3>
<p>Write the studio name and the date of assembly on every sharps container when it goes into service. This does three jobs: it ages the container (supporting sensible change cycles), it attributes the container (chain of custody), and it is the first thing an officer checks on any container in the room. An undated container in active use is a finding — it costs nothing to prevent.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Secure Storage and the Collection Contract', 15, 2,
'<h2>Storage: The Locked Room Standard</h2>
<p>Between the tied bag and the collection vehicle, waste waits in your care. That interval is regulated precisely because it is when waste is most vulnerable — accessible, static, and outside anyone''s active attention.</p>

<h3>Storage Requirements</h3>
<ul>
<li>Clinical waste sacks removed from holding containers must be stored in a <strong>locked, secure, easily cleansable area</strong> while awaiting collection by a registered waste carrier</li>
<li>A biohazard sign must be clearly displayed on the door of the storage area</li>
<li>Sharps containers awaiting collection are stored <strong>above floor level</strong>, upright, and safely out of reach of children and visitors</li>
<li>Waste must not be accessible to the public at any point — an open yard, an unlocked corridor, or a shared bin store fails this requirement</li>
</ul>

<div class="callout callout-warning">
<h3>The Shared-Bin-Store Problem</h3>
<p>Many studios sit in shared buildings with communal bin areas. If clinical waste waits in a communal store, it is accessible to other tenants, their visitors, and passers-by — a storage failure even if the bags are labelled. Options: a lockable dedicated unit within the store, storage inside your own lockable premises until collection, or a contractor collection frequency high enough that waste never waits. Whichever you choose, document it in your waste policy.</p>
</div>

<h3>The Collection Contract</h3>
<p>Clinical waste must be transported by a <strong>registered waste carrier</strong>. The contract is your compliance instrument — check these before signing:</p>
<table>
<thead>
<tr><th>Question</th><th>What Good Looks Like</th></tr>
</thead>
<tbody>
<tr><td>Is the carrier registered?</td><td>Registration number given in writing; verify it is current on the public register</td></tr>
<tr><td>What documentation is issued?</td><td>Waste transfer note per collection, or consignment notes where required for the stream</td></tr>
<tr><td>What streams do they accept?</td><td>Written confirmation for each stream your studio produces — sharps, clinical, offensive, general</td></tr>
<tr><td>What is the collection frequency?</td><td>Matched to your measured volume — not a one-size default</td></tr>
<tr><td>What happens on a missed collection?</td><td>A stated re-visit commitment; you need to know your storage can bridge the gap</td></tr>
</tbody>
</table>

<h3>Worked Example: Right-Sizing the Schedule</h3>
<p>A two-artist studio produces roughly three clinical bags and one sharps container a month. A weekly clinical collection leaves bags waiting for days in a premises with no lockable external store. The right answer: fortnightly clinical collection with internal locked storage, plus sharps on the same cycle. The studio asks the contractor in writing, gets the fortnightly agreement, and documents it — storage risk drops, cost drops, and the policy file gains a page.</p>

<h3>Contractor Evaluation Drill</h3>
<ol>
<li>Ask the five contract questions above; score the written answers</li>
<li>Verify carrier registration on the public register yourself — screenshots into your policy file</li>
<li>Walk your storage route: tied bag from station → locked store → collection point, timing it and noting every moment the bag is accessible</li>
<li>Fix any accessibility gap before the first collection, not after</li>
</ol>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Transfer Notes, Documentation Retention, and the Storage Audit', 15, 3,
'<h2>Documentation: The Paper Trail That Proves Everything</h2>
<p>Every physical control in this course leaves a paper shadow: the bag label, the container date, the storage log, the transfer note. Inspectors cannot see your Tuesday session — they see the file. This lesson completes that file.</p>

<h3>The Waste Transfer Note</h3>
<p>For each collection, the carrier must provide a waste transfer note identifying: the type of waste, the type of container, the quantity, the time and place of transfer, and the name and address of the transferor and transferee. Transfer notes must be held on the premises for a <strong>two-year</strong> retention period and be available for inspection by authorised officers.</p>

<table>
<thead>
<tr><th>Document</th><th>Retention</th><th>Where It Lives</th></tr>
</thead>
<tbody>
<tr><td>Waste transfer notes</td><td>Two years, on the premises</td><td>Waste policy file, chronological</td></tr>
<tr><td>Consignment notes (where the stream requires)</td><td>Three years for hazardous waste; longer retention is prudent</td><td>Waste policy file, chronological</td></tr>
<tr><td>Carrier registration evidence</td><td>Current copy, re-verified annually</td><td>Front of the waste policy file</td></tr>
<tr><td>Written contractor answers on streams</td><td>While the contract runs</td><td>Waste policy file</td></tr>
<tr><td>Storage and audit logs</td><td>Rolling twelve months minimum</td><td>Waste policy file</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Five-Minute Test</h3>
<p>The documentation standard for a studio is simple: an officer asks for any document in the list above, and it is in their hands within five minutes. Studios that pass this test convert inspections from investigations into confirmations. Studios that fail it — however good their daily practice — spend the inspection explaining gaps instead of demonstrating control.</p>
</div>

<h3>The Storage Audit Checklist</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th><th>Pass / Fail</th></tr>
</thead>
<tbody>
<tr><td>Labels on every bag</td><td>Studio name, hazard marking, operator name — no exceptions</td></tr>
<tr><td>Sharps container dates</td><td>Assembly date and studio name written on every container in service</td></tr>
<tr><td>Storage area lock</td><td>Functional lock; keys held by named staff only</td></tr>
<tr><td>Biohazard signage</td><td>Displayed and legible on the storage door</td></tr>
<tr><td>Sharps storage height</td><td>Sealed containers above floor level, upright, secure</td></tr>
<tr><td>Cleanability</td><td>Storage surfaces smooth, intact, disinfected on schedule</td></tr>
<tr><td>Transfer notes</td><td>Complete since the last audit; retention rule met</td></tr>
<tr><td>Carrier registration</td><td>Verified current within the last twelve months</td></tr>
<tr><td>Collection frequency</td><td>Matches measured volume; no waste queueing beyond plan</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Run the five-minute test on yourself today: pick three documents at random from the table and time yourself finding them. Then run the storage audit and file the completed sheet. Add the sheet to your waste policy file — with Modules 1 through 8 complete, that file now covers classification, segregation, station setup, storage, labelling, and collection. Module 9 stress-tests the whole system against the mistakes studios actually make.</p>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Your waste is now compliant end-to-end: labelled at the station, stored securely, collected by a registered carrier, and documented for retention. Module 9 turns to the human factor — the mistakes that trained artists still make, and the scenarios that expose them.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'single-use-equipment-safety-needles-inks-barriers'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

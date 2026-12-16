/*
# Populate lessons for Practical Waste Segregation course, modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
   the "Practical Waste Segregation and Staff Training" course — the first two
   sector-focus modules (Beauty & Aesthetics Clinics, Care Homes and Residential
   Settings) — following the established lesson HTML conventions (h2/h3/h4,
   tables, ul/ol, callout-info / callout-warning / callout-danger). Final lessons
   end with a 'Module N Complete' callout-info. Concrete worked examples are woven
   throughout per the course package''s sector-specific brief.

2. Changes
   - `lessons`: 6 rows inserted (durations 20/15/15 minutes), referenced by module
     title via the course slug.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Sector Focus: Beauty & Aesthetics Clinics',
   'The Beauty Clinic Waste Profile: Three Streams in One Session', 20, 1,
'<h2>Diverse Streams, Same Chair</h2>
<p>Beauty and aesthetics clinics generate a diverse waste stream that includes clinical, offensive, and municipal waste — often in the same treatment session. A single client can receive dermal fillers, microneedling, and a facial in one appointment, producing three different waste classifications from one chair in one hour. That is why beauty clinics have some of the highest contamination rates of any sector.</p>

<div class="callout callout-info">
<h3>The Three Streams at a Glance</h3>
<table>
<thead>
<tr><th>Stream</th><th>Colour</th><th>Typical Beauty Clinic Items</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste</td><td>Yellow bag (or orange for infectious soft waste without medicines/chemicals)</td><td>Bloodied cotton pads, contaminated gloves from injectables or microneedling, gauze with lidocaine or other medicinal residue</td></tr>
<tr><td>Sharps</td><td>Yellow, orange, or purple lids by contact</td><td>Used needles, microblading blades, microneedling cartridges, cannulas</td></tr>
<tr><td>Offensive waste</td><td>Tiger-stripe bag</td><td>Non-infectious gloves, aprons, wipes, and cotton wool contaminated with bodily fluids from clients not known to have an infection — where generated in quantities of 7kg or more</td></tr>
<tr><td>Municipal waste</td><td>Black bag</td><td>Clean packaging, wrappers, general salon rubbish</td></tr>
</tbody>
</table>
</div>

<h3>Walk One Session Through the Framework</h3>
<p>A client attends for dermal filler in the nasolabial folds and microneedling afterwards. Waste produced, in order:</p>
<ol>
<li><strong>Filler syringe packaging, unopened gauze wrapper</strong> — clean packaging → black bag</li>
<li><strong>Needle used to draw up lidocaine-free saline? Or the filler needle itself?</strong> — the filler needle contacted a medicine → yellow-lidded sharps container</li>
<li><strong>Used filler syringe with residue</strong> — a sharp (it has a needle attached) with medicinal contact → yellow-lidded sharps container</li>
<li><strong>Gauze with lidocaine residue</strong> — medicinal contamination → yellow bag (clinical)</li>
<li><strong>Gloves worn during microneedling with pinpoint bleeding, no infection, no medicine</strong> — contaminated, non-infectious → tiger-stripe bag</li>
<li><strong>Cotton pads with blood from microneedling, client healthy</strong> — non-infectious contaminated soft waste → tiger-stripe (subject to the 7kg rule for very small quantities)</li>
<li><strong>Microneedling cartridge</strong> — a sharp; if used with a serum → yellow-lidded; if used dry with no product → orange-lidded</li>
</ol>
<p>Six decisions in one appointment. Staff who only know "clinical waste goes in yellow" will get at least two of them wrong.</p>

<div class="callout callout-warning">
<h3>The Mixing Trap</h3>
<p>In beauty clinics the most common failure is not one wrong item — it is one bin doing three jobs. A single bin next to the couch collects filler gauze (yellow), bloodied microneedling pads (tiger), and clean packaging (black). One bag, three streams, all wrong. The fix is station design (Module 5): a bin for every stream the room produces.</p>
</div>

<h3>The 7kg Rule in Beauty Clinics</h3>
<p>Offensive waste from a small clinic may fall under 7kg per bag per collection period — in which case it may be disposed of in the black-bag stream under the tattoo/piercing soft waste provisions, though many contractors prefer offensive segregation regardless. Weigh one typical week''s bags. If you are under the threshold and unsure, check with your waste contractor before routing non-infectious contaminated soft waste to general waste — the correct answer depends on your contractor''s arrangements and local policy.</p>'),

  ('Sector Focus: Beauty & Aesthetics Clinics',
   'Injectable Waste: Purple, Yellow, and the Combined Appointment', 15, 2,
'<h2>Injectables Have Their Own Logic</h2>
<p>Injectable waste is where beauty clinics carry the most regulatory risk, because two different medicine classes produce two different streams — and mixing them contaminates everything downstream.</p>

<div class="callout callout-danger">
<h3>The Cytotoxic Rule</h3>
<p>Botulinum toxin is cytotoxic/cytostatic — every sharp that contacted it goes in a <strong>purple-lidded</strong> sharps container, and heavily contaminated items follow the purple/yellow striped bag arrangements your contractor specifies. Dermal fillers are medicinal but not cytotoxic — yellow stream. Mixing these streams contaminates the entire waste stream, risks a rejected collection, and is a Duty of Care failure.</p>
</div>

<h3>The Combined Appointment Problem</h3>
<p>Many clinics run combined appointments: toxin in the upper face, filler in the lower face, one tray, one set of gloves. Every item must be traced to its medicine:</p>
<table>
<thead>
<tr><th>Item from a Combined Appointment</th><th>Decision</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Toxin injection needle</td><td>Purple-lidded container</td><td>Cytotoxic contact</td></tr>
<tr><td>Needle that drew up diluent into the toxin vial</td><td>Purple-lidded container</td><td>Contacted the reconstituted cytotoxic product</td></tr>
<tr><td>Filler syringe (used)</td><td>Yellow-lidded container</td><td>Medicinal, non-cytotoxic</td></tr>
<tr><td>Glove used only for the filler part</td><td>Tiger-stripe (non-infectious) or yellow (medicinal residue)</td><td>Trace what it contacted</td></tr>
<tr><td>Glove used across both parts, can''t be separated</td><td>Treat as cytotoxic — purple route</td><td>Contamination with a cytotoxic medicine governs</td></tr>
<tr><td>Gauze with lidocaine only</td><td>Yellow bag</td><td>Medicinal residue, non-cytotoxic</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Practitioner Habit That Solves It</h3>
<p>Sort at the moment of production, not at the end of the appointment. The toxin needle goes into the purple bin the second it leaves the skin; the filler syringe into yellow immediately after. End-of-appointment sorting is where items lose their identity — and identity decides the stream.</p>
</div>

<h3>Other Beauty Clinic Medicines and Chemicals</h3>
<ul>
<li><strong>Saline for reconstitution</strong>: the needle that drew it contacted a pharmaceutical → yellow; if it entered a toxin vial → purple</li>
<li><strong>Skin boosters, polynucleotides, collagen stimulators</strong>: medicinal → yellow-lidded sharps, yellow bag for medicinal-contaminated soft waste</li>
<li><strong>Microneedling serums and chemical peels</strong>: cartridges and implements that contacted the chemical → yellow-lidded or yellow bag as sharps/soft waste respectively</li>
<li><strong>Semi-permanent makeup pigments</strong>: microblading blades and PMU cartridges contacted a chemical (pigment) → yellow-lidded sharps container</li>
<li><strong>PPE with no product or blood contact</strong> → black bag</li>
</ul>

<h3>Quick Scenarios</h3>
<ol>
<li>A needle used to inject botulinum toxin — <strong>purple-lidded container</strong></li>
<li>An empty toxin vial — not a sharp; handle per your cytotoxic procedure, typically the purple stream route your contractor directs — <strong>never in a sharps container</strong></li>
<li>A cannula used for filler — a sharp with medicinal contact — <strong>yellow-lidded container</strong></li>
<li>A cotton pad with a drop of blood from a toxin injection point, no medicine on the pad — <strong>tiger-stripe</strong> (non-infectious, no medicine on the pad itself)</li>
<li>An apron worn during a facial with a chemical peel product — <strong>yellow bag</strong> if chemical residue; black bag if clean</li>
</ol>'),

  ('Sector Focus: Beauty & Aesthetics Clinics',
   'Busy Saturday: Multi-Stream Management, Station Setup, and Drills', 15, 3,
'<h2>The Real Test: Back-to-Back Appointments</h2>
<p>A busy Saturday afternoon with back-to-back injectable appointments is the moment beauty clinic waste management actually fails or succeeds. Multiple streams at one workstation, time pressure, and different practitioners sharing a room. Here is how to hold the line.</p>

<h3>The Beauty Clinic Waste Station</h3>
<ul>
<li><strong>At the trolley</strong>: purple-lidded sharps container and yellow-lidded sharps container side by side, arm''s reach, never on the floor</li>
<li><strong>Waste corner</strong>: three pedal bins — yellow (medicinal-contaminated soft waste), tiger-stripe (non-infectious contaminated), black (clean packaging)</li>
<li><strong>Wall</strong>: a beauty-specific colour chart listing your actual products: toxin, fillers, boosters, peels, pigments</li>
<li><strong>Between clients</strong>: temporary closures engaged, bins checked for fill, gloves changed as per infection control — and waste sorted before the client returns</li>
</ul>

<div class="callout callout-info">
<h3>The Turnaround Ritual</h3>
<p>Between every client: 60 seconds of waste housekeeping. Sharps disposed, temporary closures engaged, soft waste in its bin, packaging cleared. The turnaround ritual prevents the Saturday-afternoon pile-up where every bin ends up with everything in it.</p>
</div>

<h3>Managing Practitioner Turnover</h3>
<p>Rooms shared between practitioners (one employed, one self-employed associate, a visiting prescriber) need named responsibility. On a shared day, the clinic assigns one person per shift to the station checklist (Module 5) — the room''s owner, whoever that legally is, checks fill lines and stock between the lunchtime and afternoon blocks.</p>

<h3>Training the Beauty Team</h3>
<p>Run the Module 6 micro-training with beauty-specific props and drills:</p>
<ol>
<li><strong>Sorting drill</strong>: five items from a mock combined appointment — toxin needle, filler syringe, bloodied pad, clean wrapper, lidocaine gauze</li>
<li><strong>Question drill</strong>: "a glove touched both the toxin vial and the filler — where?" (purple route — cytotoxic contamination governs)</li>
<li><strong>Station drill</strong>: point at each bin and name its stream; anyone who cannot, gets the chart walkthrough</li>
<li><strong>Record</strong>: log the session on the competency template — dated, initialed</li>
</ol>

<h3>Beauty Clinic Quick-Reference Guide</h3>
<table>
<thead>
<tr><th>Item</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Botulinum toxin needles and draw-up needles</td><td>Purple-lidded sharps container</td></tr>
<tr><td>Dermal filler, booster, polynucleotide needles/syringes/cannulas</td><td>Yellow-lidded sharps container</td></tr>
<tr><td>Microneedling cartridge with serum</td><td>Yellow-lidded sharps container</td></tr>
<tr><td>Microblading blade / PMU cartridge</td><td>Yellow-lidded sharps container (pigment contact)</td></tr>
<tr><td>Gauze/cotton with medicinal residue</td><td>Yellow bag</td></tr>
<tr><td>Gloves/pads with blood, client healthy, no product</td><td>Tiger-stripe bag</td></tr>
<tr><td>Clean packaging and wrappers</td><td>Black bag</td></tr>
<tr><td>Empty toxin vials</td><td>Cytotoxic procedure per contractor — never a sharps container</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>Your beauty or aesthetics clinic now has a full waste profile, an injectables protocol, and a station design that survives a busy Saturday. Module 8 moves to the sector with the largest volumes of all: care homes.</p>
</div>'),

  ('Sector Focus: Care Homes and Residential Settings',
   'The Care Home Waste Profile: Offensive Volume, Clinical Precision', 20, 1,
'<h2>Large Volumes, Clear Wins</h2>
<p>Care homes generate large volumes of offensive waste — nappies, incontinence pads, sanitary waste — alongside clinical waste from nursing care. The 20:20:60 target is particularly relevant here: care homes can achieve high levels of offensive waste segregation if staff are trained correctly. Of all the sectors in this course, care homes have the most money and carbon to save.</p>

<div class="callout callout-info">
<h3>The Care Home Streams</h3>
<table>
<thead>
<tr><th>Stream</th><th>Colour</th><th>Typical Care Home Items</th></tr>
</thead>
<tbody>
<tr><td>Offensive/hygiene waste</td><td>Tiger-stripe bag</td><td>Nappies, incontinence pads, sanitary waste, non-infectious PPE, soft waste contaminated with bodily fluids from residents not known to have an infection</td></tr>
<tr><td>Clinical waste</td><td>Yellow or orange bag by composition</td><td>Wound dressings, catheter bags, stoma bags, and any waste from residents with a confirmed or suspected infection</td></tr>
<tr><td>Sharps</td><td>Yellow-lidded container (medicinal contact)</td><td>Needles used for injections, blood glucose testing lancets, pen needles</td></tr>
<tr><td>Medicines</td><td>Blue container</td><td>Expired or returned non-hazardous medicines via the pharmacy/contractor route</td></tr>
</tbody>
</table>
</div>

<h3>The Infection Question Drives Everything</h3>
<p>The entire training message for a care home is one distinction: <strong>is this resident known or suspected to have an infection?</strong></p>
<ul>
<li>A pad from a resident with no infection: <strong>tiger-stripe</strong></li>
<li>A pad from a resident with a confirmed or suspected infection (including transmissible organisms such as C. difficile or norovirus during an outbreak): <strong>clinical waste</strong></li>
<li>Dressings from a routine heel wound, resident well: <strong>tiger-stripe</strong></li>
<li>Dressings from an infected leg ulcer: <strong>clinical waste</strong> — orange if no medicines or chemicals, yellow if contaminated with medicines/chemicals</li>
</ul>

<div class="callout callout-warning">
<h3>The Outbreak Mode</h3>
<p>When an outbreak is declared (norovirus, flu, COVID-19), all waste from affected areas may be treated as infectious for the duration — follow your infection control team''s direction and your contractor''s advice. Train staff that outbreak mode is a deliberate switch, announced at handover, with a clear end date. Forgetting to switch back means weeks of paying incineration prices for pads.</p>
</div>

<h3>Walk One Morning Through the Framework</h3>
<ol>
<li>08:00 — personal care for Mrs A (no infection): gloves and apron → <strong>tiger-stripe</strong></li>
<li>08:30 — pad change for Mrs A: pad → <strong>tiger-stripe</strong></li>
<li>09:00 — insulin injection for Mr B: pen needle → <strong>yellow-lidded sharps container</strong>, disposed in the room at the point of care</li>
<li>09:30 — glucose lancet for Mr B → <strong>yellow-lidded sharps container</strong></li>
<li>10:00 — stoma bag change for Mrs C (no infection): stoma bag → per your contractor''s segregation policy — many homes treat stoma and catheter waste as clinical; check your policy and confirm with your waste contractor</li>
<li>10:30 — dressing change for Mr D''s infected wound: dressing, gloves → <strong>clinical waste</strong> (orange bag if no medicines involved)</li>
<li>11:00 — clean packaging from the supplies trolley → <strong>black bag</strong></li>
</ol>
<p>Five different bins in one morning — and every decision hangs on the infection status of the resident and the medicine contact of the item.</p>'),

  ('Sector Focus: Care Homes and Residential Settings',
   'Turnover, Agency Staff, and Waste in Residents'' Rooms', 15, 2,
'<h2>The Training Challenge Is Volume, Not Complexity</h2>
<p>The waste logic in a care home is simple; the difficulty is that the workforce is large, turnover is high, and agency staff are common. Training needs to be repeated frequently, delivered fast, and built to survive staff who were never in the room when it was first given.</p>

<h3>The Care Home Training Template</h3>
<p>Adapt the Module 6 session plan to a 15-minute care home format:</p>
<ol>
<li><strong>Objective (1 min)</strong>: "sort five items from this morning''s round correctly"</li>
<li><strong>Messages (4 min)</strong>: 1) pad and PPE with no infection = tiger bag; 2) known or suspected infection = clinical bag; 3) lancets and pen needles = sharps bin, in the room</li>
<li><strong>Demonstration (7 min)</strong>: sort real (safe) items — pad, glove, dressing, wrapper, pen needle prop</li>
<li><strong>Check (3 min)</strong>: each attendee classifies one item aloud; competency record signed</li>
</ol>

<div class="callout callout-info">
<h3>The Induction Guarantee</h3>
<p>Every new starter and every agency nurse gets the pocket decision card and a two-minute station walkthrough on their first shift — before their first pad change or injection. The chart and card carry the training when the roster does not.</p>
</div>

<h3>Waste in Residents'' Rooms</h3>
<p>Room-based care means the waste station is often a trolley rather than a room. Train the trolley pattern:</p>
<ul>
<li><strong>Lined bags for each stream used in that round</strong> — tiger-stripe always; clinical bags carried when dressings or catheter/stoma care is scheduled</li>
<li><strong>Portable sharps container</strong> for insulin and lancet rounds, or a wall-bracket container in each room where medicines are administered — never carry a loose lancet or pen needle to a corridor bin</li>
<li><strong>Sort at the bedside</strong>: each item goes into its stream the moment it is produced, not gathered for sorting at the sluice</li>
</ul>

<h3>Communal Areas</h3>
<ul>
<li><strong>Bathrooms</strong>: sanitary bins in every cubicle, serviced by contract</li>
<li><strong>Communal lounges/dining</strong>: general waste only — but watch for tissues and PPE drifting in during outbreak mode</li>
<li><strong>Treatment/clinical room</strong>: full four-stream station per Module 5</li>
<li><strong>Sluice/utility</strong>: secure storage for sealed bags and containers awaiting collection, lockable</li>
</ul>

<h3>Practical Exercise: The Pads Count</h3>
<p>This week, count the yellow-bag volumes from one wing for one week. If pads and non-infectious PPE are inside them, calculate what moving them to tiger-stripe bags saves per year (the Module 1 exercise, care home edition). Take the numbers to the manager — they fund the training programme.</p>

<div class="callout callout-warning">
<h3>Agency Staff and the Night Shift</h3>
<p>The two highest-risk moments are an agency nurse''s first shift and the night round with no manager on site. Both are covered by the same two artefacts: the chart at every station and the pocket card on every lanyard. Audit both monthly — walk a night shift occasionally and check the cards are actually carried.</p>
</div>'),

  ('Sector Focus: Care Homes and Residential Settings',
   'Care Home Station Setup, Collection Logistics, and Drills', 15, 3,
'<h2>Stations, Storage, and Collections</h2>
<p>With high volumes comes logistics: enough bags, enough collections, and a storage area that can hold a week''s worth of sealed waste.</p>

<h3>The Care Home Waste Station Map</h3>
<table>
<thead>
<tr><th>Location</th><th>Station Contents</th></tr>
</thead>
<tbody>
<tr><td>Residents'' bedrooms (care rounds)</td><td>Trolley: lined tiger-stripe bag, lined clinical bag when scheduled, portable/wall sharps container where injections or lancets are used</td></tr>
<tr><td>Communal bathrooms</td><td>Sanitary bins per cubicle (contract serviced)</td></tr>
<tr><td>Clinical treatment room</td><td>Sharps container (yellow-lidded), clinical pedal bin, tiger-stripe pedal bin, general bin, colour chart</td></tr>
<tr><td>Sluice/utility</td><td>Bulk lined bag holders; secure lockable storage for sealed waste awaiting collection</td></tr>
<tr><td>Laundry/kitchen</td><td>General waste and dedicated streams per your contractor''s arrangements</td></tr>
</tbody>
</table>

<h3>Right-Sizing Collections</h3>
<ul>
<li>Track your bag counts per stream for two weeks before setting collection frequency — over-sized stores and under-sized collections both cause compliance problems</li>
<li>Tiger-stripe volumes should grow as segregation improves; tell your contractor when they do, and re-price the contract accordingly</li>
<li>Sharps containers are collected sealed and labelled; keep spares of every lid colour you use</li>
</ul>

<div class="callout callout-warning">
<h3>The Storage Squeeze</h3>
<p>Care homes produce more sealed waste between collections than any other sector in this course. If your storage area cannot hold the volume upright and secure, the fix is more frequent collections — not stacking bags outside or in corridors. Ask your waste contractor to size the collection interval to your measured volumes.</p>
</div>

<h3>Scenario Drills for the Team Meeting</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Answer</th></tr>
</thead>
<tbody>
<tr><td>Agency nurse puts all Mrs E''s waste (no infection) from a pad change into the yellow bin</td><td>Re-classify bag to tiger-stripe; coach with the four questions; note on the competency record</td></tr>
<tr><td>Mr F (confirmed flu) has used tissues in his room during the outbreak</td><td>Clinical waste for the outbreak duration per infection control direction</td></tr>
<tr><td>A pen needle is found on Mr G''s bedside table</td><td>Do not pick up with fingers — dispose in the sharps container at the point of care; review why it was left out (point-of-use failure)</td></tr>
<tr><td>The tiger-stripe roll has run out on the night shift</td><td>Use a clinical bag temporarily, flag at handover, restock — never use a black bag for contaminated waste</td></tr>
<tr><td>Housekeeper finds dressings in the general bin in the lounge</td><td>Do not reach in — gloves and tongs, re-sort, coach the source; housekeepers are injured by other people''s errors</td></tr>
</tbody>
</table>

<h3>Your Care Home Checklist</h3>
<ol>
<li>Infection-status question on every chart, in plain language ("known or suspected infection?")</li>
<li>Pocket cards on every lanyard including agency staff</li>
<li>Monthly 15-minute session in the staff meeting calendar</li>
<li>Pads and PPE verified out of the yellow stream (quarterly bag check)</li>
<li>Sharps disposal happens in the room where the injection or test happens</li>
<li>Outbreak mode procedure written, with a defined end</li>
<li>Storage area sized to your measured collection volumes</li>
</ol>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Your care home now has a trained workforce, a station map, and the highest-value segregation win in the sector: pads and PPE out of the yellow stream. Module 9 moves to dental practices — where mercury changes everything.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'practical-waste-segregation-staff-training'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

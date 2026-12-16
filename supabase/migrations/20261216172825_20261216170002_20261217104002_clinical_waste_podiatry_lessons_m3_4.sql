/*
# Populate lessons for Clinical Waste (Podiatry) course modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
   the "Clinical Waste Management for Podiatry Practitioners" course, matching the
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
  ('The HTM 07-01 Colour-Coding System for Podiatry: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'The Six Colours and What Each One Means', 20, 1,
'<h2>Why Colour Coding Is Legally Binding</h2>
<p>The HTM 07-01 colour-coding system is the UK standard for healthcare waste segregation in all health and care settings — including podiatry. For podiatrists it is not optional guidance. Following it is part of your Duty of Care, and your waste contractor relies on it to route every bag and container to the correct treatment facility. One wrongly coloured bag can contaminate an entire collection, leading to rejected loads, re-classification costs, and regulatory attention.</p>

<div class="callout callout-info">
<h3>The Core Rule</h3>
<p>The container colour is determined by <strong>what the waste has contacted and the patient''s infection status</strong> — not by what the waste looks like, and not by which room it came from.</p>
</div>

<h3>The Six Colours Relevant to Podiatry</h3>
<table>
<thead>
<tr><th>Colour</th><th>Waste Type</th><th>Typical Podiatry Items</th><th>Treatment Route</th></tr>
</thead>
<tbody>
<tr><td><strong>Orange bag</strong></td><td>Infectious waste not contaminated with chemicals or medicines</td><td>Dressings, swabs, tissue and PPE from infected or suspected-infected patients; orange-lidded sharps containers for non-medicinal sharps</td><td>Alternative treatment or incineration</td></tr>
<tr><td><strong>Yellow bag</strong></td><td>Infectious waste contaminated with chemicals or medicines (not cytotoxic)</td><td>Waste contaminated with local anaesthetic or medicated products; yellow-lidded sharps containers for medicinal sharps</td><td>Incineration</td></tr>
<tr><td><strong>Tiger bag</strong> (yellow with black stripes)</td><td>Offensive waste from patients with no confirmed or suspected infection, may be contaminated with body fluids</td><td>Nail clippings from healthy patients, non-infectious PPE, uncontaminated dressings, contaminated couch roll</td><td>Treatment; may be landfilled at a permitted facility</td></tr>
<tr><td><strong>Purple lid</strong></td><td>Cytotoxic and cytostatic medicines, and waste contaminated with them</td><td>Rare in podiatry — only where cytotoxic drugs are used (e.g. certain treatments referred on shared-care arrangements)</td><td>Incineration at specialist facility</td></tr>
<tr><td><strong>Blue lid</strong></td><td>Other waste medicines (excluding cytotoxic/cytostatic)</td><td>Expired or partially used local anaesthetic cartridges</td><td>Incineration</td></tr>
<tr><td><strong>Black bag</strong></td><td>General municipal waste — no blood, fluids, or medicines</td><td>Clean packaging, instrument wrappers, reception waste</td><td>Ordinary commercial disposal</td></tr>
</tbody>
</table>

<h3>Orange Bags vs Tiger Bags: The Distinction That Costs Money</h3>
<p>The single most consequential colour decision in podiatry is orange versus tiger. Both may contain fluid-stained material; the difference is infection status:</p>
<ul>
<li><strong>Orange bags</strong> are for infectious waste — waste from patients confirmed or suspected to have an infection. This waste requires alternative treatment or incineration.</li>
<li><strong>Tiger bags</strong> are for offensive waste — waste from patients with <strong>no confirmed or suspected infection</strong>, which may be contaminated with body fluids. This waste may be landfilled in a permitted or licensed facility after treatment.</li>
</ul>
<p>Using an orange bag for offensive waste wastes money — you pay incineration prices for landfill-eligible waste. Using a tiger bag for infectious waste is a compliance failure — infectious material entering a lower-treatment route endangers waste handlers and breaches HTM 07-01.</p>

<div class="callout callout-warning">
<h3>A Note on Older Professional Guidance</h3>
<p>The Institute of Chiropodists and Podiatrists guidance states that all infectious human tissue, and related infectious swabs and dressings, should be placed in <strong>yellow waste sacks</strong>, while non-infectious waste may go in normal household refuse. Read this alongside HTM 07-01: in current practice, infectious <strong>bagged</strong> waste that has contacted no medicines goes in the orange stream, non-infectious fluid-contaminated waste goes in tiger bags, and only truly uncontaminated items belong in household or municipal refuse. Where professional body guidance and HTM 07-01 appear to differ, follow the stricter segregation and confirm with your waste contractor.</p>
</div>

<h3>How the Colours Apply to Sharps Containers</h3>
<p>Sharps containers use lid colours, not bag colours: <strong>orange lid</strong> for infectious sharps with no medicine contact (the standard podiatry container for scalpel blades), <strong>yellow lid</strong> for medicinally contaminated sharps (local anaesthetic needles), <strong>purple lid</strong> for cytotoxic contamination (rare in podiatry). Module 4 covers container selection in full.</p>

<h3>Your Quick-Reference Chart</h3>
<p>Print a colour-code chart and display it at every waste station. The chart should show, for each colour: what goes in, what does not, and one podiatry example. Laminate it — treatment rooms are wet environments. Update it whenever HTM 07-01 guidance or your contractor''s requirements change.</p>

<h3>What the Colours Mean for Your EWC Codes</h3>
<p>Your documentation will carry European Waste Catalogue codes. Healthcare waste from human care sits in the <strong>18 01 xx</strong> range: 18 01 03 for wastes whose collection and disposal is subject to special requirements (infectious), 18 01 04 for wastes not subject to special requirements, 18 01 08 for cytotoxic medicines, 18 01 09 for other medicines. Mixed municipal waste appears under <strong>20 03 01</strong>. You do not need to memorise the codes — but recognising them lets you check that your documentation describes what you actually discarded.</p>'),

  ('The HTM 07-01 Colour-Coding System for Podiatry: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'Colour Decisions for Real Podiatry Situations', 15, 2,
'<h2>Decision Rules by Colour</h2>
<p>With the six colours established, this lesson walks through the situations where podiatrists most often get colour decisions wrong — and gives you a rule for each.</p>

<h3>Rule 1: The Blade Is Orange-Lidded, Until It Meets a Needle With Anaesthetic</h3>
<p>A scalpel blade used for debridement has contacted skin, nail, and possibly blood — but no medicine. It goes in an <strong>orange-lidded sharps container</strong>. A hypodermic needle used for a local anaesthetic block has contacted lidocaine: it goes in a <strong>yellow-lidded container</strong>. If both containers sit in the same room — and they should, in any practice performing nail surgery — position them side by side with consistent placement so muscle memory does the classification for you.</p>

<h3>Rule 2: The Bag Follows the Patient, Not the Fluid</h3>
<p>Blood-staining does not make a bag orange. The deciding question is always the patient''s infection status:</p>
<table>
<thead>
<tr><th>Situation</th><th>Dressings, Swabs, PPE</th><th>Clippings and Tissue</th></tr>
</thead>
<tbody>
<tr><td>Routine care, no infection suspected</td><td>Tiger bag</td><td>Tiger bag</td></tr>
<tr><td>Suspected or confirmed dermatophyte (fungal) infection</td><td>Orange bag</td><td>Orange bag</td></tr>
<tr><td>Infected ulcer or wound</td><td>Orange bag</td><td>Orange bag</td></tr>
<tr><td>Patient under investigation, results pending</td><td>Orange bag (safe default)</td><td>Orange bag (safe default)</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Fungal Material — The Podiatry Nuance</h3>
<p>Dermatophyte material is the classic grey area. While the infection is confirmed or suspected and being treated, treat the arisings as infectious: <strong>orange bag</strong>. Once treatment has resolved the infection, material from that patient returns to the tiger-bag stream. If your policy is to treat all fungal material as clinical for the duration of the treatment course, write that into your waste policy and follow it consistently — inspectors look for consistency between policy and practice.</p>
</div>

<h3>Rule 3: Medicine Contact Moves Everything Up a Stream</h3>
<ul>
<li>Gauze soaked with residual anaesthetic from a digital block: <strong>yellow stream</strong></li>
<li>Empty anaesthetic cartridges: <strong>blue-lidded</strong> medicine waste route per your contractor''s arrangement</li>
<li>A needle that drew up or administered anaesthetic: <strong>yellow-lidded sharps container</strong></li>
</ul>

<h3>Rule 4: Cytotoxic Is Purple — and Almost Never Podiatry</h3>
<p>Purple lids apply to cytotoxic and cytostatic medicine contamination. Standard podiatry practice will not produce this stream. If you encounter it — for example, treating a patient where cytotoxic drugs are in use and spillage occurs on treated materials — segregate to purple and take advice from your contractor. The practical rule: <strong>never place cytotoxic-contaminated items in the orange or yellow stream</strong>.</p>

<h3>Rule 5: Black Is for Genuinely Clean Waste</h3>
<p>Clean instrument wrappers, uncontaminated couch roll, paper towels from hand washing, reception waste. If in doubt between black and tiger, ask: has this contacted the patient''s skin, fluids, or treatment area? Direct skin contact (even without fluids) of used PPE puts it in tiger. Unopened packaging and untouched paper are black.</p>

<h3>Worked Scenario: A Nail Surgery Session</h3>
<p>You perform a partial nail avulsion with local anaesthetic on a patient with no infection:</p>
<ol>
<li>Needles from the anaesthetic: <strong>yellow-lidded sharps container</strong></li>
<li>Empty cartridges: <strong>blue-lidded medicine route</strong> (per contractor)</li>
<li>Scalpel blade and any other non-medicinal sharps: <strong>orange-lidded sharps container</strong></li>
<li>Bloodied dressings, swabs, gloves, drapes: <strong>tiger bag</strong> (no infection)</li>
<li>Clean outer packaging and instrument wrappers: <strong>black bag</strong></li>
<li>Tourniquet and non-soaked couch roll: tiger bag</li>
</ol>

<div class="callout callout-warning">
<h3>The Rejected Collection Problem</h3>
<p>If a collection is rejected — sharps found in bags, colour codes mixed, labels missing — the load may be returned to you, re-classified at your cost, or reported. Repeated rejections trigger contractor and regulatory scrutiny. Every rejection should be logged in your waste file with a root cause and a corrective action.</p>
</div>

<h3>Team Drill: The Colour Sprint</h3>
<p>Once a month, run a two-minute drill at the start of a team meeting: call out six items from the past week''s treatments and have each team member name the colour. Any hesitation identifies a training need. Keep a running list of items the team gets wrong and add them to next month''s drill.</p>'),

  ('The HTM 07-01 Colour-Coding System for Podiatry: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'Building Your Colour-Coded Waste Station', 15, 3,
'<h2>Where the Colours Live in Your Room</h2>
<p>Colour knowledge only becomes compliance when the right container is in the right place. This lesson converts the colour system into physical layout.</p>

<h3>The Standard Podiatry Waste Station</h3>
<p>Every treatment area needs four receptacles within the treatment zone:</p>
<ol>
<li><strong>Orange-lidded sharps container</strong> — for scalpel blades and all non-medicinal sharps</li>
<li><strong>Yellow-lidded sharps container</strong> — only if you perform procedures with local anaesthetic or medicated sharps; skip if you do not</li>
<li><strong>Pedal-operated bag bins</strong> — one orange bag in use when treating infected or suspected-infected patients, one tiger bag always available, one black bag for clean waste</li>
</ol>
<p>A single bag bin with a swap-out orange/tiger liner can work in small rooms, but two parallel bins prevent the most common error: defaulting every bag to whichever colour is currently loaded.</p>

<h3>Positioning Rules</h3>
<ul>
<li>Sharps containers <strong>within arm''s reach</strong> of the treatment position — on a trolley shelf or wall bracket, never on the floor</li>
<li>Bag bins on pedal mechanisms so hands never touch lids — hand contact with bin lids is a cross-contamination route</li>
<li>Colour visibility: lid colours must be visible at a glance; never obscure them with labels or cloths</li>
<li>Consistent placement: the same container in the same position in every room of a multi-room practice</li>
</ul>

<h3>Bag Handling Discipline</h3>
<ul>
<li>Do not overfill bags — seal when three-quarters full, when contents can be lifted safely, and always before they risk splitting</li>
<li>Seal with a swan-neck twist and secure tie; never knot in a way that punctures the bag on sharp contents (sharps should never be in bags at all)</li>
<li>Label each clinical waste bag with <strong>point of origin and date</strong> before collection</li>
<li>Transfer sealed bags to your secure storage point promptly — do not accumulate bags in the treatment room</li>
</ul>

<h3>Your Colour-Code Setup Checklist</h3>
<ol>
<li>Every treatment room has the sharps containers its treatments require (orange lid always; yellow lid where anaesthetic is used)</li>
<li>Orange, tiger, and black bag provision available in each treatment zone</li>
<li>Pedal bins, upright and stable, liners secure</li>
<li>Colour-code quick-reference chart displayed at the station</li>
<li>Decision tree poster displayed alongside it</li>
<li>Bags sealed, labelled with origin and date, and moved to secure storage at end of session</li>
<li>Sharps container labels completed on assembly (date and source) — checked weekly</li>
</ol>

<div class="callout callout-info">
<h3>Portable Version for Domiciliary Work</h3>
<p>The same colour logic travels with you: a portable lockable sharps container, a supply of orange and tiger bags in a sealable container, and black bags for clean packaging. Module 8 builds the full mobile kit. For now, note that colour discipline is even more important in patients'' homes, where no visual reminders exist.</p>
</div>

<h3>Practical Exercise</h3>
<p>Photograph or sketch your current treatment room layout. Mark where each container sits. Now check against the positioning rules: is anything on the floor? Is any lid colour obscured? Is the black bag closer to hand than the tiger bag (which biases staff toward under-segregation)? Rearrange one thing today and re-check in a week.</p>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You now command the HTM 07-01 colour system: the six colours, the orange/tiger distinction, the sharps lid colours, and a physically laid-out waste station that makes correct colour decisions the easy decisions. Module 4 goes deep on the container that matters most in podiatry — the sharps container.</p>
</div>'),

  ('Sharps Containers for Podiatry: Selection, Positioning, and Fill-Line Management',
   'Choosing the Right Container for Each Sharp', 20, 1,
'<h2>Why the Container Is the System</h2>
<p>Podiatrists use sharps every working day: scalpel blades, needles, nail nippers, bone cutters, rotary burrs. Every one of these carries injury and infection risk — and every one has a specific container. The Sharps Regulations 2013 make compliant containers a legal requirement, and the Institute of Chiropodists and Podiatrists Minimum Standards require waste facilities to include sharps disposal. The container is not an accessory; it is the control that prevents needlestick injuries.</p>

<h3>Lid Colours — Which Bin for Which Sharp</h3>
<table>
<thead>
<tr><th>Lid Colour</th><th>Waste Type</th><th>Podiatry Items</th></tr>
</thead>
<tbody>
<tr><td><strong>Orange</strong></td><td>Infectious sharps not contaminated with chemicals or medicines</td><td>Scalpel blades, nail nippers, burrs, solid surgical sharps — the standard podiatry container</td></tr>
<tr><td><strong>Yellow</strong></td><td>Infectious sharps contaminated with medicines (not cytotoxic)</td><td>Hypodermic needles and syringes used for local anaesthetic</td></tr>
<tr><td><strong>Purple</strong></td><td>Cytotoxic/cytostatic contamination</td><td>Rare in podiatry; required only if cytotoxic drugs are involved</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The One-Question Container Test</h3>
<p>Has the sharp contacted a medicine? No → orange lid. Yes (anaesthetic or other non-cytotoxic medicine) → yellow lid. Yes and cytotoxic → purple lid. Blood alone never changes the lid colour — medicine contact does.</p>
</div>

<h3>Standards Your Containers Must Meet</h3>
<p>Sharps containers must comply with <strong>UN 3291</strong> packaging standards and British Standard <strong>BS 7320</strong> (the current generation of containers is manufactured to the BS EN ISO 23907 series). In practice, buy containers from a reputable supplier, confirm they are UN-approved and BS-standard certified, and check that your waste contractor accepts the brand and size you purchase. Non-compliant containers — unapprovedDIY containers, food tubs, or over-labels bins — invalidate your waste chain and endanger handlers.</p>

<h3>Choosing Size and Type</h3>
<ul>
<li><strong>0.5–1 litre containers</strong> suit domiciliary visits and mobile kits — compact and lockable for transport</li>
<li><strong>2–5 litre containers</strong> are the workhorse size for treatment rooms</li>
<li><strong>Larger containers</strong> (up to 22+ litre) suit high-volume clinics, but beware: large containers tempt overfilling and may sit beyond the three-month use limit</li>
</ul>

<h3>Assembly and Labelling — From the First Minute</h3>
<p>Containers must be correctly and securely assembled following the manufacturer''s instructions. Labels must be <strong>completed fully on assembly</strong>, including date and source, to enable a clear audit trail. A container with a blank label tells an inspector it was assembled carelessly — and every subsequent handling decision becomes questionable.</p>

<ul>
<li>Assemble per manufacturer instructions — push the lid home until it locks</li>
<li>Write the practice name/address, the date of assembly, and the room or practitioner source on the label immediately</li>
<li>Check the aperture and temporary closure work before first use</li>
</ul>

<h3>Positioning: The Rules That Prevent Injuries</h3>
<ul>
<li><strong>Never on the floor</strong> — at any time, for any reason. Floor-level containers are kicked, knocked, and accessed by children and vulnerable people</li>
<li><strong>Within arm''s reach</strong> of the point of use — the sharp should travel directly from patient to container</li>
<li><strong>Stable base or wall bracket</strong> — the container must not tip when brushed</li>
<li><strong>Temporary closure engaged</strong> between treatment sessions, to prevent spillage if knocked and to prevent access by vulnerable persons</li>
</ul>

<h3>What Must Never Happen</h3>
<ul>
<li>Sharps containers must <strong>never be placed in any waste bags or bins</strong> other than those designated for the collection of full rigid sharps containers</li>
<li>Never transfer sharps between containers, never press contents down, never retrieve an item</li>
<li>Never leave a container accessible to patients, children, or visitors</li>
</ul>

<h3>Damage and Incidents</h3>
<p>If a container is damaged: do not attempt to transfer sharps. Seal the damaged container within a secondary rigid container if possible, label it clearly, and contact your waste contractor for advice. Document the incident and review whether positioning or handling caused it.</p>'),

  ('Sharps Containers for Podiatry: Selection, Positioning, and Fill-Line Management',
   'Fill Lines, the Three-Quarter Rule, and the Three-Month Limit', 15, 2,
'<h2>Two Limits Every Container Has</h2>
<p>Sharps container management runs on two clocks: a <strong>volume limit</strong> and a <strong>time limit</strong>. Both are enforceable, both are checked at inspection, and both exist because overfilled and long-opened containers are proven causes of injury.</p>

<h3>The Fill Line and the Three-Quarter Rule</h3>
<p>Dispose of the container when it is <strong>no more than three-quarters full</strong> — shown by a fill line on each container. Never wait until the container is full, difficult to close, or has items protruding through the aperture. Overfilling is the leading cause of sharps injuries during disposal: protruding blades and needles catch gloves, fingers, and clothing.</p>

<ul>
<li>Monitor fill level at the end of every session — make it part of your room reset</li>
<li>Assign responsibility in shared rooms: whoever notices the fill line first seals the container, or a rota decides</li>
<li>When the fill line is reached: close and lock the aperture permanently, complete the label, and move the container to secure storage</li>
</ul>

<h3>The Three-Month Time Limit</h3>
<p>Avoid prolonged use of sharps containers — <strong>maximum period of use three months</strong>, even if not full. Low-volume rooms and domiciliary containers are the usual offenders: a half-full container in a quiet room can quietly pass three months. Date-stamped labels make this auditable.</p>

<table>
<thead>
<tr><th>Scenario</th><th>What Happens</th><th>Correct Action</th></tr>
</thead>
<tbody>
<tr><td>Container hits fill line in week 2</td><td>Normal</td><td>Seal, label, store, collect</td></tr>
<tr><td>Container at 3 months, still half empty</td><td>Use limit reached</td><td>Seal and dispose even though not full</td></tr>
<tr><td>Container above fill line</td><td>Overfill incident</td><td>Do not press down; close carefully, log incident, review monitoring</td></tr>
<tr><td>Damaged container</td><td>Integrity compromised</td><td>Seal in secondary rigid container; contractor advice; log</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Never Retrieve, Never Press</h3>
<p>If an item falls in that you need — a re-usable instrument dropped in by mistake — do not retrieve it. Do not press contents down to make room. Both actions are prohibited precisely because they are the moment most container-related injuries happen. The instrument is a write-off; a hand is not.</p>
</div>

<h3>Sealing, Labelling, and Handover</h3>
<ol>
<li>Close the aperture using the permanent lock mechanism</li>
<li>Confirm the label shows source and date of assembly — and add the closure date if your contractor requires it</li>
<li>Move to secure storage (Module 10 covers storage law in detail)</li>
<li>Hand over only to your authorised contractor against appropriate documentation</li>
</ol>

<h3>Collection Frequency: Match the Contract to the Volume</h3>
<ul>
<li>High-volume practices filling containers weekly need frequent scheduled collections — the three-month limit will rarely bind</li>
<li>Low-volume practices should size containers smaller so the fill line, not the time limit, drives disposal</li>
<li>Domiciliary practitioners: portable containers fill slowly but still expire at three months — diarise the expiry date when you assemble each container</li>
</ul>

<h3>Cost Management Through Right-Sizing</h3>
<p>Right-sized containers avoid overfilling and unnecessary collections. If your contractor charges per container, a too-small container doubles your cost per blade disposed; a too-large container that always expires at three months wastes its remaining capacity. Track how long each container takes to fill across a quarter and adjust sizes accordingly.</p>'),

  ('Sharps Containers for Podiatry: Selection, Positioning, and Fill-Line Management',
   'The Sharps Container Audit Checklist', 15, 3,
'<h2>Audit Your Containers in Ten Minutes</h2>
<p>This checklist checks every container in your practice against the standards from the previous two lessons. Run it monthly and keep completed checklists in your waste management file — they are inspection evidence.</p>

<h3>The Checklist</h3>
<table>
<thead>
<tr><th>#</th><th>Check</th><th>Pass Condition</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Lid colour matches treatments performed</td><td>Orange for non-medicinal sharps; yellow present wherever anaesthetic is used</td></tr>
<tr><td>2</td><td>UN 3291 / BS standard compliance</td><td>Approved containers only; no improvised containers anywhere</td></tr>
<tr><td>3</td><td>Assembly integrity</td><td>Lid locked home; aperture and temporary closure functional</td></tr>
<tr><td>4</td><td>Label completed on assembly</td><td>Date and source legible on every container, in use and in storage</td></tr>
<tr><td>5</td><td>Position</td><td>Within arm''s reach of point of use; stable; never on the floor</td></tr>
<tr><td>6</td><td>Temporary closure</td><td>Engaged on all containers between sessions</td></tr>
<tr><td>7</td><td>Fill level</td><td>At or below the fill line on every container</td></tr>
<tr><td>8</td><td>Age</td><td>No container in use beyond three months from assembly date</td></tr>
<tr><td>9</td><td>Storage of full containers</td><td>Secure, locked area away from public access; no build-up</td></tr>
<tr><td>10</td><td>No sharps in bags</td><td>No sharps of any kind visible in any waste bag</td></tr>
<tr><td>11</td><td>Collection schedule</td><td>Collections frequent enough that no container ages out uncollected</td></tr>
<tr><td>12</td><td>Incidents</td><td>Any container incidents logged with corrective actions</td></tr>
</tbody>
</table>

<h3>Scoring and Follow-Up</h3>
<ul>
<li>Any failed check on items 1–5 is a <strong>same-day fix</strong>: reposition, relabel, or replace immediately</li>
<li>Failed checks on items 7–8 indicate a <strong>system gap</strong>: adjust container sizes, collection frequency, or the monitoring rota</li>
<li>Any failed check on item 10 (sharps in bags) is treated as an <strong>incident</strong>: log it, identify the root cause, retrain, and re-audit within two weeks</li>
</ul>

<div class="callout callout-info">
<h3>Who Audits?</h3>
<p>In shared practices, rotate the audit. The person who audits should not be the person responsible for the containers in that room — fresh eyes find what familiarity hides. In solo practices, audit against the checklist photos from the previous month so change is visible.</p>
</div>

<h3>Common Audit Findings and Fixes</h3>
<ul>
<li><strong>Label blank on in-use container:</strong> retrain on assembly discipline; add "label first" to your room-opening checklist</li>
<li><strong>Temporary closure never engaged:</strong> usually means the container is positioned where it is awkward to close — reposition</li>
<li><strong>Container aging out half-full:</strong> downsize the container or increase collection frequency</li>
<li><strong>Yellow lid missing in nail surgery room:</strong> if anaesthetic is used, a yellow-lidded container is required at the point of use</li>
</ul>

<h3>Practical Exercise</h3>
<p>Run the checklist on your practice today. Score each item pass/fail, photograph anything borderline, and fix every same-day item before your next session. File the completed checklist — it is the first entry in your audit trail.</p>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>You can now select the right container for every podiatry sharp, position it correctly, manage fill lines and the three-month limit, and audit the whole system. Module 5 turns to behaviour: point-of-use disposal and the elimination of recapping.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-podiatry-practitioners'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

/*
# Populate lessons for Clinical Waste Management for Beauty Professionals, modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "Clinical Waste Management for Beauty Professionals" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.
     Module 9 covers point-of-use disposal and safe handling; module 10 covers
     waste station layout and workflow.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'Why Injuries Happen: The Two Dangerous Behaviours', 20, 1,
'<h2>The Behaviour Problem</h2>
<p>Almost every waste-related injury in a salon setting traces back to two behaviours: <strong>recapping needles</strong> and <strong>carrying sharps across the room</strong>. Equipment and containers are rarely the root cause — the journey between the client''s skin and the container is. The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 target exactly these behaviours, and your procedures must be designed to make them impossible, not merely discouraged.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The safe pattern is one continuous motion: <strong>from the client, directly into the container, at the point of use.</strong> Any pause, walk, transfer, or set-down between those two points is an injury window.</p>
</div>

<h3>Behaviour 1: Recapping</h3>
<p>Recapping — pushing a used needle back into its cap by hand — causes a disproportionate share of needlestick injuries because the hand guides a contaminated point toward the fingers holding the cap. The Sharps Regulations 2013 prohibit recapping unless a risk assessment demonstrates it is necessary and a safe device is used. In beauty and aesthetics practice there is almost never such a case.</p>
<ul>
<li>Recapping is prohibited — not "discouraged where possible"</li>
<li>Safety-engineered devices with shields or retractable needles still follow the same rule: dispose immediately, do not re-arm or re-cover by hand</li>
<li>Where a cap must be reapplied for transport of an unused item, use a one-handed scoop technique or an instrument — but used needles go straight into the container</li>
</ul>

<h3>Behaviour 2: Cross-Room Carrying</h3>
<p>Carrying a used sharp — even a few steps — creates the classic injury scenarios: bumping a colleague, dropping the item, setting it on a surface where someone else reaches for it. Common salon versions of this failure:</p>
<ul>
<li>Carrying used tweezers or tools from a treatment room to a "sharps bin down the hall"</li>
<li>Setting used needles on the trolley to finish the appointment before disposing of them together</li>
<li>Pocketing small tools to dispose of later</li>
</ul>

<h3>Why Distance Kills Compliance</h3>
<table>
<thead>
<tr><th>Distance from Couch to Container</th><th>Typical Behaviour</th><th>Risk Level</th></tr>
</thead>
<tbody>
<tr><td>Within arm''s reach</td><td>Immediate disposal in one motion</td><td>Low</td></tr>
<tr><td>Across the room</td><td>Set-downs, batch disposal, walking with sharps</td><td>High</td></tr>
<tr><td>Down the corridor</td><td>Carrying, delays, items left on trolleys</td><td>Very high — and a Sharps Regulations issue</td></tr>
<tr><td>Shared bin between rooms</td><td>Nobody owns the journey; recapping returns</td><td>Unacceptable</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>The "Second" on the Trolley</h3>
<p>A used sharp set down on a trolley for even a few seconds has been involved in a large share of reported needlestick injuries — a colleague reaches for a product, or the practitioner forgets it during clean-down. There is no safe set-down point for a contaminated sharp other than the container itself.</p>
</div>

<h3>Practical Exercise</h3>
<p>Walk through your last ten procedures mentally, or watch a colleague (with their consent) through one appointment. Count every moment a used sharp or fluid-contaminated item is set down, carried, or passed. Each count is a procedure-design problem to fix in the next lesson.</p>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'Designing Disposal at the Point of Use', 15, 2,
'<h2>Fixing the Journey, Not the Person</h2>
<p>Telling staff to "be careful" does not prevent injuries. Changing the <strong>physical arrangement</strong> of the treatment space does. Every design choice below removes one of the injury windows identified in the previous lesson.</p>

<h3>Container Positioning</h3>
<ul>
<li>Sharps containers within <strong>arm''s reach of where the sharp is used</strong> — wall bracket beside the couch, or mounted on the trolley</li>
<li>Visible from the working position so the practitioner never turns away from the client to dispose</li>
<li>Temporary closure engaged between clients; aperture large enough for one-handed disposal</li>
<li>Container fixed — never held by a second person, never on a wheeled surface that moves during disposal</li>
</ul>

<h3>One-Handed Disposal Technique</h3>
<ol>
<li>Finish the procedure; the sharp moves directly from the client toward the container</li>
<li>Drop it in <strong>using one hand only</strong> — the other hand never comes near the aperture</li>
<li>Engage the temporary closure immediately after disposal</li>
<li>Never press contents down; never reach inside for any reason</li>
</ol>

<h3>Handling Contaminated Soft Waste Safely</h3>
<p>Fluid-contaminated pads, gauze, and dressings follow the same point-of-use principle. They go into the orange bag <strong>while the practitioner is still gloved</strong>, at the couch — never placed on the trolley for later sorting. Gloves are removed last, inside-out, and disposed before hand hygiene.</p>

<h3>Redesign Worked Examples</h3>
<table>
<thead>
<tr><th>Observed Behaviour</th><th>Root Cause</th><th>Design Fix</th></tr>
</thead>
<tbody>
<tr><td>Needles set on trolley during injectable appointments</td><td>Sharps bin at room entrance</td><td>Wall bracket within arm''s reach of couch head</td></tr>
<tr><td>Bloodied pads carried to corridor bin</td><td>No clinical bag in the treatment room</td><td>Orange bag holder beside every couch</td></tr>
<tr><td>Used wax strips stacked on the bed edge</td><td>No bin beside the waxing couch</td><td>Pedal bin at the couch foot, emptied per client</td></tr>
<tr><td>Tools carried to the sterilising room loose</td><td>No transfer container</td><td>Rigid lidded transport box for used reusable tools — sharp items never carried loose</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Reusable Tools Are Not Exempt</h3>
<p>Metal tools that will be sterilised and reused still cause injuries in transit. They must be carried in a <strong>rigid, lidded container</strong>, never loose in a tray or pocket, and never mixed with clean instruments until decontaminated. If a reusable tool is also blood-contaminated, handle it as potentially infectious until it goes through your decontamination process.</p>
</div>

<h3>The Journey Audit</h3>
<p>For each treatment type in your salon, map the journey of every sharp and every contaminated item from client to final container. Any journey longer than arm''s reach is a defect. Fix the defect with positioning, not with a reminder.</p>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'Injury Response, Reporting, and the Safe Handling Drill', 15, 3,
'<h2>When Prevention Fails: The Injury Protocol</h2>
<p>Even well-designed procedures can fail. Every member of your team must know the sharps injury protocol without looking it up. The response sequence:</p>
<ol>
<li><strong>Encourage bleeding gently</strong> — let the wound bleed freely under running water; do not scrub or suck the wound</li>
<li><strong>Wash</strong> with soap and running water for at least two minutes</li>
<li><strong>Dry and cover</strong> with a waterproof dressing</li>
<li><strong>Seek urgent medical advice</strong> — occupational health, GP, or accident and emergency; time-sensitive preventive treatment may be relevant for hepatitis B exposure</li>
<li><strong>Report and record</strong> — entry in the accident book, plus your internal incident record with the circumstances and the item involved</li>
<li><strong>Assess RIDDOR</strong> — reportable where a sharps injury involves a needle known to contain blood contaminated with a bloodborne virus, or where the injury results in an over-seven-day incapacity; assess against current HSE guidance</li>
<li><strong>Learn</strong> — every injury and near-miss triggers a review of the procedure that produced it</li>
</ol>

<div class="callout callout-warning">
<h3>Document the Near-Misses Too</h3>
<p>An injury that almost happened — a needle dropped on the floor, a sharp found on a trolley after the client left — is your cheapest lesson. Record near-misses in the same log. A pattern of near-misses in one room is a design defect announcing itself before it injures anyone.</p>
</div>

<h3>Water Contamination and Spillages</h3>
<ul>
<li>Blood spillages on surfaces are cleaned with a dedicated spillage kit — chlorine-based product per the manufacturer''s instructions — and the used materials go to the orange stream</li>
<li>Never vacuum, sweep, or mop blood spillages with general salon equipment</li>
<li>Contaminated laundry (towels with blood) is handled with gloves, stored separately in a marked bag, and washed on a hot cycle per your laundry policy; heavily contaminated items may be treated as clinical waste — check with your waste contractor</li>
</ul>

<h3>The Monthly Safe Handling Drill</h3>
<ol>
<li>Practitioner performs (or simulates) one disposal from each treatment type in one continuous motion</li>
<li>Observer checks: one-handed, container engaged afterwards, no set-downs, gloves removed inside-out last</li>
<li>Team member talks through the injury protocol from memory</li>
<li>Findings logged; any deviation triggers a positioning or procedure review, not a reprimand</li>
</ol>

<h3>Your Safe Handling Checklist</h3>
<ul>
<li>No recapping anywhere in the salon — stated in your written policy and reflected in practice</li>
<li>Every sharp''s journey from client to container is under arm''s length</li>
<li>Reusable tools travel only in rigid lidded containers</li>
<li>Orange bags at every couch where fluids can occur</li>
<li>Injury protocol displayed in the staff area, accident book accessible, near-misses logged</li>
<li>Spillage kit stocked and dated</li>
</ul>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You can now design disposal at the point of use, eliminate the two dangerous behaviours, and respond correctly to an injury when prevention fails. Module 10 moves these principles out into the salon floor plan: waste stations, layout, and workflow.</p>
</div>'),

  ('Setting Up Waste Stations in Your Salon: Practical Layout and Workflow',
   'The Waste Station Concept', 20, 1,
'<h2>What a Waste Station Is</h2>
<p>A waste station is a fixed arrangement of the correct containers for one zone of your salon — a treatment room, a styling bank, a nail bar, a kitchenette — positioned where waste is actually generated. The concept replaces the single "bin corner" that forces every item to travel and every decision to be made at a distance from the treatment.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Every zone gets <strong>the containers that zone''s treatments require</strong> — no more, no less. A zone with no fluid-generating treatments does not need an orange bin; a zone that generates them must have one. Matching containers to zones is what makes correct segregation effortless.</p>
</div>

<h3>Zoning Your Salon</h3>
<table>
<thead>
<tr><th>Zone</th><th>Waste Generated</th><th>Containers Required</th></tr>
</thead>
<tbody>
<tr><td>Waxing / treatment room</td><td>Strips, spatulas, pads, occasional blood specks</td><td>Hygiene waste pedal bin + orange clinical bag</td></tr>
<tr><td>Nail bar</td><td>Dust, solvent wipes, single-use files</td><td>General waste pedal bin + solvent route container (per contractor) + hygiene bin</td></tr>
<tr><td>Colour / styling bank</td><td>Gloves, foils, product residue</td><td>Hygiene waste pedal bin per pair of stations + general waste for foils and packaging</td></tr>
<tr><td>Aesthetics / injectable room</td><td>Sharps, medicinal and cytotoxic soft waste, bloodied gauze</td><td>Purple + yellow sharps containers, orange bag, soft medicinal route, hygiene bin</td></tr>
<tr><td>Reception / retail</td><td>Paper, packaging, coffee cups</td><td>General waste + recycling only — no clinical bins</td></tr>
<tr><td>Kitchenette / staff room</td><td>Food and packaging</td><td>General waste + recycling only</td></tr>
</tbody>
</table>

<h3>Pedals, Lids, and Hands-Free Operation</h3>
<p>Every bin at a treatment zone is <strong>pedal-operated or hands-free</strong>. Bins requiring a lid lifted by a contaminated hand are the quiet driver of cross-contamination on handles and surfaces — and of gloves being flicked into bins from a distance, missing. Foot operation also allows disposal mid-procedure without breaking position.</p>

<h3>Sizing and Capacity</h3>
<ul>
<li>Match container size to daily volume — an oversized orange bag that takes two weeks to fill encourages sagging, overflow, and unlabelled contents past the collection date</li>
<li>Undersized bins in high-volume zones (waxing, nail bar) mean mid-day bag changes; that is correct and preferable to overfilled bins</li>
<li>Every container holds a correctly fitting liner — loose or shared liners between streams is a common contamination route</li>
</ul>

<h3>Practical Exercise</h3>
<p>Sketch your salon floor plan. Mark every location where waste is currently generated, and every existing bin. Draw lines from generation points to bins: any line crossing a doorway, a corridor, or a working station is a design defect. This sketch is your waste station plan for the next lesson.</p>'),

  ('Setting Up Waste Stations in Your Salon: Practical Layout and Workflow',
   'Labelling, Signage, and Colour Discipline', 15, 2,
'<h2>Labels Do the Training When You Are Not There</h2>
<p>Staff turnover, busy Saturdays, and bank-holiday cover all mean somebody is disposing of waste without having been trained last week. Labels and colour cues are the training that is always present. The standard is that <strong>a person who has never worked in your salon could sort correctly from the labels alone</strong>.</p>

<h3>The Label Standard</h3>
<table>
<thead>
<tr><th>Container</th><th>Label States</th><th>Also States (What NOT)</th></tr>
</thead>
<tbody>
<tr><td>Hygiene waste (tiger stripe)</td><td>"Treatment gloves, aprons, clean pads and wipes"</td><td>"NO blood or fluid contaminated items"</td></tr>
<tr><td>Orange clinical</td><td>"Blood or fluid contaminated items only"</td><td>"NO general salon waste"</td></tr>
<tr><td>General waste</td><td>"Packaging, foils, dust, food"</td><td>"Nothing used in treatments"</td></tr>
<tr><td>Yellow sharps</td><td>"Sharps with medicine contact (no cytotoxic)"</td><td>"NO vials, NO cytotoxic items"</td></tr>
<tr><td>Purple sharps</td><td>"Sharps with botulinum toxin contact"</td><td>"NO vials inside — vial route as directed"</td></tr>
<tr><td>Solvent route</td><td>"Acetone and solvent wipes"</td><td>"NO paper, NO general waste"</td></tr>
</tbody>
</table>

<h3>Colour Discipline</h3>
<p>HTM 07-01 colours are a shared language between you, your carrier, and the treatment facility. They only work if the colours are unambiguous:</p>
<ul>
<li>Bag and lid colours always match the stream — never a black sack inside an orange holder</li>
<li>Wall posters at each station repeat the zone''s two or three streams — not the whole salon''s streams, which creates hesitation</li>
<li>Damaged or faded containers are replaced, not relabelled with tape</li>
<li>Temporary stickers ("out of order") never cover a colour cue</li>
</ul>

<div class="callout callout-warning">
<h3>The Unlabelled Bin</h3>
<p>An unlabelled bin in a treatment zone will, within weeks, contain every stream. If a container does not have a printed label, it does not belong in a treatment zone. Unlabelled bins are acceptable only in staff kitchens and reception — and even there, "general waste" and "recycling" labels prevent recyclable clinical packaging from contaminating both streams.</p>
</div>

<h3>Signage Placement Rules</h3>
<ol>
<li>One poster per disposal point, at eye level, listing only the containers at that point</li>
<li>Decision tables (PPE, pads and dressings) laminated and displayed in treatment rooms</li>
<li>The sharps injury protocol displayed in the staff area, not in client-visible spaces</li>
<li>Posters reviewed whenever a new treatment or product line is introduced</li>
</ol>

<h3>Your Labelling Audit</h3>
<p>Walk the salon as if you were a new starter. At each bin, ask: could I sort correctly from the label alone? Could I tell what is <strong>prohibited</strong> here? Is the colour visible from working distance? Any "no" is a defect to fix this week.</p>'),

  ('Setting Up Waste Stations in Your Salon: Practical Layout and Workflow',
   'Daily Workflow: From Bin to Collection Point', 15, 3,
'<h2>The Waste Day</h2>
<p>Stations and labels handle the moment of disposal. Workflow handles everything after: bag changes, interim storage, and handover to collection. A salon with perfect point-of-use sorting can still fail through poor end-of-day workflow.</p>

<h3>Daily Routine</h3>
<ol>
<li><strong>During the day</strong> — bags are changed when three-quarters full; never pressed down; orange bags are tied and labelled when removed</li>
<li><strong>Between clients</strong> — pedal bins checked for overfill in high-volume zones (waxing, nail bar); sharps container temporary closures engaged</li>
<li><strong>End of day</strong> — all tied bags moved to the interim store; sharps containers remain at their stations (they are not moved until sealed for collection); floors and bins spot-checked for stray items</li>
<li><strong>Weekly</strong> — stream audit (check sack tops for mis-sorted items), labelling audit, drill or spot-check per Module 9</li>
</ol>

<h3>Interim Storage</h3>
<table>
<thead>
<tr><th>Requirement</th><th>Standard</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Secure location</td><td>Lockable store or lockable cabinet, away from public access</td><td>You remain legally responsible for waste on your premises (EPA 1990 s.34)</td></tr>
<tr><td>Segregated by stream</td><td>Each stream in its own labelled holding area or rigid container</td><td>Re-mixing at storage undoes perfect point-of-use sorting</td></tr>
<tr><td>Weather protection</td><td>Covered, off damp floors</td><td>Prevents bag degradation and leachate issues</td></tr>
<tr><td>Time limits</td><td>Clinical waste held no longer than your contract and local guidance allow — typically short intervals between collections</td><td>Accumulation increases risk and can breach your agreement</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Sharps Containers Stay Put Until Sealed</h3>
<p>Sharps containers are moved only when sealed for collection, and then directly to the secure store — carried by the handle, never against the body, never through client areas if avoidable. A partially filled sharps bin travelling around the salon daily is one of the most common inspection findings in mixed beauty-aesthetics premises.</p>
</div>

<h3>The Collection Handover</h3>
<ul>
<li>Collections happen at the frequency your volume requires — a full store awaiting a fortnightly collection means your frequency is wrong</li>
<li>Every collection is documented: waste transfer notes for non-hazardous streams, consignment notes for hazardous streams, retained three years for hazardous waste</li>
<li>The store is checked after each collection — missed bins, uncollected streams, or damaged containers are reported to the contractor the same day</li>
</ul>

<h3>Your Workflow Checklist</h3>
<ul>
<li>Bag change rule (three-quarters full) understood by every team member</li>
<li>Tied and labelled bags only in the store — no loose waste</li>
<li>Streams never re-mixed in storage</li>
<li>Sharps containers move only when sealed</li>
<li>Collection frequency matched to actual volume, reviewed quarterly</li>
<li>Documentation filed the day of collection, not "at the end of the month"</li>
</ul>

<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>You can now plan waste stations zone by zone, label them so a stranger could sort correctly, and run the daily workflow that carries waste from bin to collection without re-mixing. Module 11 follows the waste further: storage standards, labelling for transport, and the collection itself.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-beauty-professionals'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
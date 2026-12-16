/*
# Populate lessons for What Bin Guide course modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
   the "What Bin Does It Go In? Waste Segregation Guide for Salons & Clinics"
   course, matching the established lesson HTML conventions.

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
  ('Cotton Pads, Wipes, Gauze, and Dressings: Bloodied vs. Non-Bloodied',
   'The Soft Waste Decision Table', 20, 1,
'<h2>The Second Most Misclassified Category</h2>
<p>Cotton pads, wipes, gauze, and dressings are the second most common waste category in salon and clinic practice — and, like PPE, the correct bin depends entirely on contamination status and infection risk. This lesson gives you the decision table and the item-by-item detail.</p>

<h3>The Decision Table</h3>
<table>
<thead>
<tr><th>Item State</th><th>Client Infection Status</th><th>Correct Bin</th></tr>
</thead>
<tbody>
<tr><td>Bloodied or fluid-contaminated</td><td>Known or suspected infection</td><td>Orange bag</td></tr>
<tr><td>Bloodied or fluid-contaminated</td><td>No known infection</td><td>Tiger bag</td></tr>
<tr><td>Wet with product, no blood, may cause offence</td><td>Any (no infection)</td><td>Tiger bag</td></tr>
<tr><td>Dry, unused, or clean</td><td>Any</td><td>Black bag</td></tr>
</tbody>
</table>

<h3>Item-by-Item Guidance</h3>
<h4>Cotton pads</h4>
<ul>
<li>Dry, unused: <strong>black bag</strong></li>
<li>Used for makeup removal or pre-treatment cleansing, no blood: <strong>black bag</strong> if dry; <strong>tiger bag</strong> if wet enough with fluids/product to cause offence</li>
<li>Bloodied, no known infection: <strong>tiger bag</strong></li>
<li>Bloodied, known infection: <strong>orange bag</strong></li>
</ul>

<h4>Wipes</h4>
<p>Follow the same pattern as cotton pads. Surface disinfectant wipes used on the environment (not the client) typically go to <strong>general waste</strong> unless visibly soiled — check your contractor''s preference.</p>

<h4>Gauze and dressings</h4>
<ul>
<li>Clean, unused: <strong>black bag</strong></li>
<li>Bloodied from routine treatment: <strong>tiger bag</strong></li>
<li>Bloodied, infection known/suspected: <strong>orange bag</strong></li>
<li>Soaked or heavily saturated: handle as the more hazardous stream and tie bags at two-thirds</li>
</ul>

<h4>Waxing strips</h4>
<p>Strips carry identifiable human tissue residue but in most instances are classified as offensive (tiger bag), provided the client has no known infection. With known infection they become clinical waste for the orange bag. Some contractors accept small quantities of offensive waste in general waste — confirm your contractor''s threshold rather than assuming.</p>

<div class="callout callout-warning">
<h3>The Black-Bag Trap</h3>
<p>"It''s only a bit of blood" is the most expensive sentence in salon waste management. Any visible blood or fluid contamination disqualifies an item from general waste entirely. When unsure, use the tiger bag — it exists precisely for the uncertain middle ground.</p>
</div>

<h3>Practical Exercise</h3>
<p>Copy the decision table and, for each treatment on your menu, list the soft waste it produces and its expected bin. Laminate it and place it at the waste station in the room where each treatment happens.</p>'),

  ('Cotton Pads, Wipes, Gauze, and Dressings: Bloodied vs. Non-Bloodied',
   'Worked Scenarios and the Infection Question in Practice', 15, 2,
'<h2>Scenarios From Real Salons</h2>
<p>The rules are simple; the situations are not. Here are the cases that generate the most hesitation, resolved.</p>

<h3>Scenario 1: the mid-treatment spot</h3>
<p>During a facial extraction, a small amount of blood marks two cotton pads. Client has no known infection. <strong>Tiger bag.</strong> The volume of blood is irrelevant to classification — presence is what matters.</p>

<h3>Scenario 2: the diary you did not read</h3>
<p>A therapist treats a client flagged in the records as having a suspected skin infection, but the flag was in the notes, not the day sheet. Bloodied pads went to the tiger bag. This is a <strong>recording-system failure</strong>, not a staff failure: infection status must reach the treating therapist before the appointment. Fix the system, and log the near-miss.</p>

<h3>Scenario 3: the overwhelmed bin</h3>
<p>A busy Saturday: the tiger bag is overfull and someone ties a bloodied pad into the black bag instead. That pad contaminates a general waste collection — a compliance breach exposing waste handlers. Prevention: bins checked and changed before they reach two-thirds on busy days, and a named person responsible for the mid-day bin check.</p>

<h3>Scenario 4: the dressing change</h3>
<p>Removing a client''s old dressing produces gauze with dried exudate. No known infection. <strong>Tiger bag.</strong> Dried does not mean clean — fluids are fluids whether wet or dry.</p>

<h3>Scenario 5: the returning client question</h3>
<p>A client mentions, mid-treatment, that they are on antiviral medication for a recurrent infection. Everything contaminated from that point of the appointment — and realistically from the start — goes to the <strong>orange bag</strong>. When in doubt about when contamination began, the more conservative classification applies.</p>

<div class="callout callout-info">
<h3>The Common Thread</h3>
<p>Three of these five scenarios are process failures, not knowledge failures: notes that do not reach the therapist, bins that were full, information given mid-treatment. Correct segregation is a system property. Audit the system, not just the bins.</p>
</div>

<h3>Recording Infection Status That Works</h3>
<ul>
<li>A visible flag on the day sheet or booking screen for every appointment, not buried in notes</li>
<li>A standard intake question for treatments that break skin: any infections, bloodborne viruses, or skin conditions you should know about?</li>
<li>Therapist confirmation before starting: they have seen and considered the flag</li>
</ul>

<h3>Practical Exercise</h3>
<p>Review how infection status reaches your therapists today. Trace one real appointment from booking to bin. Any point where the flag could be missed is a fix for this week.</p>'),

  ('Cotton Pads, Wipes, Gauze, and Dressings: Bloodied vs. Non-Bloodied',
   'Waste Station Setup and the Soft Waste Checklist', 15, 3,
'<h2>Positioning Soft Waste Bins</h2>
<p>Soft waste is produced everywhere — at the couch, the trolley, the basin. Bins must be where the waste is created, or it will be created next to the wrong bin.</p>

<h3>The Soft Waste Station</h3>
<table>
<thead>
<tr><th>Element</th><th>Specification</th></tr>
</thead>
<tbody>
<tr><td>Tiger bag bin</td><td>Foot pedal, liner visible, in every room producing fluid-contaminated waste</td></tr>
<tr><td>Orange bag bin</td><td>Present only where infectious waste can arise; do not stock routinely "just in case" without a written rule</td></tr>
<tr><td>Black bag bin</td><td>Every room; positioned beside, not instead of, the clinical/offensive bin</td></tr>
<tr><td>Decision card</td><td>The soft waste decision table laminated at eye height</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Bags Tie at Two-Thirds</h3>
<p>No bag — black, tiger, or orange — is tied or carried above two-thirds full. Overfull bags split, expose waste handlers, and are a standard inspection finding. On busy days, change bags mid-day rather than "at closing".</p>
</div>

<h3>The Daily Soft Waste Checklist</h3>
<ol>
<li>All bags present in every active room — correct colours, below two-thirds</li>
<li>Foot pedals working; lids clean</li>
<li>Decision card visible and current</li>
<li>End-of-day: no soft waste on surfaces; nothing bloodied visible in any black bag</li>
<li>Tiger and orange bags tied, labelled with source identification and danger symbol as required, and moved to secure storage</li>
<li>Any misrouting logged and raised at the huddle</li>
</ol>

<h3>Common Setup Failures</h3>
<ul>
<li>Single bin rooms: one black bag serving a room that generates bloodied waste guarantees contamination</li>
<li>Back-room bins: bins placed away from the couch "for aesthetics" get used wrongly</li>
<li>Unlabelled clinical bins: staff and cleaners cannot maintain streams they cannot identify</li>
<li>Colour shortage: running out of tiger bags mid-week forces improvisation</li>
</ul>

<h3>Practical Exercise</h3>
<p>Photograph every soft waste bin in your premises today. Against each photo, answer: right colour, right position, right label, right card? Anything answering no goes on this week''s fix list.</p>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>Soft waste is now decided by a table, not a guess: bloodied versus non-bloodied, infection status known, bins positioned where the waste happens. Module 4 moves to the highest-risk stream — sharps.</p>
</div>'),

  ('Needles, Syringes, and Sharps: Which Container for Which Sharp?',
   'Sharps Never Go in Bags', 20, 1,
'<h2>The Non-Negotiable Rule</h2>
<p>Sharps are the most dangerous waste item in any salon or clinic. They must <strong>never</strong> go in a bag of any colour — only in a rigid, puncture-resistant container. One needle in any bag exposes every person who handles that bag to bloodborne virus transmission, including hepatitis B and HIV. This rule has no exceptions and no context that softens it.</p>

<div class="callout callout-danger">
<h3>Immediate Rule</h3>
<p>Needles, syringes, blades, microdermabrasion tips, and anything designed to puncture skin go straight into a sharps container at the point of use — never on the trolley, never in a pocket, never in a bag, never in general or clinical waste.</p>
</div>

<h3>The Three Sharps Containers</h3>
<p>Which container depends entirely on what the sharp has contacted:</p>
<table>
<thead>
<tr><th>Container</th><th>Contamination</th><th>Typical Items</th></tr>
</thead>
<tbody>
<tr><td>Yellow-lidded</td><td>Medicinal, non-cytotoxic</td><td>Dermal filler needles and syringes; needles used with any medicine or additive</td></tr>
<tr><td>Purple-lidded</td><td>Cytotoxic/cytostatic</td><td>Botulinum toxin needles, syringes, and draw-up needles</td></tr>
<tr><td>Orange-lidded</td><td>No medicine contact</td><td>Phlebotomy needles with plain, additive-free tubes; acupuncture needles with no medicine contact</td></tr>
</tbody>
</table>

<h3>The One Question</h3>
<p>"Has this sharp contacted a medicine or chemical?"</p>
<ul>
<li>Cytotoxic medicine (Botox) → <strong>purple</strong></li>
<li>Any other medicine, filler, serum, or additive → <strong>yellow</strong></li>
<li>Genuinely nothing — blood only → <strong>orange</strong></li>
</ul>

<h3>Salon-Specific Sharps</h3>
<ul>
<li><strong>Acupuncture needles:</strong> typically orange-lidded where no medicine is involved — but confirm with your contractor, as local practice varies</li>
<li><strong>Microneedling cartridges:</strong> used with serums or blood — chemical contact makes them <strong>yellow</strong> in most cases</li>
<li><strong>Dermal rollers:</strong> same logic as microneedling; check what product contacted them</li>
<li><strong>Planchette/blade tools:</strong> any bladed item used on skin is a sharp — container, never a bag</li>
</ul>

<div class="callout callout-warning">
<h3>Blood Does Not Decide the Stream</h3>
<p>Practitioners often assume blood makes a needle orange-stream. The question is medicine or chemical contact, not blood. Blood alone with no product contact is the only route to orange — and in most aesthetic treatments, some product has contacted the device.</p>
</div>

<h3>Practical Exercise</h3>
<p>List every sharp your premises produces. Against each, answer the one question and record the container. Any sharp whose answer is uncertain gets confirmed with your waste contractor before your next collection.</p>'),

  ('Needles, Syringes, and Sharps: Which Container for Which Sharp?',
   'The Decision Tree and Difficult Items', 15, 2,
'<h2>The Five-Step Decision Tree</h2>
<p>Print this at every sharps disposal point:</p>
<ol>
<li><strong>Is it a sharp?</strong> Designed to puncture or capable of it — container, always</li>
<li><strong>Did it contact botulinum toxin?</strong> → purple container</li>
<li><strong>Did it contact any other medicine, filler, serum, or chemical?</strong> → yellow container</li>
<li><strong>Blood or tissue only, no product?</strong> → orange container (where your contractor supplies it)</li>
<li><strong>Unsure?</strong> → yellow is the safe default; confirm with your contractor and log the item</li>
</ol>

<h3>Difficult Items Resolved</h3>

<h4>The acupuncture needle used with a guide tube</h4>
<p>No medicine contact → orange in most arrangements. If any product or ampoule is involved, it escalates to yellow. Write your protocol down; do not leave it to individual judgement.</p>

<h4>The needle used to draw up saline for a filler</h4>
<p>Pharmaceutical diluent contact → yellow.</p>

<h4>The needle that touched nothing — straight from pack to skin to bin</h4>
<p>Blood only, no product → orange, where provided. If your practice has no orange containers, follow your contractor''s instruction — many prefer a single yellow stream for simplicity.</p>

<h4>The dropped unused needle</h4>
<p>Fresh from the pack, never used: no contamination, but it is still a sharp. It cannot go in a bag. Use the container your protocol assigns to unused-sharp wastage, and record the drop — repeated drops signal handling issues worth reviewing.</p>

<h4>The retracted syringe system</h4>
<p>Safety-engineered devices where the needle retracts still go into the sharps container unless your contractor explicitly confirms an alternative — the device may still puncture a bag.</p>

<div class="callout callout-warning">
<h3>Never Retrieve</h3>
<p>When the wrong sharp goes into the wrong container, do not reach in to correct it. Retrieval is the classic mechanism of needlestick injury. Record the error, note it for the contractor if it contaminates a stream (particularly a toxin item in a yellow container), and fix the cause — usually position or sequencing — the same week.</p>
</div>

<h3>Point-of-Use Disposal</h3>
<ul>
<li>Container within arm''s reach of where the sharp is used</li>
<li>One-hand disposal; no recapping — the Sharps Regulations 2013 prohibit recapping unless a documented risk assessment justifies it</li>
<li>Nothing sharp waits on a trolley between uses</li>
</ul>

<h3>Practical Exercise</h3>
<p>Run the decision tree against your sharp list from Lesson 1. Add each item to your posted quick-reference table with its final container. Your team should never need to reason from scratch — the answer should already be on the wall.</p>'),

  ('Needles, Syringes, and Sharps: Which Container for Which Sharp?',
   'Container Management: Fill Lines, Assembly, and Replacement', 15, 3,
'<h2>Container Standards and Assembly</h2>
<p>Sharps containers must conform to the relevant British/international standards for puncture-resistant sharps containers, assemble exactly per the manufacturer''s instructions, and carry your business identification. At assembly: engage the temporary closure, complete the label (source, start date), and position before first use.</p>

<h3>Fill Lines</h3>
<p>Sharps containers must never be filled above the manufacturer''s fill mark — typically around three-quarters full. Some local authority guidance encourages changing containers even earlier (some cite a quarter-full guidance for overfilling prevention); the practical rule is consistent everywhere: <strong>never wait until the container is full or difficult to close</strong>.</p>

<table>
<thead>
<tr><th>Volume Profile</th><th>Recommended Practice</th></tr>
</thead>
<tbody>
<tr><td>Low (occasional treatments)</td><td>Small containers (1–2 L); replace at fill line even if slow to fill</td></tr>
<tr><td>Regular injectable/acupuncture work</td><td>3–5 L per room; weekly fill check</td></tr>
<tr><td>High volume</td><td>Per-room containers; align collection frequency to fill rate</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Overfilling Is an Injury Mechanism</h3>
<p>An overfilled container protrudes sharps through the aperture and defeats the safety mechanism. If a container is above the fill line: stop using it, close it properly, and arrange replacement — never press contents down and never retrieve items.</p>
</div>

<h3>Daily and Weekly Container Checks</h3>
<ol>
<li><strong>Daily:</strong> fill line visible and respected; temporary closure engaged between clients; label present</li>
<li><strong>Weekly:</strong> container condition — no cracks, no damage, lid mechanism working</li>
<li><strong>At sealing:</strong> permanent closure engaged per instructions; label completed with source and date</li>
<li><strong>Sealed containers:</strong> stored above floor level, out of reach of children and visitors, in the secure storage area until collection</li>
</ol>

<h3>Damaged or Overfilled Containers</h3>
<ol>
<li>Do not attempt to transfer or retrieve contents</li>
<li>Seal the damaged container inside a secondary rigid container if possible</li>
<li>Label clearly and contact your waste contractor for advice</li>
<li>Document the incident and review fill-level monitoring to prevent recurrence</li>
</ol>

<h3>Practical Exercise</h3>
<p>Inspect every sharps container on your premises against this lesson: standard-compliant, correctly assembled, labelled, dated, below the fill line. Anything failing goes on the fix list today — sharps are the stream where "fix it this week" is too slow.</p>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>Sharps are now fully managed: the right container for every sharp, the decision tree on the wall, and container discipline that never breaches the fill line. Module 5 turns to the other end of the spectrum — what legitimately belongs in the black bag.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'what-bin-does-it-go-in-guide-salons-clinics'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

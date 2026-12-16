/*
# Populate lessons for HTM 07-01 Certificate course modules 3-4

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 3 and 4 of the
   "Certificate in Healthcare Waste Management" course, matching the established
   lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info / callout-warning
   / callout-danger).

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
  ('The HTM 07-01 Colour-Coding System: Every Stream, Every Container, Every Rule',
   'The Seven Streams: A Complete Map of the Colour Code', 20, 1,
'<h2>Why the Colour Code Is the System</h2>
<p>The HTM 07-01 colour-coding system is the UK standard for healthcare waste segregation across all health and care settings in England and Wales. It is not a set of suggestions — it is the framework your waste contractor, the treatment facility, and the regulator all rely on. When a bag or container arrives at a treatment plant, its colour is the primary instruction for what happens next. Get the colour right and your waste is legally treated; get it wrong and you risk rejected collections, reclassification costs, and a compliance failure that is entirely visible in your documentation.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The colour code tells the whole waste chain what the waste <strong>is</strong> and therefore how it must be <strong>treated</strong>. Your Duty of Care under the Environmental Protection Act 1990 makes correct segregation a legal obligation, not a housekeeping preference.</p>
</div>

<h3>The Complete Colour Map</h3>
<table>
<thead>
<tr><th>Colour</th><th>Stream</th><th>Typical Contents</th><th>Treatment Route</th></tr>
</thead>
<tbody>
<tr><td>Yellow bag</td><td>Infectious waste requiring incineration</td><td>Anatomical waste, diagnostic specimens, reagent or test vials containing chemicals, waste contaminated with cytotoxic/cytostatic medicines</td><td>High-temperature incineration</td></tr>
<tr><td>Orange bag</td><td>Infectious waste suitable for alternative treatment</td><td>Infectious soft waste that must not contain anatomical waste, chemicals, or medicines</td><td>Alternative treatment (chemical or heat disinfection)</td></tr>
<tr><td>Tiger bag (yellow/black stripes)</td><td>Offensive/hygiene waste</td><td>Non-infectious waste contaminated with body fluids, sanitary waste, nappies, incontinence pads</td><td>Energy-from-waste or landfill</td></tr>
<tr><td>Purple</td><td>Cytotoxic and cytostatic waste</td><td>Items contaminated with cytotoxic/cytostatic medicines</td><td>High-temperature incineration</td></tr>
<tr><td>Blue</td><td>Non-hazardous medicines</td><td>Expired or surplus non-cytotoxic medicines (no sharps)</td><td>Incineration at authorised facility</td></tr>
<tr><td>Red lid</td><td>Anatomical waste</td><td>Recognisable human tissue, body parts, blood bags</td><td>Incineration only</td></tr>
<tr><td>Black bag</td><td>Domestic/municipal waste</td><td>Non-contaminated packaging, wrappers, office waste</td><td>Municipal routes</td></tr>
</tbody>
</table>

<h3>The Yellow/Orange Distinction</h3>
<p>The most consequential decision in healthcare waste segregation is between the yellow and orange streams. Both hold infectious waste, but they travel to different endpoints:</p>
<ul>
<li><strong>Yellow</strong> = must be incinerated. Used for waste that cannot safely be disinfected first: anatomical content, chemical or medicinal contamination, diagnostic specimens.</li>
<li><strong>Orange</strong> = may be treated by alternative methods — chemical or heat-based disinfection — before final disposal. Used for infectious waste that contains no anatomical material, chemicals, or medicines.</li>
</ul>
<p>Using the wrong stream cuts both ways. Putting orange-eligible waste in yellow pays incineration prices and carbon for nothing. Putting yellow-only waste in orange is an under-treatment failure: the disinfected output would still carry materials the alternative treatment process was never designed to handle.</p>

<div class="callout callout-warning">
<h3>The Contamination Rule</h3>
<p>One wrong item can reclassify an entire bag. A single medicine-contaminated item in an orange bag means the whole bag must be treated as if it belongs in the yellow stream — because it now does. Staff need to understand that the bin decision is made <strong>per item</strong>, not per bag.</p>
</div>

<h3>Who Decides the Colour?</h3>
<p>The person who drops the item in the bin. That is why colour-code literacy is a frontline competency for every clinical and support worker, from the nurse removing a dressing to the cleaner emptying a ward kitchen. Managers and waste leads need the same knowledge, plus the documentation layer: consignment notes and waste transfer records must describe the streams accurately, which is only possible if the streams were built correctly at source.</p>'),

  ('The HTM 07-01 Colour-Coding System: Every Stream, Every Container, Every Rule',
   'Decision Rules: Sorting the Difficult Items', 15, 2,
'<h2>Four Questions in Order</h2>
<p>Almost every segregation decision can be made by asking four questions in sequence. Train staff to run them in order — the first question that answers "yes" decides the stream.</p>

<ol>
<li><strong>Is it a sharp?</strong> If yes, it goes in a sharps container — never a bag. Container colour depends on contamination (covered in Module 4).</li>
<li><strong>Is it contaminated with a cytotoxic or cytostatic medicine?</strong> If yes, purple stream — bag or sharps container.</li>
<li><strong>Is it infectious (or from a patient with a known or suspected infection that makes it infectious), or contaminated with medicines or chemicals, or anatomical?</strong> If yes, yellow or orange by composition: anatomical, chemical, or medicinal content forces yellow; otherwise orange may be suitable.</li>
<li><strong>Is it non-infectious but contaminated with body fluids — capable of causing offence?</strong> If yes, tiger bag. If it is clean and uncontaminated, black bag.</li>
</ol>

<h3>Worked Examples</h3>
<h4>A dressing from a wound on a patient with no known infection, lightly bloodstained</h4>
<p>Not a sharp. No cytotoxic contact. Not infectious — the patient has no infection that makes the waste hazardous. Bloodstained but non-infectious: <strong>offensive waste, tiger bag</strong>.</p>

<h4>The same dressing, but the patient has a confirmed pyogenic infection the waste could transmit</h4>
<p>Now it is infectious waste. No chemicals or medicines, no anatomical material: <strong>orange bag</strong> (alternative treatment), unless local policy or the organism involved requires incineration.</p>

<h4>A diagnostic specimen vial sent unused from the lab</h4>
<p>Diagnostic specimens and reagent vials containing chemicals are listed for the yellow stream: <strong>yellow bag</strong>, incineration.</p>

<h4>An IV giving set that administered a cytotoxic drug</h4>
<p>Cytotoxic contamination overrides everything else: <strong>purple stream</strong>.</p>

<h4>A discarded box of paracetamol tablets from a clean utility room</h4>
<p>Non-hazardous medicinal waste, no sharps: <strong>blue container</strong>. The outer cardboard packaging, if clean and uncontaminated, is a separate decision — it can often go to general or recycling waste; check your local contract.</p>

<div class="callout callout-warning">
<h3>When Genuinely Unsure</h3>
<p>The safe default for an unidentified or mixed item is the <strong>higher-protection stream</strong> — yellow rather than tiger, purple if any cytotoxic possibility exists. Then photograph the item, note the circumstances, and confirm the correct stream with your waste contractor before the next collection. Never guess downward.</p>
</div>

<h3>The Contamination Cascade</h3>
<p>Staff should understand how one misplaced item travels backwards through the system:</p>
<ul>
<li>A cytotoxic item in a blue medicine container reclassifies the entire container as cytotoxic — specialist disposal, specialist cost.</li>
<li>A chemical vial in an orange bag means the bag must be reclassified as yellow — incineration cost, and a treatment facility that receives it as orange may reject the load.</li>
<li>A clinical waste item in a black bag is a Duty of Care failure with potential regulatory consequences, not just a cost issue.</li>
</ul>

<h3>Building Stream Awareness Into the Day</h3>
<ul>
<li>Colour-code posters at every waste station, updated whenever your streams change</li>
<li>A monthly "mystery item" exercise at team huddles: hold up a real item and ask which bin</li>
<li>Point-of-use labelling: tape a colour swatch on bins in shared or low-traffic areas</li>
<li>Feed recurring misclassifications from your waste audit into targeted training</li>
</ul>'),

  ('The HTM 07-01 Colour-Coding System: Every Stream, Every Container, Every Rule',
   'Your Colour-Code Compliance Toolkit', 15, 3,
'<h2>From Knowledge to Wall Charts</h2>
<p>Knowing the colour code yourself is not enough — the system only works if it is visible at the point of disposal. This lesson converts the module into practical assets you can deploy this week.</p>

<h3>Building Your Quick-Reference Chart</h3>
<p>A good chart is one page, colour-accurate, and item-led. Structure it as a table staff can scan in two seconds:</p>
<table>
<thead>
<tr><th>You Are Throwing Away…</th><th>Use</th><th>Never</th></tr>
</thead>
<tbody>
<tr><td>Used gloves, apron — no infection, no fluids</td><td>Black bag (or per local policy)</td><td>Clinical waste streams</td></tr>
<tr><td>Bloodstained dressing — patient not infectious</td><td>Tiger bag</td><td>Yellow bag (over-treatment)</td></tr>
<tr><td>Dressing from infectious patient</td><td>Orange bag</td><td>Black or tiger bag</td></tr>
<tr><td>Diagnostic specimen, chemical vial</td><td>Yellow bag</td><td>Orange bag</td></tr>
<tr><td>Anything touching a cytotoxic medicine</td><td>Purple</td><td>Every other stream</td></tr>
<tr><td>Expired non-cytotoxic medicines</td><td>Blue container</td><td>Black bag, sink, or drain</td></tr>
<tr><td>Recognisable tissue</td><td>Red-lidded container</td><td>Any bag</td></tr>
<tr><td>Needles, blades, lancets</td><td>Sharps container (by contamination)</td><td>Any bag, ever</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Laminate and Position</h3>
<p>Print charts on wipe-clean stock and fix them <strong>at the waste station</strong>, not in a policy folder. A chart in a folder changes nothing; a chart at the bin changes behaviour the same afternoon.</p>
</div>

<h3>Station Audit Drill</h3>
<p>Walk your setting and check every waste station against this list:</p>
<ol>
<li>Every stream your setting produces has a container present at the point of use</li>
<li>Containers are the correct, unfaded colour and labels are legible</li>
<li>Bags are no more than three-quarters full and within approved weight limits</li>
<li>Sharps containers are on temporary lock between uses, below the fill line</li>
<li>The quick-reference chart is displayed, current, and matches the containers actually present</li>
<li>No loose waste on top of, beside, or under any container</li>
</ol>

<h3>Team Exercise: The Twenty-Item Sort</h3>
<p>Collect twenty real (safe, representative) items from a typical day — wrappers, dressings, gloves, packaging, a vial box, a discharge summary in an envelope. Run a ten-minute team drill:</p>
<ul>
<li>Hold up each item and ask a different team member to call the stream</li>
<li>Ask them to say <strong>why</strong> — the reasoning is the training, not the answer</li>
<li>Log any item two or more people get wrong; that item becomes next month''s poster focus</li>
</ul>

<h3>Review Cycle</h3>
<ul>
<li>Reprint charts whenever you change waste contractor, streams, or container types</li>
<li>Check charts quarterly for fading, peeling, and out-of-date stream names</li>
<li>Feed your waste audit findings into the chart: if an item is repeatedly misclassified, add it as a named row</li>
</ul>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You now hold the full colour map, the four-question decision sequence for difficult items, and the tools to make the code visible at every waste station. Module 4 turns to the highest-risk stream of all — sharps.</p>
</div>'),

  ('Sharps Waste Management: Containers, Colour Codes, and Safe Disposal Protocols',
   'The Sharps Stream: Risk, Containers, and the Rules That Protect You', 20, 1,
'<h2>Why Sharps Sit at the Top of the Risk List</h2>
<p>Sharps are the healthcare waste stream most capable of causing immediate, life-changing harm. A contaminated needlestick can transmit hepatitis B, hepatitis C, or HIV. Every other waste stream is a compliance problem; a mishandled sharp is a potential occupational health emergency. That is why the rules for sharps are specific, mandatory, and enforced through both environmental law and the Health and Safety (Sharp Instruments in Healthcare) Regulations 2013.</p>

<div class="callout callout-danger">
<h3>The Core Risks</h3>
<p>Bloodborne viruses (BBVs) — hepatitis B, hepatitis C, and HIV — are the headline risk from sharps injuries. Prevention is almost entirely behavioural: disposal at the point of use, no recapping, containers within arm''s reach. Every defence is a habit, and every habit is trainable.</p>
</div>

<h3>Sharps Container Colour Codes</h3>
<p>As with bags, the container colour is decided by contamination:</p>
<table>
<thead>
<tr><th>Container</th><th>What Goes In</th><th>Examples</th></tr>
</thead>
<tbody>
<tr><td>Yellow lid</td><td>Sharps contaminated with or containing medicines or chemicals</td><td>Injection needles, syringes with pharmaceutical residue, lancets used with medicines</td></tr>
<tr><td>Orange lid</td><td>Sharps not contaminated with medical products, often with an infection hazard</td><td>Phlebotomy needles, blood sample collection equipment where no medicine contacted the device</td></tr>
<tr><td>Purple lid</td><td>Sharps contaminated with cytotoxic/cytostatic medicines — exclusively</td><td>Needles used to prepare or administer chemotherapy and other cytotoxic drugs</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Deciding Question</h3>
<p>"Has this sharp contacted a medicine or chemical?" Yes → yellow lid. Yes, and it was cytotoxic → purple lid. No, blood or tissue only → orange lid. Blood alone does <strong>not</strong> make a sharp medicinal — residual medicine does.</p>
</div>

<h3>Container Standards and Lifecycle</h3>
<ul>
<li>Containers must meet approved puncture-resistance and closure standards (UN approved, BS EN ISO 23907 family). Small community boxes do not require a handle, but must meet all other requirements.</li>
<li>Every container has a <strong>temporary closure</strong> — it must be engaged whenever the container is not in active use. This is one of the most commonly missed requirements in audits.</li>
<li>Containers are disposed of when the <strong>manufacturer''s fill line</strong> is reached — never later. Overfilled containers are a leading cause of sharps injuries.</li>
<li>Each container must be labelled with its <strong>point of origin</strong> and the <strong>date of assembly and disposal</strong>.</li>
<li>Sealed containers are placed in a secondary container for transport — not in a bag.</li>
</ul>

<h3>The Non-Negotiable Handling Rules</h3>
<ol>
<li><strong>Dispose at the point of use, immediately.</strong> The distance between the sharp leaving the patient and entering the container should be measured in centimetres, not corridors.</li>
<li><strong>Never recap needles</strong> unless a risk assessment has demonstrated it necessary and a safe recapping device is used — the default answer is no.</li>
<li><strong>Never attempt to retrieve anything</strong> from a sharps container. Not a dropped vial cap, not a lost item, ever.</li>
<li><strong>Keep containers on temporary lock</strong> between uses and never store them on the floor.</li>
</ol>

<h3>If an Injury Happens</h3>
<p>Encourage the wound to bleed gently, wash with soap and running water (do not scrub), cover, and seek urgent occupational health or medical advice — some preventive treatment is time-critical. Report and document the injury; the Sharps Regulations 2013 require follow-up. Module 24 covers incident management in full.</p>'),

  ('Sharps Waste Management: Containers, Colour Codes, and Safe Disposal Protocols',
   'Sharps Decision Rules and Worked Scenarios', 15, 2,
'<h2>Classifying the Sharps You Actually Generate</h2>
<p>The container decision follows one question — what has the sharp contacted? — but real clinical days produce awkward cases. Work through these until the reasoning is automatic.</p>

<h3>Worked Examples</h3>
<h4>A needle used to draw up and inject a routine antibiotic</h4>
<p>Medicine contact, non-cytotoxic: <strong>yellow lid</strong>.</p>

<h4>A venepuncture needle used only for a blood sample</h4>
<p>No medicine contacted the device — blood alone is not medicine. If the blood collection system involved no additives passing to the needle: <strong>orange lid</strong>. If your blood tubes contain additives that back-contact the needle, or your policy treats phlebotomy sharps as medicinal, follow local policy — check with your waste contractor if unsure.</p>

<h4>A lancet used for a blood glucose check</h4>
<p>Lancets are sharps regardless of size. If used alongside medicinal products (e.g. insulin administration), medicine contact points to <strong>yellow lid</strong>; a standalone glucose-only lancet with no medicine contact may be orange — follow your local protocol consistently.</p>

<h4>A needle used to prepare a chemotherapy infusion</h4>
<p>Cytotoxic contact: <strong>purple lid</strong> — and everything else in the preparation area that touched the drug joins the purple stream.</p>

<h4>A suture needle, removed with received-contaminated forceps</h4>
<p>If suturing involved anaesthetic medicines, the needle has medicine contact: <strong>yellow lid</strong>.</p>

<div class="callout callout-warning">
<h3>The Scenario Everyone Gets Wrong</h3>
<p>A needle that fell on the floor and was picked up with an ungloved hand, then disposed of: the sharp''s stream classification does not change, but the event itself must be documented and risk assessed — the floor contact is irrelevant to the waste stream, but the handling breach is a training and incident-management matter.</p>
</div>

<h3>Sizing and Placement Decisions</h3>
<table>
<thead>
<tr><th>Setting</th><th>Sensible Container Choice</th><th>Placement Rule</th></tr>
</thead>
<tbody>
<tr><td>Treatment room with regular injections</td><td>Medium container per room</td><td>Wall bracket or stable surface within arm''s reach of the couch</td></tr>
<tr><td>Ward with medicine rounds</td><td>Container at each medicine preparation point</td><td>At the trolley, never carried between bays</td></tr>
<tr><td>Community/domiciliary visits</td><td>Small community box (no handle required)</td><td>Brought to the point of use, transported upright and secured</td></tr>
<tr><td>Theatre or procedure suite</td><td>Larger containers at each scrub/working zone</td><td>Positioned before the procedure starts, never passed hand-to-hand</td></tr>
</tbody>
</table>

<h3>The Five-Second Check Before Every Disposal</h3>
<ol>
<li>Is the aperture unobstructed and the container below the fill line?</li>
<li>Am I within arm''s reach — no walking, no passing?</li>
<li>Did this sharp contact a medicine? (yellow) — cytotoxic? (purple) — neither? (orange)</li>
<li>Am I dropping it in aperture-first, hand clear?</li>
<li>Is the temporary closure re-engaged afterwards?</li>
</ol>

<h3>Training the Reasoning, Not the Answers</h3>
<p>Staff forget lists; they keep reasoning chains. When you train sharps classification, always ask "what did it touch?" before accepting a colour answer. An answer without a reason is a guess that will not survive a new product, a new treatment, or a new colleague.</p>'),

  ('Sharps Waste Management: Containers, Colour Codes, and Safe Disposal Protocols',
   'The Sharps Audit Checklist and Injury Drill', 15, 3,
'<h2>Two Tools: One Prevents, One Prepares</h2>
<p>This lesson gives you a repeatable sharps container audit and a needlestick response drill. Run the audit monthly; run the drill at least twice a year and with every new starter.</p>

<h3>The Monthly Sharps Container Audit</h3>
<p>Walk every area where sharps are used and score each container against this checklist:</p>
<ol>
<li><strong>Colour correct?</strong> Contents match the lid colour — sample-check recent disposals with the team member present</li>
<li><strong>Fill line respected?</strong> Contents at or below the manufacturer''s fill line — no protruding items</li>
<li><strong>Temporary closure engaged?</strong> Between uses, every time</li>
<li><strong>Label complete?</strong> Point of origin, assembly date recorded; disposal date added at closure</li>
<li><strong>Assembly sound?</strong> Lid locked correctly, no cracks or damage, aperture unobstructed</li>
<li><strong>Placement safe?</strong> Stable surface or wall bracket, within arm''s reach of the point of use, never on the floor, never in a walkway</li>
<li><strong>Nothing wedged in the aperture?</strong> No attempt should ever have been made to retrieve anything</li>
<li><strong>Sealed containers stored correctly?</strong> Secure, access-controlled storage pending collection; sealed containers in secondary packaging, not bags</li>
</ol>
<p>Record findings per area, date, and auditor. Any "no" is a corrective action with an owner and a deadline — and a training point if it is behavioural.</p>

<div class="callout callout-info">
<h3>Sampling Technique</h3>
<p>Do not open containers to inspect contents. Assess colour compliance by observing live disposal and by asking staff to classify scenario sharps. If a container lid colour does not match the treatments performed in that room, that is your finding.</p>
</div>

<h3>The Needlestick Response Drill</h3>
<p>Rehearse the sequence aloud with your team until it is reflexive:</p>
<ol>
<li><strong>Encourage bleeding gently</strong> — do not scrub or suck the wound</li>
<li><strong>Wash</strong> with soap under running water</li>
<li><strong>Cover</strong> with a waterproof dressing</li>
<li><strong>Seek urgent advice</strong> — occupational health, or emergency services out of hours; some preventive treatment is time-critical</li>
<li><strong>Report and record</strong> — accident book or incident system, same day</li>
<li><strong>Follow up</strong> per the Sharps Regulations 2013: risk assessment of the exposure, source assessment where applicable, and documented outcome</li>
<li><strong>Learn</strong> — root-cause the handling failure; fix the environment, not just the person</li>
</ol>

<h3>Common Audit Findings and Their Fixes</h3>
<table>
<thead>
<tr><th>Finding</th><th>Usual Root Cause</th><th>Fix</th></tr>
</thead>
<tbody>
<tr><td>Containers past the fill line</td><td>No replacement containers stocked nearby</td><td>Par-stock containers at every station; swap routine in daily checklist</td></tr>
<tr><td>Temporary closure left open</td><td>Habit; container used constantly</td><td>Coaching plus repositioning the container so closure is natural</td></tr>
<tr><td>Missing origin/date labels</td><td>Label not completed at assembly</td><td>Make labelling step 1 of assembly; add to induction checklist</td></tr>
<tr><td>Container on the floor</td><td>No bracket or stand available</td><td>Procure wall brackets or stands before blaming staff</td></tr>
<tr><td>Wrong lid colour in use</td><td>New treatment introduced without waste review</td><td>Add "waste impact" to any new treatment introduction checklist</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>You can now classify every sharp your setting produces, position and manage compliant containers, audit them monthly, and rehearse the injury response. Module 5 moves to the largest stream — infectious waste and the yellow/orange decision.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
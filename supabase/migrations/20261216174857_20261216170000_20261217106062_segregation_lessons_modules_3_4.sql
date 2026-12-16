/*
# Populate lessons for Practical Waste Segregation course, modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
   the "Practical Waste Segregation and Staff Training" course — the decision
   framework module and the sharps safety module — following the established
   lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger). Final lessons end with a 'Module N Complete'
   callout-info.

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
  ('The Decision Framework: How to Make the Right Bin Decision Every Time',
   'The Four Questions: A Decision Framework for Any Item', 20, 1,
'<h2>Decisions, Not Memorisation</h2>
<p>Every waste item requires a decision. No chart can list every item your setting will ever produce — but a framework can handle anything. This module teaches a four-question sequence that staff can apply instinctively at the point of disposal.</p>

<div class="callout callout-info">
<h3>The Framework</h3>
<ol>
<li><strong>Is it a sharp?</strong> If yes, which sharps container — yellow, orange, or purple lid?</li>
<li><strong>Is it contaminated with blood or bodily fluids?</strong> If no, general waste (black bag).</li>
<li><strong>Is the patient confirmed or suspected to have an infection?</strong> If yes, clinical waste (yellow or orange depending on composition). If no, offensive waste (tiger-stripe bag).</li>
<li><strong>Is it contaminated with a medicine or chemical?</strong> If yes, the appropriate medicinal or cytotoxic stream overrides the above.</li>
</ol>
</div>

<h3>Question 1: Is It a Sharp?</h3>
<p>Sharps always come first, because they carry an injury risk independent of everything else. Needles, blades, lancets, cannulas, stylets, and broken ampoules are sharps. They go in a sharps container — never a bag, whatever colour. The lid colour follows what the sharp contacted: medicines or chemicals means yellow; cytotoxic medicines means purple; no medicine contact means orange.</p>

<h3>Question 2: Contaminated With Blood or Bodily Fluids?</h3>
<p>If an item is clean — packaging, wrappers, unused couch roll, clean gloves from the box — it is domestic-type waste and belongs in the black bag. Contamination is what moves waste out of the general stream. This question alone can remove a surprising volume from your clinical waste bills: much of what ends up in yellow bags is actually clean packaging.</p>

<h3>Question 3: Known or Suspected Infection?</h3>
<p>This is the hinge between clinical and offensive waste. Under HTM 07-01, clinical waste is waste from a healthcare activity that contains viable microorganisms or their toxins known or reliably believed to cause disease, contains or is contaminated with a biologically active pharmaceutical agent, or is a sharp or body fluid contaminated with a dangerous substance. Offensive waste is waste that is not clinical waste, contains body fluids, secretions, or excretions, and falls within specific List of Waste codes — it is capable of causing offence, but presents no infection risk.</p>

<h3>Question 4: Medicine or Chemical Contamination?</h3>
<p>Medicinal contamination overrides the infection question: waste containing or contaminated with a biologically active pharmaceutical agent is clinical waste requiring incineration, regardless of infection status. Cytotoxic medicines (like botulinum toxin) take the purple stream. Chemical contamination (reagents, fixatives, solvents) similarly forces the incineration route.</p>

<div class="callout callout-warning">
<h3>The Order Matters</h3>
<p>Ask the questions in order and stop at the first decisive answer. Starting with "is it contaminated?" leads staff to over-classify; starting with "is the patient infected?" without checking for medicines misses pharmaceutical waste. The sequence is the training.</p>
</div>

<h3>The 7kg Rule for Offensive Waste</h3>
<p>One special case belongs in this module. Soft waste from body-piercing or tattooing practice — swabs, small dressings, cotton wool contaminated with body fluids — is classed as offensive/hygiene waste where generated in quantities of 7kg or more. Only where such waste is generated in small quantities (less than 7kg in one bag in any collection period) may it be disposed of in the black-bag (general waste) stream. The rule exists because waste contaminated with non-infectious body fluids is capable of causing offence even though it presents no infection risk. Weigh one typical bag from your setting if you are unsure which side of the threshold you fall on — and check with your waste contractor, as local arrangements vary.</p>

<h3>Practical Exercise: Twenty Common Items</h3>
<p>Work through this list aloud with your team, applying the four questions in order:</p>
<ol>
<li>A used needle that drew up local anaesthetic (dental)</li>
<li>An acupuncture needle, no medicines used</li>
<li>A bloodied gauze from a patient with no known infection</li>
<li>The same gauze, patient has a suspected wound infection</li>
<li>A clean glove dropped on the floor while opening the box</li>
<li>A glove worn during a wound dressing, patient has no infection</li>
<li>An incontinence pad from a resident with no infection</li>
<li>An incontinence pad from a resident with Clostridioides difficile</li>
<li>A needle wrapper, empty</li>
<li>Couch roll torn off but unused</li>
<li>A Botox injection needle</li>
<li>A syringe with residual dermal filler</li>
<li>An amalgam capsule after a filling</li>
<li>A blood glucose lancet</li>
<li>A wipe used to clean a tattoo workstation, ink and trace blood</li>
<li>An empty medicine blister pack</li>
<li>A suction cannula from dental treatment, bloodied</li>
<li>A nappy from the care home nursery unit, no infection</li>
<li>A dressing from a venous leg ulcer, patient has no infection</li>
<li>Cotton wool with blood from ear piercing, under 7kg per bag</li>
</ol>
<p>We will confirm the answers in the next lesson.</p>'),

  ('The Decision Framework: How to Make the Right Bin Decision Every Time',
   'Clinical vs Offensive: Answers and Worked Examples', 15, 2,
'<h2>Confirming the Twenty</h2>
<p>Here are the correct decisions for the twenty items from the previous lesson, with the reasoning. Use this as a discussion sheet in your own training sessions — disagreement is where the learning happens.</p>

<table>
<thead>
<tr><th>Item</th><th>Correct Decision</th><th>Reasoning</th></tr>
</thead>
<tbody>
<tr><td>1. Needle that drew up local anaesthetic</td><td>Yellow-lidded sharps container</td><td>Sharp with medicinal contact</td></tr>
<tr><td>2. Acupuncture needle, no medicines</td><td>Orange-lidded sharps container</td><td>Sharp, no medicinal contact</td></tr>
<tr><td>3. Bloodied gauze, no known infection</td><td>Tiger-stripe bag</td><td>Contaminated but not infectious — offensive</td></tr>
<tr><td>4. Same gauze, suspected wound infection</td><td>Orange bag (no medicines/chemicals)</td><td>Infectious soft waste</td></tr>
<tr><td>5. Clean glove from the box</td><td>Black bag</td><td>No contamination</td></tr>
<tr><td>6. Glove worn during non-infectious dressing</td><td>Tiger-stripe bag</td><td>Contaminated, not infectious</td></tr>
<tr><td>7. Incontinence pad, resident no infection</td><td>Tiger-stripe bag</td><td>Classic offensive/hygiene waste</td></tr>
<tr><td>8. Incontinence pad, resident with C. difficile</td><td>Clinical waste — yellow or orange per composition</td><td>Known infectious organism</td></tr>
<tr><td>9. Empty needle wrapper</td><td>Black bag</td><td>Clean packaging</td></tr>
<tr><td>10. Unused couch roll</td><td>Black bag</td><td>No contamination</td></tr>
<tr><td>11. Botox needle</td><td>Purple-lidded sharps container</td><td>Cytotoxic medicine contact</td></tr>
<tr><td>12. Syringe with residual filler</td><td>Sharps container, yellow-lidded</td><td>Medicinal contamination</td></tr>
<tr><td>13. Amalgam capsule</td><td>Amalgam separator container — specialist route</td><td>Mercury waste, never a clinical waste bag (Module 9)</td></tr>
<tr><td>14. Blood glucose lancet</td><td>Sharps container, yellow-lidded</td><td>Sharp with medicinal (insulin/blood) contact context — follow your contractor guidance</td></tr>
<tr><td>15. Tattoo wipe, ink and trace blood</td><td>Clinical waste or offensive per infection status and quantity</td><td>Apply questions 2–4; under 7kg soft piercing/tattoo waste may go black bag</td></tr>
<tr><td>16. Empty medicine blister pack</td><td>Black bag in most settings</td><td>No medicine residue; some contractors prefer other routes — check locally</td></tr>
<tr><td>17. Bloodied dental suction cannula</td><td>Clinical waste per infection status</td><td>Contaminated soft waste</td></tr>
<tr><td>18. Nappy, no infection</td><td>Tiger-stripe bag (or approved hygiene route)</td><td>Offensive/hygiene waste</td></tr>
<tr><td>19. Leg ulcer dressing, no infection</td><td>Tiger-stripe bag</td><td>Contaminated, not infectious</td></tr>
<tr><td>20. Bloodied cotton wool from piercing, under 7kg</td><td>Black bag permitted</td><td>7kg rule for tattoo/piercing soft waste</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Judgement Calls Are Normal</h3>
<p>A few of these depend on local policy and contractor arrangements — items 14, 15, 16, and 17 vary between settings. That is expected. The framework gets staff to the right neighbourhood; your written policy and waste contractor confirm the final call. "Check with your waste contractor" is always the correct answer for genuinely uncertain items — never guess into a bag you cannot un-mix.</p>
</div>

<h3>The Contamination Rule</h3>
<p>One principle governs everything above: <strong>one wrong item can reclassify a whole bag</strong>. A single glove with medicinal residue in a tiger bag, or one clean wrapper in a yellow bag, contaminates the stream. When contamination is discovered, do not rummage — seal the bag and re-classify the whole bag upward, following your contractor''s instructions.</p>

<h3>Training With the Framework</h3>
<ul>
<li>Run the twenty-item drill monthly in team meetings — three minutes, real answers</li>
<li>When someone makes a wrong call, walk the four questions aloud rather than just correcting the bin</li>
<li>Add new items to the drill whenever a new treatment or product is introduced</li>
</ul>'),

  ('The Decision Framework: How to Make the Right Bin Decision Every Time',
   'Setting the Framework Loose: Drills and Your Own Decision Tree', 15, 3,
'<h2>From Framework to Habit</h2>
<p>A framework nobody uses is worth nothing. This lesson turns the four questions into installed habits: a posted decision tree, scenario drills, and a practical exercise you can run this week.</p>

<h3>Build and Post Your Decision Tree</h3>
<p>Draw your own one-page decision tree from the four questions, tailored to your setting''s actual bins. For a care home it reads: sharp? → sharps container (yellow lid for lancets and needles). Clean? → black bag. Infection? → clinical waste. Otherwise → tiger-stripe. For a beauty clinic: sharp? → yellow or purple lid. Medicine or chemical residue? → yellow bag. Infection or heavy blood contamination? → clinical waste. Otherwise → tiger-stripe. Post it at eye level at every waste station — the chart, not the policy folder, is what staff read at the moment of decision.</p>

<div class="callout callout-info">
<h3>The Card Trick</h3>
<p>Laminate a pocket-sized card with the four questions for every member of staff. New and agency staff especially — the card does the training when you are not there.</p>
</div>

<h3>Scenario Drills</h3>
<p>Run these as spoken drills in team meetings. Read the scenario, ask for the decision, ask which question decided it.</p>
<table>
<thead>
<tr><th>Scenario</th><th>Decision</th><th>Deciding Question</th></tr>
</thead>
<tbody>
<tr><td>Care home: carer changes a resident''s stoma bag, resident well, no infection</td><td>Tiger-stripe bag</td><td>Q3 — no infection</td></tr>
<tr><td>Dental surgery: new receptionist tidies a surgery and sweeps used gloves into the general bin</td><td>Re-classify bag upward; coach the receptionist</td><td>Q2 — they were contaminated</td></tr>
<tr><td>Beauty clinic: cotton pad with blood and lidocaine residue after a filler treatment</td><td>Yellow bag</td><td>Q4 — medicine contact</td></tr>
<tr><td>GP surgery: flu vaccine needles at the end of a clinic</td><td>Yellow-lidded sharps container</td><td>Q1 + Q4 — sharp with medicine contact</td></tr>
<tr><td>Acupuncture clinic: swab with a spot of blood, patient healthy, practitioner alone</td><td>Tiger-stripe if 7kg+ accumulated, otherwise black bag permitted</td><td>Q3 + the 7kg rule</td></tr>
<tr><td>Care home: resident with confirmed flu, used tissues from their room</td><td>Clinical waste (orange, no medicines involved)</td><td>Q3 — known infection</td></tr>
</tbody>
</table>

<h3>The Practical Exercise: Audit One Bag</h3>
<p>This week, in a safe and controlled way, review one bag from each stream before collection:</p>
<ol>
<li>Pick one recently closed bag (never rummage in sharps containers — bag checks only, with gloves)</li>
<li>Log everything you can identify and whether it belongs in that stream</li>
<li>Count contamination events: items that do not belong</li>
<li>Trace each contaminant to a behaviour: which question did the person skip?</li>
<li>Feed the findings into your next 15-minute training session (Module 6)</li>
</ol>

<h3>Your Framework Checklist</h3>
<ol>
<li>Decision tree posted at every waste station, tailored to your bins</li>
<li>Pocket cards issued to all staff, including agency and new starters</li>
<li>Monthly scenario drill in the team meeting</li>
<li>The twenty-item exercise completed with your team</li>
<li>One-bag audit completed and findings documented</li>
<li>Uncertain items routed to "check with your waste contractor" — never guessed</li>
</ol>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You and your team can now make the right bin decision for any item using four ordered questions. Module 4 tackles the highest-risk stream of all: sharps.</p>
</div>'),

  ('Sharps Safety and Disposal: Containers, Handling, and Needlestick Protocols',
   'Sharps Container Standards: Colour, Closure, Fill Line, Labelling', 20, 1,
'<h2>The Highest-Risk Stream</h2>
<p>Sharps are the highest-risk waste stream in any healthcare setting. They carry the risk of needlestick injury and bloodborne virus transmission — hepatitis B, hepatitis C, and HIV. The regulations governing their disposal are specific, mandatory, and non-negotiable, and they apply in every sector covered by this course: care homes, dental practices, beauty clinics, acupuncture clinics, tattoo studios, podiatry practices, and veterinary settings alike.</p>

<h3>Container Lid Colours — Recapped</h3>
<table>
<thead>
<tr><th>Lid Colour</th><th>Stream</th><th>Examples Across Sectors</th></tr>
</thead>
<tbody>
<tr><td>Yellow-lidded</td><td>Sharps contaminated with or containing medicines or chemicals</td><td>Dental anaesthetic needles, insulin pen needles, glucose lancets, filler needles, vaccine needles</td></tr>
<tr><td>Orange-lidded</td><td>Sharps not contaminated with medical products, often with an infection hazard</td><td>Acupuncture needles, tattoo and piercing needles, podiatry scalpel blades, phlebotomy needles with no medicine contact</td></tr>
<tr><td>Purple-lidded</td><td>Cytotoxic/cytostatic medicines only</td><td>Botulinum toxin needles and draw-up needles</td></tr>
</tbody>
</table>

<h3>What a Compliant Container Must Have</h3>
<ul>
<li>A <strong>handle</strong> for carrying (small community-use boxes are the exception)</li>
<li>A <strong>temporary closure mechanism</strong> — engaged whenever the box is not in active use, so items cannot fall out or be reached in</li>
<li>A <strong>fill line</strong> — the container must be disposed of when the manufacturer''s fill line is reached, typically around three-quarters full</li>
<li><strong>Labelling</strong> with the point of origin and the date of assembly and disposal</li>
<li>Compliance with the relevant British Standard for sharps containers — your supplier confirms this; check with your waste contractor when sourcing containers</li>
</ul>

<div class="callout callout-info">
<h3>The Temporary Closure Habit</h3>
<p>Temporary closure is the most skipped requirement in every audit we see. The container sits open "because we are using it". The rule: between patients, between tasks, and at every handover, the temporary closure is engaged. Open only for the seconds it takes to dispose of the sharp.</p>
</div>

<h3>Fill-Line Management</h3>
<p>Overfilled containers are a leading cause of sharps injuries: items protrude through the aperture, and closing the lid forces needles out. Train three rules:</p>
<ol>
<li><strong>Never</strong> push contents down or retrieve anything from a container</li>
<li>Close and label the container the moment the fill line is reached — do not "finish the appointment first"</li>
<li>Check fill lines at the start and end of every shift in shared rooms — assign the check to a named role (Module 5)</li>
</ol>

<h3>Where Containers Come From</h3>
<p>Your waste contractor typically supplies containers as part of the service and collects them on schedule. When setting up a new room or a new practice, ask your contractor: which lid colours you need, which sizes suit your volume, and how sealed containers should be stored between collections. Storage must be secure and away from public access — a locked cupboard or a dedicated, lockable waste store.</p>

<h3>Quick Self-Check</h3>
<ol>
<li>Which lid colour for a podiatry scalpel blade, and why?</li>
<li>What are the four things every compliant container must have or display?</li>
<li>When is the temporary closure engaged?</li>
<li>What must you never do with an overfilled container?</li>
</ol>'),

  ('Sharps Safety and Disposal: Containers, Handling, and Needlestick Protocols',
   'Safe Handling: Point of Use, No Recapping, No Retrieval', 15, 2,
'<h2>Four Handling Rules That Prevent Injuries</h2>
<p>Almost every preventable sharps injury traces back to one of four behaviours. The training message for each is short, absolute, and repeatable.</p>

<h3>Rule 1: Dispose Immediately at the Point of Use</h3>
<p>The sharp goes from the patient or task directly into the container, where the task happened. No walking across the room with a used needle, no setting it down "for a second", no leaving it on the trolley for later. This requires containers to be positioned within arm''s reach — which is a waste station design question, covered fully in Module 5.</p>

<h3>Rule 2: Never Recap Without a Safe Device</h3>
<p>Recapping is the classic injury moment: the hand holding the cap meets the needle it cannot see. Recapping is prohibited unless a risk assessment has demonstrated it necessary and a safe recapping device is used. In virtually every setting in this course, there is no legitimate reason to recap — the container is within reach, and the needle goes straight in.</p>

<div class="callout callout-danger">
<h3>The Injury Moment</h3>
<p>The highest-risk recapping scenario is a two-handed recap of a needle used on a patient. If you train only one behaviour this month, train this: the needle goes from the patient directly into the container, cap never touched.</p>
</div>

<h3>Rule 3: Keep Containers on Temporary Lock Between Uses</h3>
<p>Between uses, the temporary closure is engaged. This prevents reached-in accidents, stops items falling out if the container is knocked, and protects children and confused patients in care home and community settings.</p>

<h3>Rule 4: Never Retrieve Items</h3>
<p>If the wrong item goes in — a wrapper, a glove, an unsharps item — it stays in. Retrieval is how fingers meet needles that are out of sight. The cost of one wasted container is trivial next to one needlestick injury with its bloodborne virus testing, counselling, and RIDDOR implications.</p>

<h3>Sector Worked Examples</h3>
<table>
<thead>
<tr><th>Setting</th><th>Risky Behaviour Seen in Practice</th><th>The Fix</th></tr>
</thead>
<tbody>
<tr><td>Care home</td><td>Glucose lancets carried from the resident''s room to the treatment room bin</td><td>Portable container brought to the point of care, or a wall-mounted container in every room where testing happens</td></tr>
<tr><td>Dental practice</td><td>Local anaesthetic needle recapped before carrying to the bin mounted behind the chair</td><td>Move the container to arm''s reach; needle goes straight in, no recap</td></tr>
<tr><td>Beauty clinic</td><td>Microneedling cartridge left on the tray until the client leaves</td><td>Dispose immediately after treatment, container on the trolley</td></tr>
<tr><td>Acupuncture clinic</td><td>Needles collected on a tray after a multi-needle treatment, carried together</td><td>Remove and dispose in sequence as part of the treatment close-down, at the couch side</td></tr>
<tr><td>Tattoo studio</td><td>Piercing needles placed on the workstation while the client is still present</td><td>Immediate disposal into the orange-lidded container at the workstation</td></tr>
</tbody>
</table>

<h3>Handling Drills for Your Team</h3>
<ol>
<li>Walk each staff member through their own disposal sequence and watch for recapping or carrying</li>
<li>Ask: "where is your nearest container when you use a sharp?" — if the answer is not arm''s reach, fix the station</li>
<li>Role-play a dropped needle: do not catch it with your hand — use tongs or a dustpan and brush, dispose in the container</li>
<li>Role-play a knocked-over container: temporary closure engaged, never reach in to steady it</li>
</ol>'),

  ('Sharps Safety and Disposal: Containers, Handling, and Needlestick Protocols',
   'Needlestick Protocol, Sharps Regulations 2013, and Your Audit Checklist', 15, 3,
'<h2>Needlestick Injury Response</h2>
<p>Even with perfect handling, injuries happen. Every member of staff must know the protocol without looking it up. The response sequence:</p>
<ol>
<li><strong>Encourage bleeding</strong> gently — do not scrub or suck the wound</li>
<li><strong>Wash</strong> with soap and running water</li>
<li><strong>Cover</strong> with a waterproof dressing</li>
<li><strong>Seek urgent medical advice</strong> — time-sensitive preventive treatment may be available for hepatitis B and HIV exposure</li>
<li><strong>Report and document</strong> in the accident book, and inform your manager or clinic lead</li>
</ol>

<div class="callout callout-danger">
<h3>Time Matters</h3>
<p>Post-exposure prophylaxis for HIV is most effective within hours. Nobody "waits to see if it settles down". The protocol includes seeking urgent medical advice the same day — occupational health, A&E, or your occupational health provider.</p>
</div>

<h3>The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013</h3>
<p>The Sharps Regulations 2013 place specific duties on employers in healthcare — including the private and voluntary sectors:</p>
<ul>
<li>Provide sharps containers that are <strong>close to the point of use</strong></li>
<li>Prohibit recapping unless a risk assessment demonstrates necessity and a safe device is used</li>
<li>Place <strong>warning signs</strong> on containers</li>
<li>Provide <strong>training</strong> on safe use and disposal</li>
<li><strong>Document</strong> injuries and provide follow-up, including risk assessment and access to medical advice</li>
<li>Report qualifying injuries under <strong>RIDDOR 2013</strong></li>
</ul>
<p>Not every sharps injury is RIDDOR-reportable — reporting depends on the circumstances and outcome, and RIDDOR thresholds apply (for example, a specified injury to a worker, or exposure to a bloodborne virus where the injury was caused by a member of the public). Assess each incident against the current HSE guidance; if unsure, check with your waste contractor or safety adviser, and document the assessment either way.</p>

<h3>Documentation and Follow-Up</h3>
<ul>
<li>Accident book entry the same day: what, when, where, which sharp, which patient/task</li>
<li>Risk assessment of the exposure: type of sharp, task, patient infection status where known</li>
<li>Follow-up arrangements and records of any medical advice given</li>
<li>A review of why the injury happened and what would prevent a repeat — feeding into training</li>
</ul>

<h3>Your Sharps Container Audit Checklist</h3>
<p>Run this monthly in every area where sharps are used:</p>
<table>
<thead>
<tr><th>Check</th><th>Pass Standard</th></tr>
</thead>
<tbody>
<tr><td>Lid colour matches the sharps used in that area</td><td>Yellow/orange/purple present as required, nothing else in use</td></tr>
<tr><td>Container within arm''s reach of point of use</td><td>No carrying of sharps to distant bins</td></tr>
<tr><td>Temporary closure engaged between uses</td><td>Closed whenever not actively in use</td></tr>
<tr><td>Fill level</td><td>No container above the fill line</td></tr>
<tr><td>Labelling</td><td>Point of origin and assembly date present and legible</td></tr>
<tr><td>Positioning</td><td>Stable, wall-mounted or on a firm surface, never on the floor</td></tr>
<tr><td>No non-sharps items visible</td><td>No wrappers, gloves, or bags inside</td></tr>
<tr><td>Storage of sealed containers</td><td>Secure, away from public and patient access</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>Your team now knows the container standards, the four handling rules, and the needlestick protocol — and you have a monthly audit checklist to keep it all true. Module 5 turns to the physical layout that makes correct behaviour the easy behaviour: waste station setup.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'practical-waste-segregation-staff-training'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

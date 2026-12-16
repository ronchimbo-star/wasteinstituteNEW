/*
# Populate lessons for HTM 07-01 Certificate course modules 5-6

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 5 and 6 of the
   "Certificate in Healthcare Waste Management" course, matching the established
   lesson HTML conventions.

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
  ('Infectious Waste: The Yellow and Orange Streams Explained',
   'Infectious Waste: Definition, Streams, and Treatment Routes', 20, 1,
'<h2>The Stream That Defines Your Waste Bill</h2>
<p>Infectious waste is the largest and most consequential waste stream in healthcare. Get it right and the rest of your segregation programme has a foundation; get it wrong and every other stream decision is distorted. Infectious waste splits into two routes — the yellow stream, which must be incinerated, and the orange stream, which may be treated by alternative methods such as chemical or heat-based disinfection before final disposal.</p>

<div class="callout callout-info">
<h3>What Makes Waste "Infectious"?</h3>
<p>Under HTM 07-01 and WM3, waste is infectious when it contains viable microorganisms or their toxins that are known, or reliably believed, to cause disease in humans or other living things. Assessment is based on the source of the waste: the patient''s known or suspected condition, and the properties of the organism involved.</p>
</div>

<h3>The Two Streams Side by Side</h3>
<table>
<thead>
<tr><th>Attribute</th><th>Yellow Stream</th><th>Orange Stream</th></tr>
</thead>
<tbody>
<tr><td>What it holds</td><td>Infectious waste requiring incineration: anatomical waste, diagnostic specimens, reagent or test vials containing chemicals, waste contaminated with cytotoxic/cytostatic medicines</td><td>Infectious waste suitable for alternative treatment: must not contain anatomical waste, chemicals, or medicines</td></tr>
<tr><td>Treatment</td><td>High-temperature incineration</td><td>Chemical or heat-based disinfection, then disposal</td></tr>
<tr><td>Relative cost</td><td>Highest</td><td>Lower than incineration</td></tr>
<tr><td>Relative carbon intensity</td><td>Highest of all healthcare routes</td><td>Moderate</td></tr>
<tr><td>Typical errors into it</td><td>Tiger-bag waste (over-treatment)</td><td>Yellow-only items (under-treatment risk)</td></tr>
</tbody>
</table>

<h3>Why the Distinction Matters Financially</h3>
<p>Incineration is the most expensive route per kilogram. Every kilogram of infectious waste that could safely go orange but is placed in yellow costs your organisation the price difference — multiplied across every collection of the year. Conversely, an orange bag that actually required incineration is a genuine compliance failure: alternative treatment facilities are permitted for specific waste types, and a bag containing chemicals, medicines, or anatomical material is not suitable for their process.</p>

<h3>Where Infectious Waste Actually Comes From</h3>
<ul>
<li><strong>Inpatient and outpatient care:</strong> dressings, swabs, and disposable equipment from patients with known or suspected infections</li>
<li><strong>Laboratories:</strong> diagnostic specimens, cultures, and contaminated consumables — much of this is yellow-stream by composition</li>
<li><strong>Theatres and procedure suites:</strong> infectious soft waste plus streams with their own rules (anatomical, sharps, pharmaceutical)</li>
<li><strong>Community and primary care:</strong> wound care and continence waste from patients managed at home with infectious diagnoses</li>
</ul>

<div class="callout callout-warning">
<h3>The Source Assessment</h3>
<p>Infectious status follows the <strong>patient and the procedure</strong>, not the look of the waste. A dressing from an infected wound is infectious even if it looks clean; a dressing from a clean wound may be offensive rather than infectious even if it looks dramatic. Train staff to assess the source, not the appearance.</p>
</div>

<h3>Streams That Look Similar but Have Their Own Rules</h3>
<p>Two related streams sit near infectious waste but follow different regulations: anatomical waste (Module 9 — red containers, incineration only) and cytotoxic/cytostatic waste (Module 7 — purple, specialist high-temperature incineration). Both, if placed into an infectious bag, reclassify that bag. Part of mastering the yellow/orange decision is knowing which items must <strong>never</strong> enter either bag in the first place.</p>'),

  ('Infectious Waste: The Yellow and Orange Streams Explained',
   'Yellow or Orange: Decision Rules for Everyday Items', 15, 2,
'<h2>The Composition Test</h2>
<p>Once you have established that waste is infectious, one further test decides the bag: <strong>what is it made of, and what has it contacted?</strong></p>
<ul>
<li>Contains or contacted <strong>anatomical material, chemicals (e.g. reagent vials), diagnostic specimens, or cytotoxic/cytostatic medicines</strong> → yellow</li>
<li>Pure infectious soft waste with <strong>no</strong> anatomical material, chemicals, or medicines → orange</li>
</ul>

<h3>Worked Examples</h3>
<h4>A dressing from a patient with a confirmed wound infection</h4>
<p>Infectious. Contains no anatomical material, chemicals, or medicines: <strong>orange bag</strong> — unless local policy or the organism involved dictates incineration. Check your local protocol for specific organisms.</p>

<h4>The same dressing, but from a patient receiving a cytotoxic drug</h4>
<p>Cytotoxic contamination overrides: <strong>yellow bag</strong> (waste contaminated with cytotoxic/cytostatic medicines is listed for the yellow stream), and handling precautions apply.</p>

<h4>Used IV tubing and a saline bag from an infected patient — no medicines added</h4>
<p>Infectious soft waste, no chemical or medicinal content: <strong>orange bag</strong>.</p>

<h4>Full suction tubing from a procedure where medicines were administered</h4>
<p>Medicinal residue makes the item yellow-stream: <strong>yellow bag</strong>.</p>

<h4>Diagnostic specimens and used test vials from the treatment room</h4>
<p>Specimens and reagent or test vials containing chemicals are yellow-stream: <strong>yellow bag</strong> — or the designated specimen container system your lab requires.</p>

<h4>PPE worn while caring for an infectious patient</h4>
<p>Infectious soft waste: <strong>orange bag</strong>, provided no medicines or chemicals are present.</p>

<div class="callout callout-warning">
<h3>The Two Ways to Get It Wrong</h3>
<p><strong>Under-treatment:</strong> yellow-only content (chemicals, medicines, specimens) into orange. The alternative treatment process cannot lawfully process it; the receiving facility may reject the load and investigate. <strong>Over-treatment:</strong> orange-eligible waste into yellow. Not unsafe, but you pay incineration prices and carbon for every kilogram, indefinitely. Both directions are audit findings.</p>
</div>

<h3>A Ward-Level Decision Table</h3>
<table>
<thead>
<tr><th>Item</th><th>Patient Status</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Wound dressing</td><td>No infection</td><td>Tiger (offensive)</td></tr>
<tr><td>Wound dressing</td><td>Confirmed/suspected infection</td><td>Orange</td></tr>
<tr><td>Dressing + topical medicine residue</td><td>Any</td><td>Yellow (medicine contact)</td></tr>
<tr><td>PPE from care episode</td><td>Known/suspected infection</td><td>Orange</td></tr>
<tr><td>PPE from care episode</td><td>No infection</td><td>Tiger</td></tr>
<tr><td>Suction tubing (medicine used)</td><td>Any</td><td>Yellow</td></tr>
<tr><td>Specimen vials</td><td>Any</td><td>Yellow</td></tr>
<tr><td>Empty clean packaging</td><td>Any</td><td>Black</td></tr>
</tbody>
</table>

<h3>Teaching the Rule at Ward Level</h3>
<ul>
<li>Reduce the decision to two questions: <strong>"Is the patient infectious?"</strong> then <strong>"What else has it touched?"</strong></li>
<li>Post the two-question rule at every clinical waste bin</li>
<li>Rehearse it with real items from your own setting — generic examples do not stick</li>
<li>Track the yellow/orange ratio in your waste data; a sudden yellow increase usually signals a training drift, not a real clinical change</li>
</ul>'),

  ('Infectious Waste: The Yellow and Orange Streams Explained',
   'Segregation Drills, Bag Discipline, and the 20:20:60 Contribution', 15, 3,
'<h2>Practical Exercises for the Whole Team</h2>
<p>The yellow/orange decision is a daily, per-item judgement. These drills build it into muscle memory and give you evidence of competence for your audit file.</p>

<h3>Drill 1: The Ten-Item Sort</h3>
<p>Gather ten representative items from your setting (clean, safe stand-ins are fine). For each, team members state: infectious or not, then yellow or orange, then the reasoning. Score the round; any item missed by two or more people goes on the station poster.</p>

<h3>Drill 2: The Contamination Cascade Walkthrough</h3>
<p>Walk the team through a single misplaced item: a specimen vial dropped into an orange bag. Ask them to trace what happens: the bag''s composition no longer suits alternative treatment; the receiving facility''s permit does not cover it; the load may be rejected; the bag must be reclassified at your cost; your Duty of Care documentation now describes a stream that did not exist. One vial, one decision, a chain of consequences.</p>

<h3>Bag Discipline Checklist</h3>
<ol>
<li>Bags used are UN approved for healthcare waste and the correct colour for the stream</li>
<li>Bags are no more than three-quarters full and within approved weight limits</li>
<li>Closed using a ratchet tag or tape with a swan-neck twist — never knotted through the contents</li>
<li>Labelled to identify the point of origin as required by your documentation system</li>
<li>Removed to the designated lockable storage area the same day — no build-up in care areas</li>
<li>Storage area secure, away from public access, acceptable to the collection schedule</li>
</ol>

<div class="callout callout-info">
<h3>The 20:20:60 Connection</h3>
<p>The NHS Clinical Waste Strategy target is 20% or less of healthcare waste to high-temperature incineration, 20% or less to alternative treatment, and 60% or more to energy-from-waste or offensive waste. Every kilogram of genuinely orange-eligible infectious waste correctly placed in the orange stream — instead of yellow — moves your organisation toward that target while cutting cost and carbon. The yellow/orange decision is one of the biggest levers in the whole strategy.</p>
</div>

<h3>Weekly Station Review</h3>
<p>Once a week for a month, have the waste lead photograph each infectious waste station and check:</p>
<ul>
<li>Correct bags present and correctly mounted</li>
<li>No cross-stream waste visible at the top of bags</li>
<li>Posters current and legible</li>
<li>Storage area not over-accumulating between collections</li>
</ul>
<p>Review the four weekly snapshots as a set at the end of the month — drift becomes obvious when you compare week one with week four.</p>

<h3>Documentation Tie-In</h3>
<p>Your consignment notes and transfer notes describe the streams you produce. An organisation that segregates yellow and orange correctly can describe its waste accurately on every document; one that does not will find its paperwork drifting from reality — exactly the discrepancy inspectors look for.</p>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You can now define infectious waste, split it correctly between the yellow and orange streams by composition, and train the decision with drills your team will retain. Module 6 covers the stream that underpins the 20:20:60 target — offensive/hygiene waste and the tiger bag.</p>
</div>'),

  ('Offensive/Hygiene Waste: The Tiger Bag Stream and the 20:20:60 Target',
   'Offensive Waste: Definition, Rules, and the Tiger Bag', 20, 1,
'<h2>The Stream That Pays for Everything Else</h2>
<p>Offensive/hygiene waste is the volume stream in healthcare: nappies, incontinence pads, sanitary waste, and non-infectious items contaminated with blood and other body fluids. It is not clinical waste — it presents no infection risk — but it is capable of causing offence because of its appearance, odour, or wetness. Because it is generated in large volumes and can be disposed of far more cheaply than clinical waste, how well you segregate it determines both your costs and your contribution to the NHS 20:20:60 target.</p>

<div class="callout callout-info">
<h3>The Definition That Matters</h3>
<p>Offensive waste is waste that is <strong>not clinical waste</strong>, contains body fluids, secretions, or excretions, and falls within specific List of Waste codes. It is non-infectious — the distinction from clinical waste is whether the waste poses an infection risk.</p>
</div>

<h3>The Tiger Bag</h3>
<p>In England, offensive/hygiene wastes go into <strong>yellow bags with a black stripe</strong> — universally known as tiger bags. The two-tone design signals "hygiene waste, not clinical": visually similar enough to be respected, distinct enough that a treatment facility can immediately identify the stream.</p>

<h3>What Belongs in the Tiger Bag</h3>
<ul>
<li><strong>Nappies and incontinence pads</strong> from residents or patients not known to have an infection</li>
<li><strong>Sanitary waste</strong> from non-infectious individuals</li>
<li><strong>Non-infectious PPE</strong> — gloves, aprons, wipes used in care that did not involve infectious patients</li>
<li><strong>Couch roll and non-infectious soft waste</strong> contaminated with blood or body fluids</li>
<li><strong>Dressings from clean (non-infected) wounds</strong> — bloodstained but non-infectious</li>
</ul>

<h3>Where It Goes After Collection</h3>
<p>Energy from waste (municipal incineration with energy recovery) or landfill are acceptable disposal methods for carefully segregated offensive hygiene wastes. Both are significantly cheaper than clinical waste incineration and carry lower carbon intensity — which is precisely why the 20:20:60 target counts this stream in its largest bucket.</p>

<h3>The 20:20:60 Target</h3>
<p>The NHS Clinical Waste Strategy sets the segregation target: <strong>20% or less</strong> of healthcare waste to high-temperature incineration, <strong>20% or less</strong> to alternative treatment, and <strong>60% or more</strong> to energy-from-waste or offensive waste. For most organisations, the single biggest action available to move toward that ratio is simple: stop sending non-infectious, fluid-contaminated waste into clinical streams, and put it in tiger bags instead.</p>

<div class="callout callout-warning">
<h3>The Two Classic Failures</h3>
<p><strong>Over-segregation:</strong> nappies and clean-wound dressings going into orange or yellow bags because "it looks clinical". This silently inflates your incineration tonnage for years. <strong>Under-segregation:</strong> genuinely infectious waste hidden in tiger bags to save money. This is a compliance failure with regulatory exposure — and it is detectable, because offensive waste is audited and its composition can be checked.</p>
</div>

<h3>The Source Test, Again</h3>
<p>As with infectious waste, the decision follows the source: is the person known or suspected to have an infection that makes this waste infectious? No → offensive stream (if contaminated with body fluids) or general waste (if clean). Yes → clinical streams. The infection status question, asked consistently, resolves most tiger-bag decisions in seconds.</p>'),

  ('Offensive/Hygiene Waste: The Tiger Bag Stream and the 20:20:60 Target',
   'Decision Rules: Offensive, Infectious, or General?', 15, 2,
'<h2>The Three-Way Split</h2>
<p>Most misclassification in healthcare happens at the boundary between three streams: general (black), offensive (tiger), and infectious (orange/yellow). The decision chain:</p>
<ol>
<li><strong>Is it a sharp, anatomical, cytotoxic, or medicinal?</strong> Not this module — separate streams, never tiger.</li>
<li><strong>Does it pose an infection risk?</strong> (Known or suspected infection in the source patient/procedure, or laboratory-type infectious content.) If yes → infectious streams.</li>
<li><strong>Is it contaminated with body fluids, secretions, or excretions — or offensive in appearance, odour, or wetness?</strong> If yes → tiger bag.</li>
<li><strong>None of the above — clean, dry, uncontaminated?</strong> → black bag (or recycling where your contract provides).</li>
</ol>

<h3>Worked Examples</h3>
<h4>Incontinence pad from a resident with no infection</h4>
<p>Body-fluid contaminated, non-infectious: <strong>tiger bag</strong>.</p>

<h4>Same pad, resident has a confirmed C. difficile-type diarrhoeal infection your policy treats as infectious in waste</h4>
<p>The infection status changes the answer: <strong>clinical waste stream per your IPC policy</strong> — usually orange, check your local guidance for the specific organism.</p>

<h4>A bloodstained dressing from a clean, healing wound</h4>
<p>Non-infectious, fluid-contaminated: <strong>tiger bag</strong>. This is the single highest-volume correction most organisations can make.</p>

<h4>Sanitary bin contents from a staff toilet</h4>
<p>Offensive/hygiene: <strong>tiger bag</strong> (or a dedicated sanitary service, per your contract).</p>

<h4>Used glove from cleaning a trolley with disinfectant — no patient contact, no infection</h4>
<p>Not fluid-contaminated, not offensive in itself: many organisations route this to <strong>general waste</strong>; others prefer tiger. Follow your local policy consistently — the key is that neither answer requires clinical waste.</p>

<h4>Half-empty medicine cup with residue</h4>
<p>Medicinal content: <strong>not tiger</strong> — medicinal waste rules apply (Module 8).</p>

<div class="callout callout-warning">
<h3>The 7kg Consideration</h3>
<p>For some small producers of soft waste contaminated with body fluids (notably in tattooing, piercing, and similar settings), quantities matter: where such waste is generated at <strong>7kg or more in a collection period</strong>, it should be classed as offensive/hygiene waste in tiger bags; below that threshold it may be disposed of in the black-bag general stream. If your setting is a low-volume producer, confirm the applicable rule for your waste types with your waste contractor — the arithmetic differs by sector.</p>
</div>

<h3>Volume Reality Check</h3>
<table>
<thead>
<tr><th>Setting</th><th>Dominant Volume Stream</th><th>Biggest Risk</th></tr>
</thead>
<tbody>
<tr><td>Care home (residential)</td><td>Offensive (pads, nappies)</td><td>Pads going into clinical waste "just in case"</td></tr>
<tr><td>GP surgery</td><td>Offensive (dressings, PPE)</td><td>Everything bloodstained going yellow</td></tr>
<tr><td>Hospital ward</td><td>Offensive + infectious mix</td><td>Infection status not assessed — default to clinical</td></tr>
<tr><td>Community nursing</td><td>Mixed, low volume</td><td>Portable system lacking a tiger option entirely</td></tr>
</tbody>
</table>

<h3>Teaching the Split in Two Minutes</h3>
<p>The compressed version for busy teams: <strong>"Infection? → clinical. Fluids but no infection? → tiger. Clean? → black."</strong> Three lines on a poster; rehearsed monthly; audited quarterly.</p>'),

  ('Offensive/Hygiene Waste: The Tiger Bag Stream and the 20:20:60 Target',
   'The 20:20:60 Compliance Checklist and Tiger Bag Drills', 15, 3,
'<h2>Turning Segregation Into a Measured Programme</h2>
<p>This lesson packages offensive-waste segregation into tools: a compliance checklist, station drills, and a simple measurement routine that shows your 20:20:60 progress over time.</p>

<h3>The 20:20:60 Compliance Checklist</h3>
<ol>
<li><strong>Tiger bag present at every point</strong> where offensive waste is generated — bedrooms, bathrooms, treatment rooms, consultation rooms</li>
<li><strong>Correct bags:</strong> yellow with black stripe, UN approved, no substitutes or faded look-alikes</li>
<li><strong>Infection-status question embedded:</strong> staff can state who decides infectious vs offensive and how (care plan / IPC flag / admission status)</li>
<li><strong>No clinical waste in tiger bags:</strong> spot-check bag contents at changeover</li>
<li><strong>No offensive waste in clinical bags:</strong> the mirror check — this is where the money hides</li>
<li><strong>Bags within weight and fill limits,</strong> swan-neck closure, origin-labelled</li>
<li><strong>Storage and uplift:</strong> lockable area, no build-up, schedule matched to volume</li>
<li><strong>Data captured:</strong> weights per stream available from invoices or collection records</li>
</ol>

<h3>Drill: The Pad Versus the Dressing</h3>
<p>The fastest way to teach the tiger boundary is with the two items staff handle most. Hold up an incontinence pad and a bloodstained dressing from a <em>clean</em> wound. Both are tiger — and both, in untrained organisations, routinely end up in clinical waste. Run this as a ninety-second huddle exercise; repeat monthly until the answer is instant.</p>

<h3>Drill: The Infection-Status Interview</h3>
<p>Ask three staff members: "A resident''s pad — what decides whether it is tiger or clinical?" The correct answer mentions the <strong>resident''s infection status</strong>, not the pad''s contents. If staff answer by describing the waste instead of the source, retrain with the source-first rule.</p>

<div class="callout callout-info">
<h3>Measure the Ratio</h3>
<p>Each quarter, pull the weights per stream from your invoices and calculate your own ratio against 20:20:60. You do not need perfect data to see the trend — a falling incineration percentage quarter on quarter is proof your programme is working, and it is exactly the evidence commissioners and auditors respond to.</p>
</div>

<h3>Building the Station Poster</h3>
<p>One page, three columns, item-led:</p>
<table>
<thead>
<tr><th>TIGER BAG</th><th>CLINICAL (orange/yellow)</th><th>BLACK BAG</th></tr>
</thead>
<tbody>
<tr><td>Nappies, pads, sanitary waste</td><td>Waste from infectious patients</td><td>Clean packaging</td></tr>
<tr><td>Clean-wound bloodstained dressings</td><td>Medicine-contaminated items</td><td>Office paper, clean wrappers</td></tr>
<tr><td>Non-infectious PPE with fluids</td><td>Specimens, chemical vials</td><td>Uncontaminated disposables</td></tr>
</tbody>
</table>

<h3>Feeding Findings Forward</h3>
<ul>
<li>Log every tiger/clinical misclassification from spot-checks with date and area</li>
<li>Map clusters to staffing patterns — recurring issues on certain shifts signal a training gap on that rota, not a "problem ward"</li>
<li>Report the trend (misclassifications per quarter, incineration percentage) to your management meeting — visible numbers sustain the programme</li>
</ul>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can now define offensive waste, operate the tiger bag stream correctly, and measure your progress against 20:20:60. Module 7 moves to the stream with zero tolerance for error — cytotoxic and cytostatic waste.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
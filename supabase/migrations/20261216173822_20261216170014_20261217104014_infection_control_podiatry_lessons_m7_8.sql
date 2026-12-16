/*
# Populate lessons for Infection Control (Podiatry) course modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
   the "Infection Control and Waste Compliance in Podiatry Practice" course,
   matching the established lesson HTML conventions (h2/h3/h4, tables, ul/ol,
   callout-info / callout-warning / callout-danger).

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
  ('Waste Segregation for Podiatry: Colour Coding, Containers, and Classification',
   'The Streams and Their Colours — Infection Control Version', 20, 1,
'<h2>Segregation Is Infection Control</h2>
<p>Correct waste segregation is the foundation of infection control. Every item you dispose of in a podiatry treatment room has a correct bin — and putting it in the wrong bin creates infection risk, compliance failure, and unnecessary cost. This module consolidates the streams from the waste side of this course, tuned to the infection-control perspective.</p>

<h3>The Bag Streams</h3>
<table>
<thead>
<tr><th>Stream</th><th>Colour</th><th>What Goes In</th><th>Why It Matters for IPC</th></tr>
</thead>
<tbody>
<tr><td>Clinical — infectious, no medicine contact</td><td><strong>Orange bag</strong></td><td>Waste from patients known or suspected to have an infection: dressings, swabs, tissue, PPE</td><td>Routes to alternative treatment/incineration — infectious material contained</td></tr>
<tr><td>Clinical — medicinally contaminated</td><td><strong>Yellow bag</strong></td><td>Waste contaminated with medicines/chemicals (not cytotoxic)</td><td>Incineration — pharmaceutical residue neutralised</td></tr>
<tr><td>Offensive</td><td><strong>Tiger bag</strong> (yellow/black stripes)</td><td>Non-infectious waste contaminated with body fluids, from patients not known to have an infection</td><td>Controlled treatment route — protects handlers without incineration costs</td></tr>
<tr><td>Municipal</td><td><strong>Black bag</strong></td><td>Non-contaminated packaging, wrappers, general rubbish</td><td>Ordinary disposal — precision here funds the system</td></tr>
</tbody>
</table>

<h3>The Sharps Streams</h3>
<p>Sharps waste goes in rigid containers — never in any bag:</p>
<ul>
<li><strong>Orange-lidded:</strong> infectious waste not contaminated with medicines — the standard podiatry container for scalpel blades and non-medicinal sharps</li>
<li><strong>Yellow-lidded:</strong> waste contaminated with medicines — anaesthetic needles</li>
<li><strong>Purple-lidded:</strong> cytotoxic/cytostatic waste — rare in podiatry</li>
</ul>

<div class="callout callout-info">
<h3>The Two Questions, Again</h3>
<p>Every item resolves by the same two questions: <strong>Is it contaminated with blood or bodily fluids?</strong> and <strong>Is the patient confirmed or suspected to have an infection?</strong> Both yes → orange. Fluids without infection → tiger. Neither → black. Sharps override everything: rigid container, always.</p>
</div>

<h3>Item-by-Item: The Podiatry Segregation Guide</h3>
<table>
<thead>
<tr><th>Item</th><th>Known/Suspected Infection</th><th>No Infection Known</th></tr>
</thead>
<tbody>
<tr><td>Used dressings, swabs</td><td>Orange bag</td><td>Tiger bag (if fluid-contaminated)</td></tr>
<tr><td>Nail clippings, skin, callus</td><td>Orange bag</td><td>Tiger bag</td></tr>
<tr><td>Gloves, aprons, masks (used)</td><td>Orange bag</td><td>Tiger bag (if fluid-contaminated); black if truly clean</td></tr>
<tr><td>Scalpel blades, needles</td><td>Sharps container (orange lid; yellow if medicinal)</td><td>Sharps container (same rules)</td></tr>
<tr><td>Verruca-contact items</td><td colspan="2">Clinical stream — HPV rule (Module 6)</td></tr>
<tr><td>Non-infectious wastes from patients not known to have infection, when offensive volumes apply</td><td>—</td><td>Tiger bag (per your contractor''s arrangements; check thresholds in your contract)</td></tr>
<tr><td>Clean packaging, wrappers</td><td colspan="2">Black bag</td></tr>
</tbody>
</table>

<h3>Reading the Professional Body Guidance Alongside HTM 07-01</h3>
<p>The Institute of Chiropodists and Podiatrists guidance states: <strong>all infectious human tissue, and all related infectious swabs and dressings, should be placed in yellow waste sacks for safe disposal; all non-infectious waste may be placed in normal household refuse.</strong> In current practice this is read alongside HTM 07-01: infectious bagged waste without medicine contact segregates to the orange stream under HTM 07-01 coding; fluid-contaminated non-infectious waste uses tiger bags; only genuinely uncontaminated items are household/municipal waste. Where guidance streams differ, apply the stricter segregation and confirm your policy in writing with your waste contractor.</p>

<h3>What Segregation Failures Cost Infection Control</h3>
<ul>
<li><strong>Under-segregation</strong> (infected material in tiger/black): infectious material exits your control into lower-treatment routes — handlers exposed, chain broken at exit</li>
<li><strong>Over-segregation</strong> (everything orange): expensive, emissions-heavy, and it signals untrained staff to inspectors — and blunts the signal of genuinely orange bags</li>
<li><strong>Sharps in bags:</strong> the worst failure — injury risk plus stream contamination</li>
</ul>'),

  ('Waste Segregation for Podiatry: Colour Coding, Containers, and Classification',
   'Running the Segregation System Day to Day', 15, 2,
'<h2>From Charts to Habit</h2>
<p>Segregation succeeds when it is embedded in the workflow — the same station design and sequences from earlier modules, now seen from the infection control side.</p>

<h3>Station Requirements</h3>
<ul>
<li>Every treatment area: sharps container(s) at point of use (orange lid; yellow where anaesthetic is used), tiger-bag pedal bin, orange-bag provision, black-bag bin away from the couch</li>
<li>Colour-code chart and decision tree displayed at the station</li>
<li>Pedal operation — hands never touch lids</li>
</ul>

<h3>Session-Level Segregation Discipline</h3>
<ol>
<li><strong>Check the notes flag first:</strong> infection status for today''s patients decides orange vs tiger before the first item is discarded</li>
<li><strong>One patient, one bag decision:</strong> items are classified by the encounter, never swept across sessions</li>
<li><strong>Sharps at point of use,</strong> every time — the container overrides bag logic entirely</li>
<li><strong>Seal at three-quarters,</strong> label with address and date, move to secure storage at session end</li>
</ol>

<h3>Worked Session: Mixed Clinic Morning</h3>
<p>Three patients: routine nail care (no infection), verruca treatment, infected ulcer dressing.</p>
<table>
<thead>
<tr><th>Patient</th><th>Items</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Routine nails</td><td>Clippings, pad, gloves, file</td><td>Tiger bag</td></tr>
<tr><td>Routine nails</td><td>Blade</td><td>Sharps container — orange lid</td></tr>
<tr><td>Verruca</td><td>Burr, file, debris, pad, PPE, couch paper</td><td>Clinical — orange bag (HPV rule)</td></tr>
<tr><td>Verruca</td><td>Burr (sharp)</td><td>Sharps container — orange lid</td></tr>
<tr><td>Infected ulcer</td><td>Dressings, swabs, PPE, tissue</td><td>Clinical — orange bag</td></tr>
<tr><td>Infected ulcer</td><td>Blade</td><td>Sharps container — orange lid</td></tr>
<tr><td>All three</td><td>Clean wrappers, packaging</td><td>Black bag</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Consolidation Trap</h3>
<p>The morning''s three patients generated three different waste profiles. Sweeping the room''s bins into one bag at lunchtime destroys all three classifications. Bag-by-encounter, seal as you go, and the afternoon''s inspector finds a system — not a mixed bag.</p>
</div>

<h3>The Waste Audit Checklist</h3>
<p>Monthly, from the infection control desk:</p>
<ol>
<li>Bag tops at changeover: any clean packaging in orange? Any fluid-contaminated or infected items in black?</li>
<li>Notes flags vs bags used: do infected patients'' sessions consistently produce orange?</li>
<li>Sharps containers: lid colours right for the room''s procedures? Fill lines respected?</li>
<li>No sharps anywhere except containers — checked in every room</li>
<li>Verruca sessions: clinical stream confirmed for all HPV-contact items</li>
<li>Staff spot-check: three items, three staff, correct answers</li>
</ol>

<h3>Cost as an IPC Signal</h3>
<p>Your waste invoice is an infection control telemetry. Rising clinical volumes with unchanged patient mix signals over-segregation (training gap); static offensive volumes with rising infected-patient counts signals under-segregation (dangerous). Read the invoice quarterly alongside your audit.</p>'),

  ('Waste Segregation for Podiatry: Colour Coding, Containers, and Classification',
   'The Segregation Quick-Reference and Competence Sign-Off', 15, 3,
'<h2>The Wall Chart, Finalised</h2>
<p>This lesson produces the quick-reference guide for your wall and the sign-off standard for your team.</p>

<h3>The Quick-Reference Guide</h3>
<p>Print, laminate, display at every station:</p>
<ol>
<li><strong>Is it a sharp?</strong> → Sharps container. Orange lid unless it contacted a medicine (yellow lid; purple for cytotoxic — rare).</li>
<li><strong>Did it contact a verruca or HPV material?</strong> → Clinical stream (orange bag for bagged items).</li>
<li><strong>Fluids or blood on it?</strong> No → black bag. Yes → next question.</li>
<li><strong>Infection confirmed or suspected?</strong> Yes → orange bag. No → tiger bag.</li>
<li><strong>Medicine contact?</strong> → Yellow stream (or blue lid for waste medicines).</li>
<li><strong>Still unsure?</strong> → Clinical stream, photograph the item, confirm with the contractor in writing.</li>
</ol>

<h3>The Waste Audit Checklist (Station Version)</h3>
<table>
<thead>
<tr><th>Check</th><th>Frequency</th><th>Pass Standard</th></tr>
</thead>
<tbody>
<tr><td>Charts displayed and legible</td><td>Daily</td><td>All four charts present (colour, decision tree, PPE, station checklist)</td></tr>
<tr><td>Bins correctly positioned and lined</td><td>Daily</td><td>Tiger nearest couch, black away, orange available</td></tr>
<tr><td>Sharps containers in spec</td><td>Daily</td><td>Right lids, dated, below fill line, temporary closure engaged</td></tr>
<tr><td>Bag streams correct at changeover</td><td>Weekly sample</td><td>No cross-contamination of streams</td></tr>
<tr><td>Notes flags used for stream decisions</td><td>Weekly sample</td><td>Flag status matches bag colour used</td></tr>
</tbody>
</table>

<h3>Team Sign-Off Standard</h3>
<p>Every staff member is signed off when they can, <strong>observed and without notes</strong>:</p>
<ol>
<li>Recite the six-step quick-reference in order</li>
<li>Sort fifteen real items into the correct streams — zero errors</li>
<li>Explain the HPV rule and the professional-body guidance in their own words</li>
<li>Demonstrate bag sealing and labelling</li>
<li>State the escalation route for unsure items</li>
</ol>

<div class="callout callout-info">
<h3>Refreshers</h3>
<p>Sign-off repeats annually, after incidents, after stream or contract changes, and whenever a new product enters the clinic whose waste profile is new. The wall chart carries the daily load; the sign-off verifies the human layer.</p>
</div>

<h3>Your Module Competence Check</h3>
<ol>
<li>Classify the mixed-session table from memory.</li>
<li>State how professional body guidance and HTM 07-01 are reconciled.</li>
<li>Show your laminated quick-reference at each station.</li>
<li>Name your contractor''s rule for offensive waste thresholds.</li>
</ol>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>Segregation is now an installed system: streams, colours, stations, charts, audits, and signed-off staff. Module 8 completes the personal layer — PPE and hand hygiene.</p>
</div>'),

  ('Personal Protective Equipment and Hand Hygiene: The First Line of Defence',
   'Hand Hygiene: The Single Most Effective Measure', 20, 1,
'<h2>Why Hands Come First</h2>
<p>Hand hygiene is the single most effective measure in reducing cross-contamination. Every glove, every instrument, every couch — all of it passes through your hands. Hand hygiene is also the measure most often abbreviated under pressure, which is why it needs a trained, drilled sequence rather than good intentions.</p>

<h3>The Five Moments (Applied to Podiatry)</h3>
<p>Clean hands:</p>
<ol>
<li><strong>Before patient contact</strong> — before touching any patient or their immediate environment</li>
<li><strong>Before a clean/aseptic procedure</strong> — before donning sterile gloves, before wound care</li>
<li><strong>After body fluid exposure risk</strong> — after any contact with fluids, after glove removal</li>
<li><strong>After patient contact</strong> — before touching the next surface or note</li>
<li><strong>After contact with the patient''s surroundings</strong> — the couch, trolley, equipment</li>
</ol>
<p>Plus: <strong>after handling waste</strong> and <strong>after cleaning the treatment area</strong> — the two moments this course adds emphasis to.</p>

<h3>Technique: Both Methods, Both Jobs</h3>
<table>
<thead>
<tr><th>Method</th><th>When</th><th>Discipline</th></tr>
</thead>
<tbody>
<tr><td>Soap and water</td><td>When hands are visibly soiled; after fluid contact; after glove removal following fluid work</td><td>Full sequence — all surfaces of hands and wrists, wrists included; dry with disposable towels</td></tr>
<tr><td>Alcohol hand rub</td><td>Between all other patient contacts and moments</td><td>Cover all surfaces; hands must be dry before touching anything; not effective on soiled hands or against some organisms</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Gloves Are Not Hand Hygiene</h3>
<p>Gloves leak; hands contaminate glove interiors during donning; microorganisms transfer during removal. Hand hygiene happens <strong>before and after using PPE</strong> — the glove is an addition to hygiene, never a substitute.</p>
</div>

<h3>The Full Sequence With PPE</h3>
<ol>
<li>Hand hygiene</li>
<li>Apron on, then mask if needed, then gloves</li>
<li>Treatment (change torn/soiled gloves immediately, hand hygiene between)</li>
<li>Gloves off into the correct stream, hand hygiene</li>
<li>Apron off into the correct stream, hand hygiene</li>
<li>Mask off by ties, hand hygiene</li>
</ol>

<h3>Station Setup for Hygiene Success</h3>
<ul>
<li>Hand rub at every station entry and couch side</li>
<li>Sink with soap <strong>and disposable towels</strong> — never shared cloth towels</li>
<li>Bare below the elbows for clinical work; jewellery and nails per your policy</li>
<li>Skin care: emollient available — damaged skin colonises and sheds organisms</li>
</ul>

<h3>Practical Exercise</h3>
<p>Have a colleague observe one full morning of your hand hygiene against the five moments plus the two waste moments. Count adherence — the number is usually humbling, and the gap it reveals is the module''s purpose.</p>'),

  ('Personal Protective Equipment and Hand Hygiene: The First Line of Defence',
   'PPE: Selection, Donning, Doffing, and Waste', 15, 2,
'<h2>PPE Protects Both Directions</h2>
<p>PPE protects you, your patients, and everyone downstream of your waste. Selection follows risk; disposal follows the two-question classification.</p>

<h3>When Gloves Are Required</h3>
<p>Wear gloves:</p>
<ul>
<li>When the patient is bleeding or bleeding is anticipated</li>
<li>When blood or body fluid spillage must be cleaned up</li>
<li>When the patient has open lesions or a known contagious disease</li>
<li>When handling blood-soiled items or surfaces exposed to them</li>
</ul>

<h3>Other PPE</h3>
<ul>
<li><strong>Apron for all patient contact</strong> — the uniform is a fomite; the apron is its shield</li>
<li><strong>Mask if splashing is anticipated</strong> — drilling, irrigation, heavy debridement</li>
<li><strong>Eye protection</strong> for splash-generating procedures</li>
</ul>

<h3>The Waste Classification of PPE</h3>
<p>Gloves and aprons worn during podiatry procedures follow the standard two questions:</p>
<table>
<thead>
<tr><th>Condition</th><th>Bin</th></tr>
</thead>
<tbody>
<tr><td>Contaminated with blood/bodily fluids from patients <strong>known to have an infection</strong></td><td>Clinical waste — orange bag</td></tr>
<tr><td>Contaminated with bodily fluids from patients <strong>not known to have an infection</strong></td><td>Offensive waste — tiger bag</td></tr>
<tr><td>Not contaminated with fluids at all</td><td>General waste — black bag (used-but-clean PPE is rare in clinical encounters; tiger is the safe default between tiger and black)</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Doffing Route</h3>
<p>PPE removal is a contamination event managed: gloves peeled inside-out into the bin in one motion; apron rolled away from the body; mask removed by ties only; hand hygiene after each step. PPE never rests on the couch or trolley — from your hands directly into the correct stream.</p>
</div>

<h3>PPE Supply and Compliance</h3>
<ul>
<li>Gloves in all required sizes at each couch — wrong-size gloves tear and leak</li>
<li>Aprons and masks dispensed at the couch, not the storeroom</li>
<li>Observed compliance: donning/doffing is watched at induction and annually — technique drifts without observation</li>
</ul>

<h3>The PPE Waste Drill</h3>
<p>Run this with your team monthly: five PPE items from the week''s sessions, each classified aloud with reasoning. Two minutes; it keeps the two questions alive between annual sign-offs.</p>'),

  ('Personal Protective Equipment and Hand Hygiene: The First Line of Defence',
   'The Hygiene Poster and the PPE Competency Sign-Off', 15, 3,
'<h2>Wall Aids and Verified Competence</h2>
<p>This lesson finalises Module 8 into two artefacts: the hand hygiene poster and the PPE competency sign-off record.</p>

<h3>The Hand Hygiene Poster</h3>
<p>Display at every sink and station entry. Content:</p>
<ol>
<li><strong>The moments:</strong> before patient contact; before aseptic procedures; after fluid exposure risk; after patient contact; after surroundings contact; after handling waste; after cleaning</li>
<li><strong>The method choice:</strong> visibly soiled or after fluids → soap and water; otherwise alcohol rub</li>
<li><strong>The sequence diagram</strong> for both methods</li>
<li><strong>The reminder:</strong> gloves are not a substitute — hygiene before and after PPE</li>
</ol>

<h3>The PPE Waste Classification Guide (Poster Version)</h3>
<table>
<thead>
<tr><th>Question 1</th><th>Question 2</th><th>Bin</th></tr>
</thead>
<tbody>
<tr><td>Fluids/blood? Yes</td><td>Infection? Yes</td><td>Orange bag</td></tr>
<tr><td>Fluids/blood? Yes</td><td>Infection? No</td><td>Tiger bag</td></tr>
<tr><td>Fluids/blood? No</td><td>—</td><td>Black bag (tiger is the safer default for used clinical PPE)</td></tr>
</tbody>
</table>

<h3>The Competency Sign-Off Record</h3>
<p>Per staff member, observed and dated:</p>
<table>
<thead>
<tr><th>Competency</th><th>Standard</th><th>Observed (date/initials)</th></tr>
</thead>
<tbody>
<tr><td>Five moments + two waste moments recited and demonstrated</td><td>Without prompting</td><td></td></tr>
<tr><td>Soap-and-water full technique</td><td>All surfaces, wrists, disposable towel</td><td></td></tr>
<tr><td>Glove donning and doffing</td><td>No external contact; one-motion disposal</td><td></td></tr>
<tr><td>Apron and mask donning/doffing</td><td>Correct order and routes</td><td></td></tr>
<tr><td>PPE waste classification</td><td>Five items, zero errors, reasoning stated</td><td></td></tr>
<tr><td>Hand rub technique between patients</td><td>Coverage and drying</td><td></td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why Observed Sign-Off</h3>
<p>A signature on a training record without observation is the compliance equivalent of an unchecked autoclave log. Observation is the standard — five minutes per person per element, done properly, annually.</p>
</div>

<h3>Your Module Competence Check</h3>
<ol>
<li>Recite the five moments plus the two waste moments.</li>
<li>Demonstrate full glove and apron doffing — observed, zero external contact.</li>
<li>Classify five PPE items with reasoning.</li>
<li>Explain why gloves never substitute for hand hygiene.</li>
</ol>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Hand hygiene and PPE are now trained, posted, and verified — the personal layer of your infection control system. Module 9 turns to the proof layer: documentation, audit, and inspection readiness.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'infection-control-waste-compliance-podiatry'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

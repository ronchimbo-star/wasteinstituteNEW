/*
# Populate lessons for Infection Control (Podiatry) course modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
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
  ('High-Risk Foot Care: Managing Infection Risk in Diabetic and Vascular Patients',
   'Who Is High Risk, and Why the Stakes Are Different', 20, 1,
'<h2>Not All Feet Carry the Same Risk</h2>
<p>Not all podiatry patients carry the same risk. Patients with diabetes, vascular disease, immune compromise, or poor wound healing are particularly vulnerable to infection. For these patients, a minor lapse in your decontamination or waste handling is not a theoretical risk — it is the beginning of an event that can end in hospital admission or amputation.</p>

<h3>Who Counts as High Risk</h3>
<table>
<thead>
<tr><th>Category</th><th>Why the Risk Is Elevated</th></tr>
</thead>
<tbody>
<tr><td>Diabetes — especially with peripheral neuropathy or peripheral arterial disease</td><td>Reduced protective sensation masks injury; impaired circulation slows healing; elevated glucose feeds infection</td></tr>
<tr><td>Peripheral arterial disease</td><td>Poor perfusion delays wound healing and antibiotic delivery</td></tr>
<tr><td>Immunosuppression (disease or medication)</td><td>Reduced ability to fight inoculated organisms</td></tr>
<tr><td>History of foot infection or amputation</td><td>Prior events mark vulnerable anatomy and recurrence risk</td></tr>
<tr><td>Active wounds, ulcers, or post-surgical feet</td><td>Open entry points under active treatment</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>The Stakes</h3>
<p>A minor infection in a high-risk foot can rapidly progress to a serious infection, potentially leading to hospital admission and amputation. Foot disease can be a major cause of hospital admission and amputation, presenting significant burdens on health and social care resources. Your infection control for these patients is not administrative — it is limb-preservation.</p>
</div>

<h3>Identifying High-Risk Patients in Your Workflow</h3>
<ul>
<li><strong>At booking:</strong> flag diabetes (with neuropathy/vascular status), immunosuppression, vascular disease in the record system</li>
<li><strong>At assessment:</strong> re-confirm risk each visit — status changes, wounds appear, medications change</li>
<li><strong>In the notes:</strong> a visible risk flag drives every downstream decision — instruments, cleaning intensity, PPE, and waste classification</li>
</ul>

<h3>Enhanced Infection Control Measures</h3>
<p>For high-risk patients, apply every baseline precaution more strictly:</p>
<ul>
<li><strong>Single-use instruments wherever possible</strong> — they eliminate the cross-contamination risk that reprocessing, however good, can never reduce to zero</li>
<li><strong>Sterile instruments guaranteed</strong> — no "probably processed" stock touches a high-risk foot; the sterilisation log''s release column is checked before the appointment</li>
<li><strong>Stricter environmental cleaning</strong> — full reset, no shortcuts, fresh couch paper and disinfected surfaces before the patient enters</li>
<li><strong>Enhanced hand hygiene</strong> — the full sequence, never abbreviated</li>
<li><strong>Full PPE</strong> for any procedure with fluid contact risk</li>
</ul>

<h3>Applying the Decontamination Hierarchy to High-Risk Patients</h3>
<p>The hierarchy from Module 2 shifts toward safety under risk:</p>
<ol>
<li><strong>Single-use instruments eliminate the risk of cross-contamination</strong> — for nail surgery, wound care, and debridement on vulnerable feet, favour disposable where a legitimate instrument choice exists</li>
<li>Reusable instruments get <strong>the full validated cycle</strong> — clean, inspect, sterilise, logged release</li>
<li>Any instrument whose reprocessing status is uncertain does <strong>not</strong> enter a high-risk patient''s treatment</li>
</ol>

<h3>Practical Exercise</h3>
<p>List your next day''s patients. Mark the high-risk ones. For each, write which instruments you will use and whether any can be single-use. This habit — risk-flagged instrument selection — is the module''s core practice.</p>'),

  ('High-Risk Foot Care: Managing Infection Risk in Diabetic and Vascular Patients',
   'Waste Classification for the High-Risk Foot', 15, 2,
'<h2>High Risk Changes Waste Decisions Too</h2>
<p>Infection control and waste management remain one system even here: the high-risk foot produces waste that needs careful classification — both to protect the waste handlers downstream and to keep your streams and costs accurate.</p>

<h3>The Classification Rules, Applied</h3>
<p>The same rules from the classification modules govern, with high-risk nuances:</p>
<table>
<thead>
<tr><th>Item From a High-Risk Patient</th><th>Classification</th><th>Reasoning</th></tr>
</thead>
<tbody>
<tr><td>Dressings, swabs, tissue from a wound <strong>confirmed or suspected infected</strong></td><td>Clinical waste (orange bag; yellow if medicinally contaminated)</td><td>Infectious — the status rule</td></tr>
<tr><td>Waste from a <strong>non-infectious</strong> wound (e.g. clean ulcer being managed)</td><td>Offensive waste (tiger bag)</td><td>Fluid-contaminated but not infectious</td></tr>
<tr><td>Sharps (blades, needles)</td><td>Sharps container — orange lid (yellow if medicinal)</td><td>Sharp rule is absolute</td></tr>
<tr><td>PPE worn during infected-wound care</td><td>Clinical (orange bag)</td><td>Fluids + infection status</td></tr>
<tr><td>PPE worn during non-infected wound care</td><td>Offensive (tiger bag)</td><td>Fluids without infection</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The 7 kg Context</h3>
<p>Offensive waste classification guidance operates against a 7 kg bag-weight context in many waste-contractor arrangements — bags under that threshold may route differently. Rather than memorising thresholds, apply the practical rule: segregate by the two questions (fluids? infection?), bag to your contractor''s specification, and <strong>check your specific contract''s offensive-waste arrangements in writing</strong> if your volumes or bag weights are unusual. Thresholds and bag rules vary by contractor and region — your contract is the authority for your practice.</p>
</div>

<h3>The Ulcer Case in Full</h3>
<p>A diabetic patient with a neuropathic ulcer, no clinical infection, attends for debridement and dressing:</p>
<ol>
<li>Blade → sharps container (orange lid)</li>
<li>Debris, swabs, bloodied dressings, gloves, apron → <strong>tiger bag</strong> (offensive — no infection)</li>
<li>Used couch paper → tiger bag (fluid-contaminated)</li>
<li>Clean packaging → black bag</li>
</ol>
<p>One week later the ulcer shows infection (spreading erythema, purulence):</p>
<ol>
<li>Blade → sharps container (unchanged — orange lid, no medicine)</li>
<li>All fluid-contaminated items, PPE, dressings → <strong>orange bag</strong> from this visit onward, while infection is confirmed or suspected</li>
<li>Flag updates in the notes so every team member segregates correctly</li>
</ol>

<h3>Wound Care Product Waste</h3>
<ul>
<li>Medicated dressings and products with pharmaceutical residue: <strong>yellow stream</strong> (medicinally contaminated)</li>
<li>Iodine- or silver-impregnated dressings: treat as medicinally contaminated per your contractor''s guidance — the residue is the decider, not the dressing brand</li>
<li>Saline and clean irrigation waste from non-infected wounds: offensive (tiger) when fluid-contaminated</li>
</ul>

<h3>Your High-Risk Waste Competence Check</h3>
<ol>
<li>Classify the five waste items from the ulcer case, both visits.</li>
<li>State what changes in the bags when infection is confirmed.</li>
<li>Explain why the sharps container rules do not change with patient risk.</li>
<li>Name where you verify your contractor''s offensive-waste bag rules.</li>
</ol>'),

  ('High-Risk Foot Care: Managing Infection Risk in Diabetic and Vascular Patients',
   'The High-Risk Patient Protocol: One Page You Can Run', 15, 3,
'<h2>A Protocol for the Vulnerable Foot</h2>
<p>This lesson assembles Modules 1–5 into a one-page protocol your whole team runs for every high-risk patient. Print it, laminate it, and use it.</p>

<h3>The High-Risk Patient Protocol</h3>

<h4>Before the appointment</h4>
<ol>
<li>Risk flag visible in notes: diabetes/neuropathy/vascular/immune/wound status</li>
<li>Instruments confirmed: single-use where possible; reusable stock verified <strong>released</strong> on the sterilisation log</li>
<li>Room reset completed before the patient enters — fresh paper, disinfected surfaces</li>
</ol>

<h4>During treatment</h4>
<ol>
<li>Full hand hygiene sequence before donning PPE</li>
<li>Gloves (and apron) for all contact; mask if splashing anticipated</li>
<li>Sharps disposed at point of use — no exceptions</li>
<li>Waste classified by the two questions as treatment proceeds — infected status means orange from the first item</li>
</ol>

<h4>After treatment</h4>
<ol>
<li>Full between-patient reset, performed without abbreviation</li>
<li>All waste sealed and moved to storage at session end — labelled</li>
<li>Any exposure or spillage logged and escalated immediately</li>
</ol>

<h4>Documentation</h4>
<ol>
<li>Risk status and any changes recorded</li>
<li>Wound status recorded — it drives the waste stream</li>
<li>Instruments used recorded where relevant (sterile stock batch for surgical work)</li>
</ol>

<div class="callout callout-info">
<h3>Why a Written Protocol</h3>
<p>Under pressure, protocol beats memory. The written page also answers the EHO''s question — "how do you handle your diabetic patients differently?" — with a document rather than a shrug.</p>
</div>

<h3>The High-Risk Checklist</h3>
<table>
<thead>
<tr><th>#</th><th>Check</th><th>When</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Risk flag current in notes</td><td>Every visit</td></tr>
<tr><td>2</td><td>Instrument plan matches risk (single-use bias)</td><td>Every visit</td></tr>
<tr><td>3</td><td>Sterile stock release verified</td><td>Surgical/wound procedures</td></tr>
<tr><td>4</td><td>Room reset done before entry</td><td>Every visit</td></tr>
<tr><td>5</td><td>Waste classification follows wound infection status</td><td>Every visit</td></tr>
<tr><td>6</td><td>Flags updated when status changes</td><td>On change</td></tr>
</tbody>
</table>

<h3>Escalation and Referral Boundaries</h3>
<ul>
<li>Signs of spreading infection, systemic symptoms, or deteriorating perfusion: <strong>escalate urgently</strong> per your local pathway — infection control starts with recognising when the foot needs more than the clinic</li>
<li>Your waste and IPC protocols continue unchanged during escalation; the episode is logged</li>
</ul>

<h3>Your Module Competence Check</h3>
<ol>
<li>Name the five high-risk categories from memory.</li>
<li>State how risk changes instrument selection (the single-use bias).</li>
<li>Classify waste for infected vs non-infected high-risk wounds.</li>
<li>Demonstrate the protocol on your next high-risk patient — observed.</li>
</ol>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You can identify high-risk patients, intensify every precaution for them, and classify their waste correctly as status changes. Module 6 covers the specific protocols for HPV warts and verrucae.</p>
</div>'),

  ('HPV Warts and Verrucae: Special Protocols for Podiatry',
   'Understanding HPV: The Virus That Survives on Surfaces', 20, 1,
'<h2>The Verruca Problem</h2>
<p>Plantar warts (verrucae) are caused by human papillomavirus (HPV). They are common in podiatry practice — and they are an infection control problem, not merely a treatment problem. HPV can survive on surfaces and spread between patients and practitioners, so proper infection control is essential to prevent transmission in both directions.</p>

<h3>Why HPV Is a Special Case</h3>
<ul>
<li><strong>Environmental persistence:</strong> the virus survives on surfaces and equipment longer than many vegetative bacteria</li>
<li><strong>Aerosol generation:</strong> debridement and drilling verrucae aerosolises virus-bearing particles — a route most other podiatry procedures do not create</li>
<li><strong>Instrument contamination:</strong> anything touching the verruca — burrs, files, clippers — carries the virus afterward</li>
<li><strong>Asymptomatic shedding:</strong> patients may carry HPV without obvious lesions; your precautions cannot depend on spotting every wart</li>
</ul>

<div class="callout callout-info">
<h3>The Core Principle</h3>
<p>Because HPV survives and spreads through equipment and surfaces, the verruca protocol is built on one rule: <strong>nothing that touches a verruca is reused.</strong> Every instrument that contacts the lesion is single-use — disposed as clinical waste after the procedure.</p>
</div>

<h3>Treatment Options and Their Waste Implications</h3>
<table>
<thead>
<tr><th>Approach</th><th>Notes</th><th>Waste Implications</th></tr>
</thead>
<tbody>
<tr><td>Over-the-counter preparations (first line)</td><td>Encouraged as first-line treatments, but may not be effective</td><td>Minimal — household-adjacent waste where non-contaminated</td></tr>
<tr><td>Clinical debridement + topical treatment</td><td>Per local policy for problematic verrucae</td><td>Files/burrs single-use → clinical waste; debris → clinical waste</td></tr>
<tr><td>Cryotherapy</td><td>Common clinic treatment</td><td>Contact materials follow clinical stream; HPV rule applies to any tissue contact</td></tr>
<tr><td>Electrosurgery/curettage (specialist settings)</td><td>Highest aerosol and smoke risk</td><td>Specialist setting protocols govern; waste is clinical throughout</td></tr>
</tbody>
</table>

<h3>Who Should Not Be Treated Routinely</h3>
<p><strong>Verrucae should not routinely be treated in people with diabetes, peripheral arterial disease, peripheral neuropathy, or the immunocompromised.</strong> For these patients, aggressive verruca treatment risks more than it offers — refer or manage per local policy. Verrucae that are causing problems should be treated in line with local policy.</p>

<h3>Identifying and Flagging Verruca Patients</h3>
<ul>
<li>Record verruca presence and treatment stage in the notes — the flag drives the instrument plan and the waste stream</li>
<li>Treat any suspicious or atypical lesion with a lower threshold for referral — do not assume every hyperkeratotic papule is a verruca</li>
<li>If a verruca is found mid-procedure on a patient booked for something else: stop, change gloves and instruments, restart with single-use kit for the verruca work</li>
</ul>

<h3>Your Verruca Baseline</h3>
<p>Before the next lesson, note your current verruca practice: which instruments you use, whether any are reused across sessions, how debris is captured, and where the waste goes. The next lesson rebuilds this into the compliant protocol.</p>'),

  ('HPV Warts and Verrucae: Special Protocols for Podiatry',
   'The Verrucae Protocol: Instruments, Debris, and Waste', 15, 2,
'<h2>Nothing That Touches a Verruca Is Reused</h2>
<p>This lesson converts the HPV principle into a complete procedure protocol — instruments, debris capture, decontamination, and waste.</p>

<h3>Instrument Rules</h3>
<ul>
<li>Instruments that contact verrucae — <strong>sharps, rotating drills and burrs, files, clippers — should not be reused</strong></li>
<li><strong>Single-use instruments are recommended</strong> for verrucae treatment: sterile single-use burrs, files, and blades eliminate the reuse question entirely</li>
<li>All instruments used on patients with verrucae that are (exceptionally) not single-use are disposed of as hazardous waste — the clinical waste stream — after the procedure</li>
<li>Handpiece exteriors: clean and disinfect between patients as usual; the burr is the contaminated item</li>
</ul>

<h3>Debris Capture</h3>
<p>Debridement and drilling aerosolise and scatter HPV-bearing material. Capture it deliberately:</p>
<ol>
<li><strong>Local exhaust ventilation / dust extraction</strong> positioned at the working site where available — capturing particles at source (fully covered in the Sharps Safety course)</li>
<li><strong>Absorbent pad</strong> under the foot to catch falling debris</li>
<li><strong>Mask and eye protection</strong> for you; the patient may wear eye protection too</li>
<li>Work conservatively: minimal, targeted debridement limits the aerosol load</li>
</ol>

<h3>Waste Classification for Verrucae Work</h3>
<p>Skin, tissue, and instruments contaminated with HPV are <strong>clinical waste</strong> and must go in the appropriate clinical waste stream:</p>
<table>
<thead>
<tr><th>Item</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Used burr, file, blade (single-use)</td><td>Sharps container (blade/burr) or clinical bag (file)</td></tr>
<tr><td>Debrided tissue and debris (pad included)</td><td>Clinical waste — orange bag</td></tr>
<tr><td>Gloves, apron, mask from the procedure</td><td>Clinical waste — orange bag</td></tr>
<tr><td>Drill dust from filter/tray</td><td>Clinical waste</td></tr>
<tr><td>Couch paper contacted by the lesion</td><td>Clinical waste — orange bag</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Not Tiger, Not Black</h3>
<p>Verruca material never enters the offensive or general streams. HPV contamination is the definition of clinical here — even though the patient has no "infection" in the ulcer sense, the viral contamination rule governs. When in doubt about any HPV-contaminated item: clinical stream.</p>
</div>

<h3>Between-Patient Sequence After Verruca Work</h3>
<ol>
<li>All single-use instruments and debris into the correct containers during the procedure</li>
<li>Full PPE doffing into the orange stream</li>
<li>Couch and work surfaces: clean + disinfect with attention to the treatment zone</li>
<li>Extraction filter and tray debris emptied into clinical waste</li>
<li>Hand hygiene completed before the room is considered ready</li>
</ol>

<h3>Team Awareness</h3>
<ul>
<li>The verruca flag in the notes tells every team member the instrument plan and waste stream before the room is used</li>
<li>Assistants and cleaners must know that verruca-session bags are clinical — never consolidated with general waste</li>
</ul>'),

  ('HPV Warts and Verrucae: Special Protocols for Podiatry',
   'The Verrucae Checklist and the HPV Waste Protocol', 15, 3,
'<h2>Checklist and Protocol on One Page</h2>
<p>Print these two documents for your verruca workstation and your waste station.</p>

<h3>The Verrucae Infection Control Checklist</h3>
<table>
<thead>
<tr><th>#</th><th>Check</th><th>When</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Patient risk reviewed — diabetes/PAD/neuropathy/immune status; not routinely treated if present</td><td>Before treatment</td></tr>
<tr><td>2</td><td>Verruca flag current in notes; treatment stage recorded</td><td>Every visit</td></tr>
<tr><td>3</td><td>Single-use instrument kit prepared (burr, file, blade)</td><td>Before treatment</td></tr>
<tr><td>4</td><td>Extraction/ventilation positioned; pad down; PPE on (mask, eye protection, apron, gloves)</td><td>Before treatment</td></tr>
<tr><td>5</td><td>Sharps disposed at point of use during procedure</td><td>During</td></tr>
<tr><td>6</td><td>All tissue/debris/PPE to clinical stream during and after</td><td>During/after</td></tr>
<tr><td>7</td><td>Surfaces cleaned and disinfected; filter debris emptied to clinical waste</td><td>After</td></tr>
<tr><td>8</td><td>Hand hygiene completed</td><td>After</td></tr>
</tbody>
</table>

<h3>The HPV Waste Protocol</h3>
<ol>
<li><strong>Everything clinical:</strong> any item contacting the verruca or its debris goes to the clinical stream — instruments (post-disposal), tissue, pads, PPE, couch paper</li>
<li><strong>Sharps to the sharps container:</strong> blades and single-use burrs disposed at point of use, orange lid (no medicine contact)</li>
<li><strong>Bag discipline:</strong> verruca-session waste bags sealed at the end of the procedure — never consolidated with later general waste</li>
<li><strong>Label and store:</strong> address and date on the bag; into secure storage same day</li>
<li><strong>Escalation of doubt:</strong> any item whose classification is questioned defaults to clinical</li>
</ol>

<div class="callout callout-info">
<h3>The Reuse Temptation, Answered</h3>
<p>"The burr only touched the edge of it" is not a category — contact is contact. A partially-contacting burr is a contaminated burr. The single-use kit costs a few pounds; a verruca transferred to the next patient''s foot via a reused file costs a reputation and a complaint. Nothing that touches a verruca is reused.</p>
</div>

<h3>Competency Check</h3>
<ol>
<li>State the core rule (nothing that touches a verruca is reused).</li>
<li>List the four patient categories for whom verrucae are not routinely treated.</li>
<li>Classify six verruca-session waste items without hesitation.</li>
<li>Describe the debris capture setup at your own workstation.</li>
<li>Demonstrate the full checklist on the next verruca patient — observed.</li>
</ol>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You now run a complete HPV protocol: risk screening, single-use instruments, debris capture, clinical-stream waste, and between-patient decontamination. Module 7 consolidates waste segregation across the whole practice.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'infection-control-waste-compliance-podiatry'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

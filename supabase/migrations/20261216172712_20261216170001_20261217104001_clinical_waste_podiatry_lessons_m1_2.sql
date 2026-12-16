/*
# Populate lessons for Clinical Waste (Podiatry) course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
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
  ('The Legal Framework for Podiatry Waste: Duty of Care, HTM 07-01, and Professional Standards',
   'You Are a Waste Producer: What the Law Requires', 20, 1,
'<h2>Your Legal Status</h2>
<p>Every podiatrist and chiropodist in the UK who treats a patient is legally classified as a <strong>waste producer</strong> under Section 34 of the Environmental Protection Act 1990. This is not a label you can decline or delegate. From the moment a scalpel blade is used, a nail is clipped, or a dressing is removed, the law treats you as the person responsible for that waste — all the way through to its final disposal.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Under Section 34 of the Environmental Protection Act 1990, your Duty of Care applies to <strong>everyone</strong> who produces, imports, carries, keeps, treats, or disposes of controlled waste. Hiring a licensed waste carrier does not transfer your legal responsibility — it fulfils part of it. If your waste is fly-tipped and traced back to you, you are the one who must account for it.</p>
</div>

<h3>The Legal Layers That Apply to You</h3>
<p>Your obligations come from several overlapping sources. You need to understand all of them:</p>

<table>
<thead>
<tr><th>Layer</th><th>What It Governs</th><th>Enforced By</th></tr>
</thead>
<tbody>
<tr><td>Environmental Protection Act 1990 (s.34)</td><td>The Duty of Care for all waste producers</td><td>Environment Agency / local authority</td></tr>
<tr><td>Hazardous Waste Regulations 2005 (as amended)</td><td>Which wastes are hazardous, notification, consignment notes</td><td>Environment Agency</td></tr>
<tr><td>Controlled Waste Regulations 2012</td><td>Classifies clinical waste as controlled waste</td><td>Environment Agency</td></tr>
<tr><td>Health and Safety (Sharp Instruments in Healthcare) Regulations 2013</td><td>Sharps injury prevention, safe disposal, incident management</td><td>Health and Safety Executive / local authority</td></tr>
<tr><td>COSHH Regulations 2002</td><td>Risk assessment for exposure to hazardous substances</td><td>HSE / local authority</td></tr>
<tr><td>HTM 07-01 guidance</td><td>The colour-coding and segregation standard for healthcare waste</td><td>Applied via your Duty of Care and waste contracts</td></tr>
</tbody>
</table>

<h3>What Your Professional Body Requires</h3>
<p>Beyond statute, your professional registers add their own enforceable expectations:</p>
<ul>
<li>The <strong>Institute of Chiropodists and Podiatrists</strong> Minimum Standards of Clinical Practice require waste collection and disposal facilities to <strong>include sharps disposal</strong>. Its guidance states that all infectious human tissue, and all related infectious swabs and dressings, should be placed in yellow waste sacks for safe disposal, while all non-infectious waste may be placed in normal household refuse.</li>
<li>The <strong>Professional Register for Foot Health Care (PRFHC)</strong> recommends all registrants have appropriate clinical waste and sharps removal services in place when clinically based. Registrants must have <strong>authorisation in writing from care homes</strong> when wishing to dispose of clinical waste on-site, and must have permission (verbal or written) from patients when working domiciliary.</li>
</ul>

<div class="callout callout-danger">
<h3>The Register Will Not Protect You</h3>
<p>The PRFHC explicitly states it takes <strong>no responsibility and provides no support</strong> for any registrant who fails to follow clinical waste or sharps disposal guidelines. If you get this wrong, you stand alone — professionally, financially, and legally.</p>
</div>

<h3>Consequences of Non-Compliance</h3>
<table>
<thead>
<tr><th>Failure</th><th>Immediate Consequence</th><th>Longer-Term Risk</th></tr>
</thead>
<tbody>
<tr><td>No waste contract or unregistered carrier</td><td>Collections refused; potential enforcement notice</td><td>Prosecution under EPA 1990; unlimited fine</td></tr>
<tr><td>Mixed waste streams</td><td>Rejected collections; re-classification costs</td><td>Regulatory investigation of your practice</td></tr>
<tr><td>Missing transfer documentation</td><td>Failed inspection; insurance complications</td><td>Inability to prove compliance after an incident</td></tr>
<tr><td>Sharps mismanaged</td><td>Sharps Regulations 2013 breach</td><td>Civil claim; criminal exposure if transmission occurs</td></tr>
</tbody>
</table>

<h3>Fixed Premises vs Domiciliary Practice</h3>
<p>If you work from fixed premises, your obligations centre on the practice: containers at the point of use, secure storage, a licensed carrier, and documentation. If you work as a <strong>mobile or domiciliary podiatrist</strong>, the same regulations apply wherever you treat — but the practicalities differ. You must have written authorisation from care homes to dispose of clinical waste on-site, permission from patients for home disposal, and your own sharps removal arrangements. Module 9 covers domiciliary practice in depth.</p>

<h3>Practical Exercise</h3>
<p>Before moving to the next lesson, document your own legal position. Write down:</p>
<ol>
<li>Whether you practise as an employer, a sole practitioner, an associate, or a mobile practitioner</li>
<li>Which waste streams you produce across a typical week (sharps, tissue, dressings, PPE, general)</li>
<li>Your current waste contract and who your registered carrier is</li>
<li>Which professional register requirements apply to you and when you last checked them</li>
</ol>
<p>Keep this document — it forms the first page of your waste management file.</p>'),

  ('The Legal Framework for Podiatry Waste: Duty of Care, HTM 07-01, and Professional Standards',
   'Duty of Care in Detail: Classify, Segregate, Store, Transfer, Document', 15, 2,
'<h2>The Five Pillars of Duty of Care</h2>
<p>Your Duty of Care under the Environmental Protection Act 1990 breaks down into five practical obligations. Each one is actionable, and each one is checked during inspections.</p>

<h4>1. Classification</h4>
<p>You must correctly identify what kind of waste you produce. For podiatry this means understanding that a scalpel blade used on a routine nail, a blade used on a suspected infected ulcer, and a needle used for a local anaesthetic are three different legal wastes with three different disposal routes. Module 2 covers classification in detail.</p>

<h4>2. Segregation</h4>
<p>Once classified, waste must be separated into the correct containers <strong>at the point of production</strong>. HTM 07-01 defines the colour code; your Duty of Care makes following it a legal obligation, not a best practice suggestion. Mixing streams is a compliance failure even if no one is harmed — and it is expensive, because a contaminated load can be rejected or re-classified at your cost.</p>

<h4>3. Packaging and Labelling</h4>
<p>Waste must be appropriately packaged for transportation — rigid UN-approved containers for sharps, secure bags for clinical waste — and labelled so that every item can be traced back to its point of origin. Waste bags should be labelled with the address and date prior to collection to ensure traceability if an incident occurs.</p>

<h4>4. Storage and Transfer</h4>
<p>Waste must be stored safely and securely, away from areas of public access, with no build-up of receptacles. It must only be handed to an <strong>authorised waste contractor</strong> for transport to an authorised disposal site. Verify the carrier''s registration before the first collection and check it periodically thereafter.</p>

<h4>5. Documentation</h4>
<p>You must retain copies of your waste documentation. For hazardous waste — which includes most clinical waste from podiatry — consignment notes must be retained for <strong>three years</strong>. Inspectors, insurers, and professional registers can all ask to see them, and the absence of paperwork is treated as evidence of non-compliance.</p>

<div class="callout callout-info">
<h3>Chain of Custody</h3>
<p>Your Duty of Care extends beyond your premises. Documentation is your proof that you discharged your duties properly — the waste trail from your treatment room to final disposal must be unbroken and describable on paper.</p>
</div>

<h3>What "Documentation" Means Day to Day</h3>
<ul>
<li>A written <strong>waste management policy</strong> for your practice, reviewed annually</li>
<li><strong>Training records</strong> for every person who handles waste, including assistants and reception staff</li>
<li><strong>Consignment notes</strong> for every hazardous waste collection, retained three years</li>
<li>A <strong>waste transfer note</strong> (typically annual) for non-hazardous streams such as offensive waste</li>
<li>An <strong>accident book</strong> entry for every sharps injury, however minor</li>
<li>Written <strong>care home authorisations</strong> and patient permissions if you work domiciliary</li>
</ul>

<h3>Controlled and Hazardous Waste</h3>
<p>The Controlled Waste Regulations 2012 classify clinical waste as controlled waste, placing it squarely within your Duty of Care. Where waste is infectious or medicinally contaminated it is additionally <strong>hazardous waste</strong> under the Hazardous Waste Regulations 2005 (as amended), which triggers consignment-note documentation. Healthcare waste is typically described under EWC codes in the 18 01 xx range for waste from natal care, diagnosis, treatment or prevention of disease affecting humans. Your waste contractor will assign the precise codes — but you should recognise them when they appear on your documentation.</p>

<h3>Consequences of Getting It Wrong</h3>
<table>
<thead>
<tr><th>Failure</th><th>Immediate Consequence</th><th>Longer-Term Risk</th></tr>
</thead>
<tbody>
<tr><td>Offensive waste in clinical stream</td><td>Unnecessary incineration costs</td><td>Overcharging; audit failure</td></tr>
<tr><td>Infectious waste in offensive stream</td><td>Rejected or downgraded treatment</td><td>Compliance investigation</td></tr>
<tr><td>Sharps in bags</td><td>Collection refused; injury risk to handlers</td><td>Sharps Regulations breach; civil claim</td></tr>
<tr><td>Missing consignment notes</td><td>Failed inspection</td><td>Unable to prove compliance after an incident</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Audit your current documentation. Can you put your hands on, within five minutes: your last three consignment notes, your staff training records, your written waste policy, and your care home authorisations (if applicable)? If any answer is no, that gap is your first priority — it is the first thing an inspector will ask for.</p>'),

  ('The Legal Framework for Podiatry Waste: Duty of Care, HTM 07-01, and Professional Standards',
   'Inspections, Enforcement, and Building Your Waste Management File', 15, 3,
'<h2>Who Inspects You and Why</h2>
<p>Podiatry practices can face scrutiny from several directions: local authority Environmental Health Officers (EHOs), the Health and Safety Executive (HSE) for serious incidents, and your professional register. Insurers increasingly ask about waste compliance at renewal.</p>

<h3>What Triggers an Inspection</h3>
<ul>
<li>Routine local authority inspection programmes for healthcare premises</li>
<li>A complaint from a patient, a neighbour, or a former employee</li>
<li>A reported sharps injury or other workplace accident</li>
<li>Waste found fly-tipped and traced to your practice</li>
<li>Registration or renewal checks by professional bodies</li>
</ul>

<h3>The Inspector''s First Five Questions</h3>
<ol>
<li>"Show me your sharps containers" — correct lid colours, correctly assembled, dated, not overfilled, not on the floor?</li>
<li>"How do you segregate your waste?" — can every member of staff state which bin each item goes in?</li>
<li>"Where do you store sealed waste?" — secure, away from public access, no build-up?</li>
<li>"Who collects your waste and how often?" — authorised carrier, frequency matched to volume?</li>
<li>"Show me your transfer notes" — complete, descriptive, retained for the required period?</li>
</ol>

<div class="callout callout-warning">
<h3>The Documentation Gap</h3>
<p>In our operational experience, the single most common failure at podiatry practice inspections is not visible mishandling — it is <strong>missing documentation</strong>. Practices that handle waste correctly every day still fail inspections because they cannot prove it on paper. Build the file before you need it.</p>
</div>

<h3>Building Your Waste Management File</h3>
<p>Create a single waste file — physical or digital — with these sections:</p>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Frequency</th></tr>
</thead>
<tbody>
<tr><td>Legal position</td><td>Practice type, waste streams produced, register requirements</td><td>Annually</td></tr>
<tr><td>Waste policy</td><td>Written policy covering segregation, storage, collection, incidents</td><td>Annually</td></tr>
<tr><td>Training</td><td>Records per staff member, with dates and topics</td><td>On induction + annually</td></tr>
<tr><td>Waste contract</td><td>Carrier registration details, collection schedule</td><td>On change</td></tr>
<tr><td>Transfer documentation</td><td>Consignment notes and transfer notes, filed chronologically</td><td>Every collection</td></tr>
<tr><td>Incidents</td><td>Accident book entries and follow-up actions</td><td>On occurrence</td></tr>
<tr><td>Audits</td><td>Internal audit checklists and corrective actions</td><td>Monthly</td></tr>
</tbody>
</table>

<h3>Enforcement Escalation</h3>
<p>Enforcement typically escalates in stages: informal advice, an improvement notice, and finally prosecution under the Environmental Protection Act 1990 with an unlimited fine. Most cases never reach prosecution — but only if the practice can demonstrate it takes compliance seriously. A complete waste file, produced quickly and confidently, is the difference between advice and enforcement in most inspector interactions.</p>

<h3>Module 1 Recap</h3>
<p>You now hold the legal foundation: your status as a waste producer under EPA 1990 s.34, the five Duty of Care pillars, the requirements of your professional registers, and the inspection expectations. Module 2 turns to the practical skill everything else depends on — classifying each item your practice produces.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You understand the law: EPA 1990 Duty of Care, hazardous waste controls, Sharps Regulations 2013, and what your professional body expects. Next: waste classification in practice.</p>
</div>'),

  ('Waste Classification for Podiatry: Clinical, Offensive, and Municipal Streams',
   'The Three Streams Every Podiatrist Must Know', 20, 1,
'<h2>Why Classification Comes First</h2>
<p>Not all podiatry waste is created equal. Correct classification <strong>at the point of production</strong> determines whether your waste is handled, treated, and disposed of legally. Misclassification — putting a bloodied dressing from an infected foot into general waste, or a clean wrapper into a clinical waste bag — is both a compliance failure and a cost inefficiency. Every item you throw away has exactly one correct destination, and it is your decision, not your waste contractor''s, that puts it there.</p>

<h3>Stream 1: Clinical Waste</h3>
<p>Clinical waste is waste from a healthcare activity that contains viable microorganisms or their toxins known or reliably believed to cause disease, or is a sharp, or is a body fluid contaminated with a dangerous substance. In podiatry this covers:</p>
<ul>
<li>Used scalpel blades, needles, and any other sharps</li>
<li>Bloodied dressings and swabs from a patient with a <strong>confirmed or suspected infection</strong></li>
<li>Human tissue — nail, skin, callus — from a patient with a confirmed or suspected infection (including dermatophyte-infected material being treated as infectious)</li>
<li>Waste contaminated with medicines, such as local anaesthetic cartridges and the needles that drew them up</li>
</ul>

<h3>Stream 2: Offensive Waste</h3>
<p>Offensive/hygiene waste is waste from patients with <strong>no confirmed or suspected infection</strong>, which may still be contaminated with body fluids. In podiatry this includes:</p>
<ul>
<li>Nail clippings and skin from non-infected patients</li>
<li>Used non-infectious PPE — gloves, aprons, masks</li>
<li>Uncontaminated dressings and non-infectious swabs</li>
<li>Non-infectious contaminated couch roll</li>
</ul>
<p>Tiger-striped bags (yellow with black stripes) are the container for this stream. Offensive waste may be landfilled at a permitted facility after appropriate treatment, which is why it costs less than clinical waste — getting this classification right saves your practice money on every bag.</p>

<h3>Stream 3: Municipal Waste</h3>
<p>Everything that has not come into contact with blood, bodily fluids, or medicines: clean packaging, instrument wrappers, general clinic rubbish from reception and staff areas. Black bag, general waste, ordinary commercial refuse collection.</p>

<div class="callout callout-info">
<h3>The Core Decision Rule</h3>
<p>The distinction between clinical and offensive waste depends on one question: <strong>is the patient confirmed or suspected to have an infection?</strong> If yes — clinical stream. If no — offensive stream. Blood or fluid staining alone does <strong>not</strong> make waste clinical; the patient''s infection status is the deciding factor.</p>
</div>

<h3>Quick Reference: The Twenty Most Common Podiatry Items</h3>
<table>
<thead>
<tr><th>Item</th><th>Stream</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Used scalpel blade</td><td>Sharps container</td><td>Sharp — never in any bag</td></tr>
<tr><td>Local anaesthetic needle</td><td>Sharps container (yellow lid)</td><td>Sharp + medicinal contact</td></tr>
<tr><td>Local anaesthetic cartridge</td><td>Medicinal waste (yellow stream)</td><td>Medicinal residue</td></tr>
<tr><td>Nail clippings, non-infected patient</td><td>Tiger bag (offensive)</td><td>No infection suspected</td></tr>
<tr><td>Nail clippings, infected/dermatophyte patient</td><td>Clinical (orange or yellow bag)</td><td>Suspected infection</td></tr>
<tr><td>Bloodied dressing, non-infected patient</td><td>Tiger bag (offensive)</td><td>Fluid-stained, not infectious</td></tr>
<tr><td>Dressing from infected ulcer</td><td>Clinical (orange bag)</td><td>Confirmed/suspected infection</td></tr>
<tr><td>Gloves from nail cutting, no infection</td><td>Tiger bag (offensive)</td><td>Non-infectious PPE</td></tr>
<tr><td>Gloves from infected foot treatment</td><td>Clinical (orange bag)</td><td>Infection contact</td></tr>
<tr><td>Clean instrument wrapper</td><td>Black bag (municipal)</td><td>No contamination</td></tr>
<tr><td>Couch roll, non-contaminated</td><td>Black bag (municipal)</td><td>No contamination</td></tr>
<tr><td>Couch roll with fluid/debris, no infection</td><td>Tiger bag (offensive)</td><td>Body-fluid contaminated</td></tr>
<tr><td>Paper towels from hand washing</td><td>Black bag (municipal)</td><td>No clinical contact</td></tr>
<tr><td>Apron worn during infected treatment</td><td>Clinical (orange bag)</td><td>Infection contact</td></tr>
<tr><td>Emery board / nail file used on infected nail</td><td>Clinical or per manufacturer single-use rules</td><td>Infection contact, cannot decontaminate</td></tr>
<tr><td>Rotary burr dust and debris</td><td>Clinical stream</td><td>Blood/skin/microorganism contamination</td></tr>
<tr><td>Empty packaging from sterile instruments</td><td>Black bag (municipal)</td><td>No contamination</td></tr>
<tr><td>Mask worn during routine treatment</td><td>Tiger bag (offensive)</td><td>Non-infectious PPE</td></tr>
<tr><td>Swab from non-infected wound</td><td>Tiger bag (offensive)</td><td>No suspected infection</td></tr>
<tr><td>Swab from suspected infected wound</td><td>Clinical (orange bag)</td><td>Suspected infection</td></tr>
</tbody>
</table>

<h3>Classification Affects Cost</h3>
<p>Clinical waste requires incineration or alternative treatment — the most expensive route. Offensive waste is treated and can be landfilled — cheaper. Municipal waste is ordinary refuse — cheapest. A practice that puts clean wrappers in clinical bags, or offensive PPE in orange bags, pays clinical-waste prices for rubbish. A practice that puts infected material in tiger bags creates a genuine infection and compliance risk. Classification accuracy is where compliance and cost control meet.</p>'),

  ('Waste Classification for Podiatry: Clinical, Offensive, and Municipal Streams',
   'The Decision Tree: Classifying Any Item in Seconds', 15, 2,
'<h2>One Tree, Every Item</h2>
<p>When you are unsure which stream an item belongs in, work through this four-question decision tree. It resolves every waste item a podiatry practice produces.</p>

<ol>
<li><strong>Is it a sharp?</strong> (Blade, needle, nipper edge, burr capable of puncture) — if yes, it goes in a <strong>sharps container</strong>, never in any bag. Then apply the lid-colour rules from Module 4.</li>
<li><strong>Has it contacted a medicine?</strong> (Local anaesthetic, medicated dressings, pharmaceutical products) — if yes, the <strong>yellow stream</strong> (medicinally contaminated). Purple only if cytotoxic drugs were involved — rare in podiatry.</li>
<li><strong>Is the patient confirmed or suspected to have an infection?</strong> — if yes, the item is <strong>clinical waste</strong> (orange bag unless medicinally contaminated). If no, go to question 4.</li>
<li><strong>Is it contaminated with blood or bodily fluids?</strong> — if yes, <strong>offensive waste</strong> (tiger bag). If no, <strong>municipal waste</strong> (black bag).</li>
</ol>

<div class="callout callout-warning">
<h3>The Question People Get Wrong</h3>
<p>The most common error is answering question 3 with "the foot looks fine, so no". Suspected infection includes: any wound you are treating that could be infected, any foot under investigation, any patient with uncontrolled diabetes and broken skin, and any presentation where you would not stake your registration on "definitely not infected". If you are genuinely unsure, treat the item as clinical waste — the safe default.</p>
</div>

<h3>Worked Examples</h3>

<h4>Example 1: Routine nail care on a healthy patient</h4>
<p>You clip nails, no suspicion of infection, minor flaking only. Clippings and your gloves: <strong>tiger bag</strong> (offensive). The instrument wrapper: <strong>black bag</strong>. The emery board if single-use and soiled: tiger bag.</p>

<h4>Example 2: Suspected fungal nail, samples taken</h4>
<p>You are debriding a nail you suspect is dermatophyte-infected and sending clippings for laboratory analysis. Until results exclude infection, the material is <strong>suspected infectious</strong>: clippings, swabs, gloves — <strong>clinical waste, orange bag</strong>. If laboratory results later exclude infection, you may return to tiger-bag segregation for subsequent visits.</p>

<h4>Example 3: Scalpel work on a venous ulcer</h4>
<p>Debridement produces a blade, bloodied dressings, and gloves. The blade: <strong>sharps container, orange lid</strong> (no medicine contact). Dressings and gloves: if the ulcer is infected or infection is suspected, <strong>orange bag</strong>; if not infected, <strong>tiger bag</strong>.</p>

<h4>Example 4: Local anaesthetic for nail avulsion</h4>
<p>The needle contacted lidocaine: <strong>yellow-lidded sharps container</strong>. The empty cartridge: <strong>medicinal waste, yellow stream</strong> — check your contractor''s arrangement for partial and empty cartridges. Gloves and drapes are classified by infection status as usual.</p>

<h4>Example 5: Domiciliary visit, patient''s home</h4>
<p>The same tree applies in the patient''s home. Infected material must come back with you in sealed clinical waste bags for disposal via your own contract — with the patient''s permission documented. Non-contaminated packaging may go in domestic refuse with the patient''s permission. Sharps always travel back in your portable lockable container.</p>

<h3>Suspected Infection: The Practical Triggers</h3>
<ul>
<li>Purulent discharge, spreading erythema, malodour, or sloughy infected-appearing tissue</li>
<li>A wound being actively treated for infection, or awaiting culture results</li>
<li>Known colonisation with resistant organisms (MRSA, Pseudomonas) — follow your local policy</li>
<li>Uncontrolled diabetes or immunosuppression with broken skin, where infection risk is high</li>
<li>Confirmed dermatophyte infection being treated — treat material as infectious for the course of treatment</li>
</ul>

<h3>When Genuinely Unsure</h3>
<p>The decision tree ends with a rule: if you are still unsure after the four questions, use the <strong>clinical stream</strong> and raise the item at your next team discussion. Never resolve uncertainty by defaulting to general waste. If a particular item recurs — a dressing type, a procedure, a packaging material — photograph it, note the treatment, and confirm the classification with your waste contractor once, in writing, so the whole team can follow it thereafter.</p>

<h3>Training Your Team to Use the Tree</h3>
<ul>
<li>Print the decision tree and display it at every waste station</li>
<li>Run a monthly spot-check: hold up three items from the week''s treatments and ask staff which stream each belongs in</li>
<li>Update the item guide whenever you introduce a new product, dressing, or procedure</li>
<li>New starters shadow an experienced practitioner for their first week of waste disposal</li>
</ul>'),

  ('Waste Classification for Podiatry: Clinical, Offensive, and Municipal Streams',
   'Auditing Your Segregation: A Practice Walkthrough', 15, 3,
'<h2>Why Audit Your Classification</h2>
<p>Classification is only real if it happens every time, for every item, by every member of staff. The way to know is to audit. A segregation audit takes fifteen minutes, and it tells you exactly where your practice is leaking compliance and money.</p>

<h3>The Fifteen-Minute Segregation Audit</h3>
<p>Walk your treatment room and waste storage area with this checklist:</p>

<h4>Step 1: Inspect the bags before collection</h4>
<ul>
<li>Open (carefully) or visually inspect the top of each bag at changeover: does anything in the orange bag look like clean packaging or uncontaminated paper?</li>
<li>Does anything in the tiger bag look like it came from an infected patient?</li>
<li>Is anything in the black bag stained with blood or fluids? (A yes means a classification error that just became an incident)</li>
</ul>

<h4>Step 2: Check the sharps containers</h4>
<ul>
<li>Any sharps visible in any waste bag? (Stop and fix immediately — this is an injury risk to waste handlers and a legal breach)</li>
<li>Lid colours correct for the treatments performed in that room?</li>
<li>Fill levels at or below the fill line? Labels dated on assembly?</li>
</ul>

<h4>Step 3: Interview the team</h4>
<p>Ask each staff member the four decision-tree questions against three real items from this week. Note who hesitates — hesitation identifies the training need, not the failure.</p>

<h4>Step 4: Record and act</h4>
<table>
<thead>
<tr><th>Finding</th><th>Typical Cause</th><th>Corrective Action</th></tr>
</thead>
<tbody>
<tr><td>Clean wrappers in orange bag</td><td>Habit; bin too far away</td><td>Reposition general bin beside couch; retrain</td></tr>
<tr><td>Infected dressings in tiger bag</td><td>Infection status not communicated</td><td>Add infection-status flag to patient notes workflow</td></tr>
<tr><td>Sharps in waste bag</td><td>Container overfilled or absent at point of use</td><td>Immediate container check; incident logged</td></tr>
<tr><td>Staff unsure on PPE streams</td><td>No visual reference</td><td>Display decision tree at waste stations (Module 7 covers PPE)</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Frequency</h3>
<p>Monthly suits most practices. Audit more often when you introduce a new procedure, when a new staff member starts, or after any finding that suggests a systemic gap. Keep completed checklists in your waste management file — they are exactly the evidence an EHO wants to see.</p>
</div>

<h3>Common Audit Findings in Podiatry</h3>
<ul>
<li><strong>Over-segregation of PPE:</strong> clean gloves and aprons from non-clinical tasks going into the orange bag. Costs money, no safety benefit.</li>
<li><strong>Under-segregation of fungal material:</strong> dermatophyte nail material going into tiger bags throughout a course of treatment. Should be clinical while infection is confirmed or suspected.</li>
<li><strong>Couch roll confusion:</strong> uncontaminated couch roll is municipal; fluid- or debris-contaminated couch roll from non-infected patients is offensive. Staff frequently default to one bin for all of it.</li>
<li><strong>Sharps drift:</strong> nail nippers and burrs treated as "not really sharps". Any instrument edge that can puncture skin belongs in the sharps container once discarded.</li>
</ul>

<h3>Your Classification Competence Check</h3>
<ol>
<li>State the one question that decides between clinical and offensive waste.</li>
<li>Name the correct stream for nail clippings from a non-infected patient.</li>
<li>Name the correct container for a needle that drew up local anaesthetic.</li>
<li>State the safe default when unsure, and the two people you can escalate to.</li>
<li>List three triggers that make you treat a patient''s waste as suspected-infectious.</li>
</ol>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now classify every item a podiatry practice produces using the three streams and the four-question decision tree, and you can audit your segregation. Module 3 maps these streams onto the HTM 07-01 colour-coding system — the framework your waste contractor and your inspector both work from.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-podiatry-practitioners'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

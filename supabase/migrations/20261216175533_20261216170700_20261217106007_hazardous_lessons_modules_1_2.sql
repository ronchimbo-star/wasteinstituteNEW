/*
# Populate lessons for Managing Hazardous Waste (Tattoo & Piercing Studios) modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
   the "Managing Hazardous Waste in Tattoo & Piercing Studios" course, matching the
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
  ('The Legal Framework for Hazardous Waste in Tattoo Studios: Duty of Care, COSHH, and HTM 07-01',
   'You Are a Hazardous Waste Producer: What the Law Requires', 20, 1,
'<h2>Your Legal Status</h2>
<p>When a tattoo needle punctures skin, your studio becomes a <strong>waste producer</strong> under Section 34 of the Environmental Protection Act 1990 — and because your waste is contaminated with blood and chemicals, much of it is legally <strong>hazardous waste</strong> under the Hazardous Waste Regulations 2005. That dual status carries doubled duties: the general Duty of Care every waste producer holds, plus specific hazardous waste obligations around coding, consignment notes, and retention periods.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Hiring a registered waste carrier does not transfer your legal responsibility. If your waste is mismanaged downstream and traced back, <strong>you</strong> are interviewed as the producer. For hazardous waste, your consignment notes are your proof — and they must be retained for <strong>three years</strong>.</p>
</div>

<h3>The Five Layers of Law</h3>
<p>Hazardous waste obligations in a tattoo studio come from five overlapping sources:</p>

<table>
<thead>
<tr><th>Layer</th><th>What It Governs</th><th>Enforced By</th></tr>
</thead>
<tbody>
<tr><td>Environmental Protection Act 1990 (s.34)</td><td>The Duty of Care for all waste producers</td><td>Environment Agency</td></tr>
<tr><td>Hazardous Waste Regulations 2005</td><td>Classification, coding (EWC), consignment notes, three-year retention</td><td>Environment Agency</td></tr>
<tr><td>Control of Substances Hazardous to Health Regulations 2002 (COSHH)</td><td>Risks from inks, disinfectants, solvents, and fixatives — including their storage and disposal</td><td>Health and Safety Executive / local authority</td></tr>
<tr><td>Controlled Waste Regulations 2012</td><td>Which wastes are controlled, clinical, or hazardous</td><td>Environment Agency / local authority</td></tr>
<tr><td>HTM 07-01 guidance</td><td>The colour-coding and segregation standard for healthcare-type waste</td><td>Applied via Duty of Care and waste contracts</td></tr>
</tbody>
</table>

<h3>What the Hazardous Waste Regulations 2005 Require</h3>
<ul>
<li>Correctly <strong>classify and code</strong> your waste using European Waste Catalogue (EWC) codes — healthcare wastes sit in the <strong>18 01 xx</strong> chapter; mixed municipal wastes like 20 03 01 appear for non-clinical streams</li>
<li>Register as a hazardous waste producer where your premises consign hazardous waste (exemptions exist in some cases — check with your waste contractor or the EA guidance)</li>
<li>Move hazardous waste with a <strong>consignment note</strong> describing the waste, its code, and its quantity</li>
<li>Retain consignment notes for <strong>three years</strong></li>
<li>Ensure waste goes to an <strong>appropriately permitted facility</strong> via a registered carrier</li>
</ul>

<div class="callout callout-warning">
<h3>COSHH Applies to Your Disposal Too</h3>
<p>Under COSHH 2002, your risk assessments must cover exposure to hazardous substances in your studio — tattoo inks, green soap concentrates, disinfectants, and cleaning chemicals. The assessment does not stop at use: it must cover <strong>storage and disposal</strong> of these substances. An ink or disinfectant handled perfectly during a session but poured down a drain or binned afterwards is still a COSHH failure.</p>
</div>

<h3>Employer vs Artist Responsibilities</h3>
<ul>
<li><strong>Studio owners</strong> must provide classification systems, compliant containers, training, COSHH assessments, and the waste contract</li>
<li><strong>Artists</strong> must segregate correctly at the point of use, follow the disposal routine, and report spills, injuries, and near-misses</li>
<li><strong>Everyone</strong> holds duties — "the owner handles the waste" is not a defence when an inspector traces a misclassified consignment to its source</li>
</ul>

<h3>Practical Exercise</h3>
<p>Write down your studio''s legal position: whether you need hazardous waste producer registration (ask your contractor), which wastes you produce that could be hazardous, which chemical products you stock (inks, disinfectants, concentrates), and where your COSHH assessments and safety data sheets currently live. This becomes page one of your hazardous waste file.</p>'),

  ('The Legal Framework for Hazardous Waste in Tattoo Studios: Duty of Care, COSHH, and HTM 07-01',
   'Duty of Care in Detail: Classify, Segregate, Store, Transfer, Document', 15, 2,
'<h2>The Five Pillars — Hazardous Edition</h2>
<p>Your Duty of Care breaks into five obligations, each with a hazardous-waste-specific edge that ordinary waste producers do not face.</p>

<h4>1. Classification</h4>
<p>You must correctly identify whether each waste stream is hazardous, clinical (infectious), offensive, or municipal. Tattoo studio sharps and blood-contaminated consumables are typically classified and coded within the healthcare waste chapter — commonly EWC 18 01 xx — while unused chemical products and contaminated packaging may take different codes. <strong>Your waste contractor confirms the exact coding for your streams</strong>; guessing codes on consignment paperwork is a compliance failure.</p>

<h4>2. Segregation</h4>
<p>Hazardous and clinical waste must be separated from municipal waste at the point of use — and different hazardous streams separated from each other where your contractor requires it (e.g. sharps vs liquid chemical waste). Mixing streams contaminates the whole container, turning a compliant bag into a rejected, misclassified load.</p>

<h4>3. Storage</h4>
<p>Hazardous and clinical waste awaiting collection must be stored in a <strong>secure, locked, easily cleansable area</strong> with a biohazard sign displayed. Incompatible substances must not be stored where they can react — chemical storage follows your COSHH assessment. You remain liable for the waste (and any harm it causes) while it is on your premises.</p>

<h4>4. Transfer</h4>
<p>Hazardous waste moves only with a <strong>consignment note</strong>, carried by a <strong>registered waste carrier</strong>, to a <strong>permitted facility</strong>. Non-hazardous streams move with a waste transfer note (retained two years). Verify carrier registration before the first collection and re-verify at least annually.</p>

<h4>5. Documentation</h4>
<p>Retain <strong>hazardous waste consignment notes for three years</strong> and transfer notes for two. Inspectors treat missing paperwork as evidence of non-compliance even where day-to-day handling was correct.</p>

<div class="callout callout-info">
<h3>Chain of Custody</h3>
<p>Consignments are tracked from your premises through carrier and transfer stations to final treatment. The three-year retention period exists so that any point in that chain can be audited back to you. Your notes are not receipts — they are your legal defence.</p>
</div>

<h3>What "Documentation" Means Day to Day</h3>
<ul>
<li><strong>Consignment notes</strong> for hazardous collections — three years, chronological</li>
<li><strong>Transfer notes</strong> for non-hazardous collections — two years</li>
<li>A written <strong>waste policy</strong> including hazardous classification decisions</li>
<li><strong>COSHH assessments</strong> and safety data sheets for every ink, disinfectant, and chemical stocked</li>
<li><strong>Training records</strong> for every artist and cleaner</li>
<li>An <strong>accident book</strong> entry for every sharps injury and chemical exposure incident</li>
</ul>

<h3>Consequences of Getting It Wrong</h3>
<table>
<thead>
<tr><th>Failure</th><th>Immediate Consequence</th><th>Longer-Term Risk</th></tr>
</thead>
<tbody>
<tr><td>No consignment notes for hazardous streams</td><td>Failed inspection; contractor refuses collection</td><td>Prosecution under Hazardous Waste Regulations 2005</td></tr>
<tr><td>Wrong EWC code on paperwork</td><td>Rejected loads; re-classification costs</td><td>Investigation of your studio''s classification system</td></tr>
<tr><td>Chemicals poured to drain</td><td>Water company enforcement; contractor contract risk</td><td>COSHH prosecution; pollution liability</td></tr>
<tr><td>Unregistered or lapsed carrier</td><td>Your waste becomes your liability wherever it ends up</td><td>Prosecution as producer under EPA 1990</td></tr>
<tr><td>No COSHH assessment for inks/disinfectants</td><td>HSE/local authority enforcement</td><td>Uninsurable exposure claims after an incident</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Audit your documentation within a five-minute reach test: last three consignment or transfer notes, carrier registration details, COSHH assessments with SDS file, and your written waste policy. Any "no" answer is your first gap — and the first thing an inspector will request.</p>'),

  ('The Legal Framework for Hazardous Waste in Tattoo Studios: Duty of Care, COSHH, and HTM 07-01',
   'Inspections, Enforcement, and Your Hazardous Waste File', 15, 3,
'<h2>Who Inspects You and Why</h2>
<p>Hazardous waste studios face the widest inspection surface: local authority Environmental Health Officers for byelaws and registration conditions, the Environment Agency for hazardous waste documentation and trace-backs, the HSE for COSHH and accidents, and water companies for drain discharges. Insurers add a fifth pressure point, asking about hazardous waste compliance at renewal.</p>

<h3>What Triggers Each Inspector</h3>
<ul>
<li><strong>EHO:</strong> routine registration inspections, complaints, renewal applications</li>
<li><strong>Environment Agency:</strong> fly-tipping traced to you, consignment note audits, carrier checks</li>
<li><strong>HSE/local authority:</strong> reported sharps injuries, chemical exposure incidents, COSHH complaints</li>
<li><strong>Water company:</strong> pigment or solvent discharges detected in the drain network</li>
</ul>

<h3>The Inspector''s First Five Questions</h3>
<ol>
<li>"Show me your sharps containers and clinical bags" — correct colours, under fill lines, correctly assembled?</li>
<li>"Show me your consignment notes" — complete, correctly coded, retained three years?</li>
<li>"Show me your COSHH assessments" — for inks, disinfectants, and cleaning chemicals, with SDS attached?</li>
<li>"Where do you store waste and chemicals?" — locked, signed, incompatible substances separated?</li>
<li>"Show me your training records" — every artist, covering classification and the disposal routine?</li>
</ol>

<div class="callout callout-warning">
<h3>The Documentation Gap</h3>
<p>The most common inspection failure in hazardous-waste-producing studios is not visible mishandling — it is <strong>missing documentation</strong>, above all absent or out-of-date COSHH assessments and unfiled consignment notes. Studios that handle waste correctly daily still fail because they cannot prove it. Build the file before anyone asks for it.</p>
</div>

<h3>Building Your Hazardous Waste File</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Frequency</th></tr>
</thead>
<tbody>
<tr><td>Legal position</td><td>Producer registration status, waste streams, EWC codes agreed with contractor</td><td>Annually</td></tr>
<tr><td>Waste policy</td><td>Written procedures covering every module of this course</td><td>Annually</td></tr>
<tr><td>COSHH</td><td>Assessments + SDS for every product stocked</td><td>On any product change + annual review</td></tr>
<tr><td>Waste contract</td><td>Carrier registration, streams accepted, collection schedule</td><td>On change + annual verification</td></tr>
<tr><td>Consignment notes</td><td>All hazardous notes, three years; transfer notes, two years</td><td>Every collection</td></tr>
<tr><td>Training</td><td>Per artist and cleaner, induction + refreshers</td><td>On induction + annually</td></tr>
<tr><td>Incidents</td><td>Injuries, spills, exposures, drain incidents — with actions closed</td><td>On occurrence</td></tr>
<tr><td>Audits</td><td>Monthly and quarterly checklists, findings closed with evidence</td><td>Monthly/quarterly</td></tr>
</tbody>
</table>

<h3>Enforcement Escalation</h3>
<p>Enforcement escalates from informal advice through improvement notices to prosecution — and hazardous waste offences carry unlimited fines and, in serious cases, personal liability for studio directors. Most enforcement never reaches prosecution: the studios that avoid it are those that can produce a complete, current file quickly and confidently.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You now hold the legal foundation: producer status, the five Duty of Care pillars in their hazardous-waste form, COSHH obligations, and what every inspector type expects. Module 2 turns to the practical question underneath all of it — which stream is which.</p>
</div>'),

  ('Waste Classification for Tattoo Studios: Clinical, Offensive, Hazardous, and Municipal Streams',
   'The Four Streams and the Question That Decides Them', 20, 1,
'<h2>Four Streams, One Question</h2>
<p>Hazardous-waste-course studios manage four streams: <strong>clinical/infectious</strong>, <strong>offensive/hygiene</strong>, <strong>hazardous (chemical)</strong>, and <strong>municipal</strong>. Every item in your studio lands in exactly one of them, decided by a single question: <strong>what has this item contacted, and what is it made of?</strong></p>

<div class="callout callout-info">
<h3>The Decision Logic</h3>
<p><strong>1)</strong> Sharp or chemical product? → sharps container or chemical route. <strong>2)</strong> Otherwise: did it contact blood, bodily fluid, used ink, or the client''s skin? → clinical. <strong>3)</strong> Unpleasant but non-infectious? → offensive. <strong>4)</strong> Clean and dry? → municipal. Grey zones exist — and this module teaches you where they are and how to close them with your contractor.</p>
</div>

<h3>Clinical (Infectious) Waste</h3>
<p>Waste contaminated with blood or bodily fluids. Your largest regulated stream:</p>
<ul>
<li><strong>Used needles, cartridges, blades, razors, piercing needles</strong> — always sharps, always clinical</li>
<li><strong>Bloodied gloves, wipes, gauze, paper towels, couch roll</strong></li>
<li><strong>Ink caps and mixing pots</strong> with residual ink</li>
<li><strong>Used stencil paper</strong>, used single-use grips, tips, and tubes</li>
</ul>
<p>Clinical waste from studios is typically coded within EWC <strong>18 01 xx</strong> (healthcare wastes). Your contractor confirms the precise code — commonly 18 01 03 for wastes whose collection and disposal is subject to special requirements (infectious), or 18 01 04 for other wastes where nitrile gloves and similar non-hazardous items apply. Never guess; get the codes in writing.</p>

<h3>Hazardous (Chemical) Waste</h3>
<p>This stream separates the hazardous-waste course from basic clinical setup. It covers:</p>
<ul>
<li><strong>Expired or unused tattoo ink</strong> — sealed bottles are unused chemical products, handled per COSHH and collected separately</li>
<li><strong>Concentrated disinfectants and solvents</strong> past use or unwanted</li>
<li><strong>Fixatives and other chemical consumables</strong> no longer needed</li>
<li><strong>Contaminated packaging from chemical products</strong>, where your contractor requires it in the chemical stream</li>
</ul>
<p>Some chemical waste from studios may itself be classified hazardous under the Hazardous Waste Regulations 2005 with its own EWC code — <strong>check with your waste contractor</strong> and record every code in your waste policy.</p>

<h3>Offensive/Hygiene Waste</h3>
<p>Non-infectious waste that may cause offence by appearance or odour — the <strong>tiger-striped bag</strong> stream (yellow bag with black stripe). For studios it is a narrow stream: non-bloodied PPE from cleaning tasks, staff/client hygiene waste. Where a studio genuinely produces little free-flowing blood, some consumables may move from clinical to offensive — but only with your contractor''s written agreement based on your actual procedures. When in doubt: clinical.</p>

<h3>Municipal (General) Waste</h3>
<p>Clean, dry, uncontaminated waste: needle packaging, glove boxes, clean paper towels, shipping cartons, unused stencil off-cuts. Black bags via your commercial trade waste contract — safe only when upstream segregation is perfect.</p>

<h3>Quick Reference: Common Studio Items</h3>
<table>
<thead>
<tr><th>Item</th><th>Stream</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Used tattoo needle/cartridge</td><td>Clinical sharps</td><td>Blood and skin contact</td></tr>
<tr><td>Used piercing needle and receiving tube</td><td>Clinical sharps</td><td>Blood contact</td></tr>
<tr><td>Ink cap with residual ink</td><td>Clinical</td><td>Used pigment contacting session</td></tr>
<tr><td>Expired sealed ink bottle</td><td>Chemical (possibly hazardous)</td><td>Unused chemical product — COSHH route</td></tr>
<tr><td>Concentrated disinfectant, discontinued</td><td>Chemical (possibly hazardous)</td><td>Unused chemical product</td></tr>
<tr><td>Bloodied glove</td><td>Clinical</td><td>Blood contact</td></tr>
<tr><td>Glove from bathroom cleaning (no blood/ink)</td><td>Offensive</td><td>Unpleasant, non-infectious</td></tr>
<tr><td>Clean glove wrapper</td><td>Municipal</td><td>No contamination</td></tr>
<tr><td>Autoclave pouch outer (clean)</td><td>Municipal</td><td>Never contacted the item''s dirty side</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Cost and Consequence Asymmetry</h3>
<p>Clinical and chemical disposal costs several times municipal disposal — but one bloodied item in a black bag is a compliance failure, and one ink bottle in a yellow bag contaminates a load. Accurate segregation is both the legal and the economical answer. When classification is genuinely uncertain, the safe default is the <strong>clinical or chemical route</strong> — never municipal.</p>
</div>'),

  ('Waste Classification for Tattoo Studios: Clinical, Offensive, Hazardous, and Municipal Streams',
   'EWC Codes, Consignment Notes, and Decision Rules', 15, 2,
'<h2>EWC Codes Without the Headache</h2>
<p>The European Waste Catalogue assigns every waste a six-digit code. You do not need to memorise the catalogue — you need to know which codes your contractor has assigned to <strong>your</strong> streams and to use them consistently:</p>

<table>
<thead>
<tr><th>Studio Stream</th><th>Typical EWC Chapter</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td>Sharps and infectious clinical waste</td><td>18 01 xx</td><td>Healthcare wastes; 18 01 03 for special-requirement infectious items — confirm with contractor</td></tr>
<tr><td>Non-infectious healthcare-type items (e.g. certain gloves, dressings)</td><td>18 01 04 or similar</td><td>Contractor confirms which items qualify</td></tr>
<tr><td>Offensive hygiene waste</td><td>Per contractor schedule</td><td>Often coded within 20 xx or 18 01 04 groups depending on contractor</td></tr>
<tr><td>Unused/expired inks and chemicals</td><td>Chemical waste codes per SDS/contractor</td><td>May be hazardous with consignment notes</td></tr>
<tr><td>Municipal trade waste</td><td>20 03 01 and similar</td><td>Mixed municipal wastes from commercial premises</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Code Rule</h3>
<p>Codes belong in writing, from your contractor, in your waste policy. A code remembered from a forum post or copied from another studio''s note is how misdescribed consignments happen. If your contractor changes, re-confirm every code — carriers code differently.</p>
</div>

<h3>Consignment Notes: When and How</h3>
<p>Where your streams are consignable hazardous waste, every movement needs a consignment note completed at the point of transfer, describing the waste, its EWC code, its quantity, and the parties. Practical rules:</p>
<ul>
<li>Check <strong>before collection day</strong> whether this collection needs consignment notes or transfer notes — your contractor''s schedule tells you which streams are which</li>
<li>Check descriptions match reality: if the note says two boxes of sharps and you hand over three, stop and correct it</li>
<li>Retain consignment notes <strong>three years</strong>, transfer notes <strong>two years</strong>, filed chronologically on the premises</li>
<li>If you produce hazardous waste regularly, you may need to register (or hold a waiver) as a hazardous waste producer — <strong>ask your contractor</strong> and record the answer</li>
</ul>

<h3>Worked Examples: The Difficult Items</h3>

<h4>A wipe with ink used to clean the cartridge mid-session</h4>
<p>Contacted used ink and skin-adjacent material. <strong>Clinical.</strong></p>

<h4>An unopened bottle of a discontinued ink</h4>
<p>Sealed chemical product. <strong>Chemical route</strong> — contractor collection, possibly hazardous with consignment note. Never a bag, never the drain.</p>

<h4>The cardboard box sterile cartridges arrive in</h4>
<p>Clean and dry. <strong>Municipal.</strong></p>

<h4>A nitrile glove used to wipe the chair armrest after a bloodied session</h4>
<p>Blood contact. <strong>Clinical.</strong> The same glove used on a bathroom sink is <strong>offensive</strong> at most — confirm the cleaning-waste rule once with your contractor.</p>

<h4>Rinse water from cleaning used grips before reprocessing</h4>
<p>Genuine grey zone — blood-containing rinse water must not go to drains in quantity. Use your contractor''s guidance: many studios use gauze to capture residue (clinical) and treat final rinse water under dilution rules the water company accepts. <strong>Decide this once, in writing.</strong></p>

<div class="callout callout-warning">
<h3>When Genuinely Unsure</h3>
<p>The safe default is the <strong>clinical stream</strong> for anything skin/blood/ink-adjacent, and the <strong>chemical route</strong> for anything that is or was a chemical product. Never place an uncertain item in municipal waste. Photograph it, note the procedure that produced it, and get the answer from your contractor — then add it to the studio''s written decision list.</p>
</div>

<h3>Staff Decision Tree</h3>
<ol>
<li><strong>Is it a sharp?</strong> Needle, cartridge, blade, razor, piercing needle — sharps container, never a bag</li>
<li><strong>Is it or was it a chemical product?</strong> Unused ink, disinfectant, solvent — chemical route per contractor</li>
<li><strong>Did it contact blood, fluid, used ink, or client skin?</strong> — yellow clinical bag</li>
<li><strong>Unpleasant but clean of blood/ink?</strong> — tiger bag (offensive), per your contractor''s written rule</li>
<li><strong>Clean and dry?</strong> — black bag, municipal</li>
<li><strong>Still unsure?</strong> — clinical (or chemical for product-like items), and raise it at the next team catch-up</li>
</ol>

<h3>Practical Exercise</h3>
<p>Write to your contractor for the four confirmations this module depends on: EWC codes for your streams, which streams need consignment notes, whether you need producer registration, and your cleaning-waste grey-zone rules. File the replies in your waste policy — they are the foundation of every classification decision your team makes.</p>'),

  ('Waste Classification for Tattoo Studios: Clinical, Offensive, Hazardous, and Municipal Streams',
   'Building the Four-Stream Segregation System', 15, 3,
'<h2>Containers Per Stream</h2>
<p>A hazardous-capable studio needs the full container set, positioned so the right choice is the easy choice:</p>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Where</th></tr>
</thead>
<tbody>
<tr><td>Clinical sharps</td><td>Yellow-lidded BS EN-approved sharps container</td><td>One per workstation, point of use</td></tr>
<tr><td>Clinical soft waste</td><td>Yellow bags in lidded pedal bins</td><td>Every workstation and treatment washroom</td></tr>
<tr><td>Offensive waste</td><td>Tiger bags in lidded pedal bins</td><td>Bathrooms, staff areas — where your rule puts them</td></tr>
<tr><td>Chemical waste</td><td>Contractor-supplied sealed chemical containers</td><td>Secure chemical storage point, per COSHH layout</td></tr>
<tr><td>Municipal</td><td>Black bags in a separate bin</td><td>Physically separated from clinical bins</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Never Side by Side</h3>
<p>Clinical and municipal bins standing together guarantee the closest-bin error. Where multiple streams must share a room, differentiate by colour, lid, label, and position — artists should be able to choose the right bin with peripheral vision, not conscious thought.</p>
</div>

<h3>Bag Discipline Across Streams</h3>
<ul>
<li><strong>Yellow</strong> for clinical — sealed at three-quarters, swan-necked, labelled at sealing</li>
<li><strong>Tiger</strong> for offensive — same sealing rules; never used as an "overflow" for clinical</li>
<li><strong>Chemical containers</strong> — sealed, labelled with content and studio name, stored per COSHH; never decanted between containers</li>
<li><strong>Black</strong> for municipal — absolutely nothing bloodied, inky, or chemical</li>
<li>Bags changed at least once every working day (byelaw standard); chemical containers only when full or per contractor schedule</li>
</ul>

<h3>Labelling and Documentation Links</h3>
<p>Every container leaving the studio ties to paperwork:</p>
<ul>
<li>Clinical bags labelled with the studio name at sealing — matching the transfer note description</li>
<li>Sharps containers labelled with studio name and date of first use; closure date added when locked</li>
<li>Chemical containers labelled with contents per contractor instruction — the label description must match the consignment note exactly</li>
</ul>

<h3>Your Segregation Setup Checklist</h3>
<ol>
<li>Every workstation has its own sharps container and clinical pedal bin</li>
<li>Offensive stream set up where your contractor''s rule puts it, with tiger bags stocked</li>
<li>Chemical storage point exists, secure, with contractor containers in place</li>
<li>EWC codes, consignment-note rules, and grey-zone decisions are written in the waste policy</li>
<li>Decision tree displayed at every waste station</li>
<li>Municipal bins physically separated from all regulated streams</li>
<li>Closing routine covers sealing, labelling, and moving every stream</li>
</ol>

<h3>Practical Drill</h3>
<p>Run a classification drill with your team this week: lay out ten real items (safely — nothing sharp loose) and have each artist call the stream aloud. Log wrong answers and close each with a system fix — a clearer notice, a moved bin, a decided grey zone. Repeat monthly; this drill is your best defence against classification drift.</p>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>Your studio now classifies four streams correctly and holds the written code and consignment framework behind them. Module 3 maps the HTM 07-01 colour-coding system container by container — orange, yellow, tiger, purple, blue, and black — onto your studio.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'managing-hazardous-waste-tattoo-piercing-studios'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
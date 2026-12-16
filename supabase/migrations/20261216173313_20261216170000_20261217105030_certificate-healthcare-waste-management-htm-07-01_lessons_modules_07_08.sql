/*
# Populate lessons for HTM 07-01 Certificate course modules 7-8

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 7 and 8 of the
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
  ('Cytotoxic and Cytostatic Waste: The Purple Stream and High-Temperature Incineration',
   'The Purple Stream: What It Is and Why It Is Different', 20, 1,
'<h2>The Zero-Tolerance Stream</h2>
<p>Cytotoxic and cytostatic medicines damage or destroy cells — that is their therapeutic purpose in chemotherapy, and it is exactly why the waste they contaminate is treated as hazardous with no tolerance for error. Every item that has contacted a cytotoxic or cytostatic medicine must be segregated into the purple stream and sent for high-temperature incineration at a suitably permitted facility.</p>

<div class="callout callout-danger">
<h3>The Contamination Rule That Changes Everything</h3>
<p>Failure to segregate cytotoxic and/or cytostatic medicines from other medicines means the <strong>entire medicinal waste stream must be classified as hazardous</strong>. A single cytotoxic item in a blue medicine container or a general pharmaceutical bin contaminates everything in it — converting a non-hazardous stream into a hazardous one, with specialist disposal costs and compliance exposure.</p>
</div>

<h3>What Makes a Medicine Cytotoxic or Cytostatic?</h3>
<p>The classification is defined by hazard properties associated with cell damage:</p>
<table>
<thead>
<tr><th>Hazard Property</th><th>Meaning</th></tr>
</thead>
<tbody>
<tr><td>HP6</td><td>Acute toxicity</td></tr>
<tr><td>HP7</td><td>Carcinogenic</td></tr>
<tr><td>HP10</td><td>Toxic for reproduction</td></tr>
<tr><td>HP11</td><td>Mutagenic</td></tr>
<tr><td>HP5</td><td>Specific target organ toxicity (potentially relevant)</td></tr>
</tbody>
</table>
<p>Medicines without these hazard properties are classified as non-hazardous waste. Your pharmacy or medicines information service should maintain the definitive list for your organisation; when a new medicine arrives, its cytotoxic status must be established <strong>before</strong> the first dose is administered — because the waste stream must exist from that moment.</p>

<h3>What Goes in the Purple Stream</h3>
<ul>
<li><strong>Purple-topped sharps containers:</strong> needles, syringes, and any sharps that contacted cytotoxic/cytostatic medicines — including preparation needles</li>
<li><strong>Purple bags (often purple/yellow striped):</strong> IV tubing, gloves, aprons, absorbent pads, and other items contaminated with the drugs</li>
<li><strong>Contaminated packaging and spill debris</strong> from cytotoxic preparation areas</li>
</ul>

<h3>Treatment: High-Temperature Incineration</h3>
<p>Wastes containing cytotoxic or cytostatic medicines require high-temperature incineration — at temperatures greater than 1,000°C — at a facility permitted for that waste. This is the most demanding (and expensive) treatment route in healthcare waste, which is why the stream must be kept tight: only genuinely cytotoxic-contaminated items belong in it.</p>

<h3>Where the Stream Lives in Your Setting</h3>
<ul>
<li><strong>Oncology and haematology units:</strong> the highest-volume producers — preparation areas, infusion chairs, patient rooms</li>
<li><strong>Pharmacy aseptic units:</strong> preparation waste, contaminated PPE, rejected doses</li>
<li><strong>Day-treatment units and clinics:</strong> infusion-related waste at each chair position</li>
<li><strong>Prescribers and community settings:</strong> oral cytotoxic medicine handling — patient-returned tablets and contaminated packaging from home care</li>
</ul>

<div class="callout callout-info">
<h3>Personal Protective Equipment Is Part of the Stream</h3>
<p>Gloves and aprons worn during cytotoxic preparation or administration are contaminated by definition. They go in the purple bag, not the general or offensive stream — a rule that is missed more often than any other in this area.</p>
</div>

<h3>The Risk Beyond Compliance</h3>
<p>Cytotoxic exposure is an occupational health issue as well as an environmental one: handling contaminated items without precautions risks absorption through skin and mucous membranes. COSHH assessments must cover cytotoxic handling, and staff training must cover both the waste stream and the personal protection measures that go with it.</p>'),

  ('Cytotoxic and Cytostatic Waste: The Purple Stream and High-Temperature Incineration',
   'The Cytotoxic Decision Tree and Worked Scenarios', 15, 2,
'<h2>One Question Opens the Purple Stream</h2>
<p>The decision rule is absolute: <strong>has this item contacted a cytotoxic or cytostatic medicine — directly or through the patient''s bodily fluids under your policy?</strong> If yes, purple. There is no lower-risk fallback within the question; the only judgement is whether contact occurred.</p>

<h3>Worked Examples</h3>
<h4>A needle used to draw up chemotherapy before infusion</h4>
<p>Direct cytotoxic contact: <strong>purple-lidded sharps container</strong>.</p>

<h4>The giving set and IV tubing from a chemotherapy infusion</h4>
<p>Contaminated with the drug: <strong>purple bag</strong> (purple/yellow striped), not the orange or yellow stream.</p>

<h4>Gloves and apron worn by the nurse administering the infusion</h4>
<p>Contaminated PPE: <strong>purple bag</strong>. This is the most commonly missed item in cytotoxic segregation audits.</p>

<h4>An empty cytotoxic vial from preparation</h4>
<p>Contaminated packaging: <strong>purple stream</strong> as directed by your procedure — never rinsed, never repurposed, never general waste.</p>

<h4>A half-empty syringe of a cytotoxic drug found at the end of a shift</h4>
<p>Surplus cytotoxic medicine: treated as cytotoxic waste — dispose of into the purple stream per your medicines governance procedure, document the finding, and investigate why a dose was left unaccounted.</p>

<h4>A patient''s urine-contaminated pad within the cytotoxic excretion window your policy defines</h4>
<p>Many organisations treat patient excreta and heavily contaminated items as cytotoxic for a defined period after administration — typically 48 hours and beyond for some drugs, per local policy. Follow your organisation''s written window; if none exists, that gap is a finding. When unsure, the protective default is the purple stream, and confirm with your medicines governance team.</p>

<div class="callout callout-warning">
<h3>Non-Cytotoxic Medicines Are Not Purple</h3>
<p>The mirror error also matters: routing every medicine waste item to purple "to be safe" reclassifies your entire pharmaceutical stream as hazardous unnecessarily. Blue containers and yellow bags exist for non-cytotoxic medicines for a reason. Precision cuts both ways.</p>
</div>

<h3>The Decision Tree in Five Nodes</h3>
<ol>
<li>Is the item a sharp? → sharps container (purple lid if cytotoxic contact, yellow if other medicine/chemical contact, orange if neither)</li>
<li>Did it contact a cytotoxic/cytostatic medicine? → purple stream (bag or sharps container)</li>
<li>Is it PPE or consumables from a cytotoxic preparation/administration episode? → purple</li>
<li>Is it another medicine contamination? → yellow bag or blue container by hazard status</li>
<li>None of the above? → normal infectious/offensive/general rules apply</li>
</ol>

<h3>Building the Stream Before the Drug Arrives</h3>
<ul>
<li>New cytotoxic medicine approved? Add the purple stream to the ordering checklist: containers, bags, signage, PPE stock</li>
<li>Update the medicines list that drives staff training and the ward poster</li>
<li>Brief the cleaning team: their waste decisions in treatment areas depend on knowing which patients and areas are under cytotoxic protocols</li>
</ul>'),

  ('Cytotoxic and Cytostatic Waste: The Purple Stream and High-Temperature Incineration',
   'Purple Stream Protocols: Checklist, Spill Readiness, and Audit', 15, 3,
'<h2>Operating the Stream Day to Day</h2>
<p>This lesson converts the purple stream from a concept into a set of checklists and drills that hold up under audit and inspection.</p>

<h3>The Daily Purple Stream Checklist</h3>
<ol>
<li>Purple-lidded sharps container present and below fill line at every point where cytotoxic medicines are prepared or administered</li>
<li>Purple bags (purple/yellow striped) stocked at the same points</li>
<li>PPE used during handling is disposed of into the purple bag, not general waste</li>
<li>Containers labelled with point of origin and assembly/disposal dates</li>
<li>Bags closed with a swan-neck seal, within weight limits, origin-labelled</li>
<li>Storage area accepts cytotoxic waste separately and securely pending collection</li>
<li>Cleaning staff briefed on which areas are under cytotoxic protocols today</li>
</ol>

<h3>Spill Readiness</h3>
<p>A cytotoxic spill is both an environmental and an occupational exposure event. Your spill kit and drill should cover:</p>
<ul>
<li><strong>Restrict access</strong> and display the area as off-limits until decontaminated</li>
<li><strong>Full PPE</strong> — cytotoxic-rated gloves, gown, eye protection, and respiratory protection per your COSHH assessment</li>
<li><strong>Absorb and contain</strong> with spill-specific materials — never a dry cloth sweep</li>
<li><strong>Decontaminate</strong> the surface per product guidance</li>
<li><strong>All cleanup materials go into the purple stream</strong>, sealed and labelled</li>
<li><strong>Report and document</strong> the spill, exposure status of staff, and corrective actions</li>
</ul>

<div class="callout callout-danger">
<h3>Exposure First, Waste Second</h3>
<p>If a staff member is exposed during a spill, occupational health advice takes priority over cleanup sequencing. A contaminated surface can wait ten minutes; a mucosal exposure cannot.</p>
</div>

<h3>Monthly Audit Points</h3>
<table>
<thead>
<tr><th>Check</th><th>Pass Looks Like</th></tr>
</thead>
<tbody>
<tr><td>Stream presence</td><td>Purple containers stocked at every relevant point — no shared or improvised bins</td></tr>
<tr><td>Contamination integrity</td><td>No cytotoxic items found in blue containers, yellow bags, or general waste (sample via incident reports and spot checks)</td></tr>
<tr><td>PPE routing</td><td>Observation confirms contaminated gloves/aprons enter the purple bag</td></tr>
<tr><td>Labelling</td><td>Origin and dates complete on every container</td></tr>
<tr><td>Documentation</td><td>Consignment notes describe cytotoxic stream with correct codes; retained three years</td></tr>
<tr><td>Training currency</td><td>Every handler trained within the last 12 months, including new starters and bank staff</td></tr>
</tbody>
</table>

<h3>The Exercise: Trace One Dose</h3>
<p>Take one cytotoxic dose from pharmacy release to administration on paper, and list every item that becomes purple waste: vial and packaging, preparation needles and syringes, transfer devices, PPE at each step, administration set, dressing at the cannula site, and the gloves of everyone involved. Teams that complete this exercise rarely miss stream items again — the stream is visible as a chain, not a bin.</p>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>You now understand the hazard-property basis of the cytotoxic stream, its absolute segregation rule, and the daily protocols that keep it intact. Module 8 covers the other pharmaceutical streams — blue containers and the non-hazardous medicines you must keep out of purple.</p>
</div>'),

  ('Medicinal Waste: Blue Containers, Non-Hazardous Medicines, and Pharmaceutical Segregation',
   'Pharmaceutical Waste: The Blue, Yellow, and Purple Map', 20, 1,
'<h2>Three Containers, One Discipline</h2>
<p>Medicinal waste spans several containers, and choosing the wrong one is either a compliance failure or a needless cost. The map:</p>
<table>
<thead>
<tr><th>Container</th><th>Stream</th><th>Typical Contents</th></tr>
</thead>
<tbody>
<tr><td>Blue container</td><td>Non-hazardous pharmaceuticals (no sharps)</td><td>Time-expired, surplus non-hazardous medicines; out-of-date stock</td></tr>
<tr><td>Yellow bag/container</td><td>Infectious waste contaminated with non-hazardous pharmaceuticals or chemicals</td><td>Items with medicinal residue that also meet infectious-stream composition</td></tr>
<tr><td>Purple container</td><td>Cytotoxic/cytostatic medicines</td><td>Any item contacting cytotoxic/cytostatic drugs</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Governing Rule</h3>
<p>Failure to segregate cytotoxic and/or cytostatic medicines from other medicines means the <strong>entire medicinal waste stream needs to be classified as hazardous</strong>. One cytotoxic item in the blue container contaminates the whole container — and, if unnoticed, the whole batch.</p>
</div>

<h3>What Belongs in Blue</h3>
<ul>
<li><strong>Expired stock:</strong> out-of-date non-hazardous medicines from ward stock and pharmacy</li>
<li><strong>Surplus medicines:</strong> clinically unused but not patient-returned in contaminated form</li>
<li><strong>Non-hazardous medicines discontinued</strong> and removed from supply</li>
<li>No sharps, no cytotoxic items, no infected materials — ever</li>
</ul>

<h3>What Belongs in Yellow</h3>
<p>Where an item is contaminated with a non-hazardous medicine <strong>and</strong> falls within the infectious waste composition (for example, items from an infectious-source episode with medicinal residue), the yellow stream applies. Yellow containers also take infectious waste contaminated with chemicals. The medicine in question must be genuinely non-cytotoxic — verified against your organisation''s medicines list.</p>

<h3>The "Mirror Hazardous" Category</h3>
<p>Some medicines are classified as hazardous only above certain concentrations — the "mirror" entries in WM3. For these, classification depends on the concentration present in the waste. In practice: follow your organisation''s classification list, and where a medicine''s status is unclear, route it to the more protective stream and confirm with your pharmacy or waste contractor.</p>

<h3>Medicines That Commonly Cause Confusion</h3>
<ul>
<li><strong>Patient-returned medicines:</strong> often a mix of types; sort per pharmacy procedure — typically into the correct pharmaceutical stream by classification, with contaminated items handled per policy</li>
<li><strong>Controlled drugs:</strong> denaturing and disposal follow controlled-drugs governance first; the waste stream follows after legal destruction requirements are met</li>
<li><strong>Inhalers:</strong> contain propellants; some schemes separate them for specialist processing — check your contractor''s requirements</li>
<li><strong>Sharp-with-medicine combinations:</strong> the sharp goes to a sharps container by contamination (yellow lid for medicinal contact), never into the blue container</li>
</ul>

<div class="callout callout-warning">
<h3>Never in the Blue Container</h3>
<p>Sharps of any kind. Cytotoxic or cytostatic items of any kind. Anatomical material. Infectious-source waste. If a blue container is accumulating any of these, the problem is upstream at the point of disposal — retrain the station, not just the bin.</p>
</div>

<h3>Managing Expired Stock Routinely</h3>
<p>Pharmacy-led stock rotation should capture most expiries before they reach wards. The ward-level routine is a scheduled medicines audit: check dates, remove expired stock to the blue container, record the removal, and feed recurring expiry patterns back to procurement so over-ordering is fixed at source — waste minimisation applied to medicines, not just packaging.</p>'),

  ('Medicinal Waste: Blue Containers, Non-Hazardous Medicines, and Pharmaceutical Segregation',
   'Classifying Medicines: Decision Rules and Worked Examples', 15, 2,
'<h2>The Medicines Decision Sequence</h2>
<p>For any medicine-related waste item, run four questions in order:</p>
<ol>
<li><strong>Is it a sharp?</strong> → sharps container, colour by contamination (purple/yellow/orange lid rules from Module 4)</li>
<li><strong>Did it contact a cytotoxic/cytostatic medicine?</strong> → purple stream, always</li>
<li><strong>Is it a non-hazardous medicine, whole or surplus, with no sharps?</strong> → blue container</li>
<li><strong>Is it an item contaminated with a non-hazardous medicine within infectious composition?</strong> → yellow stream</li>
</ol>

<h3>Worked Examples</h3>
<h4>Six expired paracetamol tablets from ward stock</h4>
<p>Non-hazardous medicine, no sharps: <strong>blue container</strong>.</p>

<h4>An opened bottle of antibiotic suspension, discontinued treatment</h4>
<p>Non-hazardous surplus medicine: <strong>blue container</strong>, per your denaturing/formulation procedure if required locally.</p>

<h4>A used insulin pen needle</h4>
<p>Sharp with medicinal contact: <strong>yellow-lidded sharps container</strong>. The pen itself, if empty and not cytotoxic, is handled per local procedure — the needle is the stream-decisive item.</p>

<h4>An IV bag of a non-cytotoxic antibiotic, partially infused, from an infectious patient''s care</h4>
<p>Medicinal residue plus infectious source: <strong>yellow stream</strong>.</p>

<h4>A chemotherapy tablet found loose in a patient''s bedside drawer</h4>
<p>Cytotoxic: <strong>purple stream</strong>, handled with appropriate PPE, documented as a medicines management event as well as a waste decision.</p>

<h4>Patient-returned bag containing mixed tablets, one box of which is a cytotoxic medicine</h4>
<p>The cytotoxic item is removed to the purple stream; the remaining non-hazardous medicines can be sorted to blue per pharmacy procedure. If sorting is not possible safely, the protective default treats the mix as hazardous — confirm with your pharmacy team.</p>

<div class="callout callout-warning">
<h3>Concentration Uncertainty</h3>
<p>For mirror-hazardous medicines where classification depends on concentration, do not improvise. Route to the protective stream and verify against your organisation''s list before the next collection. A recurrent uncertainty should be resolved once, in writing, by pharmacy — not repeatedly, at bins, by guesswork.</p>
</div>

<h3>The Ward Poster Table</h3>
<table>
<thead>
<tr><th>You Are Disposing Of…</th><th>Use</th></tr>
</thead>
<tbody>
<tr><td>Expired/surplus non-hazardous medicines (no sharps)</td><td>Blue container</td></tr>
<tr><td>Anything that touched a cytotoxic drug</td><td>Purple</td></tr>
<tr><td>Medicine-contaminated infectious-stream item</td><td>Yellow</td></tr>
<tr><td>Needle that gave the medicine</td><td>Sharps container — yellow lid</td></tr>
<tr><td>Empty clean medicine packaging</td><td>General/recycling per local policy</td></tr>
</tbody>
</table>

<h3>Training and Verification</h3>
<ul>
<li>New medicine on the ward? Its waste classification reaches the ward before the drug does — poster updated, staff briefed</li>
<li>Monthly spot-check: ask two staff to classify three real medicine items from your setting</li>
<li>Audit blue containers visually: no sharps in apertures, no purple-contaminated items visible, labels current</li>
</ul>'),

  ('Medicinal Waste: Blue Containers, Non-Hazardous Medicines, and Pharmaceutical Segregation',
   'Pharmaceutical Waste Operations: Stock, Returns, and Audit', 15, 3,
'<h2>Managing the Streams as a System</h2>
<p>Pharmaceutical waste is generated by decisions made days or weeks before disposal — ordering, stock rotation, discharge planning. This lesson covers the operational routine that keeps the streams clean and the volumes low.</p>

<h3>The Medicines Waste Routine</h3>
<ol>
<li><strong>Weekly stock check:</strong> identify expired and surplus stock; remove to the blue container with a dated record</li>
<li><strong>Discharge planning:</strong> supply medicines in quantities that reduce surplus; arrange returns for unused supplies</li>
<li><strong>Returns handling:</strong> sort patient-returned medicines per pharmacy procedure; cytotoxic items to purple; contaminated items per policy</li>
<li><strong>Controlled drugs:</strong> governed by controlled-drugs procedures first — destruction witnesses, records, then the waste stream</li>
<li><strong>Container management:</strong> blue containers closed and labelled when not in active use; no overfill; origin identification complete</li>
</ol>

<h3>Blue Container Audit Checklist</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th></tr>
</thead>
<tbody>
<tr><td>Location</td><td>Present at every point where medicines are stored or administered</td></tr>
<tr><td>Integrity</td><td>Lid closes; no sharps visible; no cytotoxic items; no liquids leaking</td></tr>
<tr><td>Labelling</td><td>Origin and date identified per your documentation system</td></tr>
<tr><td>Fill level</td><td>Within container limits; closed when not in active use</td></tr>
<tr><td>Records</td><td>Consignment/transfer documentation describes pharmaceutical streams correctly</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Waste Minimisation Is a Medicines Issue</h3>
<p>The cheapest pharmaceutical waste is the medicine never wasted. Recurring expiry patterns, oversized discharge supplies, and duplicate ward stock are procurement findings, not bin findings. Feed your waste data into medicines governance meetings quarterly.</p>
</div>

<h3>Drill: The Returns Bag Sort</h3>
<p>Run a tabletop exercise with a simulated patient-returns bag containing: expired paracetamol, an unused inhaler, an empty pen with needle attached, and a cytotoxic tablet blister. Ask staff to route each item, then confirm: blue, blue (per inhaler policy), yellow-lidded sharps for the needle, purple for the cytotoxic blister. The exercise takes five minutes and prevents the most common returns-bag error — the cytotoxic item missed in the mix.</p>

<h3>Documentation Tie-In</h3>
<p>Pharmaceutical streams appear on consignment notes and transfer notes with their own descriptions. Your audit should reconcile three things: what the bins contained, what the documents said, and what the contractor collected. Divergence between any two is a finding — and the kind inspectors notice first.</p>

<h3>Escalation Paths</h3>
<ul>
<li>Unclear medicine classification → pharmacy/medicines information, resolved in writing</li>
<li>Cytotoxic item found in a non-purple stream → incident report, contamination assessment, corrective action</li>
<li>Container damaged or leaking → secondary containment, contractor notified, area decontaminated per COSHH assessment</li>
</ul>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>You can now map every medicine-related item to its correct container, manage returns and expired stock, and audit the pharmaceutical streams as a system. Module 9 covers anatomical waste — the stream with the strictest handling rules of all.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
/*
# Populate lessons for Aesthetics Sharps course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
   the "Sharps Safety and Disposal for Aesthetic Practices" course, matching the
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
  ('The Legal Framework for Aesthetic Sharps: Regulations, Duties, and Liability',
   'You Are a Waste Producer: What the Law Requires', 20, 1,
'<h2>Your Legal Status</h2>
<p>Every aesthetic practitioner who picks up a needle or blade is legally classified as a <strong>waste producer</strong> under the Environmental Protection Act 1990. This is not a label you can decline, delegate, or transfer. From the moment a needle is used for botulinum toxin, a dermal filler syringe is emptied, or a microblading blade is bloodied, the law treats you as the person responsible for that waste — all the way through to its final disposal.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Under Section 34 of the Environmental Protection Act 1990, your Duty of Care applies to <strong>everyone</strong> who produces, imports, carries, keeps, treats, or disposes of controlled waste. Hiring a licensed waste carrier does not transfer your legal responsibility — it fulfils part of it.</p>
</div>

<h3>The Four Layers of Law</h3>
<p>Your obligations come from four overlapping sources. You need to understand all four:</p>

<table>
<thead>
<tr><th>Layer</th><th>What It Governs</th><th>Enforced By</th></tr>
</thead>
<tbody>
<tr><td>Environmental Protection Act 1990</td><td>The Duty of Care for all waste producers</td><td>Environment Agency</td></tr>
<tr><td>Controlled Waste Regulations 2012</td><td>Which wastes are classified as controlled or hazardous</td><td>Environment Agency</td></tr>
<tr><td>Health and Safety (Sharp Instruments in Healthcare) Regulations 2013</td><td>Sharps injury prevention, safe disposal, and incident management</td><td>Health and Safety Executive / local authority</td></tr>
<tr><td>HTM 07-01 guidance</td><td>The colour-coding and segregation standard for healthcare waste</td><td>Applied via your Duty of Care and waste contracts</td></tr>
</tbody>
</table>

<h3>What the Sharps Regulations 2013 Require</h3>
<p>The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 place specific duties on employers and contractors working in healthcare — including aesthetic practice:</p>
<ul>
<li>Provide <strong>lockable, puncture-resistant sharps containers</strong> at the point of use</li>
<li><strong>Prohibit recapping</strong> unless a risk assessment has demonstrated it necessary and a safe device is used</li>
<li>Provide <strong>training</strong> for all staff who may be exposed to sharps</li>
<li>Document sharps injuries and maintain a defined <strong>follow-up pathway</strong></li>
<li>Provide information on the risks and safe use of sharps</li>
</ul>

<div class="callout callout-warning">
<h3>Penalties and Liability</h3>
<p>Breach of the Sharps Regulations 2013 is a criminal offence with unlimited fines. Beyond enforcement, improper sharps management exposes you to <strong>civil claims</strong> if a staff member contracts a bloodborne virus from a preventable injury. Your insurance may not cover you if you cannot demonstrate documented compliance.</p>
</div>

<h3>Employer vs Worker Responsibilities</h3>
<p>If you run a clinic, you have duties as an <strong>employer</strong>. If you work as an associate, contractor, or rent a chair, you have duties as a <strong>worker</strong> — and often both simultaneously:</p>
<ul>
<li><strong>Employers</strong> must provide compliant containers, training, risk assessments, and incident procedures</li>
<li><strong>Workers</strong> must use the systems provided, attend training, report injuries and near-misses, and not endanger others</li>
<li><strong>"The clinic owner handles it" is not a defence</strong> when an inspector asks questions. Every person in the injection chain holds legal duties</li>
</ul>

<h3>Practical Exercise</h3>
<p>Before moving to the next lesson, document your own legal position. Write down:</p>
<ol>
<li>Whether you practise as an employer, a worker, or both</li>
<li>Which sharps you use across a typical week (needles, blades, cartridges)</li>
<li>Which pharmaceutical streams they contact (botulinum toxin, fillers, blood)</li>
<li>Your current waste contract and who your registered carrier is</li>
</ol>
<p>Keep this document — it forms the first page of your sharps management file.</p>'),

  ('The Legal Framework for Aesthetic Sharps: Regulations, Duties, and Liability',
   'Duty of Care in Detail: Classify, Segregate, Store, Transfer', 15, 2,
'<h2>The Five Pillars</h2>
<p>Your Duty of Care under the Environmental Protection Act 1990 breaks down into five practical obligations. Each one is actionable, and each one is checked during inspections.</p>

<h4>1. Classification</h4>
<p>You must correctly identify what kind of waste you produce. For aesthetic practices, this means understanding that your sharps are not one waste type but several, depending on what pharmaceutical product they have contacted. A needle used for botulinum toxin is a different legal waste from a phlebotomy needle used for a blood draw.</p>

<h4>2. Segregation</h4>
<p>Once classified, waste must be separated into the correct containers at the point of use. HTM 07-01 defines the colour code; your Duty of Care makes following it a legal obligation, not a best practice suggestion. Mixing streams is a compliance failure even if no one is harmed.</p>

<h4>3. Storage</h4>
<p>Sealed sharps containers must be stored securely — in a lockable area away from patient and public access — until collection. You are legally responsible for the waste while it is on your premises, including for any harm caused if a member of the public accesses it.</p>

<h4>4. Transfer</h4>
<p>Waste must only be handed to <strong>registered waste carriers</strong>, and every transfer must be accompanied by the correct documentation: hazardous waste consignment notes for sharps waste. You must verify the carrier''s registration before the first collection and check it periodically thereafter.</p>

<h4>5. Documentation</h4>
<p>You must retain transfer documentation for the legally required period — three years for hazardous waste consignment notes. Inspectors, insurers, and licensing teams can all ask to see it, and the absence of paperwork is treated as evidence of non-compliance.</p>

<div class="callout callout-info">
<h3>Chain of Custody</h3>
<p>Your Duty of Care extends beyond your premises. If your waste is fly-tipped or mismanaged downstream and traced back to you, <strong>you</strong> are the one interviewed. Documentation is your proof that you discharged your duties properly.</p>
</div>

<h3>What "Documentation" Means Day to Day</h3>
<ul>
<li>A written <strong>sharps policy</strong> for your practice, reviewed annually</li>
<li><strong>Training records</strong> for every person who handles sharps</li>
<li><strong>Consignment notes</strong> for every hazardous waste collection, kept three years</li>
<li>An <strong>annual waste transfer note</strong> for any non-hazardous waste streams</li>
<li>An <strong>accident book</strong> entry for every sharps injury, however minor</li>
</ul>

<h3>Consequences of Getting It Wrong</h3>
<table>
<thead>
<tr><th>Failure</th><th>Immediate Consequence</th><th>Longer-Term Risk</th></tr>
</thead>
<tbody>
<tr><td>No waste contract or unregistered carrier</td><td>Collections refused; potential enforcement notice</td><td>Prosecution under EPA 1990; unlimited fine</td></tr>
<tr><td>Missing consignment notes</td><td>Failed inspection; insurance complications</td><td>Inability to prove compliance after an incident</td></tr>
<tr><td>Mixed waste streams</td><td>Rejected collections; re-classification costs</td><td>Regulatory investigation of your practice</td></tr>
<tr><td>Undocumented injury</td><td>Sharps Regulations breach</td><td>Civil claim; criminal exposure if transmission occurs</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Audit your current documentation. Can you put your hands on, within five minutes: your last three consignment notes, your staff training records, and your written sharps policy? If any answer is no, that gap is your first priority — it is the first thing an inspector will ask for.</p>'),

  ('The Legal Framework for Aesthetic Sharps: Regulations, Duties, and Liability',
   'Inspections, Enforcement, and Building Your Legal File', 15, 3,
'<h2>Who Inspects You and Why</h2>
<p>Aesthetic practices can face inspection from several directions: local authority Environmental Health Officers (EHOs), the Health and Safety Executive (HSE) for serious incidents, and local authority licensing teams where special treatments licensing applies. Insurers increasingly ask about waste compliance at renewal, and some councils ask for evidence when licensing premises.</p>

<h3>What Triggers an Inspection</h3>
<ul>
<li>Routine local authority inspection programmes for premises offering injectable treatments</li>
<li>A complaint from a member of the public or a former employee</li>
<li>A reported sharps injury or other workplace accident</li>
<li>Waste found fly-tipped and traced to your practice</li>
<li>Licensing applications for new or expanding clinics</li>
</ul>

<h3>The Inspector''s First Five Questions</h3>
<ol>
<li>"Show me your sharps containers" — are they the right colour code, correctly assembled, dated, and not overfilled?</li>
<li>"Where do you store sealed containers?" — is it secure and away from patient access?</li>
<li>"Who collects your waste and how often?" — is the carrier registered, and does the frequency match your volume?</li>
<li>"Show me your consignment notes" — complete, descriptive, retained three years?</li>
<li>"Show me your training records" — every sharps handler, dated, and covering the recapping prohibition?</li>
</ol>

<div class="callout callout-warning">
<h3>The Documentation Gap</h3>
<p>In our operational experience, the single most common failure at aesthetic practice inspections is not visible mishandling — it is <strong>missing documentation</strong>. Practices that handle sharps correctly every day still fail inspections because they cannot prove it on paper. Build the file before you need it.</p>
</div>

<h3>Building Your Legal File</h3>
<p>Create a single sharps management file — physical or digital — with these sections:</p>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Frequency</th></tr>
</thead>
<tbody>
<tr><td>Legal position</td><td>Employer/worker status, waste streams produced</td><td>Annually</td></tr>
<tr><td>Sharps policy</td><td>Written policy covering all procedures in this course</td><td>Annually</td></tr>
<tr><td>Training</td><td>Records per staff member, with dates and topics</td><td>On induction + annually</td></tr>
<tr><td>Waste contract</td><td>Carrier registration details, collection schedule</td><td>On change</td></tr>
<tr><td>Transfer notes</td><td>All consignment notes, filed chronologically</td><td>Every collection</td></tr>
<tr><td>Incidents</td><td>Accident book entries and follow-up actions</td><td>On occurrence</td></tr>
<tr><td>Audits</td><td>Internal audit checklists and corrective actions</td><td>Monthly</td></tr>
</tbody>
</table>

<h3>Enforcement Escalation</h3>
<p>Enforcement typically escalates in stages: informal advice, an improvement notice, and finally prosecution. Most cases never reach prosecution — but only if the practice can demonstrate it takes compliance seriously. A complete legal file, produced quickly and confidently, is the difference between advice and enforcement in most inspector interactions.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You now hold the legal foundation: your status as a waste producer, the five Duty of Care pillars, and the inspection expectations. Module 2 turns to the technical system that makes compliance visible — the HTM 07-01 colour code.</p>
</div>'),

  ('HTM 07-01 Colour Coding for Aesthetic Sharps: Yellow, Orange, and Purple Explained',
   'The Three Sharps Streams in Aesthetic Practice', 20, 1,
'<h2>Why Colour Coding Is Legally Binding</h2>
<p>The HTM 07-01 colour-coding system is the UK standard for healthcare waste segregation. For aesthetic practices it is not optional guidance — following it is part of your Duty of Care, and waste carriers rely on it to route your waste to the correct treatment facility. Every item entering an incorrect container creates waste stream contamination, potentially resulting in rejected collections, regulatory investigation, and re-classification costs.</p>

<div class="callout callout-info">
<h3>The Core Rule</h3>
<p>The container colour is determined by <strong>what the sharp has contacted</strong> — not by what the sharp looks like, and not by the treatment room it came from. A needle is defined by its pharmaceutical exposure.</p>
</div>

<h3>Yellow-Lidded Containers: Medicinal Contamination</h3>
<p>Yellow-lidded sharps containers are for all sharps containing or contaminated with medicinal products and chemicals. These require incineration or alternative treatment at an authorised facility. In aesthetic practice, this stream includes:</p>
<ul>
<li><strong>Dermal filler syringes and needles</strong> — every syringe contains pharmaceutical residue</li>
<li><strong>Collagen stimulator syringes</strong> (e.g. polynucleotide and PLLA products)</li>
<li><strong>Skin booster syringes and needles</strong></li>
<li><strong>Needles used to draw up or administer any pharmaceutical</strong> — including saline used as a diluent</li>
<li><strong>Preparation needles and syringes</strong> that have contacted medicines</li>
</ul>

<h3>Orange-Lidded Containers: Non-Medicinal Sharps</h3>
<p>Orange-lidded containers are for sharps waste <strong>without</strong> chemical or pharmaceutical contamination — most commonly phlebotomy needles used for blood tests where no medicine has contacted the device. In aesthetic practice this stream is smaller than most expect:</p>
<ul>
<li>Blood draw needles for PRP where the needle has contacted <strong>no medicine</strong> (verify your PRP protocol — many use additive tubes that make the needle yellow-stream)</li>
<li>Any sharps used purely for mechanical purposes with no medicine contact</li>
</ul>

<div class="callout callout-warning">
<h3>Common Misclassification</h3>
<p>Practitioners frequently assume blood makes a needle "orange-stream". The question is not whether blood is present — it is whether a <strong>medicine or chemical</strong> has contacted the device. Blood alone does not make a needle medicinal; residual filler or toxin does.</p>
</div>

<h3>Purple-Lidded Containers: Cytotoxic Contamination</h3>
<p>Purple-lidded containers apply exclusively to cytotoxic or cytostatic medicine contamination. When botulinum toxin is used, this stream becomes a must-have addition to your clinic:</p>
<ul>
<li>All needles used to inject botulinum toxin</li>
<li>All needles used to draw up botulinum toxin, including saline diluent preparation</li>
<li>Syringes with residual botulinum toxin</li>
</ul>

<h3>Quick-Reference: The Ten Most Common Aesthetic Sharps</h3>
<table>
<thead>
<tr><th>Item</th><th>Stream</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Botox injection needle</td><td>Purple</td><td>Cytotoxic medicine contact</td></tr>
<tr><td>Needle that drew up diluted Botox</td><td>Purple</td><td>Cytotoxic medicine contact</td></tr>
<tr><td>Dermal filler syringe (used)</td><td>Yellow</td><td>Medicinal residue</td></tr>
<tr><td>Dermal filler needle</td><td>Yellow</td><td>Medicinal residue</td></tr>
<tr><td>Skin booster needle</td><td>Yellow</td><td>Medicinal residue</td></tr>
<tr><td>Saline draw-up needle (for filler)</td><td>Yellow</td><td>Pharmaceutical diluent contact</td></tr>
<tr><td>Saline draw-up needle (for Botox)</td><td>Purple</td><td>Cytotoxic diluent contact</td></tr>
<tr><td>PRP blood draw needle (no additives)</td><td>Orange</td><td>Blood only, no medicine</td></tr>
<tr><td>Microneedling cartridge (with serum)</td><td>Yellow</td><td>Medicinal/cosmetic chemical contact</td></tr>
<tr><td>Microblading blade (pigment only)</td><td>Yellow</td><td>Chemical (pigment) contact</td></tr>
</tbody>
</table>

<h3>The Cost of Contamination</h3>
<p>One botulinum toxin needle in a yellow bin contaminates the entire yellow stream. One dermal filler syringe in an orange bin creates a pharmaceutical contamination risk. Contaminated loads can be rejected at the treatment facility, returned to you, and investigated — with re-classification costs and, in repeat cases, regulatory attention on your practice.</p>'),

  ('HTM 07-01 Colour Coding for Aesthetic Sharps: Yellow, Orange, and Purple Explained',
   'Decision Rules for Difficult Items', 15, 2,
'<h2>The One Question That Decides Everything</h2>
<p>When you are unsure which container an item belongs in, ask a single question: <strong>"Has this device contacted a medicine or chemical?"</strong> If yes — yellow. If the medicine was cytotoxic (botulinum toxin) — purple. If the answer is genuinely no medicine contact, blood or tissue only — orange.</p>

<h3>Worked Examples</h3>

<h4>A needle used to draw up saline for diluting botulinum toxin</h4>
<p>The saline itself is not cytotoxic, but the needle has entered a botulinum toxin vial and contacted the reconstituted product. <strong>Purple.</strong> The decisive fact is contact with the cytotoxic medicine, not the saline.</p>

<h4>A needle used to draw up saline for mixing a dermal filler</h4>
<p>Pharmaceutical contact, non-cytotoxic. <strong>Yellow.</strong></p>

<h4>A cannula used for filler</h4>
<p>Cannulas are sharps. They contact the filler product directly. <strong>Yellow.</strong> The misconception that cannulas are not sharps is dangerous — they are fully capable of causing percutaneous injury.</p>

<h4>A needle used for a PRP blood draw</h4>
<p>This depends entirely on the tube the blood enters. If the tube contains an additive (anticoagulant, separating gel, activating agent), the needle contacted a chemical and is <strong>yellow</strong>. Only a plain, additive-free tube leaves the needle genuinely orange-stream. Most PRP kits use additive tubes — check yours.</p>

<h4>An empty botulinum toxin vial</h4>
<p>Vials are not sharps, but they carry cytotoxic residue and should be handled according to your cytotoxic waste procedure — typically placed intact within the purple stream waste route as directed by your contractor. Never put a vial inside a sharps container.</p>

<h4>A microneedling cartridge used with a serum</h4>
<p>The cartridge contacted a chemical product. <strong>Yellow.</strong> Microneedling cartridges are sharps and must never go in general or offensive waste.</p>

<div class="callout callout-warning">
<h3>When Genuinely Unsure</h3>
<p>The safe default for any sharp that has contacted an unidentified or mixed substance is the <strong>yellow stream</strong>, unless botulinum toxin was involved — then purple. Never place an uncertain item in the orange stream. If in doubt, photograph the item, note the treatment, and confirm with your waste contractor before your next collection.</p>
</div>

<h3>Staff Decision Tree</h3>
<p>Print this five-step check and display it at your disposal point:</p>
<ol>
<li><strong>Is it a sharp?</strong> (Needle, blade, cartridge, cannula, stylet) — if yes, it goes in a sharps container, never general waste</li>
<li><strong>Did it contact botulinum toxin?</strong> — if yes, purple container</li>
<li><strong>Did it contact any other medicine, filler, serum, or chemical?</strong> — if yes, yellow container</li>
<li><strong>Blood or tissue only, no product?</strong> — orange container</li>
<li><strong>Still unsure?</strong> — yellow (purple if any toxin possibility), and raise it at your next team huddle</li>
</ol>

<h3>Training Staff to Recognise Streams</h3>
<ul>
<li>Colour-code posters at every disposal point, not just one shared wall</li>
<li>New starters shadow an experienced injector for their first week of disposal</li>
<li>Monthly spot-check: pick three items from the week''s treatments and ask the team which stream each belongs in</li>
<li>Update the quick-reference table whenever you introduce a new product or treatment</li>
</ul>'),

  ('HTM 07-01 Colour Coding for Aesthetic Sharps: Yellow, Orange, and Purple Explained',
   'Setting Up Your Clinic''s Container System', 15, 3,
'<h2>How Many Containers Do You Need?</h2>
<p>Volume drives the answer. As a baseline for a single-room aesthetic clinic:</p>
<table>
<thead>
<tr><th>Practice Profile</th><th>Purple-Lidded</th><th>Yellow-Lidded</th><th>Orange-Lidded</th></tr>
</thead>
<tbody>
<tr><td>Botulinum toxin only</td><td>1 per room</td><td>1 for preparation waste</td><td>Usually not needed</td></tr>
<tr><td>Filler + boosters, no toxin</td><td>Not needed</td><td>1 per room</td><td>If PRP offered</td></tr>
<tr><td>Full injectable menu</td><td>1 per room</td><td>1 per room</td><td>If blood draws offered</td></tr>
<tr><td>Multi-room clinic</td><td>1 per treatment room</td><td>1 per treatment room</td><td>Per phlebotomy point</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Point-of-Use Principle</h3>
<p>Each treatment room needs its own containers at the point of use. Relying on a single shared bin down the corridor guarantees recapping and cross-room carrying — the two behaviours that cause most needlestick injuries. Module 4 covers this in depth.</p>
</div>

<h3>Positioning Containers Within the Room</h3>
<ul>
<li>Within <strong>arm''s reach of the treatment couch</strong> — on the trolley, or on a wall bracket adjacent to it</li>
<li>Visible from the injection position without the practitioner turning away from the client</li>
<li>On a stable surface or wall mount — never on the floor, never on a mobile trolley drawer that gets opened during treatment</li>
<li>Temporary closure engaged whenever the container is not in active use</li>
</ul>

<h3>Choosing Container Sizes</h3>
<ul>
<li><strong>1–2 litre containers</strong> suit mobile practitioners and low-volume rooms — compact, but fill fast in toxin-heavy weeks</li>
<li><strong>3–5 litre containers</strong> are the workhorse for most treatment rooms</li>
<li><strong>Larger containers</strong> risk sitting half-full for weeks; unused containers still require eventual disposal, and very large bins encourage overfilling</li>
</ul>

<h3>Colour Visibility</h3>
<p>Container colours must be instantly distinguishable even in a busy room. Position purple and yellow containers <strong>side by side but clearly separated</strong> — adjacent bins with consistent positions build the muscle memory that prevents misclassification. If a container''s lid colour is obscured by a label or sticker, reposition the label.</p>

<h3>Your Container Setup Checklist</h3>
<ol>
<li>Every treatment room has the containers its treatments require</li>
<li>Each container is correctly assembled, dated, and signed at assembly</li>
<li>Each container sits within arm''s reach of the point of use</li>
<li>Temporary closures are engaged between appointments</li>
<li>A colour-code quick-reference poster is displayed at the disposal point</li>
<li>Container sizes match your actual weekly volume — not your aspirations</li>
</ol>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now classify every sharp your practice produces and position the right containers at the point of use. Module 3 covers the container lifecycle in detail — assembly standards, fill-line management, and what to do when a container is damaged.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-aesthetic-practices'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

/*
# Populate lessons for Podiatry Sharps course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
   the "Sharps Safety and Disposal for Podiatrists" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug
     'sharps-safety-disposal-podiatrists'.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('The Legal Framework for Sharps Safety in Podiatry: Regulations, Duties, and Liability',
   'You Are a Waste Producer: What the Law Requires', 20, 1,
'<h2>Your Legal Status</h2>
<p>Every podiatrist who lifts a scalpel to a corn, inserts a needle to deliver local anaesthetic, or trims a nail with nippers is legally classified as a <strong>waste producer</strong> under the Environmental Protection Act 1990. This is not a label you can decline, delegate, or transfer. From the moment an instrument is used on a patient and becomes contaminated, the law treats you as the person responsible for that waste — all the way through to its final disposal.</p>

<p>Podiatry is a sharps-intensive profession. Unlike many healthcare settings, you routinely use a broad arsenal in a single session: scalpel blades for debridement, needles for local anaesthetic, nail nippers and bone cutters for nail surgery, and rotary burrs and nail drills for nail reduction. Each of these can break skin — yours as easily as your patient''s — and each has a specific legal disposal route.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Under Section 34 of the Environmental Protection Act 1990, your Duty of Care applies to <strong>everyone</strong> who produces, imports, carries, keeps, treats, or disposes of controlled waste. Hiring a licensed waste carrier does not transfer your legal responsibility — it fulfils part of it.</p>
</div>

<h3>The Layers of Law</h3>
<p>Your obligations come from several overlapping sources. You need to understand all of them:</p>

<table>
<thead>
<tr><th>Layer</th><th>What It Governs</th><th>Enforced By</th></tr>
</thead>
<tbody>
<tr><td>Environmental Protection Act 1990 (s.34)</td><td>The Duty of Care for all waste producers</td><td>Environment Agency</td></tr>
<tr><td>Health and Safety at Work etc. Act 1974</td><td>The general duty to protect employees and others from harm</td><td>Health and Safety Executive (HSE)</td></tr>
<tr><td>Health and Safety (Sharp Instruments in Healthcare) Regulations 2013</td><td>Sharps injury prevention, safe disposal, and incident management</td><td>HSE / local authority</td></tr>
<tr><td>COSHH Regulations 2002</td><td>Assessment and control of exposure to biological agents in clinical waste</td><td>HSE</td></tr>
<tr><td>RIDDOR</td><td>Reporting of specified sharps injuries and dangerous occurrences</td><td>HSE</td></tr>
<tr><td>HTM 07-01 guidance</td><td>The colour-coding and segregation standard for healthcare waste</td><td>Applied via your Duty of Care and waste contracts</td></tr>
</tbody>
</table>

<h3>What the Sharps Regulations 2013 Require</h3>
<p>The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 place specific duties on employers and contractors working in healthcare — and podiatry practice is squarely in scope:</p>
<ul>
<li>Provide <strong>lockable, puncture-resistant sharps containers</strong> at the point of use, close to where sharps are used</li>
<li><strong>Prohibit recapping</strong> unless a risk assessment has demonstrated it necessary and a safe device is used</li>
<li>Provide <strong>training</strong> for all staff who may be exposed to sharps — including podiatry assistants and reception staff who might handle used instruments</li>
<li>Document sharps injuries and maintain a defined <strong>follow-up pathway</strong></li>
<li>Provide information on the risks and safe use of sharps, including the specific hazards of rotary instruments</li>
</ul>

<div class="callout callout-warning">
<h3>Penalties and Professional Exposure</h3>
<p>Breach of the Sharps Regulations 2013 is a criminal offence with unlimited fines. Beyond enforcement, improper sharps management exposes you to <strong>civil claims</strong> if a staff member contracts a bloodborne virus — hepatitis B, hepatitis C, or HIV — from a preventable injury. Your insurance may not cover you if you cannot demonstrate documented compliance, and professional registers expect documented sharps systems as part of your clinical governance.</p>
</div>

<h3>Employer vs Worker Responsibilities</h3>
<p>If you run a clinic, you have duties as an <strong>employer</strong>. If you work as an associate, contractor, or visit premises managed by others, you have duties as a <strong>worker</strong> — and many podiatrists hold both roles at once:</p>
<ul>
<li><strong>Employers</strong> must provide compliant containers, training, risk assessments, and incident procedures — including for domiciliary and care home work</li>
<li><strong>Workers</strong> must use the systems provided, attend training, report injuries and near-misses, and not endanger others</li>
<li><strong>"The clinic owner handles it" is not a defence</strong> when an inspector asks questions. Every person in the instrument chain holds legal duties</li>
</ul>

<h3>The PRFHC Requirement</h3>
<p>The Professional Register for Foot Health Care recommends that all registrants have appropriate clinical waste and sharps removal services in place when working in clinical settings. For foot health practitioners working from home treatment rooms or travelling to patients, this is a concrete obligation: you need a registered waste contractor, a scheduled collection, and documentation — before your first patient, not after your first near-miss.</p>

<h3>Practical Exercise</h3>
<p>Before moving to the next lesson, document your own legal position. Write down:</p>
<ol>
<li>Whether you practise as an employer, a worker, or both</li>
<li>Which sharps you use across a typical week (blades, needles, nippers, burrs, drills)</li>
<li>Every setting where you use them: clinic, domiciliary visits, care homes, nail surgery lists</li>
<li>Your current waste contract and who your registered carrier is — or whether you have one at all</li>
</ol>
<p>Keep this document — it forms the first page of your sharps management file.</p>'),

  ('The Legal Framework for Sharps Safety in Podiatry: Regulations, Duties, and Liability',
   'Duty of Care in Detail: Classify, Segregate, Store, Transfer', 15, 2,
'<h2>The Five Pillars</h2>
<p>Your Duty of Care under the Environmental Protection Act 1990 breaks down into five practical obligations. Each one is actionable, and each one is checked during inspections.</p>

<h4>1. Classification</h4>
<p>You must correctly identify what kind of waste you produce. For podiatry, this means recognising that your sharps are not one waste type. A scalpel blade used for debridement of a verruca is generally an infectious sharp with no medicine contact — orange-lidded. A needle that has drawn up or injected local anaesthetic has contacted a medicinal product — yellow-lidded. Classifying every sharp correctly is a legal obligation, not a preference.</p>

<h4>2. Segregation</h4>
<p>Once classified, waste must be separated into the correct containers at the point of use. HTM 07-01 defines the colour code; your Duty of Care makes following it a legal obligation. Mixing an anaesthetic needle into an orange bin contaminates the entire infectious stream and can result in rejected collections and re-classification costs.</p>

<h4>3. Storage</h4>
<p>Sealed sharps containers must be stored securely — in a lockable area away from patient and public access — until collection. You are legally responsible for the waste while it is on your premises, including for any harm caused if a vulnerable person accesses it. For home-based practices, a locked cupboard in a room patients do not enter is the minimum standard; a garage or shed that household members and visitors can enter is not secure storage.</p>

<h4>4. Transfer</h4>
<p>Waste must only be handed to <strong>registered waste carriers</strong>, and every transfer must be accompanied by the correct documentation: hazardous waste consignment notes where applicable. You must verify the carrier''s registration before the first collection and check it periodically thereafter. Never hand clinical waste to a general rubbish collection or a cleaner''s normal refuse bag — this is one of the most common and most serious failures found in small practices.</p>

<h4>5. Documentation</h4>
<p>You must retain transfer documentation for the legally required period — three years for hazardous waste consignment notes. Inspectors, insurers, and professional registers can all ask to see it, and the absence of paperwork is treated as evidence of non-compliance.</p>

<div class="callout callout-info">
<h3>Chain of Custody</h3>
<p>Your Duty of Care extends beyond your premises. If your waste is fly-tipped or mismanaged downstream and traced back to you, <strong>you</strong> are the one interviewed. Documentation is your proof that you discharged your duties properly — and for domiciliary podiatrists, that means the waste stays your responsibility from the patient''s home back to your base and into the carrier''s hands.</p>
</div>

<h3>What "Documentation" Means Day to Day</h3>
<ul>
<li>A written <strong>sharps policy</strong> for your practice, reviewed annually</li>
<li><strong>Training records</strong> for every person who handles sharps or used instruments</li>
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

  ('The Legal Framework for Sharps Safety in Podiatry: Regulations, Duties, and Liability',
   'Inspections, Enforcement, and Building Your Legal File', 15, 3,
'<h2>Who Inspects You and Why</h2>
<p>Podiatry practices can face inspection from several directions: local authority Environmental Health Officers (EHOs), the Health and Safety Executive (HSE) for serious incidents, and local authority licensing teams where special treatments or skin-piercing registration applies. Insurers increasingly ask about waste compliance at renewal, and professional bodies and registers may ask for evidence of sharps systems as part of clinical governance reviews.</p>

<h3>What Triggers an Inspection</h3>
<ul>
<li>Routine local authority inspection programmes for premises offering foot care and skin-piercing treatments</li>
<li>A complaint from a patient, a neighbour, or a former employee</li>
<li>A reported sharps injury or other workplace accident</li>
<li>Clinical waste found in domestic refuse or fly-tipped and traced to your practice</li>
<li>Licensing or registration applications for new or expanding clinics</li>
</ul>

<h3>The Inspector''s First Five Questions</h3>
<ol>
<li>"Show me your sharps containers" — are they the right colour code, correctly assembled, dated, and not above the fill line?</li>
<li>"Where do you store sealed containers?" — is it secure and away from patient and public access?</li>
<li>"Who collects your waste and how often?" — is the carrier registered, and does the frequency match your volume?</li>
<li>"Show me your consignment notes" — complete, descriptive, retained three years?</li>
<li>"Show me your training records" — every sharps handler, dated, and covering the recapping prohibition?</li>
</ol>

<div class="callout callout-warning">
<h3>The Documentation Gap</h3>
<p>In our operational experience, the single most common failure at podiatry practice inspections is not visible mishandling — it is <strong>missing documentation</strong>. Practices that handle sharps correctly every day still fail inspections because they cannot prove it on paper. This is especially common in solo and home-based practices, where "it''s just me" feels like it excuses paperwork. It does not. Build the file before you need it.</p>
</div>

<h3>Building Your Legal File</h3>
<p>Create a single sharps management file — physical or digital — with these sections:</p>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Frequency</th></tr>
</thead>
<tbody>
<tr><td>Legal position</td><td>Employer/worker status, settings of work, waste streams produced</td><td>Annually</td></tr>
<tr><td>Sharps policy</td><td>Written policy covering all procedures in this course</td><td>Annually</td></tr>
<tr><td>Risk assessments</td><td>Sharps risk assessment; rotary drill and burr assessment</td><td>Annually + on change</td></tr>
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
<p>You now hold the legal foundation: your status as a waste producer, the five Duty of Care pillars, the PRFHC expectation of contracted waste services, and the inspection expectations. Module 2 turns to the instruments themselves — identifying every sharps hazard in podiatry practice.</p>
</div>'),

  ('Identifying Sharps Hazards in Podiatry: Scalpel Blades, Needles, Nippers, and Rotary Burrs',
   'The Podiatry Sharps Arsenal: What Counts and Why', 20, 1,
'<h2>More Sharps Than Any Other Outpatient Discipline</h2>
<p>Podiatrists use a wider variety of sharp instruments in routine practice than almost any other outpatient discipline. The first step in sharps safety is a complete inventory: you cannot manage a hazard you have not identified. The instruments below are the standard podiatry arsenal — each one can become contaminated with blood, skin, and microorganisms, and each one can cause a percutaneous injury.</p>

<table>
<thead>
<tr><th>Instrument</th><th>Typical Use</th><th>Hazard Profile</th></tr>
</thead>
<tbody>
<tr><td>Scalpel blade (with handle)</td><td>Debridement of callus, corns, verrucae; incision and drainage</td><td>Extremely sharp; deep puncture and cut injuries; heavy bioburden</td></tr>
<tr><td>Hypodermic needles</td><td>Local anaesthetic for nail surgery; injections</td><td>Hollow-bore — carries the highest bloodborne virus risk</td></tr>
<tr><td>Nail nippers</td><td>Thickened and involuted nail trimming</td><td>Sharp edges can cut gloves and skin; strong spring force</td></tr>
<tr><td>Forceps, clippers, scissors</td><td>Tissue handling, nail edge trimming</td><td>Sharp tips and edges; pointed scissors are a puncture risk</td></tr>
<tr><td>Bone cutters and bone rasp</td><td>Partial nail avulsion, bone work in nail surgery</td><td>Percussive use; sharp edges; blood contamination during surgery</td></tr>
<tr><td>Rotary burrs and nail drills</td><td>Nail reduction, callus reduction, acrylic work</td><td>Inhalation of dust and particles; heat; rotating-shaft injury</td></tr>
<tr><td>Acrylic nail drill bits</td><td>Nail reconstruction and prosthetic work</td><td>Dust generation; contaminated debris</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why the Inventory Matters</h3>
<p>Your sharps risk assessment (Module 7) and your waste contract both flow from this inventory. If your inventory misses an instrument class, that instrument ends up disposed of by habit rather than by procedure — and habit is where injuries come from.</p>
</div>

<h3>Not All Sharps Are Equal: Percussive vs Non-Percussive</h3>
<p>The Sharps Regulations 2013 distinguish between instrument types by injury mechanism. <strong>Percussive instruments</strong> — those used with a striking or strong levering action, such as bone cutters — may be more likely to cause injury than <strong>non-percussive instruments</strong> such as scissors, because the force applied can carry the sharp edge beyond your control. When you assess your practice, rate each instrument for:</p>
<ul>
<li><strong>Sharpness</strong> — how easily it penetrates a glove</li>
<li><strong>Force in use</strong> — whether the instrument is driven by hand pressure alone or by a spring, lever, or motor</li>
<li><strong>Bore</strong> — hollow-bore needles carry blood into the lumen and pose the highest transmission risk</li>
<li><strong>Debris</strong> — whether it generates particles that can be inhaled (burrs, drills)</li>
</ul>

<h3>Hollow-Bore Needles: The Highest-Risk Sharp</h3>
<p>A hollow-bore needle that has been inside a patient carries blood within its bore. Studies of needlestick transmission consistently identify hollow-bore needles as the highest-risk injury type for bloodborne virus transmission — hepatitis B, hepatitis C, and HIV. In podiatry, your local anaesthetic needles are the principal hollow-bore hazard. They are used in close contact with the patient, often under time pressure in a busy nail surgery list, and they must go directly from the patient into the sharps container with no intermediate handling.</p>

<div class="callout callout-warning">
<h3>The Scalpel Blade Trap</h3>
<p>The most common podiatry sharps injury is not a needle — it is a scalpel blade during mounting or removal. Blades are fitted onto handles by hand far more often than any safety protocol allows. A blade that slips during mounting can cut through a glove before you feel it. Module 4 covers safe mounting and the point-of-use disposal rules in detail; for now, note that blade handling belongs in your risk assessment as its own line item.</p>
</div>

<h3>Contamination Beyond Blood</h3>
<p>Podiatry instruments contact skin, nail, and sometimes infected material — fungal debris from onychomycosis, verruca tissue carrying HPV, material from suspected dermatophyte infections. This contamination profile matters for two reasons: it drives the infection risk of any injury, and it determines the waste stream. Instruments and debris contaminated with infected material are clinical waste; they must never reach domestic refuse.</p>

<h3>Your Instrument Inventory Checklist</h3>
<ol>
<li>List every sharp instrument used in your practice, including items kept in domiciliary kits</li>
<li>For each, note: sharpness, force in use, bore (solid or hollow), and whether it generates dust</li>
<li>Note which instruments are single-use and which are reusable and reprocessed between patients</li>
<li>Flag any instrument that has caused a near-miss in the past two years</li>
</ol>
<p>Keep this inventory — it becomes the hazard column of your sharps risk assessment.</p>'),

  ('Identifying Sharps Hazards in Podiatry: Scalpel Blades, Needles, Nippers, and Rotary Burrs',
   'Rotary Burrs and Drills: The Hazard You Cannot See', 15, 2,
'<h2>A Different Class of Hazard</h2>
<p>Rotary burrs and nail drills are essential podiatry tools — but their dominant hazard is not a puncture wound. They produce <strong>dust, spores, and particles that can be inhaled</strong>. The aerosolised particles can carry microorganisms, including HPV from verruca work and fungal spores from onychomycotic nail. This makes rotary instruments a hazard to you and everyone in the room, not just to whoever handles the instrument afterward.</p>

<div class="callout callout-danger">
<h3>The Regulatory Trigger</h3>
<p>The Sharps Regulations 2013 and COSHH expectations mean <strong>a risk assessment must be undertaken when using rotating drills and burrs</strong>. This is not optional. If you use a drill or burr — even occasionally, even for acrylic work only — you need a documented assessment covering dust, fume, and particle exposure. Module 7 covers the assessment process; Module 5 covers the rotary-specific precautions in depth.</p>
</div>

<h3>What the Assessment Must Cover</h3>
<table>
<thead>
<tr><th>Hazard</th><th>Source</th><th>Who Is Exposed</th></tr>
</thead>
<tbody>
<tr><td>Inhalation of dust and spores</td><td>Nail and callus debris aerosolised by the burr</td><td>Podiatrist, assistant, anyone in the room</td></tr>
<tr><td>Aerosolised microorganisms</td><td>HPV, dermatophytes, and bacteria in nail material</td><td>Podiatrist, assistant, subsequent patients in the room</td></tr>
<tr><td>Rotating-shaft injury</td><td>Contact between the rotating burr and skin</td><td>Podiatrist, patient</td></tr>
<tr><td>Heat and fume</td><td>Friction, especially acrylic nail drill work</td><td>Podiatrist, patient</td></tr>
</tbody>
</table>

<h3>Interim Controls Until You Complete the Full Assessment</h3>
<ul>
<li><strong>Local exhaust ventilation (LEV)</strong> is recommended to reduce dust and fume inhalation — a drill with integrated extraction, or an extraction arm positioned at the treatment site</li>
<li><strong>PPE</strong>: gloves, apron, and an appropriate mask — the mask must be suitable for fine particle filtration; check the specification with your supplier</li>
<li><strong>Room ventilation</strong>: never drill in a small unventilated room without extraction</li>
<li><strong>Cleaning and sterilisation</strong>: reusable instruments, including burrs, must be cleaned and sterilised before use on another client</li>
<li><strong>Single-patient-use instruments</strong> should be considered, particularly for high-risk patients or where a burr cannot be adequately decontaminated</li>
</ul>

<h3>Where the Debris Goes</h3>
<p>Dust and debris from rotary burrs may be contaminated with blood, skin, and microorganisms. It is clinical waste. In practice this means the debris wiped from the drill handpiece, swept from the footrest, or caught in your extraction filter goes into the <strong>clinical (offensive/infectious) waste stream</strong> — typically an orange-stream bag or, where your contractor directs, the tiger-stripe offensive waste stream — never into a general bin. Confirm which stream your waste contractor requires; arrangements vary by contractor and region.</p>

<div class="callout callout-info">
<h3>Burrs Are Not "Ordinary" Sharps — But They Are Still Instruments With a Route</h3>
<p>Used burrs and drill bits that are single-use go into the sharps container at end of life. Reusable burrs go into your decontamination cycle. The error to avoid is the middle ground: a single-use burr tossed into a drawer "to deal with later", or a reusable burr left in debris on the trolley. Every burr has a defined destination after every patient.</p>
</div>

<h3>Quick Drill-Hazard Review</h3>
<ol>
<li>Do you have a documented risk assessment specifically for rotating drills and burrs?</li>
<li>Do you have extraction (LEV) at the drill site, or a documented alternative?</li>
<li>Is your mask rated for fine particle filtration?</li>
<li>Do reusable burrs enter a documented clean/sterilise cycle between every patient?</li>
<li>Does burr dust and debris go into a clinical waste stream, never domestic refuse?</li>
</ol>
<p>If you answered no to any of these, add it to your action list — and check with your waste contractor on the correct debris stream before your next collection.</p>'),

  ('Identifying Sharps Hazards in Podiatry: Scalpel Blades, Needles, Nippers, and Rotary Burrs',
   'Hazard Mapping Across Every Setting You Work In', 15, 3,
'<h2>Same Instruments, Different Settings, Different Risks</h2>
<p>Most podiatrists work across more than one setting — a clinic, domiciliary visits, care homes, and nail surgery sessions. The instruments stay the same, but the hazards change with the environment. A dropped scalpel blade in your clinic is a controlled recovery; the same blade dropped on a care home carpet beside a resident with dementia is a very different event. Your hazard identification must therefore be <strong>setting-specific</strong>.</p>

<table>
<thead>
<tr><th>Setting</th><th>Added Hazards</th><th>Key Controls</th></tr>
</thead>
<tbody>
<tr><td>Clinic treatment room</td><td>High session volume; multiple instruments in use; assistant traffic</td><td>Point-of-use containers in every room; clear instrument zones</td></tr>
<tr><td>Domiciliary visit</td><td>Portable sharps transport; unfamiliar surfaces; pets and children</td><td>Locked transport container; one designated sharp-safe work surface</td></tr>
<tr><td>Care home</td><td>Vulnerable residents wandering; shared rooms; staff unfamiliar with sharps</td><td>Sharps container brought to the chair and removed with you; never left unattended</td></tr>
<tr><td>Nail surgery session</td><td>LA needles, phenol application, bone cutters, blood</td><td>Full surgical setup; yellow and orange containers both available; assistant awareness</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Domiciliary Gap</h3>
<p>Domiciliary and care home work is where podiatry sharps systems most often fail. Practitioners who run impeccable clinics improvise on the road: a blade wrapped in gauze in a pocket, a sharps container balanced on a bed, used instruments returned to the kit bag "for cleaning at home". Every one of these is both an injury risk and a Duty of Care breach. Your mobile kit must contain the same systems as your clinic, in miniature: a sealed transport-approved sharps container, a designated work surface, and a documented routine.</p>
</div>

<h3>Nail Surgery: The Highest-Risk Session</h3>
<p>Partial nail avulsion with phenol application concentrates every podiatry sharps hazard into one list:</p>
<ul>
<li><strong>Local anaesthetic needles</strong> — hollow-bore, medicine contact (yellow stream), highest injury consequence</li>
<li><strong>Scalpel blades and elevators</strong> — heavy blood contamination</li>
<li><strong>Nail nippers, bone cutters, and rasps</strong> — percussive use, blood contamination</li>
<li><strong>Phenol</strong> — a corrosive chemical; applicators and anything contacting phenol follow your contractor''s chemical waste guidance — check with your waste contractor on the correct route</li>
<li><strong>Debris and dressing waste</strong> — blood-soaked materials go into the clinical waste stream per your contractor''s specification</li>
</ul>

<h3>Build Your Practice Hazard Map</h3>
<ol>
<li>Draw a table with one row per setting you work in</li>
<li>List the sharps used in each setting — copy them from your instrument inventory</li>
<li>For each setting, note where the sharps container sits and where sealed containers are stored before collection</li>
<li>Flag any setting where you currently improvise — that flag is your next risk assessment priority</li>
</ol>

<h3>Signs You Have Missed a Hazard</h3>
<ul>
<li>Instruments are "cleaned up" after the patient leaves rather than disposed of at the chair</li>
<li>Someone other than you — an assistant, a care home staff member — could touch a used sharp</li>
<li>Your sharps container location changes depending on the day or the room</li>
<li>You cannot say, without looking, which container each of your sharps belongs in</li>
</ul>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now inventory every sharp in your practice, distinguish the hazard profiles — blades, hollow-bore needles, nippers, percussive instruments, and rotary burrs — and map hazards across clinic, domiciliary, care home, and nail surgery settings. Module 3 turns to the containers themselves: selection, assembly, and fill-line management.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-podiatrists'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

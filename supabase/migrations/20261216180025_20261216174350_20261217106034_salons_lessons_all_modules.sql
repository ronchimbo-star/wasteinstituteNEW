/*
# Populate lessons for the Salons & Clinics Infection Control course (all 3 modules)

1. Purpose
   The "Infection Control and Waste Compliance for Salons & Clinics" course has
   three modules whose titles were stored as JSON strings
   (e.g. '{"title": "The Principles of Infection Control in Beauty & Aesthetics"}')
   and zero lessons. This migration:
   - normalises the three module titles to plain text (stripping the JSON
     wrapper), and
   - adds the authored lesson content (3 lessons per module, 9 total), grounded in
     the course description: cleaning vs disinfecting vs sterilising, contaminated
     item handling, and linking infection control to waste disposal, with UK
     grounding in COSHH 2002, HTM 07-01 (clinical waste streams in salon clinics),
     EPA 1990 s.34, and the Sharps Regulations 2013 where needles are used in
     salon clinics.

2. Changes
   - `modules`: 3 UPDATEs to strip JSON-string titles (matched by the JSON text
     itself, so the migration is idempotent).
   - `lessons`: 9 rows inserted, referenced by the normalised module titles via
     the course slug.

3. Idempotency
   - Title updates are guarded with NOT (title like '{"title":%').
   - Lessons are only inserted when a lesson with the same module + title does
     not already exist.
*/

UPDATE modules
SET title = 'The Principles of Infection Control in Beauty & Aesthetics'
WHERE course_id = (SELECT id FROM courses WHERE slug = 'infection-control-waste-compliance-salons-clinics')
  AND title = '{"title": "The Principles of Infection Control in Beauty & Aesthetics"}';

UPDATE modules
SET title = 'Linking Infection Control to Waste Disposal'
WHERE course_id = (SELECT id FROM courses WHERE slug = 'infection-control-waste-compliance-salons-clinics')
  AND title = '{"title": "Linking Infection Control to Waste Disposal"}';

UPDATE modules
SET title = 'Building Your Audit-Ready Hygiene & Waste Policy'
WHERE course_id = (SELECT id FROM courses WHERE slug = 'infection-control-waste-compliance-salons-clinics')
  AND title = '{"title": "Building Your Audit-Ready Hygiene & Waste Policy"}';

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('The Principles of Infection Control in Beauty & Aesthetics',
   'Clean, Disinfect, Sterilise: The Three Levels Explained', 20, 1,
'<h2>Three Words, Three Different Jobs</h2>
<p>Salon and clinic hygiene fails most often on vocabulary. Cleaning, disinfecting, and sterilising are three different processes with three different purposes — and an item treated with the wrong level of decontamination is either unsafe or expensively over-processed. Getting the hierarchy right is the foundation of every procedure in this course.</p>

<table>
<thead>
<tr><th>Level</th><th>What It Does</th><th>What It Does Not Do</th><th>Salon & Clinic Examples</th></tr>
</thead>
<tbody>
<tr><td><strong>Cleaning</strong></td><td>Removes visible dirt, debris, product residue, and most micro-organisms physically</td><td>Does not reliably kill pathogens; cannot make an item safe for broken skin</td><td>Sweeping, wiping trolleys, washing reworkable tools with detergent and water</td></tr>
<tr><td><strong>Disinfecting</strong></td><td>Reduces micro-organisms to a safe level on surfaces and non-penetrating items</td><td>Does not destroy all spores and some viruses; never adequate for items penetrating skin</td><td>Barbicide-style immersion of combs and metal tools, disinfectant sprays on couches, trolleys, and touch points</td></tr>
<tr><td><strong>Sterilising</strong></td><td>Destroys all micro-organisms including spores</td><td>Only achieved by validated equipment (autoclave) or manufacturer-sterilised single-use items</td><td>Items piercing or breaking skin: microblading blades, needling devices, extractors, piercing instruments</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Decision Question</h3>
<p>Ask for every item: <strong>"Does it touch intact skin only, or does it break or enter skin?"</strong> Intact skin only → clean and disinfect between clients. Breaks or enters skin → sterilised (validated autoclave) or single-use. There is no third category and no disinfectant soak that upgrades a skin-penetrating item to safe.</p>
</div>

<h3>The UK Legal Frame</h3>
<ul>
<li><strong>Health and Safety at Work etc. Act 1974</strong> — the overarching duty to protect clients and staff from infection risks</li>
<li><strong>Control of Substances Hazardous to Health Regulations 2002 (COSHH)</strong> — requires risk assessment and control of exposure to biological agents (blood, tissue, infected material) and to the disinfectant chemicals themselves</li>
<li><strong>Environmental Protection Act 1990, s.34</strong> — the Duty of Care for every waste item produced, which Module 2 links directly to these hygiene procedures</li>
<li><strong>Health and Safety (Sharp Instruments in Healthcare) Regulations 2013</strong> — where the salon clinic uses needles (skin needling, plasma treatments, injection-based services), sharps containers, no-recapping rules, and injury protocols apply</li>
<li><strong>HTM 07-01</strong> — the UK healthcare waste standard that defines the colour-coded streams your waste contractor uses; salon clinics offering skin-breaking services use it to segregate correctly</li>
</ul>

<h3>COSHH in the Treatment Room</h3>
<p>COSHH applies twice in a salon clinic. First to the infectious agents: blood and tissue from treatments are substances hazardous to health, and the regulations require you to assess the risk and control it with procedures, training, and protective equipment. Second to the chemicals: disinfectants, sterilising solutions, and cleaning products carry their own hazard data sheets, dilution rules, contact times, and storage requirements. A salon that decants disinfectant into unlabelled bottles, or ignores the manufacturer''s contact time, is failing COSHH even while believing itself hygienic.</p>

<div class="callout callout-warning">
<h3>The Contact-Time Failure</h3>
<p>The most common hygiene failure in salons is not using the wrong product — it is using the right product for too little time. A disinfectant rated for ten minutes of wet contact, wiped dry after thirty seconds, has cleaned but not disinfected. Read the contact time, teach it, and time it: surfaces must remain visibly wet for the full stated period.</p>
</div>

<h3>Practical Exercise</h3>
<p>Walk your treatment area and list every tool and surface into the three levels: cleaned-only items (floors, general surfaces), disinfected-between-clients items (couches, trolleys, combs, non-penetrating metal tools), and sterilised-or-single-use items (anything breaking skin). Compare the third list against how those items are actually processed today — the gaps are your risk register for Modules 2 and 3.</p>'),

  ('The Principles of Infection Control in Beauty & Aesthetics',
   'The Chain of Infection and Where the Salon Breaks It', 15, 2,
'<h2>Six Links, One Weak Point Is Enough</h2>
<p>Infection transmission requires a chain: an infectious agent, a reservoir, an exit route, a transmission mode, an entry route, and a susceptible person. Break any single link and transmission cannot complete. Salons break the chain at two practical points — decontamination of items and the waste route — and this module makes those break points deliberate.</p>

<table>
<thead>
<tr><th>Link</th><th>Salon Example</th><th>Where You Break It</th></tr>
</thead>
<tbody>
<tr><td>Infectious agent</td><td>Bacteria, viruses, fungi from blood or skin</td><td>Cannot eliminate — control instead</td></tr>
<tr><td>Reservoir</td><td>Blooded tools, used wax pots, contaminated couch covers</td><td>Decontamination between clients; single-use barriers</td></tr>
<tr><td>Exit route</td><td>Blood or serum from a treatment site</td><td>Immediate containment — the wipe goes in the clinical bag, not the shelf</td></tr>
<tr><td>Transmission</td><td>Shared tools, hands, reused single-use items</td><td>Hand hygiene, tool segregation, clean/dirty zoning</td></tr>
<tr><td>Entry route</td><td>Broken skin from the treatment itself</td><td>Sterile or single-use penetration items only</td></tr>
<tr><td>Susceptible person</td><td>Next client; the practitioner</td><td>Turnover procedure; staff vaccination where exposed to blood</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Worked Example: The Shared Tool</h3>
<p>A metal comedone extractor used on one client''s blemishes is disinfected in a ten-minute soak, then used on the next client — whose skin is broken by the same tool. The chain: blood/serum residue (reservoir) → tool surface (transmission) → broken skin (entry). A disinfectant soak is not a steriliser; the item is single-use by design or must be autoclaved. Salons that map their tools against this chain stop the practice on sight.</p>
</div>

<h3>Clean/Dirty Zoning</h3>
<p>Cross-contamination lives in geography. The professional standard is a one-way flow through the treatment space:</p>
<ul>
<li><strong>Clean zone:</strong> unopened sterile stock, fresh linens and barriers, prepared trolley — nothing used ever returns here</li>
<li><strong>Treatment zone:</strong> where the client and the active work happen — everything here is presumed contaminated after the session</li>
<li><strong>Dirty/decontamination zone:</strong> where used items wait for cleaning or disposal — physically separate from the clean zone, ideally a lidded container, never a shared shelf</li>
</ul>
<p>If your room has one shelf, zones become shelves'' halves and tray''s sides — the principle holds at any scale: contaminated items travel one way, from treatment toward decontamination and waste, and never back across.</p>

<h3>Hand Hygiene and Barriers</h3>
<ul>
<li>Hands washed or gelled before gloving, after glove removal, and between clients — the single cheapest chain-breaker in the building</li>
<li>Gloves for any contact with blood, broken skin, or waste; changed between clients and tasks, never washed and reused</li>
<li>Barrier films and couch covers renewed every client — a barrier is the transfer point that protects the expensive item beneath, and it leaves as waste (Module 2 covers its disposal route)</li>
</ul>

<h3>Practical Drill</h3>
<p>Run one observed turnover this week. Trace each item from the finishing treatment: where does it physically travel next? Any item that crosses from contaminated back into the clean zone — a tool returned to the sterile drawer, a wipe parked on the clean shelf — is a chain link left standing. Fix the geography, not the person.</p>'),

  ('The Principles of Infection Control in Beauty & Aesthetics',
   'The Turnover Procedure and Daily Hygiene Schedule', 15, 3,
'<h2>Turnover: The Procedure That Carries Everything</h2>
<p>Between clients, your room must transform from a treatment space into a safe one. A written, drilled turnover procedure — the same steps, the same order, every time — is what makes infection control real under time pressure.</p>

<h3>The Standard Turnover Sequence</h3>
<ol>
<li><strong>Gloves off</strong> (glove-to-glove), straight into the correct waste bag; hand hygiene</li>
<li><strong>Waste gathered:</strong> used disposables, barrier films, and anything contaminated into the clinical or offensive bag per your stream map (Module 2)</li>
<li><strong>Penetration items:</strong> single-use items into the sharps container or clinical stream; reusable skin-penetrating tools into the dirty zone for cleaning and autoclaving</li>
<li><strong>Surfaces:</strong> couch, trolley, and touch points cleaned then disinfected — full contact time observed, surfaces visibly wet throughout</li>
<li><strong>Linens and barriers:</strong> fresh couch cover, fresh barrier films, fresh towels from the clean zone only</li>
<li><strong>Restock from the clean zone;</strong> nothing crosses back</li>
<li><strong>Hand hygiene;</strong> the room is ready</li>
</ol>

<div class="callout callout-info">
<h3>Why the Order Matters</h3>
<p>Waste is cleared <strong>before</strong> surfaces are disinfected — disinfecting around loose contaminated items just re-contaminates the surface you cleaned. And stock is restocked <strong>last</strong>, after hands are clean, so the clean zone never receives anything from the treatment zone. Procedures fail by sequence long before they fail by effort.</p>
</div>

<h3>The Daily and Weekly Schedule</h3>
<table>
<thead>
<tr><th>Frequency</th><th>Tasks</th></tr>
</thead>
<tbody>
<tr><td>Between every client</td><td>Full turnover sequence; tool decontamination or disposal per level</td></tr>
<tr><td>Daily</td><td>Floors and general surfaces cleaned; bins emptied (covered receptacles emptied at least daily); disinfectant solutions made up fresh per dilution rules; autoclave run and log completed if in use</td></tr>
<tr><td>Weekly</td><td>Deep clean of storage areas; disinfectant contact-time spot check (is the routine honest?); linen and laundry audit; waste storage area cleaned and checked</td></tr>
<tr><td>Monthly</td><td>Autoclave validation and log review; COSHH product inventory and data sheet check; full hygiene audit (Module 3 checklist)</td></tr>
</tbody>
</table>

<h3>Autoclave Discipline (Where Skin-Penetrating Reusables Are Used)</h3>
<ul>
<li>Clean instruments thoroughly <strong>before</strong> autoclaving — sterilisation does not survive dirt</li>
<li>Use validated cycles, correct packaging, and date-marked loads</li>
<li>Keep the log: every cycle, date, load contents, and indicator result — this log is both an infection control record and an inspection document</li>
<li>Single-use items that cannot be cleaned and sterilised are never autoclaved "as an exception" — they are disposed of per their stream</li>
</ul>

<h3>Practical Exercise</h3>
<p>Write your turnover sequence as a numbered card and time it honestly this week. If it cannot be completed reliably between bookings, the schedule needs padding — not the procedure trimming. A rushed turnover is an incomplete turnover, and incomplete is where infection control actually fails.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You can now level every item correctly (clean, disinfect, sterilise), break the chain of infection at the salon''s two critical points, and run a drilled turnover procedure on a daily schedule. Module 2 connects all of it to the waste stream — where hygiene decisions become legal decisions.</p>
</div>'),

  ('Linking Infection Control to Waste Disposal',
   'Every Hygiene Decision Is a Waste Decision', 20, 1,
'<h2>Two Sides of One System</h2>
<p>Infection control and waste management are commonly run as separate routines — separate bins, separate policies, separate training days. They are one system. The moment you classify an item as contaminated (hygiene decision), its disposal route is fixed (waste decision). A salon that teaches one without the other produces staff who disinfect correctly and bin incorrectly — which undoes the hygiene work at the last step and creates the legal exposure this module maps.</p>

<div class="callout callout-info">
<h3>The Governing Rule</h3>
<p>Under Section 34 of the Environmental Protection Act 1990, your salon holds a Duty of Care for every item of waste it produces, from the bin to final disposal. Under COSHH 2002, blood and tissue-contaminated materials are a health risk that must be controlled — and segregation into the correct stream is that control. The hygiene judgement you already make ("this has blood on it") is also the waste classification ("this is clinical waste"). One decision, two obligations.</p>
</div>

<h3>The Salon & Clinic Waste Streams</h3>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Salon & Clinic Items</th></tr>
</thead>
<tbody>
<tr><td>Sharps</td><td>Rigid, puncture-resistant sharps container (orange-lidded unless medicine contamination)</td><td>Needles from skin needling, plasma or injection services; microblading blades; used razors; anything breaking skin</td></tr>
<tr><td>Clinical / infectious</td><td>Clinical waste bag per your contractor''s colour scheme</td><td>Blood- or fluid-contaminated wipes, gloves, cotton, dressings, barrier films, single-use penetration tools</td></tr>
<tr><td>Offensive waste</td><td>Tiger-striped bag (where your contractor supports it)</td><td>Non-infectious treatment waste — hygiene waste from intact-skin treatments with no blood or fluid</td></tr>
<tr><td>General</td><td>Black bag / municipal</td><td>Clean packaging, uncontaminated paper, reception waste</td></tr>
</tbody>
</table>

<h3>Where Salons Get It Wrong</h3>
<ul>
<li><strong>Sharps in bags:</strong> needles and blades bagged "because it''s only one" — a sharps container is required wherever needles are used, per the Sharps Regulations 2013</li>
<li><strong>Bloodied wipes in general waste:</strong> the HSE position is unambiguous — blood contamination makes swabs, gloves, and similar items clinical waste</li>
<li><strong>Everything clinical:</strong> the over-correction — clean packaging and intact-skin hygiene waste loaded into clinical bags, multiplying cost and signalling weak understanding at inspection</li>
<li><strong>Wax and product residue down sinks or in general bins:</strong> contaminated product residues follow the contact rule — if they contacted blood or broken skin, they are clinical</li>
<li><strong>No waste policy at all:</strong> staff make fifty small classification decisions a day with no written map — drift is inevitable, and inspection finds it</li>
</ul>

<div class="callout callout-warning">
<h3>The Traceability Problem</h3>
<p>Clinical waste found in household or commercial general waste can be traced — via bag contents, collection records, and appointment books — to the salon that produced it. Under the Duty of Care, "the cleaner didn''t know" and "the therapist was new" are not defences. The written waste map and the training that delivers it are the defence.</p>
</div>

<h3>The Contact Rule, Shared With Module 1</h3>
<p>Module 1''s decontamination question — what did this item contact? — is the same question that classifies its waste. Build one master map that answers both at once: for every item in the treatment room, its decontamination level <strong>and</strong> its waste stream. Staff learn one document instead of two.</p>

<h3>Practical Exercise</h3>
<p>Take the three-level list you built in Module 1 and add a waste column: for each item, its stream after use. Note every item whose stream you are unsure of — those are the questions to put to your waste contractor in writing, and the gaps Module 3''s audit will close.</p>'),

  ('Linking Infection Control to Waste Disposal',
   'HTM 07-01 Streams for Salon Clinics and the Sharps Regulations', 15, 2,
'<h2>HTM 07-01 in a Salon Setting</h2>
<p>HTM 07-01 is healthcare''s waste segregation standard, and any salon or clinic offering skin-breaking services borrows its framework: the colour-coded streams tell your waste contractor how to treat what you produce. You do not need a hospital''s full apparatus — you need the two or three streams your services actually generate, used without exception.</p>

<h3>The Streams That Matter in Salon Clinics</h3>
<table>
<thead>
<tr><th>Stream</th><th>HTM 07-01 Colour Logic</th><th>Salon Clinic Application</th></tr>
</thead>
<tbody>
<tr><td>Sharps, non-medicinal</td><td>Orange-lidded container — blood-contaminated sharps with no medicine contact</td><td>Skin needling cartridges, microblading blades, razors — the standard sharps stream for most salon clinics</td></tr>
<tr><td>Sharps, medicinal</td><td>Yellow-lidded container — medicine-contaminated sharps</td><td>Only where injectable or medicinal products are used (e.g. some advanced skin clinics); confirm with your contractor</td></tr>
<tr><td>Clinical/infectious soft waste</td><td>Orange-stream bag in most contractor schemes</td><td>Blood- or fluid-contaminated gloves, wipes, cotton, dressings, barrier films</td></tr>
<tr><td>Offensive waste</td><td>Tiger-striped bag — non-infectious hygiene waste</td><td>Intact-skin treatment waste with no blood or fluid contact; keeps clinical costs proportionate</td></tr>
<tr><td>General</td><td>Black bag / municipal</td><td>Clean packaging and non-treatment waste</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The One Question That Decides Colour</h3>
<p>"Has this sharp contacted a medicine or chemical product?" Blood alone does not make a sharp yellow-stream — medicine contact does. A microneedling cartridge used with a serum has contacted a product and follows the yellow logic in many contractor schemes; a dry blade has not. Confirm your own borderline items with your contractor in writing, and pin the answer beside the bins.</p>
</div>

<h3>The Sharps Regulations 2013 in a Salon Clinic</h3>
<p>Where your salon clinic uses needles or blades that break skin, the Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 apply in full. Their practical requirements:</p>
<ul>
<li><strong>Containers at the point of use:</strong> a compliant, closable, puncture-resistant sharps container within arm''s reach wherever needles and blades are deployed</li>
<li><strong>No recapping:</strong> recapping is prohibited unless a risk assessment proves it necessary with a safe device — in salon practice, effectively never</li>
<li><strong>No cross-room carrying:</strong> used sharps travel from skin to container directly; the container moves to the treatment point, never the sharp across the room</li>
<li><strong>Training and information:</strong> every staff member handling or possibly exposed to sharps is trained and the training is recorded</li>
<li><strong>Injury protocol and follow-up:</strong> a documented response, an accident book, and a defined follow-up pathway for exposure incidents</li>
</ul>

<h3>COSHH and the Chemical Side of Waste</h3>
<p>COSHH 2002 also governs the products that create your waste streams: disinfectants, sterilant solutions, and any decanted chemicals. Three duties connect directly to waste practice:</p>
<ul>
<li><strong>Data sheets on file</strong> for every chemical used, with dilution and contact times followed (Module 1''s rules are also COSHH compliance)</li>
<li><strong>Safe disposal of chemical residues:</strong> expired or contaminated disinfectant and sterilant follow manufacturer and contractor guidance — not the general bin, not the drain, by default</li>
<li><strong>Staff information and training</strong> on both the biological and chemical hazards — recorded, refreshed, and evidenced</li>
</ul>

<h3>Worked Examples</h3>
<table>
<thead>
<tr><th>Item</th><th>Stream</th><th>Reasoning</th></tr>
</thead>
<tbody>
<tr><td>Microneedling cartridge, used with serum</td><td>Sharps container (colour per contractor — often yellow logic via product contact)</td><td>Sharp plus product contact; confirm in writing</td></tr>
<tr><td>Dry microblade, used</td><td>Sharps container, orange-lidded</td><td>Blood-contaminated sharp, no medicine</td></tr>
<tr><td>Glove worn during a bleeding treatment</td><td>Clinical bag</td><td>Blood contact</td></tr>
<tr><td>Glove worn for wax pot stirring, no skin break</td><td>Offensive or general per contractor</td><td>No blood or fluid contact</td></tr>
<tr><td>Wipe used on intact skin before a facial</td><td>Offensive per contractor</td><td>Hygiene waste, non-infectious</td></tr>
<tr><td>Couch roll from a facial, unstained</td><td>General or offensive per contractor</td><td>No contamination</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Write to your waste contractor with your borderline list (microneedling serums, plasma-style services, wax residues, couch roll) and request written stream confirmations. File the replies — they become the authoritative answers in your waste map, and Module 3 turns the map into the audit-ready policy.</p>'),

  ('Linking Infection Control to Waste Disposal',
   'Storage, Collection, and the Duty of Care Paper Trail', 15, 3,
'<h2>After the Bin: The Legal Half of the System</h2>
<p>Correct segregation at the chair is half the Duty of Care. The other half runs from the tied bag to the treatment facility: labelling, secure storage, a registered carrier, and a paper trail that proves the journey. Salons fail inspections in this half more often than the first — because it is invisible until someone asks.</p>

<h3>Labelling and Storage</h3>
<ul>
<li><strong>Clinical waste sacks</strong> must be identified with the source (your salon name) and carry the appropriate hazard marking</li>
<li><strong>Sharps containers</strong> carry the business name and the assembly date, written at the moment the container enters service</li>
<li><strong>Storage before collection:</strong> bags and containers wait in a locked, secure, cleanable area, with a biohazard sign displayed on the door where clinical waste is held — never a corridor, a shared bin store, or anywhere clients or the public can reach</li>
<li><strong>Daily emptying:</strong> covered receptacles in treatment areas are emptied at least once every working day into your storage or collection arrangement</li>
</ul>

<div class="callout callout-warning">
<h3>The Shared-Premises Trap</h3>
<p>Salons in multi-tenant buildings often assume the communal bins are a waste system. They are not — for your clinical waste they are a public access point. Clinical waste waits either inside your own locked store or with a collection frequency that makes long waits unnecessary. Document whichever arrangement you choose; assume nothing about the communal area.</p>
</div>

<h3>The Carrier and the Documents</h3>
<table>
<thead>
<tr><th>Requirement</th><th>What Good Looks Like</th></tr>
</thead>
<tbody>
<tr><td>Registered waste carrier</td><td>Registration verified on the public register; evidence filed; re-checked annually</td></tr>
<tr><td>Transfer documentation</td><td>Waste transfer note per collection: waste type, container type, quantity, time and place, both parties — signed and filed</td></tr>
<tr><td>Retention</td><td>Transfer notes held on the premises for the required period (two years for transfer notes; three years where hazardous waste consignment notes apply) and retrievable within five minutes</td></tr>
<tr><td>Written stream confirmations</td><td>Contractor''s written answers on your borderline items, displayed beside the bins and filed</td></tr>
</tbody>
</table>

<h3>The Link Back to Hygiene</h3>
<p>This paper trail is not bureaucracy bolted onto Module 1 — it is the hygiene system''s evidence. A salon that disinfects beautifully but cannot produce a transfer note has no proof its contaminated waste ever reached lawful treatment; under the Duty of Care, that absence is itself the finding. The file is how the chain of infection, broken daily at the chair, stays broken all the way to incineration.</p>

<h3>Practical Exercise</h3>
<p>Run the five-minute test today: retrieve your most recent transfer note, your carrier registration evidence, and your written stream confirmations. Anything missing or slower than five minutes goes on the fix list that Module 3''s policy structure will close out.</p>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>Your hygiene decisions now flow into a mapped waste system: streams confirmed, sharps handled under the 2013 Regulations, storage and documentation meeting the Duty of Care. Module 3 assembles everything into the audit-ready policy that holds the system together — and proves it on demand.</p>
</div>'),

  ('Building Your Audit-Ready Hygiene & Waste Policy',
   'The Policy Document: What Goes In It', 20, 1,
'<h2>From Practice to Paper</h2>
<p>You now run correct procedures and correct streams. The policy document captures them so they survive staff turnover, prove compliance at inspection, and turn daily habits into an auditable system. It is not a legal formality — it is the operating manual your team trains from and the file an officer reads first.</p>

<h3>The Policy Structure</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Drawn From</th></tr>
</thead>
<tbody>
<tr><td>Scope and responsibilities</td><td>Who the policy covers; who owns hygiene, waste, training, and audits by name</td><td>Your team structure</td></tr>
<tr><td>Decontamination levels</td><td>The clean/disinfect/sterilise table for every tool and surface</td><td>Module 1 map</td></tr>
<tr><td>Turnover and schedules</td><td>The written turnover sequence; daily, weekly, monthly tasks</td><td>Module 1 procedure</td></tr>
<tr><td>Waste streams map</td><td>Item-by-item streams, including contractor confirmations on borderline items</td><td>Module 2 map</td></tr>
<tr><td>Sharps procedures</td><td>Point-of-use containers, no recapping, no carrying, injury protocol — per the Sharps Regulations 2013</td><td>Module 2 rules</td></tr>
<tr><td>COSHH file</td><td>Data sheets, dilutions, contact times, chemical disposal routes</td><td>Modules 1–2</td></tr>
<tr><td>Storage and collection</td><td>Labelling, locked storage, carrier details, documentation retention</td><td>Module 2</td></tr>
<tr><td>Training and competency</td><td>Induction content, refreshers, records</td><td>This module</td></tr>
<tr><td>Incidents</td><td>Sharps injury and spill protocols; accident book; follow-up pathway</td><td>Modules 1–2</td></tr>
<tr><td>Audit schedule</td><td>What is checked, how often, and where findings go</td><td>This module</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Write It Once, Name It Everywhere</h3>
<p>Every section gets a named owner — not "management" and not "everyone". A policy without names assigns no responsibility, and an inspector reading it knows that. Names can rotate; the document records who holds each duty today.</p>
</div>

<h3>Keep It Alive</h3>
<ul>
<li>Review annually and on any change of services, products, contractor, or premises</li>
<li>Update the waste map the day a new treatment lands on the menu — new service, new items, new streams confirmed in writing</li>
<li>Version and date the document; superseded copies are archived, not deleted — the history shows the system evolving, which is itself evidence of management</li>
</ul>

<h3>Practical Exercise</h3>
<p>Assemble the skeleton this week: create the sections above as headers, paste in the maps and procedures you built in Modules 1 and 2, and write a name against each. You are one lesson of training structure and one audit cycle away from a complete, audit-ready system.</p>'),

  ('Building Your Audit-Ready Hygiene & Waste Policy',
   'Training the Team and Checking Competency', 15, 2,
'<h2>The Policy Is Only as Good as Its Delivery</h2>
<p>Every failure mode from Modules 1 and 2 — the wiped-dry disinfectant, the needle in the bag, the clean wrapper in the clinical stream — traces back to a person making a decision without the system behind them. Training delivers the system; competency checks confirm it landed.</p>

<h3>The Induction Session (30 Minutes)</h3>
<table>
<thead>
<tr><th>Minutes</th><th>Segment</th><th>Method</th></tr>
</thead>
<tbody>
<tr><td>0–5</td><td>Why it matters</td><td>One blooded tool, one traced bag, one inspection question — the three real consequences</td></tr>
<tr><td>5–12</td><td>The three levels and the streams</td><td>The policy''s own tables as handouts — one document, hygiene and waste together</td></tr>
<tr><td>12–18</td><td>The decision rules</td><td>Does it break skin? Did it contact blood or fluid? Medicine contact? When in doubt — clinical, then confirm</td></tr>
<tr><td>18–24</td><td>Room walk-through</td><td>Hands on the actual bins, sharps container, dirty zone, and storage door</td></tr>
<tr><td>24–30</td><td>Incident basics</td><td>Sharps injury first aid and reporting; spill basics; where the policy lives</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Train the Whole Team</h3>
<p>Therapists and aestheticians first — but reception (who handle binned PPE and client questions), cleaning staff (the people most exposed to a mis-sorted bag), and apprentices all work inside the same system. Every person who touches anything in the building receives the induction, and the record shows it.</p>
</div>

<h3>Three Competency Checks</h3>
<ol>
<li><strong>The sort test:</strong> eight real items from your rooms — including one borderline item with its written contractor answer — sorted aloud into the correct streams. Eight for eight with reasons, or re-train.</li>
<li><strong>The observed turnover:</strong> one full between-client sequence watched without interruption, scored against the policy card. Two clean observations equal competency; log the date and observer.</li>
<li><strong>The five-minute find:</strong> the trainee locates the policy, the last transfer note, and the sharps injury protocol in under five minutes — the same test the file itself must pass.</li>
</ol>

<h3>Correcting Without Punishing</h3>
<p>Corrections are rule-named and private where possible: "wipes with blood go in the clinical bag — that''s the contact rule", not "you did it wrong". Staff who fear correction hide mistakes, and hidden mistakes are the ones that become contamination, injuries, and enforcement. Positive feedback on correct behaviour is published — a zero-finding audit week is worth announcing.</p>

<h3>Records</h3>
<p>Every induction, refresher, and competency check is logged: name, date, content, trainer. The training record is the document that answers the inspection question "how do you know your team knows?" — and the one question an untrained team can never survive.</p>'),

  ('Building Your Audit-Ready Hygiene & Waste Policy',
   'The Audit Cycle and Inspection Readiness', 15, 3,
'<h2>Audits Find Drift; Inspections Find Excuses</h2>
<p>The difference between a compliant salon and an exposed one is usually the audit cycle: the compliant salon finds its own drift monthly, corrects it on the record, and walks into inspection with evidence. This final lesson builds that cycle and closes the course.</p>

<h3>The Monthly Hygiene & Waste Audit</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th><th>Pass / Fail</th></tr>
</thead>
<tbody>
<tr><td>Decontamination levels</td><td>Every tool processed at its correct level; no penetration item merely disinfected</td><td></td></tr>
<tr><td>Contact times</td><td>Disinfectants held visibly wet for full stated time — spot-checked live</td><td></td></tr>
<tr><td>Turnover sequence</td><td>Observed against the policy card; waste cleared before disinfection; restock last</td><td></td></tr>
<tr><td>Sharps system</td><td>Containers at point of use, dated, below fill line; no recapping; no carrying observed</td><td></td></tr>
<tr><td>Stream discipline</td><td>Weekly sort-checks clean: no clinical in general, no clean packaging in clinical</td><td></td></tr>
<tr><td>Autoclave (where used)</td><td>Log complete; validation current; loads dated and indicator-checked</td><td></td></tr>
<tr><td>COSHH</td><td>Data sheets on file; dilutions correct; chemicals stored and disposed per guidance</td><td></td></tr>
<tr><td>Storage area</td><td>Locked, signage intact, cleanable, containers above floor and out of reach</td><td></td></tr>
<tr><td>Documentation</td><td>Transfer notes retained and retrievable in five minutes; carrier registration current</td><td></td></tr>
<tr><td>Training records</td><td>Every current team member inducted, refreshed, and competency-checked</td><td></td></tr>
<tr><td>Policy currency</td><td>Reviewed within twelve months; updated for any new service or product</td><td></td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Scoring and Closing Findings</h3>
<p>Every failed row gets three entries: the finding, the fix, and the fix-by date — a finding without a date is a wish. Twice-clean rows move to quarterly attention, keeping the audit fast as the system matures. Photograph significant failures and their fixes: the pair is your best training material and your best inspection evidence.</p>
</div>

<h3>Inspection Readiness</h3>
<p>The questions an officer or licensing team asks are the ones this course has answered:</p>
<ol>
<li>"How do you decide which bin an item goes in?" — the waste map, displayed and trained</li>
<li>"Show me your sharps arrangements" — containers at point of use, dated, plus the injury protocol</li>
<li>"Show me your waste documentation" — transfer notes and carrier evidence, five minutes</li>
<li>"How are staff trained?" — the training record and competency logs</li>
<li>"Show me your policy" — dated, owned, and matching daily practice</li>
</ol>
<p>Readiness means every answer exists twice — in the room and in the file — and the two never diverge. A policy that matches practice converts inspections from investigations into confirmations.</p>

<h3>Certification and the Complete System</h3>
<p>This module completes the course. Across three modules you have built: the decontamination hierarchy and drilled turnover procedures; the chain-of-infection break points; a waste system where every hygiene decision fixes the disposal route; HTM 07-01-aligned streams and Sharps Regulations 2013 compliance where needles are used; the Duty of Care paper trail; and now the policy, training, and audit cycle that hold it all together. On successful completion of the final assessment you receive your Certificate of Completion in Infection Control and Waste Compliance for Salons & Clinics — display it, and run the audit cycle it represents.</p>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now write the policy, train and check the team, run the monthly audit, and face any inspection with a file that matches the room. The course is complete — infection control and waste compliance now run as one system, every client, every day.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'infection-control-waste-compliance-salons-clinics'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

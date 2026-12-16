/*
# Populate lessons for Best Practice Tattoo Studio course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
   the "Best Practice Tattoo Studio Clinical Waste Setup" course, matching the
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
  ('The Legal Framework for Tattoo Studio Waste: Byelaws, Duty of Care, and Your Responsibilities',
   'You Are a Waste Producer: Byelaws, Duty of Care, and Who Enforces What', 20, 1,
'<h2>Your Legal Status</h2>
<p>The moment a tattoo needle is used on a client, your studio becomes a <strong>waste producer</strong> in law. This status comes from Section 34 of the Environmental Protection Act 1990, and it is not something you can decline, delegate, or pass to your landlord. From the first needle out of the packet to the moment your waste is finally destroyed, the law treats you as the person responsible for it.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Section 34 of the Environmental Protection Act 1990 imposes a <strong>Duty of Care</strong> on everyone who produces, keeps, carries, treats, or disposes of controlled waste. Hiring a registered waste carrier discharges part of that duty — it does not transfer it. If your waste is fly-tipped and traced back to your studio, <strong>you</strong> are the one who must prove you did everything right.</p>
</div>

<h3>The Four Layers of Law</h3>
<p>Tattoo studio waste obligations come from four overlapping sources. You need a working understanding of all four:</p>

<table>
<thead>
<tr><th>Layer</th><th>What It Governs</th><th>Enforced By</th></tr>
</thead>
<tbody>
<tr><td>Environmental Protection Act 1990 (s.34)</td><td>The Duty of Care for all waste producers</td><td>Environment Agency</td></tr>
<tr><td>Local authority tattoo byelaws</td><td>Receptacles, daily emptying, hygiene, and record keeping at registered premises</td><td>Local authority Environmental Health</td></tr>
<tr><td>Controlled Waste Regulations 2012</td><td>Which wastes count as controlled, clinical, or hazardous</td><td>Environment Agency / local authority</td></tr>
<tr><td>HTM 07-01 guidance</td><td>The colour-coding and segregation standard applied through your waste contracts</td><td>Applied via Duty of Care and carrier agreements</td></tr>
</tbody>
</table>

<h3>What the Byelaws Require</h3>
<p>Local authority byelaws for tattooing, made under the Local Government (Miscellaneous Provisions) Act 1982, place specific waste duties on registered studios. While wording varies between councils, the consistent requirements are:</p>
<ul>
<li>All waste arising from treatment must be placed in <strong>suitable covered receptacles</strong> that are washable and leak-proof, or fitted with a leak-proof liner bag</li>
<li>Receptacles must be <strong>emptied, or bags changed, at least once every working day</strong>, or more frequently if needed</li>
<li>Where liners are not used, receptacles must be <strong>cleaned</strong> after emptying</li>
<li>Needles and other sharps must go into <strong>separate, covered, leak-proof, puncture-resistant boxes</strong> designed for the purpose</li>
<li>Written records and procedures must be kept and available for inspection</li>
</ul>

<div class="callout callout-warning">
<h3>Registration Is Conditional</h3>
<p>Your studio registration is granted subject to compliance with the byelaws. Persistent waste failures are grounds for enforcement action against the registration itself — in serious cases, a council can move to revoke it. Waste compliance is not separate from your licence to trade; it is one of the conditions of having one.</p>
</div>

<h3>Who Enforces What</h3>
<table>
<thead>
<tr><th>Enforcer</th><th>Typical Trigger</th><th>What They Look At</th></tr>
</thead>
<tbody>
<tr><td>Local authority EHO</td><td>Routine registration inspections, complaints</td><td>Byelaw compliance, receptacles, daily emptying, written procedures</td></tr>
<tr><td>Environment Agency</td><td>Fly-tipping traced to you, carrier checks</td><td>Duty of Care, transfer notes, carrier registration</td></tr>
<tr><td>HSE</td><td>Sharps injuries, reported accidents</td><td>Risk assessments, incident records, COSHH arrangements</td></tr>
</tbody>
</table>

<h3>Employer vs Artist Responsibilities</h3>
<ul>
<li><strong>Studio owners</strong> must provide compliant receptacles, a waste contract, training, and written procedures</li>
<li><strong>Artists</strong> must use the systems provided, segregate correctly at the point of use, and report problems and injuries</li>
<li><strong>Guest artists and renters</strong> carry worker duties too — "I thought the studio handled it" is not a defence. If you run a guest spot, put the waste rules in your guest agreement</li>
</ul>

<h3>Practical Exercise</h3>
<p>Before the next lesson, write down your studio''s legal position: whether you are the licence holder and employer, which artists work at your studio (including any renters or guests), the sharps and clinical waste your studio produces in a typical week, and who your registered waste carrier is. Keep this document — it becomes page one of your waste management file.</p>'),

  ('The Legal Framework for Tattoo Studio Waste: Byelaws, Duty of Care, and Your Responsibilities',
   'Duty of Care in Detail: Classify, Segregate, Store, Transfer, Document', 15, 2,
'<h2>The Five Pillars</h2>
<p>Your Duty of Care under the Environmental Protection Act 1990 breaks down into five practical obligations. Each one is actionable, and each one is checked during an EHO inspection or an Environment Agency trace-back.</p>

<h4>1. Classification</h4>
<p>You must correctly identify what kind of waste your studio produces. Tattooing generates several distinct streams — clinical waste contaminated with blood or ink, sharps, potentially offensive hygiene waste, chemical waste from inks and cleaning products, and ordinary municipal refuse. Getting classification wrong at this stage corrupts everything downstream.</p>

<h4>2. Segregation</h4>
<p>Once classified, waste must be separated into the correct containers <strong>at the point of use</strong> — not sorted later at the back of the studio. Mixing bloodied gloves into a general waste bag, or dropping an ink-stained wipe into recycling, is a compliance failure even if nobody is harmed.</p>

<h4>3. Storage</h4>
<p>Bagged clinical waste and sealed sharps containers must be stored in a <strong>secure, lockable, easily cleansable area</strong> while awaiting collection, with a biohazard sign displayed on the door. You remain legally responsible for waste on your premises — including for any harm if a client, child, or member of the public reaches it.</p>

<h4>4. Transfer</h4>
<p>Waste must only be handed to a <strong>registered waste carrier</strong>, and every transfer must be covered by the correct documentation: a waste transfer note for non-hazardous streams and hazardous waste consignment notes where streams are hazardous. Verify the carrier''s registration before the first collection and re-check it periodically — registration can lapse.</p>

<h4>5. Documentation</h4>
<p>You must retain transfer documentation for the legally required period — two years for transfer notes, and three years where hazardous waste consignment notes apply. Check with your waste contractor which of your streams are consignment-note streams. Inspectors treat missing paperwork as evidence of non-compliance, even when day-to-day handling has been correct.</p>

<div class="callout callout-info">
<h3>Chain of Custody</h3>
<p>Your Duty of Care does not end at your back door. If your waste is dumped in a layby and traced back through a transfer note, <strong>you</strong> are interviewed. Complete, retained documentation is your proof that you discharged your duties properly.</p>
</div>

<h3>What "Documentation" Means Day to Day</h3>
<ul>
<li>A written <strong>waste policy</strong> covering segregation, container selection, storage, collection, and incident response</li>
<li><strong>Training records</strong> for every artist and cleaning staff member</li>
<li><strong>Transfer notes</strong> filed chronologically — retained two years</li>
<li><strong>Consignment notes</strong> for any hazardous streams — retained three years</li>
<li>An <strong>accident book</strong> entry for every sharps injury, however minor</li>
</ul>

<h3>Consequences of Getting It Wrong</h3>
<table>
<thead>
<tr><th>Failure</th><th>Immediate Consequence</th><th>Longer-Term Risk</th></tr>
</thead>
<tbody>
<tr><td>No waste contract or unregistered carrier</td><td>Collections refused; enforcement notice</td><td>Prosecution under EPA 1990; unlimited fine</td></tr>
<tr><td>Clinical waste in general refuse</td><td>EHO improvement action; contractor rejects bags</td><td>Registration conditions or revocation; investigation</td></tr>
<tr><td>Missing transfer notes</td><td>Failed inspection; insurance complications</td><td>Unable to prove compliance after an incident</td></tr>
<tr><td>Waste fly-tipped and traced to studio</td><td>Environment Agency interview</td><td>Prosecution as the producer, not just the dumper</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Audit your current paperwork. Can you put your hands on, within five minutes: your last three transfer notes, your carrier''s registration details, your written waste policy, and your training records? Any answer of "no" is your first priority — it is the first thing an inspector will ask for.</p>'),

  ('The Legal Framework for Tattoo Studio Waste: Byelaws, Duty of Care, and Your Responsibilities',
   'Inspections, Enforcement, and Building Your Studio''s Waste File', 15, 3,
'<h2>Who Inspects You and Why</h2>
<p>Tattoo studios face inspection from local authority Environmental Health Officers (EHOs) under registration and byelaw powers, from the Environment Agency where waste is traced back to the producer, and from the Health and Safety Executive (HSE) after reportable accidents. Insurers increasingly ask about waste compliance at renewal, and many councils now ask for evidence of waste arrangements when registrations are renewed.</p>

<h3>What Triggers an Inspection</h3>
<ul>
<li>Routine registration inspections under the Local Government (Miscellaneous Provisions) Act 1982</li>
<li>A complaint from a client, a neighbour, or a former employee</li>
<li>A reported sharps injury or other workplace accident</li>
<li>Clinical waste found fly-tipped and traced to your studio</li>
<li>Registration renewal, or an application for a new studio or a second artist chair</li>
</ul>

<h3>The Inspector''s First Five Questions</h3>
<ol>
<li>"Show me your sharps containers" — puncture-resistant, covered, correctly assembled, and not overfilled?</li>
<li>"Where does your clinical waste go between collections?" — a secure, lockable, cleansable store with a biohazard sign?</li>
<li>"Who collects your waste and how often?" — a registered carrier, with a frequency that matches your volume?</li>
<li>"Show me your transfer notes" — complete, descriptive, retained for two years?</li>
<li>"Show me your written waste procedures" — and your training records for every artist?</li>
</ol>

<div class="callout callout-warning">
<h3>The Documentation Gap</h3>
<p>In our operational experience, the most common failure at tattoo studio inspections is not visible mishandling — it is <strong>missing documentation</strong>. Studios that handle waste correctly every day still fail inspections because they cannot prove it on paper. Build the file before you need it.</p>
</div>

<h3>Building Your Waste Management File</h3>
<p>Create a single waste file — physical or digital — with these sections:</p>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Frequency</th></tr>
</thead>
<tbody>
<tr><td>Legal position</td><td>Registration details, artists and renters, waste streams produced</td><td>Annually</td></tr>
<tr><td>Waste policy</td><td>Written procedures covering everything in this course</td><td>Annually</td></tr>
<tr><td>Training</td><td>Records per artist and cleaner, with dates and topics</td><td>On induction + annually</td></tr>
<tr><td>Waste contract</td><td>Carrier registration details, collection schedule, container inventory</td><td>On change</td></tr>
<tr><td>Transfer notes</td><td>All notes and consignment notes, filed chronologically</td><td>Every collection</td></tr>
<tr><td>Incidents</td><td>Accident book entries and follow-up actions</td><td>On occurrence</td></tr>
<tr><td>Audits</td><td>Internal audit checklists and corrective actions</td><td>Monthly</td></tr>
</tbody>
</table>

<h3>Enforcement Escalation</h3>
<p>Enforcement typically escalates in stages: informal advice, an improvement notice, conditions on your registration, and finally prosecution or revocation. Most cases never reach prosecution — but only where the studio can demonstrate it takes compliance seriously. A complete waste file, produced quickly and confidently, is usually the difference between advice and enforcement in an inspector interaction.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You now hold the legal foundation: your status as a waste producer, the byelaw requirements, the five Duty of Care pillars, and what inspectors expect. Module 2 turns to classification — exactly which stream every item in your studio belongs in.</p>
</div>'),

  ('Waste Classification for Tattoo Studios: Clinical, Offensive, and Municipal Streams',
   'The Three Streams: Clinical, Offensive, and Municipal Waste', 20, 1,
'<h2>Why Classification Comes First</h2>
<p>Every other waste decision in your studio — container colour, bag colour, storage, cost, documentation — flows from classification. Classify correctly and segregation becomes mechanical. Classify wrongly and you either contaminate a compliant stream or pay clinical waste prices for ordinary rubbish.</p>

<div class="callout callout-info">
<h3>The Core Rule</h3>
<p>A waste''s classification is determined by <strong>what it has contacted</strong> — not by what it is made of, and not by which room it came from. A paper towel is municipal waste until it wipes blood or ink; then it is clinical waste.</p>
</div>

<h3>Clinical (Infectious) Waste</h3>
<p>Clinical waste is waste arising from healthcare or similar activities that is contaminated with blood or bodily fluids. In a tattoo studio this is your largest regulated stream:</p>
<ul>
<li><strong>Used needles, cartridges, and blades</strong> — always sharps, always clinical</li>
<li><strong>Bloodied gloves</strong> worn during tattooing</li>
<li><strong>Wipes, gauze, and paper towels</strong> contaminated with blood or ink</li>
<li><strong>Ink caps with residual ink</strong> and ink that has contacted equipment or skin</li>
<li><strong>Used razors</strong> from site preparation, and stencil paper that has contacted skin</li>
<li><strong>Green soap bottles and spray heads</strong> that are contaminated beyond cleaning — check with your waste contractor</li>
</ul>
<p>Clinical waste goes in <strong>yellow bags</strong> or yellow-stream containers and is disposed of by authorised treatment or incineration. Under the Hazardous Waste Regulations 2005, some clinical wastes from studios may be classified as hazardous — your waste contractor will confirm how your streams are coded, typically against EWC 18 01 xx healthcare wastes.</p>

<h3>Offensive/Hygiene Waste</h3>
<p>Offensive waste is <strong>non-infectious</strong> waste that may cause offence due to its appearance or odour. For studios it is a narrower stream than many assume:</p>
<ul>
<li>Used but non-bloodied PPE from cleaning tasks</li>
<li>Hygiene waste from staff and client facilities</li>
</ul>
<p>Where a tattoo studio genuinely produces little or no free-flowing blood, some consumables may be reclassified as offensive rather than clinical — but this depends on your actual procedures and must be agreed with your waste contractor, not assumed. When in doubt, treat blood- or ink-contaminated items as clinical.</p>

<h3>Municipal (General) Waste</h3>
<p>Ordinary trade waste covers everything that has contacted nothing: needle packaging, glove boxes, clean paper towels, shipping cartons, stencil paper that never touched skin, and general office refuse. This stream goes in black bags via your normal commercial waste contract — but only if segregation upstream has been perfect.</p>

<h3>Quick Reference: Common Studio Items</h3>
<table>
<thead>
<tr><th>Item</th><th>Stream</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Used tattoo needle/cartridge</td><td>Clinical sharps</td><td>Blood and skin contact</td></tr>
<tr><td>Grip and tip (single-use, used)</td><td>Clinical</td><td>Blood contamination</td></tr>
<tr><td>Ink cap with residual ink</td><td>Clinical</td><td>Ink contacted skin/equipment</td></tr>
<tr><td>Bloodied glove</td><td>Clinical</td><td>Blood contact</td></tr>
<tr><td>Clean glove wrapper</td><td>Municipal</td><td>No contamination</td></tr>
<tr><td>Unused stencil sheet (off-cut)</td><td>Municipal</td><td>Never touched skin</td></tr>
<tr><td>Used stencil paper</td><td>Clinical</td><td>Skin contact</td></tr>
<tr><td>Autoclave packaging (clean outer)</td><td>Municipal</td><td>No contamination</td></tr>
<tr><td>Expired ink (unopened, sealed)</td><td>Chemical — check with contractor</td><td>COSHH substance, unused</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Cost Asymmetry</h3>
<p>Clinical waste disposal costs several times more per bag than municipal trade waste — but one bloodied item in a black bag can turn the entire bag into a compliance failure, while clean cardboard in a yellow bag wastes money you do not need to spend. Accurate segregation is both the legal and the economical answer.</p>
</div>'),

  ('Waste Classification for Tattoo Studios: Clinical, Offensive, and Municipal Streams',
   'Decision Rules for Everyday Studio Items', 15, 2,
'<h2>The One Question That Decides Everything</h2>
<p>When you are unsure which stream an item belongs in, ask a single question: <strong>"Has this item contacted blood, bodily fluid, used ink, or the client''s skin?"</strong> If yes — clinical. If it has contacted none of those — municipal. The small grey area between them is offensive waste, and it is narrower than most studios assume.</p>

<h3>Worked Examples</h3>

<h4>A wipe used to clean excess ink mid-session</h4>
<p>It has contacted ink that has contacted skin. <strong>Clinical.</strong> The presence of pigment makes it a contaminated item even where blood is minimal.</p>

<h4>A paper towel used to dry clean hands only</h4>
<p>No blood, no ink, no skin contact during treatment. <strong>Municipal.</strong> Note the trap: a towel used to dab a tattoo site is clinical, and artists must not treat the two as interchangeable.</p>

<h4>The outer packaging from a sterile needle</h4>
<p><strong>Municipal.</strong> Sterile packaging that has never been opened or has protected the item without contacting the client carries no contamination.</p>

<h4>A razor used to shave the tattoo site</h4>
<p><strong>Clinical</strong> — it has contacted skin and may carry micro-blood. Razors are also sharps in principle; put them in the sharps container, never loose in a bag.</p>

<h4>Leftover ink poured back into the cap</h4>
<p><strong>Clinical.</strong> Ink that has left its original sealed container and contacted caps, equipment, or skin is waste ink. Never return it to the bottle. Collect waste ink in a designated container arranged through your contractor.</p>

<h4>An unopened bottle of expired ink</h4>
<p>Unused, sealed chemical product is <strong>chemical waste</strong> rather than clinical — handled under COSHH arrangements and typically collected separately. Check with your waste contractor; do not pour it down the sink or place it in any colour bag.</p>

<h4>Green soap residue in a spray bottle being replaced</h4>
<p>Rinse water and small residues are typically dealt with via the sink under dilution where your contractor and water company permit it; the contaminated bottle itself is usually clinical once it cannot be cleaned. This is a genuine grey area — <strong>confirm with your waste contractor</strong> and record the answer in your waste policy.</p>

<div class="callout callout-warning">
<h3>When Genuinely Unsure</h3>
<p>The safe default for any uncertain item is the <strong>clinical stream</strong>. Never place an uncertain item in general waste. Photograph the item, note the procedure that produced it, and confirm with your waste contractor before your next collection — then add the answer to your studio''s written decision list.</p>
</div>

<h3>Staff Decision Tree</h3>
<p>Print this five-step check and display it at every waste station:</p>
<ol>
<li><strong>Is it a sharp?</strong> (Needle, cartridge, blade, razor) — if yes, sharps container, never a bag</li>
<li><strong>Did it contact blood, bodily fluid, used ink, or the client''s skin?</strong> — if yes, yellow clinical bag or container</li>
<li><strong>Is it a chemical product or its container?</strong> (Unused ink, solvents, concentrated disinfectant) — if yes, chemical route per contractor; never a bag, never the sink for bulk liquid</li>
<li><strong>Clean, dry, uncontaminated?</strong> — black bag, municipal trade waste</li>
<li><strong>Still unsure?</strong> — clinical, and raise it at the next team catch-up</li>
</ol>

<h3>Training Artists to Classify</h3>
<ul>
<li>Post the decision tree at every workstation, not just the washroom</li>
<li>New artists shadow a senior artist for their first week of disposal</li>
<li>Monthly spot-check: pick three items from the week''s work and ask the team where each belongs</li>
<li>Update the decision list whenever you introduce a new product, ink brand, or procedure</li>
</ul>'),

  ('Waste Classification for Tattoo Studios: Clinical, Offensive, and Municipal Streams',
   'Setting Up Your Segregation System', 15, 3,
'<h2>Containers and Bags You Actually Need</h2>
<p>Volume and procedure mix drive the answer. As a baseline for a typical two-chair studio:</p>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Where</th></tr>
</thead>
<tbody>
<tr><td>Clinical sharps</td><td>Yellow-lidded BS EN-approved sharps container</td><td>One per workstation, at point of use</td></tr>
<tr><td>Clinical soft waste</td><td>Yellow clinical waste bags in foot-pedal pedal bins</td><td>One per workstation plus one per washroom</td></tr>
<tr><td>Waste ink</td><td>Designated sealed container per contractor spec</td><td>Each workstation or a central point</td></tr>
<tr><td>Municipal</td><td>Black bags in a separate bin</td><td>Kitchen/back area only</td></tr>
<tr><td>Chemical</td><td>Contractor-supplied chemical containers</td><td>Secure chemical storage point</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Point-of-Use Principle</h3>
<p>Each workstation needs its own sharps container and clinical waste bin within arm''s reach of the chair. Relying on one shared bin across the room guarantees carry-the-sharp moments and mixed bags — the two behaviours behind most studio waste failures. Module 4 covers this in depth.</p>
</div>

<h3>Bag Discipline</h3>
<ul>
<li>Yellow bags only for clinical waste — never "borrowed" for anything else</li>
<li>Bags sealed with a swan-neck tie when three-quarters full — never overfilled</li>
<li>Bags changed at least once every working day, per byelaw requirements, or more often when busy</li>
<li>Bins fitted with lids and operated by pedal — never hand-lidded bins at a dirty workstation</li>
<li>No double-bagging unless a bag is damaged; if a bag leaks, treat the bin as contaminated and clean it per your infection control procedure</li>
</ul>

<h3>Labelling</h3>
<p>Every clinical waste bag leaving the studio must carry identification tying it to your premises, as required by your Duty of Care and your carrier''s documentation. Practical approach:</p>
<ul>
<li>Print studio-name labels or use a marker on a taped tag — check your carrier''s preferred format</li>
<li>Label at the point of sealing, not at collection time, so an unlabelled bag can never leave the building</li>
<li>Sharps containers are labelled with the studio name and the date the container was first used or assembled</li>
</ul>

<h3>Your Segregation Setup Checklist</h3>
<ol>
<li>Every workstation has its own sharps container and clinical waste bin</li>
<li>Every container and bag type is colour-correct for its stream</li>
<li>Waste ink containers are in place and artists know the never-pour-back rule</li>
<li>A chemical waste point exists for expired or unused inks and concentrates</li>
<li>The classification decision tree is displayed at every waste station</li>
<li>Bag sealing and daily-changing routines are written into your cleaning schedule</li>
<li>Labels and markers are stocked, and labelling is part of the closing routine</li>
</ol>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now classify every item your studio produces and have the right containers in the right places. Module 3 covers the sharps container lifecycle in detail — selection standards, positioning, fill-line management, and what to do when a container is damaged.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'best-practice-tattoo-studio-clinical-waste-setup'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
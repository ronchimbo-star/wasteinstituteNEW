/*
# Populate lessons for Beauty Professionals course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
   the "Clinical Waste Management for Beauty Professionals" course, matching the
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
  ('The Legal Framework for Beauty Salon Waste: Duty of Care, Byelaws, and Your Responsibilities',
   'You Are a Waste Producer: What the Law Requires', 20, 1,
'<h2>Your Legal Status, From the First Cotton Pad</h2>
<p>Every beauty salon and aesthetics clinic in the UK is a <strong>waste producer</strong> under the Environmental Protection Act 1990. The label attaches the moment you generate waste from a treatment — and it cannot be declined, delegated, or outsourced. Hiring a licensed carrier discharges part of your duty; it does not transfer the duty itself.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Section 34 of the Environmental Protection Act 1990 imposes a Duty of Care on everyone who produces, imports, carries, keeps, treats, or disposes of controlled waste. Beauty waste — including waste from cosmetic procedures — is controlled waste under the Controlled Waste Regulations 2012.</p>
</div>

<h3>The Four Layers of Your Obligations</h3>
<table>
<thead>
<tr><th>Layer</th><th>What It Governs</th><th>Enforced By</th></tr>
</thead>
<tbody>
<tr><td>Environmental Protection Act 1990</td><td>The Duty of Care: classify, segregate, store securely, transfer properly</td><td>Environment Agency</td></tr>
<tr><td>Controlled Waste Regulations 2012</td><td>Classifies beauty and cosmetic-procedure waste as controlled/clinical waste</td><td>Environment Agency</td></tr>
<tr><td>Local authority byelaws</td><td>Premises-specific rules: marking, storage, contracts, documentation on site</td><td>Your council (EHO / licensing)</td></tr>
<tr><td>HTM 07-01 guidance</td><td>The colour-coding standard your waste contractor relies on</td><td>Applied through your Duty of Care and contracts</td></tr>
</tbody>
</table>

<h3>What Byelaws Add</h3>
<p>Local authorities add enforceable requirements on top of national law. Examples you will meet throughout this course:</p>
<ul>
<li><strong>Ealing:</strong> a contract with an appropriate waste disposal company; clinical waste bags and sharps boxes suitably marked and stored in a secure area; evidence of trade waste contracts, carrier licences, and waste transfer notes available at the premises for inspection</li>
<li><strong>Greenwich:</strong> clinical waste collected by a licensed waste carrier; point of origin marked on all clinical waste prior to disposal</li>
<li><strong>Southwark:</strong> sharps in BS 7320 / UN 3291 compliant containers, with proof of method of disposal</li>
</ul>

<div class="callout callout-warning">
<h3>The Penalties Are Not Theoretical</h3>
<p>Some councils publish their enforcement expectations explicitly: Duty of Care breaches can bring prosecution, an unlimited fine, or up to five years'' imprisonment in the Crown Court; failing to produce waste transfer notes can attract a Fixed Penalty Notice in the hundreds of pounds. Magistrates'' court convictions can still reach five-figure fines and imprisonment.</p>
</div>

<h3>Who Is Responsible in Shared Setups</h3>
<p><strong>"The owner handles it" is not a defence.</strong> In a rented-chair or multi-therapist salon:</p>
<ul>
<li><strong>The salon owner/operator</strong> holds employer and premises duties: the waste contract, storage, systems, training</li>
<li><strong>Each therapist</strong> who generates waste is a co-producer with their own Duty of Care — correct sorting, correct containers, not endangering others</li>
<li><strong>Home-based therapists</strong> hold identical duties: business waste can never go into domestic bins</li>
<li><strong>Mobile therapists</strong> carry their waste''s custody with them until it reaches a compliant disposal route</li>
</ul>

<h3>Practical Exercise</h3>
<p>Write down your legal position before Lesson 2: employer, co-producer, or both; your local authority''s special-treatment byelaws (check the council website today); and your current waste contract with your carrier''s registration number. This document is page one of your compliance file.</p>'),

  ('The Legal Framework for Beauty Salon Waste: Duty of Care, Byelaws, and Your Responsibilities',
   'The Five Duty of Care Pillars in a Salon Context', 15, 2,
'<h2>Five Pillars, Salon-Translated</h2>
<p>Your Duty of Care breaks into five practical obligations. Each is checked in inspections; each maps directly onto salon reality.</p>

<h4>1. Classification</h4>
<p>You must know what your waste is before it leaves your hands. For a salon, that means classifying each item at the point of disposal: infectious clinical waste, offensive/hygiene waste, medicinal or cytotoxic streams (if you offer injectables), and general municipal waste. Module 2 teaches the full classification system.</p>

<h4>2. Segregation at Source</h4>
<p>Waste is separated into the correct container <strong>at the point it is produced</strong> — not sorted later from a mixed pile. Once a bloodied pad goes into the wrong bag, the whole bag may need re-classification; once a needle enters a bag, someone risks an injury retrieving it.</p>

<h4>3. Secure Storage</h4>
<p>Sealed, marked waste is stored securely — in lockable, enclosed containers or a locked room — away from client access until collection. You are responsible for harm caused by waste on your premises, including to members of the public.</p>

<h4>4. Proper Transfer</h4>
<p>Waste leaves your site only with a <strong>registered waste carrier</strong>, documented by waste transfer notes (WTNs). Check the Environment Agency register yourself; handing waste to an unregistered carrier is your offence, not theirs.</p>

<h4>5. Documentation and Retention</h4>
<p>Retain WTNs — annually renewed "season ticket" WTNs are common for non-hazardous streams — and keep all records available for inspection at the premises. Some councils specify retention periods and Fixed Penalty Notices for missing documentation; retain at least as long as your council requires, and longer where records support hazardous streams.</p>

<div class="callout callout-info">
<h3>Chain of Custody</h3>
<p>Your duty follows the waste downstream. If your salon''s waste is fly-tipped or mismanaged and traced back, <strong>you</strong> are interviewed first. Complete documentation is your proof that you discharged every duty properly — and its absence is treated as evidence that you did not.</p>
</div>

<h3>Day-to-Day Documentation in a Salon</h3>
<ul>
<li>A written waste policy, reviewed annually</li>
<li>Training records for every therapist and receptionist who touches waste</li>
<li>Waste transfer notes (or season ticket) on the premises</li>
<li>Consignment notes for any hazardous streams (e.g. certain chemicals), retained for the full legal period</li>
<li>A written contract with your waste carrier, plus their carrier registration details</li>
</ul>

<h3>Consequences Table</h3>
<table>
<thead>
<tr><th>Failure</th><th>Immediate</th><th>Longer-Term</th></tr>
</thead>
<tbody>
<tr><td>No waste contract / unregistered carrier</td><td>Enforcement action; collections refused</td><td>Prosecution; unlimited fine; imprisonment possible</td></tr>
<tr><td>Missing WTNs at inspection</td><td>Fixed Penalty Notice; failed inspection</td><td>Inability to prove compliance after an incident</td></tr>
<tr><td>Mixed streams</td><td>Rejected collections; re-classification costs</td><td>Regulatory investigation</td></tr>
<tr><td>Business waste in domestic bins</td><td>Byelaw breach; environmental harm</td><td>Prosecution — home-based therapists are fully liable</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>The five-minute test: can you retrieve, within five minutes, your current waste contract, your most recent WTN, and your staff training records? Any "no" is your first priority — those are the exact documents an inspector requests first.</p>'),

  ('The Legal Framework for Beauty Salon Waste: Duty of Care, Byelaws, and Your Responsibilities',
   'Checking Your Byelaws and Building Your Legal File', 15, 3,
'<h2>Your Council''s Rules Are Enforceable</h2>
<p>National law sets the floor; your local authority''s byelaws for special treatments set your actual operating requirements — and they differ meaningfully between councils. Doing this check once, properly, converts vague worry into a specific checklist.</p>

<h3>How to Find Your Requirements</h3>
<ol>
<li>Search your council''s website for "special treatments licensing", "skin piercing registration", or "beauty premises byelaws"</li>
<li>Download the byelaws or licence conditions and extract every waste-related clause: marking, storage, containers, contracts, documentation, disposal routes</li>
<li>Note who enforces what: EHO for premises and waste; licensing for the treatment registration</li>
<li>If anything is ambiguous, a short email to environmental health gets a written answer — which then forms part of your file</li>
</ol>

<h3>The Inspector''s First Five Questions</h3>
<p>Whatever the council, the inspection conversation converges on the same questions:</p>
<ol>
<li>"Show me your waste contract and your carrier''s registration"</li>
<li>"Show me your waste transfer notes"</li>
<li>"Where do you store clinical waste and who can access it?"</li>
<li>"Show me your sharps containers — which treatments produce sharps here?"</li>
<li>"How are your staff trained, and where are the records?"</li>
</ol>

<div class="callout callout-warning">
<h3>The Documentation Gap</h3>
<p>The most common inspection failure in beauty salons is not visible mishandling — it is <strong>inability to produce documents</strong>. Salons that sort correctly every day fail inspections because the paperwork cannot be found. The file solves this permanently.</p>
</div>

<h3>Building Your Legal File</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update</th></tr>
</thead>
<tbody>
<tr><td>Legal position</td><td>Byelaws extracted; duties mapped; employer/co-producer status</td><td>Annually</td></tr>
<tr><td>Waste policy</td><td>Written policy covering classification, segregation, storage, collection, incidents</td><td>Annually</td></tr>
<tr><td>Waste contract</td><td>Contract, carrier registration, collection schedule</td><td>On change</td></tr>
<tr><td>Transfer notes</td><td>WTNs / season ticket; consignment notes for hazardous streams</td><td>Every collection</td></tr>
<tr><td>Training</td><td>Records per staff member, dated</td><td>Induction + annually</td></tr>
<tr><td>Incidents</td><td>Spillages, injuries, near-misses, actions taken</td><td>On occurrence</td></tr>
<tr><td>Audits</td><td>Self-audit checklists and closed actions</td><td>Monthly</td></tr>
</tbody>
</table>

<h3>Enforcement Escalation</h3>
<p>Enforcement typically escalates: informal advice → improvement notice → Fixed Penalty Notice → prosecution. Most cases stop early when the operator demonstrates seriousness — and a complete legal file, produced promptly and confidently, is what demonstrates seriousness. Inspectors distinguish between a salon with a gap and a plan, and a salon with no system at all.</p>

<h3>Practical Exercise</h3>
<p>Complete the byelaw extraction today and create the file''s index page. Every section either has contents or a dated action. The index page itself — showing a salon knows its duties and is closing gaps — is persuasive evidence in its own right.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You now hold your legal foundation: waste producer status, the five Duty of Care pillars, your byelaws, and the file structure that proves everything. Module 2 turns to the technical core: classifying every item your salon produces.</p>
</div>'),

  ('Waste Classification for Beauty Professionals: Clinical, Offensive, and Municipal Streams',
   'The Three Streams That Decide Every Bin', 20, 1,
'<h2>Classification Is a Point-of-Production Job</h2>
<p>Waste is classified the moment it is discarded — not at the end of the day from a mixed pile. Correct classification at source determines how waste is treated, what it costs, and whether your Duty of Care is met. Misclassification in either direction is a failure: a bloodied pad in general waste is a compliance breach; a clean wrapper in a clinical bag is money incinerated.</p>

<h3>The Three Streams</h3>
<table>
<thead>
<tr><th>Stream</th><th>Definition</th><th>Salon Examples</th></tr>
</thead>
<tbody>
<tr><td>Clinical (infectious)</td><td>Waste contaminated with blood/bodily fluids where infection is known or suspected</td><td>Bloodied pads from a client with a known infection; sharps; contaminated PPE from infected clients</td></tr>
<tr><td>Offensive/hygiene</td><td>Non-infectious waste that may cause offence due to fluid content, appearance, or odour</td><td>Fluid-contaminated pads, gloves, waxing strips from clients with no known infection; small dressings</td></tr>
<tr><td>Municipal (general)</td><td>Nothing contaminated: no blood, fluids, or medicines</td><td>Clean packaging, wrappers, untouched cotton wool, paper towels from clean tasks</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Pivot Question</h3>
<p>The boundary between clinical and offensive waste is a single question: <strong>is the client known or suspected to have an infection?</strong> Known or suspected infection → clinical (orange). No known infection → offensive (tiger) — or general waste where quantities fall below the 7kg threshold your council applies.</p>
</div>

<h3>The Decision Sequence</h3>
<ol>
<li><strong>Is it a sharp?</strong> Yes → sharps container (colour by contamination — Module 4)</li>
<li><strong>Did it contact blood or bodily fluid?</strong> No → general waste. Yes → continue</li>
<li><strong>Is the client known/suspected to have an infection?</strong> Yes → orange clinical bag</li>
<li><strong>No known infection?</strong> Tiger bag where your stream reaches the 7kg threshold per collection; general waste below it (Module 5 covers the rule in depth)</li>
<li><strong>Did it contact a medicine or chemical?</strong> Yes → yellow or purple stream depending on the product (Module 8)</li>
</ol>

<h3>Worked Examples</h3>
<h4>Cotton pad used to remove makeup, no fluids</h4>
<p>General waste. Nothing contaminated.</p>
<h4>Gauze that absorbed blood during a skin-needling session, client healthy</h4>
<p>Offensive stream — tiger bag at threshold quantities, general waste below.</p>
<h4>Same gauze, client has a known skin infection</h4>
<p>Clinical waste, orange bag.</p>
<h4>Gloves worn for a facial, no fluid contact</h4>
<p>General waste.</p>
<h4>Gloves worn during a treatment that drew blood, client healthy</h4>
<p>Offensive stream (tiger/general by quantity).</p>
<h4>Needle used for microneedling</h4>
<p>Sharps container — never any bag, regardless of how little it contacted.</p>

<div class="callout callout-warning">
<h3>When You Cannot Answer the Infection Question</h3>
<p>You will not always know a client''s infection status — and standard precautions mean you do not need to interrogate clients to sort waste. The category "known or suspected" defaults to <strong>suspected</strong> when there is visible indication (open wounds, active lesions, disclosed conditions). Where there is genuinely no indication and no disclosure, the offensive stream applies. When truly uncertain, default to the more protective stream and confirm with your waste contractor.</p>
</div>

<h3>Practical Exercise</h3>
<p>List the twenty most frequent items discarded in your salon. Apply the decision sequence to each and write the destination. Mark every item where your current practice differs — that list is your Module 5–7 action list.</p>'),

  ('Waste Classification for Beauty Professionals: Clinical, Offensive, and Municipal Streams',
   'The Item-by-Item Classification Guide', 15, 2,
'<h2>Twenty Items, Twenty Answers</h2>
<p>This lesson works through the most common salon waste items with their reasoning. Learn the reasoning, not the answers — new products appear every season, but the logic transfers.</p>

<table>
<thead>
<tr><th>Item</th><th>Typical Contamination</th><th>Destination</th></tr>
</thead>
<tbody>
<tr><td>Cotton pad — makeup removal</td><td>Product only</td><td>General waste</td></tr>
<tr><td>Cotton pad — fluid/blood contact</td><td>Bodily fluid</td><td>Offensive (tiger/general by 7kg) — orange if infection known/suspected</td></tr>
<tr><td>Cotton wool used with nail liquids</td><td>Chemical</td><td>Suitably covered receptacle — chemical-conscious disposal (Module 7)</td></tr>
<tr><td>Wipes — pre-treatment skin clean, no fluid</td><td>Product only</td><td>General waste</td></tr>
<tr><td>Wipes — blood/fluid contact</td><td>Fluid</td><td>Offensive or orange by infection status</td></tr>
<tr><td>Gauze absorbing blood (facial, needling)</td><td>Blood</td><td>Offensive or orange by infection status</td></tr>
<tr><td>Dressings applied post-treatment (client takes home)</td><td>—</td><td>Not waste — client''s property; advise disposal into their household clinical route if advised by a practitioner</td></tr>
<tr><td>Used dressing returned/removed in salon</td><td>Fluid</td><td>Offensive or orange by infection status</td></tr>
<tr><td>Gloves — facial, no fluid</td><td>None</td><td>General waste</td></tr>
<tr><td>Gloves — waxing with fluid contact</td><td>Fluid</td><td>Offensive or orange by infection status</td></tr>
<tr><td>Gloves — injectable treatment</td><td>Medicine possible</td><td>Purple if cytotoxic contact, otherwise yellow-stream logic (Module 8)</td></tr>
<tr><td>Apron — treatment with fluid contact</td><td>Fluid</td><td>Offensive or orange by infection status</td></tr>
<tr><td>Waxing strips (used)</td><td>Fluid/debris</td><td>Offensive waste — tiger at 7kg+, general below</td></tr>
<tr><td>Wooden spatula (wax pot)</td><td>Product/wax</td><td>Single-use by design; general waste unless fluid-contaminated</td></tr>
<tr><td>Nail file / buffer (used)</td><td>Nail debris</td><td>Single-use only per byelaws — dispose as clinical waste after use where byelaws so require</td></tr>
<tr><td>Emery board shared between clients</td><td>—</td><td>Should not happen: single-use items are never shared</td></tr>
<tr><td>Needles, microblading blades, microneedling cartridges</td><td>Blood/product</td><td>Sharps container — colour by medicine contact (Module 4)</td></tr>
<tr><td>Needle wrappers, clean</td><td>None</td><td>General waste</td></tr>
<tr><td>Product packaging, clean</td><td>None</td><td>General waste</td></tr>
<tr><td>Empty product bottles (non-hazardous)</td><td>Residue only</td><td>General waste; check SDS for any hazardous-designated containers (Module 7)</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Nail Byelaws Are Stricter Than You Expect</h3>
<p>Some councils'' byelaws single out nail services: cotton wool that has contacted nail liquids must go into a suitably covered receptacle, and files, spatulas, and any equipment that cannot be thoroughly cleaned and disinfected are <strong>single use only</strong>, disposed of as clinical waste after use. Dispensed nail liquids stay in covered, labelled containers when not in use. Check your own council''s nail clauses — Module 12 shows how.</p>
</div>

<h3>The Contamination-by-Association Rule</h3>
<p>An item need not touch the wound to leave the general stream. A clean wrapper pressed against a bloodied glove is contaminated. A paper towel that wiped up blood is contaminated. The question is whether the item could transfer blood, fluid, or medicine onward — not whether it touched skin.</p>

<h3>Practical Exercise</h3>
<p>Take your twenty-item list from Lesson 1 and complete the third column for your own products and treatments. Where a byelaw clause or an SDS changes the answer for your area or product, note it — those exceptions are exactly what inspectors probe.</p>'),

  ('Waste Classification for Beauty Professionals: Clinical, Offensive, and Municipal Streams',
   'Your Classification Poster and the Training Sort', 15, 3,
'<h2>Classification Must Survive Busy Days</h2>
<p>The framework only works if every person in the salon can apply it in two seconds at the bin. This lesson turns Modules 1–2 into two artefacts: a poster for the wall and a training drill for the team.</p>

<h3>Build Your Classification Poster</h3>
<p>One page, four columns, displayed at every waste station:</p>
<table>
<thead>
<tr><th>If the item...</th><th>Then it goes...</th><th>Container</th><th>Never</th></tr>
</thead>
<tbody>
<tr><td>Pierces or could pierce (needles, blades, cartridges)</td><td>Sharps container</td><td>Orange/yellow/purple lid by contact</td><td>In any bag</td></tr>
<tr><td>Has fluid/blood + known/suspected infection</td><td>Clinical waste</td><td>Orange bag</td><td>In general or tiger bags</td></tr>
<tr><td>Has fluid/blood, no known infection, 7kg+ stream</td><td>Offensive waste</td><td>Tiger bag</td><td>In orange bags (wasted incineration)</td></tr>
<tr><td>Has fluid/blood, no known infection, under 7kg</td><td>General waste (per your council''s rule)</td><td>Black bag</td><td>—</td></tr>
<tr><td>Has contacted a medicine</td><td>Medicinal stream</td><td>Yellow logic (Module 8)</td><td>In general waste</td></tr>
<tr><td>Contacted cytotoxic product (Botox)</td><td>Cytotoxic stream</td><td>Purple (Module 8)</td><td>In yellow or general</td></tr>
<tr><td>Clean packaging, untouched consumables</td><td>General waste</td><td>Black bag</td><td>In clinical bags</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The 7kg Line Belongs on the Poster</h3>
<p>The most misapplied rule in salon waste is the 7kg threshold. Put your council''s actual wording on your poster, with your own decision: many small salons conclude they never reach 7kg per collection and route fluid-contaminated non-infectious items to general waste under the rule; larger salons run a standing tiger bag. Either is compliant — <em>documented</em> is what matters. Write your decision on the poster.</p>
</div>

<h3>The Training Sort Drill</h3>
<p>Run this with every team member, quarterly and at induction:</p>
<ol>
<li>Gather (or name) fifteen items spanning all streams</li>
<li>Each person calls the destination aloud, item by item</li>
<li>Errors are corrected immediately with the <em>reasoning</em>, not just the answer</li>
<li>Record scores per person and per item — items with multiple wrong answers indicate poster or training gaps</li>
</ol>

<h3>Handling the Genuine Grey Areas</h3>
<ul>
<li><strong>New treatment added:</strong> classify its full waste profile <em>before</em> the first client — the poster gains rows, not improvisations</li>
<li><strong>Unknown product contact:</strong> default to the more protective stream, note the item, confirm with your waste contractor</li>
<li><strong>Client asks about take-home dressings:</strong> small amounts of client take-home waste are their domestic responsibility once it leaves your premises — but anything you discard in-salon follows your streams</li>
<li><strong>Council-specific clauses (nails, waxing):</strong> your poster should carry your council''s wording verbatim where it differs from the general rule</li>
</ul>

<h3>Your Week-One Checklist</h3>
<ol>
<li>Poster built with your council''s 7kg wording and your documented decision</li>
<li>Poster displayed at every waste station</li>
<li>Sort drill run with all current staff, scores recorded</li>
<li>Grey areas escalated to your waste contractor in writing</li>
</ol>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now classify everything your salon produces, with the reasoning written down and the drill in place. Module 3 walks the full HTM 07-01 colour system — orange, yellow, tiger, purple, blue, and black — and why confusing them costs money or compliance.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-beauty-professionals'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

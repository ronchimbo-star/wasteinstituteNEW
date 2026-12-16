/*
# Populate lessons for Mobile Podiatry course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 (regulatory
   framework, PRFHC requirements, domiciliary rules) and 2 (portable waste kit) of
   the "Mobile Podiatry: Managing Waste Safely on the Go" course.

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
  ('The Regulatory Framework for Mobile Podiatry Waste: PRFHC Requirements and Domiciliary Rules',
   'You Are a Waste Producer — Wherever You Treat', 20, 1,
'<h2>The Same Law, a Harder Setting</h2>
<p>Mobile podiatry does not dilute your legal duties — it concentrates them. Under Section 34 of the Environmental Protection Act 1990, you are a waste producer from the moment a scalpel blade is used, a nail is debrided, or a dressing is changed, whether that happens in a clinic, a care home lounge, or a client''s front room. Every item you generate travels home with you, and every legal duty travels with it.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Your Duty of Care applies to everyone who produces, carries, keeps, or disposes of controlled waste. Working in someone else''s premises does not transfer your duties to them — and their bins are not your disposal route unless the law and their permission both say so.</p>
</div>

<h3>The Four Layers of Law</h3>
<table>
<thead>
<tr><th>Layer</th><th>What It Governs</th><th>Why It Matters for Mobile Work</th></tr>
</thead>
<tbody>
<tr><td>Environmental Protection Act 1990, s.34</td><td>Duty of Care from production to final disposal</td><td>You remain responsible for waste in your vehicle and after transfer</td></tr>
<tr><td>Controlled Waste Regulations 2012</td><td>Classification of clinical and hazardous waste</td><td>Decides which items can never enter domestic bins</td></tr>
<tr><td>Health and Safety (Sharp Instruments in Healthcare) Regulations 2013</td><td>Sharps handling, containers, injury protocol</td><td>Applies to care home rounds and domiciliary visits alike</td></tr>
<tr><td>HTM 07-01</td><td>Colour-coded segregation standard</td><td>Structures the portable kit and base storage</td></tr>
<tr><td>PRFHC / professional standards</td><td>Authorisation and permission requirements for off-site disposal</td><td>The rules specific to mobile and domiciliary practice</td></tr>
</tbody>
</table>

<h3>What the PRFHC Adds</h3>
<p>The Podiatry section of the professional standards is explicit about mobile work, and two requirements shape this entire course:</p>
<ul>
<li><strong>Care homes:</strong> all registrants must have authorisation <strong>in writing</strong> from care homes when wishing to dispose of clinical waste on-site. No letter, no on-site disposal — waste returns with you.</li>
<li><strong>Domiciliary visits:</strong> registrants must follow the correct guidelines when disposing of clinical waste when working domiciliary, and have permission (verbal or written) from the client to use their facilities appropriately — while clinical waste and sharps must <strong>never</strong> go in domestic bins.</li>
</ul>

<div class="callout callout-warning">
<h3>The Domestic Bin Prohibition</h3>
<p>Clinical waste and sharps must never go in the client''s household waste under any circumstances — even with the client''s enthusiastic permission. Household waste goes to landfill or energy recovery without clinical treatment, exposing refuse workers and the public. Client permission covers using their facilities sensibly (handwashing, a sensible place to repack your kit) — it never re-classifies clinical waste into the domestic stream.</p>
</div>

<h3>Employer, Contractor, and the Lone Worker</h3>
<p>Most mobile podiatrists are simultaneously employer and sole worker — or sole traders acting as both. That means you carry the full duty set: providing compliant containers for yourself, assessing the risks of every visit location, documenting your waste route, and keeping records. If you employ associates or drivers, their training and the kit they carry are your legal responsibility too.</p>

<h3>Practical Exercise</h3>
<p>Write your current legal position on one page: your status (sole trader/employer), your visit settings (domiciliary, care homes, clinics), whether you hold written care home authorisations, and what your waste route is today. Any gap on that page is a live compliance risk — and each gap has a fix in the modules that follow.</p>'),

  ('The Regulatory Framework for Mobile Podiatry Waste: PRFHC Requirements and Domiciliary Rules',
   'Waste Classification for the Mobile Kit', 15, 2,
'<h2>What a Podiatry Visit Produces</h2>
<p>Before you can design a kit, you must know its contents. A typical domiciliary or care home visit produces a small but legally significant waste profile:</p>

<table>
<thead>
<tr><th>Item</th><th>Classification</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Scalpel blades, nail nippers and burrs used on treated nails</td><td>Sharps — reusable items are decontaminated; single-use are waste</td><td>Sharps container (orange-lidded unless medicine contact)</td></tr>
<tr><td>Single-use razors and skin brokers</td><td>Sharps after use</td><td>Sharps container</td></tr>
<tr><td>Disposable towels and swabs with blood or debris</td><td>Clinical/infectious waste</td><td>Clinical bag (orange stream per contractor)</td></tr>
<tr><td>Gloves and aprons worn during treatment</td><td>Clinical/infectious waste</td><td>Clinical bag</td></tr>
<tr><td>Dressings and wound-contact materials, soiled</td><td>Clinical/infectious waste</td><td>Clinical bag</td></tr>
<tr><td>Dressings and packaging with no blood or fluid contact</td><td>Offensive or general waste</td><td>Tiger bag or general, per contractor</td></tr>
<tr><td>Anaesthetic needles and cartridges (where POM-A used)</td><td>Sharps contaminated with medicine</td><td>Yellow-lidded sharps container</td></tr>
<tr><td>Outer packaging, clean wrappers</td><td>General waste</td><td>General — or carried home in a dedicated pocket of the kit</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Medicine Question for Podiatrists</h3>
<p>Most routine podiatry sharps are orange-stream: blood-contaminated, no medicine. If you administer local anaesthetic (POM-A), needles and cartridges that contacted the medicine are yellow-stream. Carrying both container types is only necessary where your practice includes anaesthesia — most mobile routines need one well-managed orange-lidded container.</p>
</div>

<h3>The Deciding Questions</h3>
<p>The same framework governs every item, at every visit:</p>
<ol>
<li><strong>Is it a sharp?</strong> Sharps container — never a bag, never a pocket, never the client''s bin.</li>
<li><strong>Blood, fluid, or infected tissue contact?</strong> Clinical bag.</li>
<li><strong>Treatment waste, non-infectious?</strong> Offensive (tiger) bag where your contractor supports it.</li>
<li><strong>Clean packaging?</strong> General — often best carried home in a sealed pocket to avoid any on-site bin use at all.</li>
</ol>

<h3>Why the Vehicle Changes the Rules</h3>
<p>In a fixed clinic, waste moves metres to a dedicated room. In mobile practice, waste rides in your vehicle for hours — through traffic, heat, and the possibility of an accident — before it reaches base storage. Transport rules therefore sit alongside segregation rules in this course: every container in the kit must be lockable, stable, and separated from clean supplies, because the Highway Code is not the only code your kit must satisfy.</p>

<h3>Practical Exercise</h3>
<p>Empty your current kit onto a clean sheet and classify every item you find against the table above. Photograph the result. Anything in the kit that cannot be classified — or that you cannot legally transport — is the first thing this course will fix.</p>'),

  ('The Regulatory Framework for Mobile Podiatry Waste: PRFHC Requirements and Domiciliary Rules',
   'Building Your Mobile Compliance File', 15, 3,
'<h2>Documentation on the Move</h2>
<p>A fixed clinic keeps its compliance file on the premises. A mobile podiatrist''s file lives in the vehicle, on a device, and in the cloud — and it must answer every question an inspector, a care home manager, or a client''s family might ask. This lesson assembles that file.</p>

<h3>The Mobile Compliance File</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Cycle</th></tr>
</thead>
<tbody>
<tr><td>Legal position</td><td>Registration, POM-A status if applicable, visit settings served</td><td>Annually</td></tr>
<tr><td>Care home authorisations</td><td>Written authorisation letters for on-site clinical waste disposal, per home</td><td>Per home; reviewed annually</td></tr>
<tr><td>Domiciliary permissions</td><td>Recorded client permission to use household facilities appropriately</td><td>Per client; noted in visit records</td></tr>
<tr><td>Waste route</td><td>Written description: kit → vehicle → base storage → registered carrier</td><td>On any change</td></tr>
<tr><td>Carrier evidence</td><td>Registered carrier details and verification screenshot</td><td>Annual check</td></tr>
<tr><td>Transfer documentation</td><td>Transfer notes / consignment notes from collections</td><td>Every collection; retained per rules</td></tr>
<tr><td>Training</td><td>Your own training record; records for any associates</td><td>Annually</td></tr>
<tr><td>Incidents</td><td>Needlestick and spillage records, plus follow-up actions</td><td>On occurrence</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why the Authorisation Section Comes First</h3>
<p>The PRFHC care home rule is the requirement mobile podiatrists most often fail — not because they mishandle waste, but because they cannot produce the written authorisation that made their on-site disposal lawful. A folder of current letters, one per home, converts a routine visit into a demonstrably compliant one. Modules 4 and 5 cover both permission types in operational detail.</p>
</div>

<h3>The Five-Minute Test, Mobile Edition</h3>
<p>An officer stops you after a visit, or a care home manager asks about your waste route. Can you produce, within five minutes: your authorisations for that home, your waste route description, and your carrier details? If any answer is no, the gap is a compliance failure waiting for its moment — fix it before your next round.</p>

<h3>Enforcement Reality for Mobile Practitioners</h3>
<p>Mobile waste failures surface in predictable ways: clinical waste found in household bins and traced through the bag; sharps found in vehicle bins during roadside checks; care home complaints when waste appears in home bins without authorisation. Each is preventable with a kit, a route, and a file — the three deliverables this course builds.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You now hold the legal framework: your producer duties on the road, the PRFHC authorisation and permission rules, the classification table for a podiatry visit, and the structure of your mobile compliance file. Module 2 turns the framework into equipment: the portable waste kit itself.</p>
</div>'),

  ('Setting Up Your Portable Waste Kit: Bins, Bags, and Containers for Mobile Work',
   'The Kit Inventory: What a Compliant Mobile System Contains', 20, 1,
'<h2>The Kit Is the System</h2>
<p>In fixed practice, compliance is architecture — rooms, bins, storage areas. In mobile practice, compliance is a bag, and every element of the fixed-clinic system must fit inside it. This lesson specifies the kit item by item; the next two lessons make it work at the chair and in the vehicle.</p>

<h3>The Portable Waste Kit</h3>
<table>
<thead>
<tr><th>Component</th><th>Specification</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td>Portable sharps container</td><td>Puncture-resistant, leak-proof, lockable lid for transport, aperture that can be temporarily closed, compliant with recognised container standards</td><td>Immediate blade and sharp deposit at the chair; safe transport between visits</td></tr>
<tr><td>Clinical waste bags + rigid carrier</td><td>Colour-coded per contractor scheme; carried in a rigid box or clip-frame that holds the bag open and upright</td><td>Contaminated soft waste, sealed and carried separately</td></tr>
<tr><td>Offensive waste bags (tiger)</td><td>Where your contractor supports the stream</td><td>Non-infectious treatment waste — keeps clinical costs proportionate</td></tr>
<tr><td>General waste pocket/bag</td><td>Separate sealed pocket in the kit</td><td>Clean wrappers and packaging carried home rather than binned on-site</td></tr>
<tr><td>Hand hygiene kit</td><td>Alcohol gel, gloves, aprons, spare gloves</td><td>Hygiene between steps and visits</td></tr>
<tr><td>Spill kit</td><td>Absorbent material, disinfectant wipes, bag for contaminated clean-up waste</td><td>Managed response to spillages in homes and care settings</td></tr>
<tr><td>Labels and marker</td><td>Pre-printed studio/practitioner labels</td><td>Bags sealed off-site must still identify their producer</td></tr>
<tr><td>Vehicle storage box</td><td>Rigid, lidded, secures containers and bags upright, separated from clean supplies</td><td>Legal, safe transport between visits</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Lockable Sharps Rule</h3>
<p>The single most important kit specification is the sharps container''s lockable lid. Between visits the container rides in your vehicle — a temporary-closure aperture is not sufficient for transport. Lock the lid at the end of each visit, and the container becomes a sealed, compliant transport unit as well as a disposal point.</p>
</div>

<h3>Right-Sizing the Container</h3>
<p>Portable sharps containers run from about 1 to 5 litres. The right size is set by your round length, not by price:</p>
<ul>
<li><strong>Half-day domiciliary rounds (3–5 visits):</strong> 1–2 litre container fills comfortably across the round</li>
<li><strong>Full-day rounds (6–10 visits):</strong> 2–3 litre container avoids mid-round changes</li>
<li><strong>Care home blocks (multiple residents per home):</strong> 3–5 litre container, or a fresh container per day</li>
</ul>
<p>An undersized container forces an unsafe mid-round decision; an oversized container sits in the vehicle half-full for weeks. Fill-line rules from the fixed clinic apply unchanged — change at the line, never above it.</p>

<h3>What Does NOT Belong in the Kit</h3>
<ul>
<li>Any container without a lockable lid used for transport</li>
<li>Loose bags not carried in a rigid holder</li>
<li>Food, drink, or personal items in the same box as clinical waste</li>
<li>Clean sterile stock stored in the waste compartment — clean and waste travel separated</li>
</ul>

<h3>Practical Exercise</h3>
<p>Lay out your current kit against the inventory table. Mark three columns: present and compliant, present but non-compliant, missing. That audit is your shopping list — and Module 2''s next lesson turns it into a working routine at the chair.</p>'),

  ('Setting Up Your Portable Waste Kit: Bins, Bags, and Containers for Mobile Work',
   'The Kit in Action: Setting Up and Breaking Down at the Chair', 15, 2,
'<h2>Every Visit Is a Mini Clinic</h2>
<p>A domiciliary visit compresses the clinic workflow into a client''s living room. The waste system must therefore compress with it — the same three-container logic (sharps, clinical, general), scaled to a side table, and the same turnover discipline, scaled to fifteen minutes.</p>

<h3>Setting Up the Treatment Space</h3>
<ol>
<li><strong>Choose the waste side first.</strong> Before the chair, decide which side of your work area holds waste — and keep it consistent across visits so handling is automatic.</li>
<li><strong>Position the sharps container</strong> on the waste side, within arm''s reach of where the blade will be used, aperture open for the session, on a stable surface — never on the floor where feet and pets find it.</li>
<li><strong>Open the clinical bag in its rigid holder</strong> beside the sharps container, mouth held open.</li>
<li><strong>Keep the general pocket</strong> in the kit bag itself — clean wrappers go straight there, away from the treatment surface.</li>
<li><strong>Client-facing care:</strong> position waste away from walking routes, pets, and children. In care homes, use the home''s provided area only as authorised.</li>
</ol>

<div class="callout callout-info">
<h3>The Arm''s-Reach Rule Travels With You</h3>
<p>The fixed-clinic rule — used sharps travel from skin to container in one motion, with no carrying — applies identically at a domiciliary chair. If the container cannot sit within arm''s reach of the treatment position, rearrange the workspace until it can. The container is never placed on the client''s side of the chair, never on soft furniture, and never left where a visitor could reach it.</p>
</div>

<h3>During the Visit</h3>
<ul>
<li>Blades and single-use sharps go straight from use into the container — no blades on the towel, no "I''ll bin them at the end"</li>
<li>Blood-soiled swabs and towels go into the clinical bag as they are used, not gathered at the end</li>
<li>Gloves and apron come off at the end of treatment, glove-to-glove, straight into the clinical bag</li>
<li>Clean packaging never mixes into the treatment surface — it lands in the general pocket immediately on unwrapping</li>
</ul>

<h3>Breaking Down in Five Moves</h3>
<ol>
<li><strong>Seal the sharps container:</strong> temporary closure engaged during the visit; lockable lid closed for transport</li>
<li><strong>Tie the clinical bag:</strong> swirled and tied at the top; placed into the rigid carrier</li>
<li><strong>Tie the offensive bag</strong> (where used) and the general pocket</li>
<li><strong>Check the chair area:</strong> a slow look across the floor and furniture for anything dropped — nothing waste-related remains in the client''s home</li>
<li><strong>Hands:</strong> gel or wash as the client''s facilities allow (with their permission), then load the vehicle</li>
</ol>

<div class="callout callout-warning">
<h3>The Left-Behind Check</h3>
<p>The most embarrassing mobile failure is also the simplest: a swab on the carpet, a wrapper under the chair, a glove in the doorway. The slow final look costs ten seconds and protects both your professional standing and the client''s home. Make it a named step — "the look" — in your breakdown routine.</p>
</div>

<h3>Worked Example: The Care Home Round</h3>
<p>Six residents in one home, one afternoon. Setup once in the first room''s approved area; between residents, the sharps container and clinical bag travel with you on the trolley, container aperture temporarily closed. Each resident''s waste joins the same bag — one home, one authorisation, one bag sealed at the end of the round. The vehicle box receives a locked container and one tied bag for the whole block, and nothing has touched a home bin.</p>'),

  ('Setting Up Your Portable Waste Kit: Bins, Bags, and Containers for Mobile Work',
   'Vehicle Storage and Transport Between Visits', 15, 3,
'<h2>The Vehicle Is a Waste Store</h2>
<p>Between visits you are legally carrying clinical waste on the highway. The way the kit rides determines whether that carriage is routine or reckless — and whether an accident would be an inconvenience or an incident.</p>

<h3>Vehicle Storage Standards</h3>
<table>
<thead>
<tr><th>Requirement</th><th>Standard</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Rigid storage box</td><td>Lidded, secures contents upright, dedicated to waste only</td><td>Prevents tipping, crushing, and mixing with clean supplies</td></tr>
<tr><td>Sharps container locked</td><td>Lockable lid engaged for every leg of transport</td><td>No sharp can escape even in a sudden stop</td></tr>
<tr><td>Bags tied and upright</td><td>Tied clinical bags in the rigid box, never loose on seats or floors</td><td>A loose bag in a footwell is one brake away from a spill</td></tr>
<tr><td>Separation from clean stock</td><td>Clean equipment and sterile stock stored in a separate compartment or box</td><td>Clean and waste never share a surface</td></tr>
<tr><td>Temperature and time</td><td>Waste does not linger in hot vehicles for days; return to base storage promptly</td><td>Long holds in heat degrade bags and raise odour and risk</td></tr>
<tr><td>Security</td><td>Box out of sight or in a locked boot; vehicle locked at every stop</td><td>Waste theft or tampering is your incident, even when parked</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Plan for the Accident You Will Not Have</h3>
<p>If your vehicle is rear-ended with clinical waste aboard, the questions that follow are the same as any hazardous load question: what was carried, how was it secured, and did anything escape? A locked sharps container in a lidded rigid box, tied bags upright, is the answer. Photograph your vehicle setup once and keep it in the compliance file — it proves the standard you operate daily.</p>
</div>

<h3>The Vehicle Load Check</h3>
<ol>
<li>Sharps container locked and standing upright in the box</li>
<li>Clinical bag tied, inside the box, not compressed under equipment</li>
<li>Offensive and general bags separate and tied</li>
<li>Spill kit reachable from the driver''s seat — not buried under the waste box</li>
<li>Clean supplies in their own compartment</li>
<li>Nothing waste-related loose anywhere in the cabin</li>
</ol>

<h3>Between-Round Housekeeping</h3>
<ul>
<li>Empty the kit to base storage at the end of every round — never carry waste overnight in the vehicle unless your route genuinely spans days, and never longer than your written waste route allows</li>
<li>Wipe the rigid box weekly with disinfectant; replace the box if cracked or stained</li>
<li>Restock the kit the evening before: fresh bags, labels, gloves, spill materials, and a spare sharps container in the boot</li>
</ul>

<h3>Practical Drill</h3>
<p>This week, run the load check at three consecutive visits, aloud or on a card. On day three, photograph the box arrangement and file the photo. You now have a documented transport standard — the fourth pillar of the mobile compliance file alongside the route, the authorisations, and the training record.</p>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now specify, pack, use, and transport a fully compliant portable waste kit — the mobile equivalent of a clinic''s waste architecture. Module 3 turns to the stream that rides highest in the risk register: sharps themselves, managed entirely on the move.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'mobile-podiatry-managing-waste-safely'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

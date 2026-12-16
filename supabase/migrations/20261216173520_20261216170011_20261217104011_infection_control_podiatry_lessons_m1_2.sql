/*
# Populate lessons for Infection Control (Podiatry) course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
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
  ('The Infection Control Foundation: Why Decontamination and Waste Are Inseparable in Podiatry',
   'The Chain of Infection: Six Links You Break Every Day', 20, 1,
'<h2>Two Halves of One System</h2>
<p>Podiatry breaks the skin''s barrier. Every scalpel incision, every nail nipper cut, every rotary burr pass creates a potential entry point for microorganisms. Infection control and waste management are not separate concerns — they are links in the same chain. If your waste is mishandled, your infection control is compromised. If your infection control is weak, your waste will be contaminated and dangerous.</p>

<h3>The Six Links</h3>
<p>Infection requires an unbroken chain of six links. Infection prevention works by breaking any one of them:</p>
<table>
<thead>
<tr><th>Link</th><th>What It Means</th><th>How You Break It</th></tr>
</thead>
<tbody>
<tr><td>Infectious agent</td><td>The microorganism — bacteria, viruses, fungi</td><td>Cleaning, disinfection, sterilisation</td></tr>
<tr><td>Source (reservoir)</td><td>Where the agent lives — patient, surfaces, equipment</td><td>Environmental cleaning; decontamination of instruments</td></tr>
<tr><td>Exit point</td><td>How it leaves the source — blood, skin scale, aerosol</td><td>Correct waste disposal; containment at source</td></tr>
<tr><td>Route of transmission</td><td>Contact, droplet, airborne, fomite (hands, tools)</td><td>Hand hygiene; PPE; single-use equipment</td></tr>
<tr><td>Entry point</td><td>Broken skin, mucous membranes, wounds</td><td>Aseptic technique; sterile instruments</td></tr>
<tr><td>Susceptible host</td><td>The patient — diabetic, immunocompromised, wounded</td><td>Risk assessment; enhanced precautions for high-risk patients</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Podiatry Insight</h3>
<p>Most infection control training emphasises the middle links — hand hygiene, transmission, entry. But podiatry''s waste stream is the <strong>exit point</strong>: every clipping, dressing, and blade leaving a treatment carries the agent out of the room — into your bag, your bin, your store, your contractor''s vehicle. Correct waste disposal breaks the chain at the exit; neglecting it undoes everything upstream.</p>
</div>

<h3>Why Podiatry Is Uniquely High-Risk</h3>
<ul>
<li><strong>Blood and tissue exposure is routine</strong> — debridement, enucleation, nail surgery</li>
<li><strong>The patient population is vulnerable</strong> — diabetes, peripheral arterial disease, immune compromise, poor wound healing</li>
<li><strong>Foot disease is a major cause of hospital admission and amputation</strong>, presenting significant burdens on health and social care resources — a minor foot infection in a vulnerable patient is never minor</li>
<li><strong>Instruments are complex and reprocessing-sensitive</strong> — burrs, drills, and nippers with flutes and grooves that retain debris</li>
<li><strong>The workforce is diverse and settings are varied</strong> — clinics, homes, care homes, community sites — so precautions must travel</li>
</ul>

<h3>The Four Principles</h3>
<p>Four infection control principles anchor everything in this course:</p>
<ol>
<li><strong>Hand hygiene</strong> is the single most effective measure in reducing cross-contamination</li>
<li><strong>PPE</strong> protects both practitioner and patient</li>
<li><strong>Safe use and disposal of sharps</strong> prevents injury and bloodborne virus transmission</li>
<li><strong>Environmental cleaning</strong> reduces the reservoir of microorganisms in the treatment area</li>
</ol>

<h3>Standard Infection Prevention and Control Precautions (SICPs)</h3>
<p>SICPs are the baseline precautions applied to <strong>every patient, every procedure, every time</strong> — regardless of suspected infection status:</p>
<ul>
<li>Hand hygiene before and after every patient contact</li>
<li>PPE selected by risk for every procedure</li>
<li>Safe management of equipment, including decontamination after each use</li>
<li>Safe management of the environment — cleaning between patients and daily</li>
<li>Safe disposal of waste, including sharps and spillage management</li>
<li>Safe management of linen and uniforms where applicable</li>
</ul>

<h3>Practical Exercise</h3>
<p>Map the chain of infection in your own treatment room. For each of the six links, write down the specific control you operate — by name: which hand hygiene agent, which decontamination method, which waste container. Any link you cannot name is your first priority for this course.</p>'),

  ('The Infection Control Foundation: Why Decontamination and Waste Are Inseparable in Podiatry',
   'Where Waste Fails the Chain: Failure Modes', 15, 2,
'<h2>How Waste Decisions Become Infections</h2>
<p>This lesson traces the specific ways waste mishandling converts into infection risk — so you can recognise the failure modes in your own practice.</p>

<h3>Failure Mode 1: The Contaminated Trolley</h3>
<p>A used blade is set on the trolley while the practitioner dresses a wound. The assistant, clearing later, brushes it; the next patient''s sterile field is set over the same surface. <strong>The exit-point failure (waste not disposed at point of use) becomes a transmission failure (fomite) and an entry-point failure (contaminated field near broken skin).</strong></p>
<p><strong>The waste fix:</strong> point-of-use disposal into an arm''s-reach container. The blade never rests, never travels, never touches the next patient''s environment.</p>

<h3>Failure Mode 2: The Bag That Left the Room Wrong</h3>
<p>A clinical waste bag, tied but unlabelled, sits in a corridor overnight. A patient''s child opens it. Or it splits during handling and its contents — dressings from an infected foot — contaminate a clean area. <strong>The exit-point failure became a source (reservoir) in a new location.</strong></p>
<p><strong>The waste fix:</strong> sealed, labelled, promptly stored in a locked area away from public access. Storage law (Module 9 territory, and covered in the Clinical Waste course) is infection control.</p>

<h3>Failure Mode 3: The Overfull Sharps Container</h3>
<p>A protruding blade catches a glove during disposal; the practitioner washes their hands and continues the clinic. A needlestick is not just an injury — it is a potential bloodborne virus exposure event with a follow-up protocol, RIDDOR implications, and patient-notification obligations in some circumstances.</p>
<p><strong>The waste fix:</strong> fill-line discipline and the three-quarter rule.</p>

<h3>Failure Mode 4: The aerosol That Was Waste</h3>
<p>A rotary burr grinds an infected nail without dust extraction; the aerosolised particles — skin, spores, microorganisms — settle on surfaces three metres away. The dust was waste the moment it left the nail; treating it as "dust" instead of "waste" left it uncontrolled.</p>
<p><strong>The waste fix:</strong> extraction, PPE, and treating burr debris as clinical waste (covered fully in the Sharps Safety course, Module 5).</p>

<div class="callout callout-warning">
<h3>The Compounding Rule</h3>
<p>Each failure mode multiplies the others. A contaminated trolley plus poor hand hygiene plus a vulnerable patient equals an infection — no single failure alone would have done it. This is why "it''s only one bin error" is never a safe thought: bins are one link of six, and links connect.</p>
</div>

<h3>IPC Is Everybody''s Business</h3>
<p>Infection prevention and control is "everybody''s business" — everyone in the team plays a part in reducing or preventing the risk of spread of infection. The podiatry workforce has a key role to play: if not you, who?</p>
<table>
<thead>
<tr><th>Team Member</th><th>Chain Links They Influence</th><th>Waste-Related Duty</th></tr>
</thead>
<tbody>
<tr><td>Podiatrist</td><td>All six</td><td>Point-of-use disposal; classification by status</td></tr>
<tr><td>Assistant</td><td>Transmission, reservoir</td><td>Never touch sharps; correct PPE binning; room reset</td></tr>
<tr><td>Reception</td><td>Transmission</td><td>Found-sharps escalation; no bag handling</td></tr>
<tr><td>Cleaner</td><td>Reservoir</td><td>Never open/move clinical bags; spillage escalation</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Walk yesterday''s last treatment in your memory. Identify where each of the six links was broken deliberately — which container the waste entered, which cleaning happened, which PPE was worn. If any link was left unbroken "just this once", that is the gap this course closes.</p>'),

  ('The Infection Control Foundation: Why Decontamination and Waste Are Inseparable in Podiatry',
   'Your Practice''s IPC Map and the Course Roadmap', 15, 3,
'<h2>Mapping Your Own Defences</h2>
<p>Before the technical modules, document your current state. This exercise produces the baseline the rest of the course improves — and the first page of your infection control file.</p>

<h3>The IPC Baseline Map</h3>
<p>For your practice, record in one page:</p>
<table>
<thead>
<tr><th>Domain</th><th>Question to Answer</th><th>Module That Fixes Gaps</th></tr>
</thead>
<tbody>
<tr><td>Instruments</td><td>List every instrument; state its decontamination level (single-use / single-patient / reusable)</td><td>Module 2</td></tr>
<tr><td>Decontamination</td><td>Which autoclave, which cycles, which validation, which log?</td><td>Module 3</td></tr>
<tr><td>Environment</td><td>What is cleaned between patients, daily, weekly? Who by?</td><td>Module 4</td></tr>
<tr><td>Patient risk</td><td>How are high-risk patients identified and flagged?</td><td>Module 5</td></tr>
<tr><td>Special protocols</td><td>What is your verrucae/HPV protocol today?</td><td>Module 6</td></tr>
<tr><td>Waste</td><td>Which streams exist in each room? Who classifies what?</td><td>Module 7</td></tr>
<tr><td>PPE and hygiene</td><td>What is stocked at each station? What is the doffing sequence?</td><td>Module 8</td></tr>
<tr><td>Records</td><td>Which logs exist today: sterilisation, training, waste, incidents?</td><td>Module 9</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Be Honest on the Baseline</h3>
<p>The map is for you, not an inspector. Mark items "not done" where true — those marks are exactly what the next nine modules convert into controls. A falsified baseline only hides the gaps from yourself.</p>
</div>

<h3>The Waste-Infection Interface in Your Map</h3>
<p>Three rows of the map are pure waste questions — where this course''s two halves meet:</p>
<ul>
<li><strong>Instruments:</strong> single-use instruments become clinical waste immediately after use; reusable ones exit to decontamination, not to waste. The hierarchy decides which stream each instrument enters at end of life.</li>
<li><strong>Environment:</strong> cleaning materials themselves become waste — contaminated with whatever they removed. The couch roll, the wipes, the gloves, the mop head: all follow the two-question classification.</li>
<li><strong>Records:</strong> waste transfer and consignment notes are infection-control records too — they prove infectious material left your control through an authorised route.</li>
</ul>

<h3>What the Course Builds</h3>
<ol>
<li><strong>Modules 2–3:</strong> the instrument lifecycle — hierarchy, cleaning, disinfection, sterilisation</li>
<li><strong>Module 4:</strong> the environment — surfaces, couches, floors, spillages</li>
<li><strong>Modules 5–6:</strong> the patients who need more — high-risk foot care, HPV protocols</li>
<li><strong>Modules 7–8:</strong> the waste system — colour coding, containers, PPE disposal</li>
<li><strong>Module 9:</strong> the proof — documentation, audit, inspection readiness</li>
<li><strong>Module 10:</strong> the assessment and your certificate</li>
</ol>

<h3>Setting Your Intention</h3>
<p>Write one sentence: "By the end of this course, the gap in my practice I most want closed is ______." Keep it visible through the course. Every module ends with a check against it.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You hold the foundation: the six-link chain, the failure modes where waste breaks infection control, and your own baseline map. Module 2 takes the first technical step — the decontamination hierarchy that governs every instrument you own.</p>
</div>'),

  ('The Decontamination Hierarchy: Single-Use, Single-Patient Use, Reusable, and Reprocessing',
   'Four Levels, Four Fates for Every Instrument', 20, 1,
'<h2>Not All Instruments Are Treated Equally</h2>
<p>Every instrument in your practice sits at one of four levels of the decontamination hierarchy — and its level determines its fate after every single use. Getting the level wrong is a direct infection risk: using a "single-use" instrument twice, or failing to sterilise a reusable one between patients, cross-contaminates the next foot on your couch.</p>

<h3>Level 1: Single-Use Instruments</h3>
<p><strong>Used once, on one patient, then discarded.</strong> Supplied sterile; labelled with the single-use symbol (a circle with a horizontal line through a "2"). After use they are contaminated waste — they go to the correct clinical or offensive stream, never to decontamination, never to a second patient, never to a second procedure on the same patient.</p>
<ul>
<li>Typical podiatry examples: scalpel blades, sterile files and emery boards, single-use burrs, sterile dressings packs</li>
<li>The single-use symbol is a legal instruction from the manufacturer, not a suggestion — reprocessing a single-use device voids its design validation</li>
</ul>

<h3>Level 2: Single-Patient Use Instruments</h3>
<p><strong>Used once on one patient only, then discarded</strong> — though they may be used multiple times during a single treatment session on that patient. Common where an instrument cannot be reliably decontaminated between uses but is needed repeatedly within one appointment.</p>

<h3>Level 3: Reusable Instruments</h3>
<p><strong>Decontaminated after each use</strong> — by cleaning and disinfection, or by cleaning and sterilisation depending on the instrument and its use. These are your workhorses: nail nippers, clippers, forceps, re-usable burrs and drill heads (where manufacturer instructions permit reprocessing).</p>

<h3>Level 4: Reprocessing of Reusable Instruments</h3>
<p>The full validated cycle: <strong>cleaning, disinfection, and sterilisation</strong> — with inspection, packaging, and storage of sterile stock. Module 3 covers the practice; this module establishes when it is required.</p>

<h3>Mapping Podiatry Instruments to Levels</h3>
<table>
<thead>
<tr><th>Instrument</th><th>Typical Level</th><th>After-Use Fate</th></tr>
</thead>
<tbody>
<tr><td>Scalpel blade</td><td>Single-use</td><td>Sharps container (orange lid, no medicine contact)</td></tr>
<tr><td>Emery board / nail file</td><td>Single-use or single-patient use</td><td>Correct bag by patient status</td></tr>
<tr><td>Nail nippers</td><td>Reusable</td><td>Clean + sterilise between patients</td></tr>
<tr><td>Bone cutters / forceps</td><td>Reusable</td><td>Clean + sterilise between patients</td></tr>
<tr><td>Nail drill handpiece</td><td>Reusable (surface)</td><td>Clean + disinfect between patients</td></tr>
<tr><td>Rotary burrs</td><td>Single-use or reusable per manufacturer</td><td>Sharps container or full reprocessing</td></tr>
<tr><td>Files used on verrucae</td><td>Single-use (mandatory)</td><td>Clinical waste — HPV contamination</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Contamination Reality</h3>
<p>Podiatry instruments contact skin, nail, and blood — they become contaminated with microorganisms and can potentially cause infection problems in a foot. Inadequate decontamination of podiatry instruments has been identified as a potential source of infection. The hierarchy is not administrative tidiness; it is the control that keeps your instruments from becoming your practice''s transmission route.</p>
</div>

<h3>The Decision Framework</h3>
<p>For any instrument, four factors determine its level:</p>
<ol>
<li><strong>Design:</strong> can it physically be cleaned and sterilised without damage? Fluted burrs and textured surfaces resist both</li>
<li><strong>Procedure:</strong> does it penetrate skin (sterile required) or contact intact skin (clean/disinfect)?</li>
<li><strong>Patient risk:</strong> high-risk patients (Module 5) and infected patients (Module 6) push the decision toward single-use</li>
<li><strong>Reprocessing practicality:</strong> do you have validated cleaning and sterilisation available before the instrument''s next use?</li>
</ol>

<p>The trade-off is real: single-use instruments eliminate cross-contamination risk but generate more waste and cost per procedure; reusable instruments require validated reprocessing but generate less waste. Both are legitimate — mixing them up is not.</p>'),

  ('The Decontamination Hierarchy: Single-Use, Single-Patient Use, Reusable, and Reprocessing',
   'Decision Tree and Worked Instrument Cases', 15, 2,
'<h2>The Decontamination Decision Tree</h2>
<p>For any instrument in your practice, work through this tree. It produces one of four outcomes — and each outcome has a defined after-use route.</p>

<ol>
<li><strong>Does the manufacturer label it single-use?</strong> Yes → Level 1. Use once; dispose by waste classification (usually sharps container or correct bag). Stop.</li>
<li><strong>Can it be adequately cleaned, disinfected, or sterilised per manufacturer instructions?</strong> No (design traps debris, materials degrade) → treat as single-use or single-patient use. Stop.</li>
<li><strong>Will it contact blood or penetrate skin?</strong> Yes → Level 3/4: it must be <strong>cleaned and sterilised</strong> before every patient. It contacts blood and microorganisms routinely.</li>
<li><strong>Will it contact only intact skin?</strong> Yes → Level 3: <strong>clean and disinfect</strong> between patients.</li>
</ol>

<h3>Worked Cases</h3>

<h4>Case 1: The nail nipper</h4>
<p>Cuts keratin and occasionally skin; contacts blood in nail surgery. Design is solid metal — cleanable and autoclavable. <strong>Reusable: clean, then sterilise between patients.</strong> If your autoclave cycle fails mid-day, the nippers do not get a "probably fine" pass — they wait, contaminated, until a validated cycle runs.</p>

<h4>Case 2: The rotary burr (reusable type)</h4>
<p>Fluted, textured, traps keratin and blood. Some manufacturers validate reprocessing; some design burrs as single-use. Check the packaging: if reprocessing is validated, follow it exactly (Module 3 covers the technique); if not, <strong>single-use — into the sharps container after each patient</strong>. The "it looks clean after a brush" argument fails here: visual cleanliness is not microbiological cleanliness on a fluted surface.</p>

<h4>Case 3: The emery board</h4>
<p>Porous, uncleanable by design. <strong>Single-use or single-patient use.</strong> After use on a patient: dispose by the patient''s status — tiger bag for non-infected, orange bag for infected or suspected (Module 7).</p>

<h4>Case 4: The nail drill handpiece</h4>
<p>Motor housing contacts no tissue — but hands, gloves, and dust do. <strong>Clean and disinfect the exterior between patients</strong> per manufacturer instructions. The burr it held follows its own tree outcome.</p>

<h4>Case 5: The file that touched a verruca</h4>
<p>HPV contamination changes everything: instruments that contact verrucae — sharps, rotating drills and burrs, files, clippers — <strong>should not be reused</strong> (Module 6). Single-use, disposed as clinical waste.</p>

<div class="callout callout-warning">
<h3>The Two Forbidden Shortcuts</h3>
<ol>
<li><strong>Reprocessing single-use instruments.</strong> The label is a validated design limit, not a cost-saving challenge.</li>
<li><strong>Skipping sterilisation for a "quick" procedure.</strong> The next patient''s risk does not depend on how brief your procedure was — only on whether the instrument was sterile.</li>
</ol>
</div>

<h3>Building Your Instrument Inventory</h3>
<p>Apply the tree to every instrument in every room and record the result:</p>
<table>
<thead>
<tr><th>Column</th><th>Content</th></tr>
</thead>
<tbody>
<tr><td>Instrument</td><td>Name and brand</td></tr>
<tr><td>Level</td><td>Single-use / single-patient / reusable</td></tr>
<tr><td>Required decontamination</td><td>Clean / clean+disinfect / clean+sterilise</td></tr>
<tr><td>After-use waste route</td><td>Sharps container / orange / tiger / black</td></tr>
<tr><td>Manufacturer basis</td><td>Label, IFU reference, or your documented decision</td></tr>
</tbody>
</table>
<p>This inventory is a core page of your infection control file — and the input to Module 3''s decontamination protocols.</p>'),

  ('The Decontamination Hierarchy: Single-Use, Single-Patient Use, Reusable, and Reprocessing',
   'Audit Your Instrument Lifecycle', 15, 3,
'<h2>From Inventory to Verified Practice</h2>
<p>The decision tree produced your inventory on paper. This lesson verifies it in the room — because the gap between "documented hierarchy" and "Tuesday afternoon reality" is where cross-infection lives.</p>

<h3>The Instrument Lifecycle Audit</h3>
<p>For each reusable instrument, follow it through one full day and check every transition:</p>
<table>
<thead>
<tr><th>Lifecycle Stage</th><th>What to Verify</th><th>Failure Sign</th></tr>
</thead>
<tbody>
<tr><td>Before use</td><td>Instruments sterile (or disinfected per level); packaging intact; in-date</td><td>Expired sterile stock; damaged wraps on the shelf</td></tr>
<tr><td>During use</td><td>No cross-patient contact; no set-down on shared surfaces</td><td>Instruments parked on couch paper used for the previous patient</td></tr>
<tr><td>Immediately after</td><td>Contaminated instruments go directly to the dirty zone — never left on the clean trolley</td><td>"Waiting" instruments on worktops</td></tr>
<tr><td>Transport to decon</td><td>Closed, puncture-resistant container; dirty instruments never carried open-handed</td><td>Nippers loose in a tray carried past reception</td></tr>
<tr><td>Decontamination</td><td>Validated cycle actually run before next use; log completed</td><td>Backlog of unprocessed instruments "to do later"</td></tr>
<tr><td>Storage</td><td>Processed instruments stored clean/sterile, separated from dirty flow</td><td>Clean and dirty trays side by side</td></tr>
</tbody>
</table>

<h3>The Dirty-to-Clean Flow</h3>
<p>Room and decon-area geography must enforce the hierarchy:</p>
<ol>
<li><strong>Dirty zone:</strong> contaminated instruments arrive here only — closed container, dedicated surface</r></li>
<li><strong>Cleaning:</strong> manual cleaning or washer-disinfector, with sink separation from social handwash</li>
<li><strong>Sterilisation:</strong> autoclave with logged cycles (Module 3)</li>
<li><strong>Inspection and packing:</strong> damaged instruments retired — a pitted nipper is uncleanable and becomes single-use or waste</li>
<li><strong>Clean storage:</strong> dated, sealed, rotated so oldest stock is used first</li>
</ol>

<div class="callout callout-warning">
<h3>The Backlog Test</h3>
<p>The single most revealing audit finding: a pile of used instruments at day''s end that will not all be processed before tomorrow''s clinic. Any instrument not decontaminated before its next patient is a hierarchy failure regardless of intent. The fixes are capacity (more cycles), inventory (fewer instruments in rotation), or level (convert marginal instruments to single-use).</p>
</div>

<h3>Retiring Instruments</h3>
<ul>
<li>Pitted, corroded, or damaged reusable instruments cannot be reliably decontaminated — <strong>retire them</strong>: they exit to the sharps container (they are sharp) or the correct waste stream</li>
<li>Record retirement in your inventory with the reason — the record shows an inspector your hierarchy is managed, not accidental</li>
</ul>

<h3>Your Hierarchy Competence Check</h3>
<ol>
<li>State the four levels and their after-use fates.</li>
<li>Place five instruments from your own room at their correct levels.</li>
<li>Describe your dirty-to-clean flow without pointing.</li>
<li>Name your backlog rule: what happens to an instrument that cannot be processed before its next use.</li>
<li>Explain why the single-use symbol is a legal instruction.</li>
</ol>

<div class="callout callout-info">
<h3>Module 2 Complete</h2>
<p>Every instrument now has a defined level, decontamination requirement, and after-use waste route — audited against the room''s actual flow. Module 3 details the decontamination methods themselves: cleaning, disinfection, and sterilisation.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'infection-control-waste-compliance-podiatry'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

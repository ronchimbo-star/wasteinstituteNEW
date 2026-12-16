/*
# Populate lessons for Beauty Professionals course modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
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
  ('The HTM 07-01 Colour-Coding System: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'The Six Streams: What Each Colour Means and Where It Goes', 20, 1,
'<h2>Colour Is a Language Your Contractor Speaks</h2>
<p>The HTM 07-01 colour-coding system is the UK standard for healthcare waste segregation. For beauty businesses it is how your waste contractor routes every bag and container to the right treatment — and how inspectors check your understanding in thirty seconds. Getting a colour wrong is not a typo: it sends waste to the wrong treatment route, contaminates whole loads, and shows up as a compliance failure.</p>

<h3>The Six Streams for Beauty Practice</h3>
<table>
<thead>
<tr><th>Colour</th><th>Stream</th><th>Beauty Examples</th><th>Treatment Route</th></tr>
</thead>
<tbody>
<tr><td>Orange bag</td><td>Infectious clinical waste</td><td>Fluid/blood-contaminated items where infection is known or suspected</td><td>Alternative treatment or incineration</td></tr>
<tr><td>Yellow bag / container</td><td>Infectious waste with additional (chemical/medicinal) hazard</td><td>Chemically or medicinally contaminated clinical waste (non-cytotoxic)</td><td>Incineration</td></tr>
<tr><td>Tiger bag (yellow/black stripes)</td><td>Offensive/hygiene waste</td><td>Non-infectious fluid-contaminated pads, gloves, waxing strips at 7kg+</td><td>Energy-from-waste or permitted landfill</td></tr>
<tr><td>Purple container</td><td>Cytotoxic/cytostatic waste</td><td>Botox-contaminated syringes, needles, gloves</td><td>Specialist incineration</td></tr>
<tr><td>Blue container</td><td>Medicinal waste (non-cytotoxic)</td><td>Unused or expired medicine vials and products</td><td>Incineration</td></tr>
<tr><td>Black bag</td><td>General municipal waste</td><td>Clean packaging, wrappers, untouched consumables</td><td>Normal municipal routes</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why Orange vs Tiger Matters Twice</h3>
<p>The confusion between orange and tiger bags costs in both directions. Offensive waste in orange bags is incinerated at clinical-waste cost — pure overspend, often the largest avoidable line in a salon''s waste budget. Infectious waste in tiger bags is a compliance failure: it travels a route that cannot treat infection. The pivot is always the infection question from Module 2.</p>
</div>

<h3>Sharps Containers Keep Their Own Colours</h3>
<p>Sharps containers are colour-coded by lid — orange, yellow, purple — following the same contamination logic but always in rigid UN 3291 / BS 7320 containers, never bags. Module 4 covers them in full.</p>

<h3>The Room Test</h3>
<p>An inspector or auditor assesses colour discipline quickly:</p>
<ol>
<li>Is every bag/container in the room the correct colour for its purpose?</li>
<li>Are colours distinct and visible — labels or stickers never obscuring the bag''s colour?</li>
<li>Is anything colour-inconsistent with its contents (the "black bag full of wipes" test)?</li>
<li>Do staff answer "which stream?" without hesitation?</li>
</ol>

<h3>Practical Exercise</h3>
<p>Photograph every waste container in your salon. Against each photo, name the stream, the treatment route, and one example item that belongs there. Any container you cannot confidently complete is either wrongly used or wrongly understood — both are this week''s fixes.</p>'),

  ('The HTM 07-01 Colour-Coding System: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'Decision Rules for the Difficult Colours', 15, 2,
'<h2>Where Salons Actually Get Stuck</h2>
<p>Most colour mistakes cluster around four decisions: orange vs tiger, general vs tiger under 7kg, yellow vs purple for injectables, and blue for medicines. This lesson gives each a decision rule and a worked example.</p>

<h3>Rule 1: Orange vs Tiger — The Infection Question</h3>
<p><strong>Known or suspected infection → orange. No known infection → tiger (at quantity) or general (below).</strong> Blood alone does not make a bag orange — the infection status of the source does. A bloodied pad from a routine, healthy-client treatment is offensive waste; from a client with a known or suspected infection, it is clinical.</p>

<h3>Rule 2: The 7kg Threshold — Tiger vs Black</h3>
<p>Offensive waste generated at <strong>7kg or more per bag per collection period</strong> goes in tiger bags. Below the threshold, most councils allow it in general waste. Practical application:</p>
<ul>
<li>Estimate your weekly fluid-contaminated, non-infectious soft waste honestly: a busy waxing/facial salon with multiple therapists frequently crosses 7kg; a solo therapist rarely does</li>
<li><strong>Document your conclusion</strong> — "we generate under 7kg per collection; fluid-contaminated non-infectious items go to general waste" — and post it on your classification poster</li>
<li>Re-check after any business growth: adding a therapist or a waxing room can flip you over the threshold</li>
<li>If unsure, tiger bags are the protective default — never cheaper to be wrong</li>
</ul>

<div class="callout callout-warning">
<h3>The Threshold Is Per Collection Period</h3>
<p>The 7kg rule applies per bag per collection interval, not per day or per client. Three light days followed by one heavy one still counts if the bag crosses 7kg before collection. Weigh a full bag once — most salons are surprised by either direction.</p>
</div>

<h3>Rule 3: Yellow vs Purple — The Cytotoxic Question</h3>
<p>For salons offering injectables:</p>
<ul>
<li><strong>Purple</strong> is reserved for cytotoxic/cytostatic contamination — in practice, botulinum toxin: needles, syringes, vial residues, contaminated gloves</li>
<li><strong>Yellow</strong> covers medicinally contaminated infectious waste that is <em>not</em> cytotoxic — dermal filler syringes and needles, saline-contacted devices for non-toxin treatments</li>
<li>One Botox needle in a yellow bin contaminates the entire yellow stream — the yellow load can then be treated as cytotoxic-contaminated, with cost and compliance consequences</li>
</ul>
<p>If you offer both fillers and toxin, you need both streams, clearly separated, side by side but distinct.</p>

<h3>Rule 4: Blue for Medicines</h3>
<p>Unused or expired non-cytotoxic medicines go in the blue stream — an expired filler syringe, an unopened vial past its date. Note the contrast: an <em>unopened expired</em> filler is blue/yellow medicinal; a <em>used</em> filler syringe is yellow; a <em>used toxin</em> needle is purple. Module 8 drills these distinctions fully.</p>

<h3>Worked Examples</h3>
<table>
<thead>
<tr><th>Item</th><th>Answer</th><th>Rule</th></tr>
</thead>
<tbody>
<tr><td>Bloodied wipe, client with active cold sore treated for waxing</td><td>Orange</td><td>Suspected infection (active lesion)</td></tr>
<tr><td>Bloodied wipe, healthy client</td><td>Tiger or general</td><td>Offensive by 7kg decision</td></tr>
<tr><td>Full pair of gloves from injectable prep, toxin present</td><td>Purple</td><td>Cytotoxic contact</td></tr>
<tr><td>Used filler syringe</td><td>Yellow</td><td>Medicinal, non-cytotoxic</td></tr>
<tr><td>Expired unopened filler</td><td>Blue/yellow medicinal</td><td>Waste medicine</td></tr>
<tr><td>Clean needle wrapper</td><td>Black</td><td>No contamination</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Take your salon''s last week of waste mentally through the four rules. Identify any item that went to the wrong colour, calculate what it would have cost or risked, and add the rule that was missed to your classification poster.</p>'),

  ('The HTM 07-01 Colour-Coding System: Orange, Yellow, Tiger, Purple, Blue, and Black',
   'Your Colour-Code Chart and Stream Setup', 15, 3,
'<h2>From Chart to Room</h2>
<p>This lesson builds the printed quick-reference chart and the physical stream setup it describes. The chart only works if the room matches it — every stream you document must have a container in position, or the chart becomes fiction.</p>

<h3>Building Your Chart</h3>
<p>One page per wall, five rows, big print:</p>
<table>
<thead>
<tr><th>Colour</th><th>Use It For</th><th>Never Put In</th><th>Our Salon''s Examples</th></tr>
</thead>
<tbody>
<tr><td>Orange</td><td>Fluid-contaminated items, infection known/suspected</td><td>Clean packaging; non-contaminated items</td><td>[fill from your menu]</td></tr>
<tr><td>Yellow</td><td>Medicinally contaminated waste (non-cytotoxic)</td><td>Toxin items (purple); clean waste</td><td>[fill]</td></tr>
<tr><td>Tiger</td><td>Offensive waste at our documented quantity</td><td>Known/suspected infection items (orange)</td><td>[fill]</td></tr>
<tr><td>Purple</td><td>Cytotoxic contamination (toxin)</td><td>Anything non-toxin</td><td>[fill]</td></tr>
<tr><td>Blue</td><td>Waste medicines (non-cytotoxic)</td><td>Sharps (containers, not bags)</td><td>[fill]</td></tr>
<tr><td>Black</td><td>Everything uncontaminated</td><td>Anything with fluid, blood, medicine, or chemicals</td><td>[fill]</td></tr>
</tbody>
</table>
<p>The fourth column is the one that makes the chart yours — generic charts get skimmed, personalised charts get used.</p>

<h3>The Physical Setup Checklist</h3>
<ul>
<li>Every documented stream has a container in position — no "we use the orange bag for that" improvisations</li>
<li>Containers sit side by side where choices happen (e.g. purple and yellow at the injectable station), but visually distinct</li>
<li>Bag colours never obscured: labels on the bin, not over the bag''s body</li>
<li>Sharps containers at point of use with correct lid colours</li>
<li>Chart displayed at every waste point — reception and staff room copies for the questions that arise away from the bin</li>
</ul>

<div class="callout callout-info">
<h3>Small Salons: You May Not Need Every Stream</h3>
<p>A salon offering no injectables needs neither purple nor blue. A solo therapist under the 7kg threshold may run just black and one clinical option. The principle is: <strong>every stream you generate has a correct container; streams you do not generate have no confusing empty containers</strong>. Right-size to your actual menu.</p>
</div>

<h3>Stream Setup by Business Type</h3>
<table>
<thead>
<tr><th>Business</th><th>Typical Streams</th></tr>
</thead>
<tbody>
<tr><td>Hair/beauty, no skin-breaking treatments</td><td>Black; tiger if 7kg+; small clinical if fluids occur</td></tr>
<tr><td>Advanced facials, needling, blood contact</td><td>Black; tiger (documented threshold); orange; sharps (orange lid)</td></tr>
<tr><td>Injectables (fillers, no toxin)</td><td>Above + yellow sharps and yellow-bag logic; blue for waste medicines</td></tr>
<tr><td>Injectables including toxin</td><td>Above + purple sharps and purple-bag logic</td></tr>
</tbody>
</table>

<h3>Drill: The Colour Call</h3>
<p>Monthly, two minutes: call out five items, team calls the colour. Rotate who leads. Any hesitation or wrong answer sends the item back through Module 2''s decision sequence — and updates the poster''s fourth column with the real example.</p>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>The six streams are now mapped to your actual menu, with a chart on the wall and a container for every colour you generate. Module 4 goes deep on the stream with the highest stakes: sharps containers — selection, positioning, and fill-line discipline.</p>
</div>'),

  ('Sharps Containers for Beauty Salons: Selection, Positioning, and Fill-Line Management',
   'Standards, Lid Colours, and Choosing Your Containers', 20, 1,
'<h2>Sharps Are the Highest-Stakes Stream</h2>
<p>If your salon offers injectables, microblading, microneedling, or any needle or blade treatment, you produce sharps — and sharps carry the highest bloodborne virus transmission risk in the building: hepatitis B, hepatitis C, HIV. The regulations around containers are specific, mandatory, and checked at inspection because the failure mode is an injury.</p>

<h3>The Standards Every Container Must Meet</h3>
<table>
<thead>
<tr><th>Standard</th><th>What It Guarantees</th></tr>
</thead>
<tbody>
<tr><td>BS 7320</td><td>The British standard for sharps containers: puncture resistance, stability, leak-proofing, safe aperture, temporary closure</td></tr>
<tr><td>UN 3291</td><td>Certified packaging standard for clinical waste transport — the container survives handling downstream</td></tr>
<tr><td>Kitemark</td><td>Independent certification marks; some councils (e.g. Greenwich) specify BS 7320 compliance with kitemark explicitly</td></tr>
<tr><td>Byelaw wording</td><td>Needles and sharps placed after use in separate, covered, leak-proof containers — never bags</td></tr>
</tbody>
</table>

<h3>Lid Colours — Decided by Contact</h3>
<p>The lid is chosen by what the sharp has contacted, not by the room it came from:</p>
<ul>
<li><strong>Orange lid:</strong> infectious sharps with no medicine contact — microblading blades, microneedling cartridges used with no medicinal product, phlebotomy-type needles with no additive contact</li>
<li><strong>Yellow lid:</strong> infectious sharps contaminated with medicines (non-cytotoxic) — dermal filler needles and syringes</li>
<li><strong>Purple lid:</strong> cytotoxic/cytostatic contamination — all Botox needles, syringes, and draw-up devices</li>
</ul>

<div class="callout callout-info">
<h3>The Salons Needing Both</h3>
<p>Salons offering the full injectable menu typically need <strong>both yellow and purple</strong> containers at the injectable station — filler sharps and toxin sharps separate. One toxin needle in yellow contaminates the yellow stream; one filler needle in purple unnecessarily inflates specialist incineration. Side by side, clearly distinct, always.</p>
</div>

<h3>Sizing and Selection</h3>
<ul>
<li><strong>Volume drives size:</strong> match container size to actual weekly sharps volume. A container that reaches its fill line monthly in a low-volume room is fine; one that sits half-full for months invites confusion about when to change it</li>
<li><strong>Small rooms:</strong> 1–2 litre containers fit vanities and compact trolleys; larger 3–5 litre units suit dedicated treatment rooms</li>
<li><strong>Temporary closure</strong> must engage between uses — check the mechanism works when you buy; a stiff or broken closure fails the whole container</li>
<li><strong>Buy certified stock only:</strong> uncertified "sharps-style" boxes are an inspection finding waiting to happen; your carrier can supply compliant containers</li>
</ul>

<h3>Practical Exercise</h3>
<p>List every sharp your salon generates (treatment by treatment). Against each, write the lid colour by contact. Then check your current containers: right colour, right standard, right size, working closure. The mismatches are your purchase list.</p>'),

  ('Sharps Containers for Beauty Salons: Selection, Positioning, and Fill-Line Management',
   'Positioning and Point-of-Use Discipline', 15, 2,
'<h2>Position Is a Safety Decision</h2>
<p>A certified container in the wrong position produces the same injuries as no container. Positioning has three rules that admit no exceptions in a salon.</p>

<h3>Rule 1: Point of Use</h3>
<p>The container sits within arm''s reach of where the sharp is used — beside the treatment couch for injectables, at the workstation for microblading. The needle goes from the client''s skin into the container in one motion. Every intermediate step (set-down, walking, recapping) is an injury opportunity.</p>

<h3>Rule 2: Stable and Secure</h3>
<ul>
<li>Wall bracket or fixed surface — never a loose box on a trolley the client can bump</li>
<li>Never on the floor</li>
<li>Never in reach of waiting clients or children — treatment rooms are client spaces for part of the day, and the container must be inaccessible outside procedures</li>
<li>Aperture closed (temporary closure engaged) between uses and between clients</li>
</ul>

<h3>Rule 3: Right Container, Right Place</h3>
<table>
<thead>
<tr><th>Setting</th><th>Position</th></tr>
</thead>
<tbody>
<tr><td>Injectable couch</td><td>Wall bracket beside the couch, purple and yellow side by side if both streams used</td></tr>
<tr><td>Brow/lash room (blades)</td><td>Bracket or fixed shelf at the workstation, orange lid</td></tr>
<tr><td>Home salon</td><td>Identical rules; container in the treatment area during procedures, moved to locked storage when not in use</td></tr>
<tr><td>Mobile therapist</td><td>Portable certified container, lockable for transport, never left at a client''s home</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Consultation-Hours Trap</h3>
<p>A treatment room used for consultations with an open, reachable sharps container is an exposure risk — and a finding. Outside procedures: engage the temporary closure, turn the aperture away from client access, or remove the container to secure storage. The container''s accessibility must match the room''s use.</p>
</div>

<h3>The Handling Rules That Position Supports</h3>
<ol>
<li>Dispose immediately at point of use</li>
<li>Never recap — there is no recapping reason in beauty practice</li>
<li>Never pass sharps hand to hand</li>
<li>Never disassemble needles from syringes by hand — whole unit into the container</li>
<li>Never bend or break needles</li>
<li>Never retrieve anything from a container</li>
<li>Never set a sharp down "for a second"</li>
</ol>

<h3>Worked Scenario</h3>
<p><strong>A dropped microblading blade mid-treatment:</strong> let it fall. Do not catch it. Pick up carefully gripping the non-sharp end (or with tongs) and place it in the sharps container. A dropped sharp is still a sharp — it never goes in any bag, and the floor contact area is disinfected if fluid is present.</p>

<h3>Practical Exercise</h3>
<p>Sit in your treatment position and reach for the sharps container without standing. If you cannot touch it, reposition today — brackets cost little and eliminate the set-down habit permanently.</p>'),

  ('Sharps Containers for Beauty Salons: Selection, Positioning, and Fill-Line Management',
   'Fill Lines, Change-Out, and the Sharps Audit', 15, 3,
'<h2>The Container''s Four Milestones</h2>
<p>Assembly, fill monitoring, change-out, storage. Each has a rule; each rule has a named owner.</p>

<h3>Fill-Line Management</h3>
<ul>
<li>The fill line marks the maximum — typically around three-quarters full. Change at the line, never "when it won''t close"</li>
<li>Bags and bins generally only fill to three-quarters; sharps containers obey their printed line — overfilling is the classic cause of aperture injuries</li>
<li>Never press contents down; never retrieve anything</li>
<li>Assign the check to the open/close of every shift — a glance takes seconds</li>
</ul>

<h3>Change-Out Procedure</h3>
<ol>
<li>Engage the permanent closure — sealed for good</li>
<li>Check and complete the label: point of origin (salon name and address), assembly date, sealing date, waste description</li>
<li>Carry upright by the handle — never cradled against the body</li>
<li>Store in the secure area, above floor level, out of public reach</li>
<li>Replace immediately with an assembled, labelled container — an empty bracket invites set-downs</li>
</ol>

<div class="callout callout-warning">
<h3>Damaged or Overfilled Containers</h3>
<p>Never transfer sharps to another container. A damaged container goes inside a larger rigid container if possible, is sealed and clearly labelled, and your waste contractor is contacted for advice. An overfilled container is closed if closable, otherwise treated as damaged — and the fill-line check that missed it goes back into your audit.</p>
</div>

<h3>The Monthly Sharps Audit</h3>
<table>
<thead>
<tr><th>Check</th><th>Pass</th></tr>
</thead>
<tbody>
<tr><td>Certification</td><td>BS 7320 / UN 3291 / kitemark visible on every container</td></tr>
<tr><td>Lid colours</td><td>Match the sharps actually deposited (yellow vs purple discipline at injectables)</td></tr>
<tr><td>Labels</td><td>Point of origin and dates present, legible</td></tr>
<tr><td>Position</td><td>Point of use, stable, out of client reach, closures engaged</td></tr>
<tr><td>Fill levels</td><td>No container above the line</td></tr>
<tr><td>Storage</td><td>Sealed containers stored securely, above floor level</td></tr>
<tr><td>Documentation</td><td>Collection notes retained and retrievable</td></tr>
</tbody>
</table>

<h3>Sharps Injury: The Protocol You Know in Advance</h3>
<ol>
<li>Encourage gentle bleeding under running water — do not scrub</li>
<li>Wash with soap and running water; never suck the wound</li>
<li>Dry and cover with a waterproof dressing</li>
<li>Seek urgent medical advice — time-sensitive preventive treatment may exist</li>
<li>Report, document in the accident book, and follow your employer''s exposure procedure</li>
</ol>
<p>RIDDOR reporting applies in specific circumstances (e.g. injury from a needle known to be contaminated with a bloodborne virus); assess against current HSE guidance. Document every injury regardless.</p>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>Your containers are certified, positioned, labelled, and audited on a rhythm. Module 5 tackles the item you dispose of most often — gloves and PPE — and ends the three-bin confusion for good.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-beauty-professionals'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

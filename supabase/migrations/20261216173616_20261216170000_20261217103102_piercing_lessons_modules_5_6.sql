/*
# Populate lessons for Piercing Aftercare course modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
   the "Cleaning & Disinfection Protocols for Piercing Aftercare" course, matching
   the established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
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
  ('Contaminated Consumables: Gloves, Wipes, Cotton Buds, and Aftercare Waste',
   'What Counts as Contaminated: The Aftercare Waste Stream', 20, 1,
'<h2>The Highest-Volume Stream You Manage</h2>
<p>Sharps get the attention; consumables get the volume. Every piercing procedure discards gloves, wipes, cotton buds, gauze, and paper products — most of them contaminated with blood or bodily fluid. Because they are "soft" waste, they feel lower-risk than needles. They are not risk-free: they carry the same bloodborne pathogens, and because they are handled more often, they contaminate hands and surfaces more often.</p>
<p>The byelaw position for piercing is stricter than the general hygiene-waste rule used elsewhere: <strong>all waste materials arising from treatment must be handled and disposed of as clinical waste.</strong> That sentence defines the default for this module.</p>

<h3>The Consumables Inventory</h3>
<table>
<thead>
<tr><th>Item</th><th>During a Procedure</th><th>Clean Task (No Client Contact)</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Gloves (procedure pair)</td><td>Contact the site, blood, jewellery</td><td>—</td><td>Clinical waste</td></tr>
<tr><td>Gloves (utility pair)</td><td>—</td><td>Phone, packaging, cupboards</td><td>General waste</td></tr>
<tr><td>Wipes for the piercing site or aftercare</td><td>Contact the wound</td><td>—</td><td>Clinical waste</td></tr>
<tr><td>Wipes for pre-procedure surface cleaning</td><td>—</td><td>Couch before client arrives</td><td>General waste (if no soil)</td></tr>
<tr><td>Cotton buds for aftercare application</td><td>Contact the site</td><td>—</td><td>Clinical waste</td></tr>
<tr><td>Gauze / paper towels absorbing blood</td><td>Contact blood</td><td>—</td><td>Clinical waste</td></tr>
<tr><td>Paper couch sheet</td><td>Client contact throughout</td><td>—</td><td>Clinical waste</td></tr>
<tr><td>Apron worn during procedure</td><td>May catch spatter</td><td>—</td><td>Clinical waste</td></tr>
<tr><td>Needle packaging, opened cleanly</td><td>—</td><td>—</td><td>General waste</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why the Byelaw Is Stricter for Piercing</h3>
<p>In other sectors, "waste from clients with no known infection" can go to offensive or even general streams under the 7kg rule. Piercing byelaws collapse that decision: waste arising from treatment is clinical waste, full stop. The reasoning is that piercing creates fresh wounds with predictable blood exposure. For your studio, this removes ambiguity — and it means the general waste bin in a treatment room should contain almost nothing.</p>
</div>

<h3>Contamination by Association</h3>
<p>An item does not need to touch the wound to become clinical waste. Touching a bloodied item is enough:</p>
<ul>
<li>A clean wipe that has wiped up blood — clinical</li>
<li>A glove that gripped a used needle packaging during disposal — clinical</li>
<li>Packaging that a bloodied glove was pressed against — clinical</li>
<li>The outside of the clinical waste bag itself if soiled — double-bag it (Lesson 3)</li>
</ul>
<p>The working question is not "did it touch the wound?" but "could it transfer blood or fluid to someone?" If yes, it is clinical.</p>

<h3>Where Studios Get This Wrong</h3>
<ul>
<li>One shared glove box used for both procedure and utility gloves — no way to tell which stream a discarded pair belongs to</li>
<li>General waste bin placed closer than the clinical bin during procedures — proximity beats compliance under time pressure</li>
<li>Aftercare wipes left on the couch and binned with the paper sheet — fine if into clinical waste; wrong if a general bin is nearer the exit</li>
<li>Stock unpacking done in the treatment room, filling the general bin with clean packaging next to contaminated waste — cross-stream errors follow</li>
</ul>

<h3>Practical Exercise</h3>
<p>Count the consumables discarded across one working day: how many procedure gloves, utility gloves, wipes, cotton buds, gauze. Then check where each actually went. Most studios discover a persistent low-level leak of contaminated items into general waste — and that discovery is the point of the exercise.</p>'),

  ('Contaminated Consumables: Gloves, Wipes, Cotton Buds, and Aftercare Waste',
   'Workstation Setup for the Consumables Stream', 15, 2,
'<h2>Make the Right Bin the Easy Bin</h2>
<p>Consumable waste is generated in bursts — a wipe every few seconds, gloves snapped off at the end, cotton buds one after another. Under time pressure, people use whichever container is closest. The entire discipline of waste station setup (Module 7 expands this) is to make the closest container the correct one.</p>

<h3>The Minimum Workstation Arrangement</h3>
<table>
<thead>
<tr><th>Container</th><th>Position</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste bag in a foot-operated pedal bin</td><td>Within arm''s reach of the couch, on the practitioner''s working side</td><td>No hand contact with the bin; no standing or walking to dispose</td></tr>
<tr><td>Sharps container</td><td>Fixed at point of use, stable surface or wall bracket</td><td>Immediate needle disposal — Module 6 detail</td></tr>
<tr><td>General waste bin</td><td>Out of the immediate procedure zone — across the room</td><td>Its distance is deliberate: clean packaging only, no confusion mid-procedure</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Pedal Bin Is a Byelaw-Grade Habit</h3>
<p>Foot-operated bins exist because gloved procedure hands must never touch bin lids or rims. An open-topped or hand-lid bin in the procedure zone guarantees rim contact, and rim contact transfers blood to the next clean thing you touch. If your clinical waste is currently in a swing-lid or open bin, that is your first equipment change.</p>
</div>

<h3>Bag Management Rules</h3>
<ul>
<li><strong>Fill to three-quarters, never more.</strong> Overfilled bags split when lifted; a split clinical waste bag on the floor is a spillage event plus an inspection finding.</li>
<li><strong>Seal securely</strong> at three-quarters — a tied swan-neck closure or the bag''s closure method, not a knot made of contaminated corners.</li>
<li><strong>Point-of-origin label</strong> on every bag before it leaves the room: your studio name and address. This is a byelaw and transfer-documentation requirement.</li>
<li><strong>One bag per bin at a time.</strong> Loose spare bags stored under the working bag collect splashes and dust.</li>
</ul>

<h3>Glove Discipline in Practice</h3>
<p>Most consumable misclassification traces back to gloves. Three habits fix it:</p>
<ol>
<li><strong>Two visibly different gloves</strong> for procedure and utility tasks (different colours or brands) so a discarded pair can be instantly classified.</li>
<li><strong>Never re-glove over the same task:</strong> if you must leave the procedure mid-way (checking stock, opening a door), remove procedure gloves, wash hands, use utility gloves for the errand, then wash and re-glove fresh.</li>
<li><strong>Snap-off removal:</strong> peel the first glove inside-out gripping only its cuff, then slide the bare finger under the second glove''s cuff and peel. Both come off with the contaminated side inward, dropped straight into the clinical bag.</li>
</ol>

<h3>Aftercare Products and the Retail Counter</h3>
<p>Aftercare extends past the procedure: cleaning solutions, sprays, and saline sold or applied in the studio. Rules to keep the retail side compliant:</p>
<ul>
<li>Aftercare demonstration products applied to a client use single-use applicators — the applicator is clinical waste immediately after</li>
<li>Shared spray bottles must never touch skin; spray onto a wipe, not the piercing</li>
<li>Expired aftercare stock is general waste (sealed, uncontaminated) — but check the product''s SDS for any chemical-disposal caveat</li>
<li>Returned or exchanged opened aftercare products are not restocked and not reused</li>
</ul>

<h3>Practical Exercise</h3>
<p>Stand at your couch. Reach without standing: can you touch the clinical waste bin? Can you dispose of a wipe mid-procedure without leaving your seated position? If either answer is no, rearrange the workstation today — this lesson''s table is the specification.</p>'),

  ('Contaminated Consumables: Gloves, Wipes, Cotton Buds, and Aftercare Waste',
   'The Ten-Item Sort and Double-Bagging Drill', 15, 3,
'<h2>Drills Over Reminders</h2>
<p>Signs on walls do not sort waste; habits do. This lesson converts Modules 1–5 into two drills you can run with any team member, plus the damaged-bag protocol that protects you when the system fails.</p>

<h3>Drill 1: The Ten-Item Sort</h3>
<p>Name (or physically hold up) each item; the team member calls the destination immediately:</p>
<table>
<thead>
<tr><th>Item</th><th>Correct Destination</th></tr>
</thead>
<tbody>
<tr><td>Procedure gloves, removed at end of piercing</td><td>Clinical waste</td></tr>
<tr><td>Gloves worn to unpack sterile stock</td><td>General waste</td></tr>
<tr><td>Cotton bud used to apply aftercare</td><td>Clinical waste</td></tr>
<tr><td>Wipe used on the couch before the client arrived (no soil)</td><td>General waste</td></tr>
<tr><td>Wipe used to dab blood from the site</td><td>Clinical waste</td></tr>
<tr><td>Needle packaging opened cleanly at setup</td><td>General waste</td></tr>
<tr><td>Paper couch sheet after a client</td><td>Clinical waste</td></tr>
<tr><td>Gauze that absorbed blood</td><td>Clinical waste</td></tr>
<tr><td>Apron worn during the procedure</td><td>Clinical waste</td></tr>
<tr><td>Expired sealed aftercare spray bottle</td><td>General waste (check SDS for caveats)</td></tr>
</tbody>
</table>

<h3>Drill 2: The Snap-Off and Drop</h3>
<p>Demonstrate and observe, one practitioner at a time:</p>
<ol>
<li>Wipe a test surface wearing procedure gloves (simulate a contaminated glove)</li>
<li>Snap off both gloves correctly — contaminated surfaces inward, no skin contact</li>
<li>Drop them into the clinical bag without touching the bin</li>
<li>Wash hands immediately — observed, not assumed</li>
</ol>
<p>Watch for the two failure points: the glove-on-glove touch that transfers contamination to the wrist, and the walk to a distant bin with gloves balling in hand.</p>

<div class="callout callout-warning">
<h3>When a Bag Splits or Leaks</h3>
<p>Do not attempt to decant the contents into another bag. Double-bag instead: place the damaged bag inside a second intact bag, seal it securely, apply the point-of-origin label, and dispose of it through your licensed waste contractor. If the outside of any bag is visibly contaminated, the same rule applies — it goes inside a clean outer bag before it moves. Document the incident and review what caused it: overfilling, sharp protrusion, or a poor seal.</p>
</div>

<h3>Bag Discipline Checklist</h3>
<ul>
<li>Bins never more than three-quarters full at any point in the day</li>
<li>Every sealed bag carries the point-of-origin label before leaving the room</li>
<li>Bags moved to storage by the handles only, never cradled against the body</li>
<li>Damaged or soiled bags double-bagged, not decanted</li>
<li>Clinical and general bags never stored in the same loose pile</li>
</ul>

<h3>End-of-Day Consumables Routine</h3>
<ol>
<li>Seal any bag at three-quarters full and label it</li>
<li>Replace the bin liner in every pedal bin</li>
<li>Restock gloves, wipes, gauze, and cotton buds from sealed stock</li>
<li>Wipe bin exteriors with disinfectant if splashed</li>
<li>Move sealed bags to the secure storage area (Module 8)</li>
</ol>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You can now classify every consumable your studio produces, position the correct containers so compliance is the easy option, and recover cleanly from a bag failure. Module 6 addresses the stream that carries the highest injury risk: needles and sharps.</p>
</div>'),

  ('Sharps and Needles: The Highest-Risk Waste Stream in Piercing',
   'Why Piercing Sharps Are Different: Standards and Containers', 20, 1,
'<h2>The Injury That Outlasts the Day</h2>
<p>A needlestick from a used piercing needle can transmit hepatitis B, hepatitis C, or HIV. Unlike most of the risks you manage, this one has a latency measured in years — which makes it easy to underestimate on a busy Friday. The entire regulatory apparatus around sharps exists because individual habits fail exactly when work gets busy, and the container system is the engineered backup that does not depend on willpower.</p>

<h3>The Standards Your Containers Must Meet</h3>
<table>
<thead>
<tr><th>Requirement</th><th>Meaning</th></tr>
</thead>
<tbody>
<tr><td>UN 3291</td><td>The packaging standard for clinical waste including sharps — certified transport-safe containers</td></tr>
<tr><td>BS 7320 / kitemark</td><td>The British standard for sharps containers: puncture-resistant, leak-proof, stable, with a safe aperture and temporary closure</td></tr>
<tr><td>Byelaw wording</td><td>Needles must be placed after use in separate, covered, leak-proof boxes designed for the purpose</td></tr>
<tr><td>Position</td><td>Containers kept out of reach of clients and the public at all times</td></tr>
</tbody>
</table>

<h3>Which Lid Colour?</h3>
<p>Sharps containers are colour-coded by what the sharp has contacted:</p>
<ul>
<li><strong>Orange lid:</strong> sharps not contaminated with medicines or pharmaceutical products. This is the standard for piercing needles — the needle contacted skin and blood, but no medicine.</li>
<li><strong>Yellow lid:</strong> sharps contaminated with medicines (non-cytotoxic) — relevant if you administer any pharmaceutical product, for example some anaesthetic gels or sprays applied with contaminated devices, or pharmaceutical aftercare on instruments.</li>
<li><strong>Purple lid:</strong> cytotoxic/cytostatic contamination — not typical in piercing practice, but relevant if your menu overlaps with aesthetic injectables.</li>
</ul>
<p>If a sharp has contacted anything medicinal or chemical, it does not belong in the orange stream. When unsure, default to yellow rather than orange — over-classifying is recoverable; under-classifying contaminates the stream — and confirm with your waste contractor.</p>

<div class="callout callout-info">
<h3>Blood Alone Is Not Medicine</h3>
<p>The question for lid colour is pharmaceutical contact, not blood. A bloodied piercing needle with no medicine exposure is orange-stream. This is the single most confused point in sharps sorting across body-art studios — teach it explicitly to every apprentice.</p>
</div>

<h3>Assembly and Positioning</h3>
<ul>
<li>Assemble per the manufacturer''s instructions; the temporary closure must engage before first use</li>
<li>Label the container at assembly: studio name (point of origin) and date of assembly</li>
<li>Position at the point of use — wall bracket or stable surface within arm''s reach of the couch</li>
<li>Never on the floor; never on a movable surface the client can bump; never in reach of waiting clients</li>
<li>Engage the temporary closure between procedures so the aperture is not permanently open</li>
</ul>

<h3>What Goes In — and What Never Does</h3>
<ul>
<li><strong>In:</strong> used piercing needles, used cannulas, broken jewellery fragments with sharp edges, exposed blades, any sharp contaminated or not</li>
<li><strong>Never in:</strong> general waste, clinical waste bags ("never place sharps containers in waste bags" also means never burying sharps in bags),unused-but-dropped sharps (they still go in), soft waste of any kind</li>
</ul>

<h3>Practical Exercise</h3>
<p>Check every sharps container in your studio right now against this list: UN 3291/BS 7320 certified, correctly assembled, labelled with point of origin and assembly date, positioned at point of use, temporary closure functional, and not past three-quarters full. Photograph any that fail — that is your Module 6 fix list.</p>'),

  ('Sharps and Needles: The Highest-Risk Waste Stream in Piercing',
   'Point-of-Use Disposal: The Seven Handling Rules', 15, 2,
'<h2>The Rules Do Not Bend Under Pressure</h2>
<p>Every sharps injury investigation finds the same pattern: a rule that was normally followed, dropped on one busy day. The seven rules below are written to survive busy days because none of them requires judgement — only habit.</p>

<ol>
<li><strong>Dispose immediately at the point of use.</strong> Needle out of the client, into the container. No set-down on the trolley "while I finish up". The needle is finished the moment the piercing is placed.</li>
<li><strong>Never recap, re-sheath, or bend.</strong> Recapping is the single highest-risk action in sharps handling — the vast majority of self-injury needlesticks happen during recapping. There is no recapping reason in piercing practice.</li>
<li><strong>Never pass sharps hand to hand.</strong> If transferring a tool, set it down on a neutral surface for the other person to pick up.</li>
<li><strong>Do not disassemble.</strong> Needle and hub go into the container as one unit. Taking a needle off a hub by hand is a self-injury with extra steps.</li>
<li><strong>Close the aperture between uses.</strong> The temporary closure is not decoration — it is what protects you when a container is knocked over or a client reaches.</li>
<li><strong>Do not bend or break needles before disposal.</strong> Manipulation doubles the handling and the risk for zero benefit.</li>
<li><strong>Do not leave full containers for others.</strong> The person who fills a container past three-quarters or to the fill line seals, labels, and stages it — same person, same shift.</li>
</ol>

<div class="callout callout-danger">
<h3>The Trolley Set-Down</h3>
<p>Ask any experienced piercer about needlesticks in their career and most involve a needle set down "for a second" — on a trolley, a couch edge, a cloth — then forgotten or brushed against. The container within arm''s reach exists precisely so the set-down never happens. If your container is not reachable from your working position, you have not yet finished setting up your station.</p>
</div>

<h3>Worked Scenarios</h3>

<h4>Two piercings for one client, needle between sites</h4>
<p>Dispose of the first needle completely before starting the second site. Fresh sterile needle for each piercing — reusing a needle between sites is an infection route, not a cost saving.</p>

<h4>The needle drops on the floor mid-procedure</h4>
<p>Do not catch it. Let it fall. Pick it up with tongs or by hand only with extreme care gripping the hub, and place it in the sharps container. It is still a sharp — a dropped needle never goes in any bag. Disinfect the floor contact area if blood is present.</p>

<h4>A client''s child reaches toward the couch</h4>
<p>This is why the temporary closure exists and why containers sit out of client reach. Containers face away from client access; apertures closed between uses; the couch zone is the practitioner''s zone.</p>

<h4>You notice a needle in the wrong bin during a reset</h4>
<p>Never reach into a waste bag. Wear gloves, open the bag carefully, and retrieve the sharp with tongs into the sharps container — or if the bag is contaminated and disordered, seal and dispose of the whole bag intact through the correct stream and record the near-miss. Reaching bare-handed into clinical waste is the injury nobody reports until it happens.</p>

<h3>Your Personal Rule Check</h3>
<p>Which of the seven rules have you bent in the last month — even once? Be honest in writing. The rules you bend in private are the ones that fail in public, and the point of this exercise is to convert each bend back into habit before it becomes an injury report.</p>'),

  ('Sharps and Needles: The Highest-Risk Waste Stream in Piercing',
   'Fill Lines, Damaged Containers, and the Sharps Audit', 15, 3,
'<h2>The Lifecycle Ends Correctly</h2>
<p>A sharps container''s life has four milestones: assembly, fill-line monitoring, sealing and labelling at change-out, and secure storage for collection. Each milestone has a rule that keeps the container safe to touch — for you, your colleague, and the waste operative downstream.</p>

<h3>Fill-Line Management</h3>
<ul>
<li>The fill line — typically around three-quarters of capacity — is the absolute maximum. Change containers when the level reaches it, not when the container is "nearly impossible to close".</li>
<li>Never push contents down to make room. Never retrieve anything from a container, ever.</li>
<li>Assign the check to the opening and closing practitioner each shift — a five-second glance is a permanent habit.</li>
<li>Size containers to actual volume: a container that reaches its fill line in a month of low volume suggests you can downsize; one that overflows weekly means you need a bigger one or a more frequent collection.</li>
</ul>

<h3>Change-Out Procedure</h3>
<ol>
<li>Engage the permanent closure — the lock that will not reopen</li>
<li>Check the label: point of origin (studio name and address) and assembly date present and legible; add the sealing date</li>
<li>Carry the container upright, by the handle, never cradled against the body</li>
<li>Place it in your secure storage area, above floor level, out of public and client reach</li>
<li>Assemble and label the replacement immediately — a container-less station is a set-down waiting to happen</li>
</ol>

<div class="callout callout-warning">
<h3>When a Container Is Damaged</h3>
<p>Do not attempt to transfer sharps to another container — that transfers the risk, not the waste. If a container is damaged or leaking: place the whole container inside a larger rigid container if possible, lock or seal it, label it clearly, and contact your waste contractor for advice. Never place a damaged sharps container inside a waste bag.</p>
</div>

<h3>The Monthly Sharps Audit</h3>
<table>
<thead>
<tr><th>Check</th><th>Pass Standard</th></tr>
</thead>
<tbody>
<tr><td>Certification</td><td>UN 3291 / BS 7320 (kitemark) visible on every container</td></tr>
<tr><td>Assembly and labels</td><td>Assembled correctly; point of origin and dates legible</td></tr>
<tr><td>Position</td><td>Point of use, stable, out of client reach, temporary closure engaged</td></tr>
<tr><td>Fill level</td><td>No container above the fill line or three-quarters</td></tr>
<tr><td>Stream correctness</td><td>Lid colour matches the sharps actually deposited (orange for non-medicinal)</td></tr>
<tr><td>Storage</td><td>Sealed containers stored above floor level, secure, vermin-proof</td></tr>
<tr><td>Collection</td><td>Licensed carrier scheduled; consignment/transfer notes retained</td></tr>
</tbody>
</table>

<h3>Needlestick: Know It Before You Need It</h3>
<p>If a sharps injury occurs — to you or a colleague:</p>
<ol>
<li><strong>Encourage bleeding gently</strong> under running water; do not scrub</li>
<li><strong>Wash</strong> with soap and running water; do not suck the wound</li>
<li><strong>Dry and cover</strong> with a waterproof dressing</li>
<li><strong>Seek urgent medical advice</strong> — time-sensitive preventive treatment may be available</li>
<li><strong>Report and document</strong> in your accident book, and record the follow-up actions</li>
</ol>
<p>An injury is a reportable incident under your legal duties regardless of how minor it seems; the accident book entry is what protects both parties later.</p>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>Your sharps system now runs from certified container to sealed storage with named owners at every milestone. Module 7 designs the workstation so that everything from Modules 1–6 is within reach — because layout, not willpower, is what makes compliance automatic.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'cleaning-disinfection-protocols-piercing-aftercare'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

/*
# Populate lessons for Clinical Waste (Podiatry) course modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
   the "Clinical Waste Management for Podiatry Practitioners" course, matching the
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
  ('Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'The Two Questions That Classify Any PPE Item', 20, 1,
'<h2>Why PPE Is the Most Misclassified Waste in Podiatry</h2>
<p>Personal protective equipment is the most frequently disposed-of item in any podiatry practice — and the most frequently misclassified. A pair of gloves can legitimately go in <strong>three different bins</strong> depending on the circumstances. Staff who learned "gloves go in clinical waste" somewhere along the way spend years over-segregating, wasting money and inflating incineration volumes for no safety benefit.</p>

<div class="callout callout-info">
<h3>The Two Questions</h3>
<ol>
<li><strong>Is the PPE contaminated with blood or bodily fluids?</strong></li>
<li><strong>Is the patient confirmed or suspected to have an infection?</strong></li>
</ol>
<p>Both yes → <strong>orange bag</strong> (infectious clinical waste). Fluids yes, infection no → <strong>tiger bag</strong> (offensive waste). No fluid contamination at all → <strong>black bag</strong> (general waste).</p>
</div>

<h3>The HTM 07-01 Definition Behind the Rule</h3>
<p>HTM 07-01 defines offensive waste as waste from patients with no confirmed or suspected infection which may be contaminated with body fluids — and explicitly includes <strong>used non-infectious PPE, such as gloves, aprons, and facial protection</strong>. That single sentence resolves most PPE confusion: used PPE is not automatically clinical. It is clinical only when infection enters the picture.</p>

<h3>The Three Outcomes in Detail</h3>
<table>
<thead>
<tr><th>PPE Condition</th><th>Patient Status</th><th>Correct Bin</th><th>Rationale</th></tr>
</thead>
<tbody>
<tr><td>Contaminated with blood/fluids</td><td>Confirmed or suspected infection</td><td>Orange bag</td><td>Infectious waste — special treatment required</td></tr>
<tr><td>Contaminated with blood/fluids</td><td>No infection known or suspected</td><td>Tiger bag</td><td>Offensive waste — treated, may be landfilled</td></tr>
<tr><td>Clean (non-invasive assessment, worn briefly, no contact with fluids or broken skin)</td><td>Any</td><td>Black bag</td><td>No contamination — ordinary waste</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Word "Clean" Is Doing Heavy Lifting</h3>
<p>Gloves worn for a hands-off gait assessment or for handling clean equipment may be black-bag. Gloves worn for any foot contact — nail work, palpation of broken skin, dressing changes — are used PPE and go to tiger at minimum. When in doubt between black and tiger, choose tiger: used PPE from a clinical encounter is rarely genuinely clean.</p>
</div>

<h3>Masks, Eye Protection, and the Rest of the Kit</h3>
<ul>
<li><strong>Face masks</strong> worn during routine treatment without visible contamination: tiger bag if used in patient care, black only if genuinely untouched</li>
<li><strong>Eye protection/visors:</strong> reusable — decontaminate per manufacturer instructions; single-use visors contaminated with fluids follow the two-question rule</li>
<li><strong>Aprons:</strong> same two-question rule as gloves; an apron worn for a full infected-patient procedure is orange, for a routine non-infected procedure tiger</li>
<li><strong>Heavy-duty gloves for cleaning:</strong> reusable; discard to tiger if contaminated with disinfectant residues per your cleaning policy</li>
</ul>

<h3>Why Over-Segregation Is Still a Failure</h3>
<p>It is tempting to think "everything in orange is safest". It is not. Over-segregation:</p>
<ul>
<li><strong>Costs significantly more</strong> — clinical waste is the most expensive stream by a wide margin</li>
<li><strong>Increases incineration emissions</strong> for waste that could be safely treated and landfilled</li>
<li><strong>Signals poor training</strong> to inspectors — an orange bag full of clean wrappers is visible evidence that segregation is not understood</li>
<li><strong>Masks real risk:</strong> when everything is "clinical", genuinely infectious material no longer stands out</li>
</ul>
<p>The goal is precision, not maximum caution. The two questions give you precision.</p>'),

  ('Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'Every Podiatry PPE Scenario, Resolved', 15, 2,
'<h2>Scenario Walkthrough</h2>
<p>Apply the two questions to every common PPE scenario in a podiatry week. Work through these until the answers are reflexive.</p>

<h3>Scenario 1: Gloves for Routine Nail Cutting, Healthy Patient</h3>
<p>Gloves contacted intact skin and nail debris, no fluids, no infection. <strong>Tiger bag</strong> — used non-infectious PPE. The reflex answer "clinical" costs you money on every routine patient, all day, every day.</p>

<h3>Scenario 2: Gloves for Scalpel Debridement of a Non-Infected Ulcer</h3>
<p>Gloves bloodied, ulcer not infected. <strong>Tiger bag</strong> — offensive waste exists precisely for fluid-contaminated, non-infectious material.</p>

<h3>Scenario 3: Gloves for Dressing a Suspected Infected Wound</h3>
<p>Gloves contaminated, infection suspected. <strong>Orange bag.</strong> Every item from this encounter — gloves, apron, swabs, dressing wrappers that touched the field — follows.</p>

<h3>Scenario 4: Apron Worn for an Infected Foot Treatment</h3>
<p><strong>Orange bag.</strong> The apron is contaminated and the patient is infectious — both questions yes.</p>

<h3>Scenario 5: Mask Worn Throughout a Normal Clinic Day</h3>
<p>No visible contamination, mixed patients, none infected: <strong>tiger bag</strong> at changeover. A mask that was never worn (dropped on the floor, replaced unused): <strong>black bag</strong>.</p>

<h3>Scenario 6: Gloves From Cleaning the Couch Between Patients</h3>
<p>Depends on the clean: gloves contaminated with visible soil or disinfectant residues after blood/body-fluid cleaning → <strong>tiger bag</strong> (no infection involved). Gloves from routine detergent wipe-down of a visibly clean couch → <strong>black bag</strong> is defensible; many practices simplify to tiger for all cleaning gloves. Pick a policy, write it down, apply it consistently.</p>

<h3>Scenario 7: The Mixed Session Problem</h3>
<p>An infected patient is followed by a routine patient in the same room. Items from each encounter must be segregated <strong>by the encounter, not by the room</strong>. Dispose of the infected patient''s PPE into orange during turnover, before the room is cleaned and reset for the next patient. Never sweep "the morning''s waste" into one bag.</p>

<div class="callout callout-danger">
<h3>Never Sweep Sessions Together</h3>
<p>Bulk-bagging waste from multiple patients destroys the audit trail and the classification. Every item is classified by the patient it came from. The practice of "clear the room into whichever bag is open" is the root of most PPE misclassification.</p>
</div>

<h3>Scenario 8: Gloves Torn During Treatment</h3>
<p>Change gloves immediately (hand hygiene between). The torn pair follows the two-question rule based on the current patient. If skin was exposed to fluids, wash and follow your exposure protocol; log the incident.</p>

<h3>PPE and the Session Timeline</h3>
<table>
<thead>
<tr><th>Moment</th><th>PPE Action</th><th>Waste Action</th></tr>
</thead>
<tbody>
<tr><td>Before patient</td><td>Apron and gloves on; hand hygiene</td><td>—</td></tr>
<tr><td>During treatment</td><td>Change torn or heavily soiled gloves immediately</td><td>Discarded PPE per two-question rule</td></tr>
<tr><td>After patient, before cleaning</td><td>Gloves/apron off in correct sequence into the correct bin</td><td>Hand hygiene after removal</td></tr>
<tr><td>Room clean</td><td>Cleaning gloves per cleaning policy</td><td>Bin per policy; reset stations</td></tr>
</tbody>
</table>

<h3>The Wall Chart</h3>
<p>Turn the two questions into a poster at every waste point:</p>
<ol>
<li>"Fluids or blood on the item?" — No → black bag. Yes → question 2.</li>
<li>"Infection confirmed or suspected?" — Yes → orange bag. No → tiger bag.</li>
</ol>
<p>Two questions, three bins, no ambiguity. Staff should never need to ask again.</p>'),

  ('Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'Doffing, Hand Hygiene, and the PPE Waste Habit', 15, 3,
'<h2>The Disposal Moment Starts With Removal</h2>
<p>PPE waste classification happens at the bin — but the risk happens at removal. Incorrect doffing contaminates hands, clothing, and surfaces, and turns a correctly binned item into a cross-contamination event.</p>

<h3>The Removal Sequence</h3>
<ol>
<li><strong>Gloves first:</strong> peel one glove from the cuff inward, hold it in the gloved hand, slide a finger under the cuff of the second glove and peel it over the first — both gloves end as one inside-out bundle with no external contact</li>
<li><strong>Apron second:</strong> break the neck tie, roll the apron away from the body downward, break the waist tie; do not touch the outer surface</li>
<li><strong>Mask last:</strong> remove by the ties or ear loops only, never the front</li>
<li><strong>Hand hygiene immediately</strong> after every removal — before touching bins, notes, or the next patient</li>
</ol>
<p>The removed PPE goes directly from your hands into the correct bin in one motion. PPE placed on the couch "for a moment" contaminates the couch for the next patient.</p>

<div class="callout callout-warning">
<h3>Hand Hygiene Is Not Optional Between Steps</h3>
<p>Clean hands: before and after patient contact, before and after PPE use, after handling waste, and after cleaning the treatment area. Glove use is not a substitute for hand hygiene — gloves leak and hands contaminate glove interiors.</p>
</div>

<h3>Building the Habit</h3>
<p>PPE disposal is a sequence, and sequences are trained:</p>
<ul>
<li><strong>Posters at the doffing point</strong> — removal sequence and the two-question bin rule side by side</li>
<li><strong>Observed competency</strong> — every staff member is observed doffing and binning correctly at induction and annually; observation, not signature, is the standard</li>
<li><strong>Peer correction culture</strong> — anyone may point out a mis-binned item without hierarchy; the practice owner visibly accepts correction too</li>
<li><strong>Monthly audit</strong> — inspect bag tops at changeover for the cheapest common errors (clean wrappers in orange, used gloves in black)</li>
</ul>

<h3>PPE Supply Discipline</h3>
<p>Misclassification often begins as supply failure: no gloves at the couch means someone fetches them from across the room and a sequence is broken. Keep each station stocked:</p>
<table>
<thead>
<tr><th>Item</th><th>Station Stock</th><th>Check Frequency</th></tr>
</thead>
<tbody>
<tr><td>Gloves (correct sizes)</td><td>Dispenser at couch</td><td>Daily</td></tr>
<tr><td>Aprons</td><td>Dispenser at couch</td><td>Daily</td></tr>
<tr><td>Masks</td><td>Dispenser at couch</td><td>Daily</td></tr>
<tr><td>Hand rub / soap</td><td>At every sink and station entry</td><td>Daily</td></tr>
<tr><td>Bins (black/tiger/orange)</td><td>Lined, pedal-operated, positioned</td><td>Daily + after each session</td></tr>
</tbody>
</table>

<h3>The PPE Waste Competency Check</h3>
<ol>
<li>State the two questions and the three bins without hesitation.</li>
<li>Demonstrate glove and apron removal with no external contamination.</li>
<li>Classify five real items from your last session correctly.</li>
<li>Explain why over-segregation is a failure, not a safety strategy.</li>
<li>Describe the mixed-session rule: segregate by encounter, never sweep.</li>
</ol>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>The two questions resolve every PPE item: fluids plus infection is orange, fluids without infection is tiger, clean is black. Removal sequence, hand hygiene, and station supply complete the habit. Module 8 moves from items to rooms: designing waste stations and workflows for the whole practice.</p>
</div>'),

  ('Setting Up Waste Stations in Your Podiatry Practice: Practical Layout and Workflow',
   'The Anatomy of a Compliant Treatment Room', 20, 1,
'<h2>Bins Are a System, Not Furniture</h2>
<p>A compliant waste system is more than a sharps bin in the corner. It is the right containers, in the right places, with the right responsibilities attached — so that correct disposal is the easiest option for every practitioner, assistant, and locum who uses the room.</p>

<h3>What Every Treatment Area Needs</h3>
<ol>
<li><strong>Orange-lidded sharps container</strong> — within arm''s reach, stable, never on the floor (Module 4 rules)</li>
<li><strong>Yellow-lidded sharps container</strong> — if local anaesthetic or medicated sharps are used</li>
<li><strong>Tiger-bag pedal bin</strong> — the workhorse for offensive waste: clippings, PPE, contaminated couch roll</li>
<li><strong>Orange-bag pedal bin</strong> — engaged whenever treating infected or suspected-infected patients</li>
<li><strong>Black-bag bin</strong> — for clean packaging and paper; positioned away from the couch</li>
</ol>

<h3>Positioning and Hardware</h3>
<table>
<thead>
<tr><th>Container</th><th>Position</th><th>Hardware Notes</th></tr>
</thead>
<tbody>
<tr><td>Sharps containers</td><td>Arm''s reach of working hand; wall bracket or trolley shelf</td><td>Temporary closure between sessions; never on floor</td></tr>
<tr><td>Tiger / orange bag bins</td><td>Working side of couch; tiger nearest (most common stream)</td><td>Foot-operated pedal bin, upright, secure liner</td></tr>
<tr><td>Black bin</td><td>Near the door or packaging area, away from couch</td><td>Pedal bin or open commercial bin</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why Pedal Bins</h3>
<p>Hand-contact with bin lids is a cross-contamination route — gloved hands that just finished a procedure should never grip a lid. Foot operation keeps hands clean and sequences intact.</p>
</div>

<h3>Multi-Podiatrist Rooms: The Responsibility Problem</h3>
<p>Shared rooms fail in predictable ways: nobody checks the fill level, nobody changes bags, nobody restocks pads and gloves. Fix it with assignment:</p>
<ul>
<li><strong>Who checks sharps container fill level?</strong> — the practitioner using the room; checked at session start and end</li>
<li><strong>Who changes bags?</strong> — named assistant on a rota, or "the user seals it" for solo work; bags sealed at three-quarters full</li>
<li><strong>Who restocks?</strong> — named person daily: gloves, aprons, pads, liners, and the wall charts intact</li>
<li><strong>Who audits?</strong> — rotating monthly owner (Module 11 provides the audit)</li>
</ul>

<h3>The Daily Waste Station Checklist</h3>
<p>Post at the station; run at the start and end of each day:</p>
<ol>
<li>Sharps container(s) present, correctly coloured for the room''s procedures, dated on assembly, below fill line, temporary closure engaged</li>
<li>Tiger and orange bins lined and positioned; black bin present</li>
<li>Gloves, aprons, masks, catch pads stocked</li>
<li>Decision tree and colour-code charts displayed and legible</li>
<li>No waste accumulated from previous session; bags sealed and moved to storage</li>
</ol>

<h3>Storage Transition</h3>
<p>The room''s job ends when sealed bags and full containers reach your <strong>secure storage point</strong> — away from public access, no build-up (Module 10 covers storage law). Design the path: bag leaves the room, is labelled, and reaches storage the same day. A corridor of overnight bags is both a compliance and a fire-safety problem.</p>

<h3>Locums, Associates, and cover staff</h3>
<p>Anyone who treats in your room inherits your system. A laminated one-page "this room''s waste system" card at the station — container colours, bag rules, who to ask — turns a locum''s first hour from guesswork into compliance. Collect the card back at the end of the placement.</p>'),

  ('Setting Up Waste Stations in Your Podiatry Practice: Practical Layout and Workflow',
   'Designing the Session Flow: From Patient Entry to Room Reset', 15, 2,
'<h2>Waste Is a Workflow Problem</h2>
<p>Most waste errors happen at transitions — patient changeover, room cleaning, session end. Designing those transitions is what turns station hardware into reliable compliance.</p>

<h3>The Room Reset Sequence</h3>
<p>Between every patient, in this order:</p>
<ol>
<li><strong>PPE off</strong> into the correct bins (two-question rule), hand hygiene</li>
<li><strong>Sharps cleared</strong> — practitioner confirms container aperture clear, temporary closure engaged; no sharp anywhere on trolley or couch</li>
<li><strong>Bag check</strong> — this patient''s items in the correct bag; bag sealed if approaching fill</li>
<li><strong>Couch reset</strong> — paper removed to the correct stream, couch cleaned per your environmental protocol</li>
<li><strong>Restock</strong> — pads, gloves, fresh paper before the next patient enters</li>
</ol>

<h3>The Session Open Sequence</h3>
<ol>
<li>Daily waste station checklist run (previous lesson)</li>
<li>Sharps container date check — any container assembled more than three months ago is replaced even if not full</li>
<li>Confirm notes flags: which patients today are infected/suspected (orange stream)?</li>
</ol>

<h3>The Session Close Sequence</h3>
<ol>
<li>All bags sealed — swan-neck, secured — and labelled with point of origin and date</li>
<li>Full sharps containers permanently closed, locked, labelled</li>
<li>Everything moved to secure storage; nothing left in the room overnight</li>
<li>Restock for tomorrow; note any supply or container needs for your contractor</li>
</ol>

<div class="callout callout-warning">
<h3>The Overnight Bag Problem</h3>
<p>Sealed bags left in treatment rooms or corridors overnight are accessible, unlabelled, and — in an emergency evacuation — a hazard. The session close sequence ends with bags in secure storage. If your cleaning team works after you, brief them never to move or open clinical bags; only the named waste handler transfers them.</p>
</div>

<h3>Volume Planning</h3>
<p>Size your station to your session reality:</p>
<table>
<thead>
<tr><th>Practice Profile</th><th>Bag Provision</th><th>Sharps Containers</th><th>Collections</th></tr>
</thead>
<tbody>
<tr><td>Solo, 20–30 patients/week</td><td>1 tiger bin, 1 black bin; orange available</td><td>1–2 × 2–5 L</td><td>Monthly or on fill</td></tr>
<tr><td>2–3 podiatrists, 60–100 patients/week</td><td>Tiger + orange in each room</td><td>2–5 L per room; yellow if anaesthetic</td><td>Fortnightly–monthly</td></tr>
<tr><td>High-volume clinic + nail surgery</td><td>Full provision per room</td><td>Per room incl. yellow; consider 3–5 L</td><td>Weekly–fortnightly</td></tr>
<tr><td>Mobile/domiciliary</td><td>Portable bag kit</td><td>Portable 0.5–1 L lockable</td><td>Per contract; 3-month container limit still applies</td></tr>
</tbody>
</table>

<h3>Special Procedures, Special Stations</h3>
<ul>
<li><strong>Nail surgery room:</strong> yellow-lidded container for anaesthetic sharps in addition to orange; extra drapes and PPE provision</li>
<li><strong>Decontamination area:</strong> its own bins — packaging to black, anything contaminated to the correct stream; never carry waste from treatment rooms into the decon area</li>
<li><strong>Reception:</strong> black bin only; a found-sharps protocol at the desk (tongs, container, incident log) for needles carried in on footwear</li>
</ul>

<h3>Checklist: Your Room Passes When...</h3>
<ol>
<li>A stranger could classify every item correctly using only the wall charts</li>
<li>No container requires a decision to be reached — positions are fixed</li>
<li>Every transition (in, between, out) has a written sequence someone can follow</li>
<li>Responsibilities for fill levels, bags, and restock have names attached</li>
</ol>'),

  ('Setting Up Waste Stations in Your Podiatry Practice: Practical Layout and Workflow',
   'The Mobile Waste Kit: Compliance in a Patient''s Home', 15, 3,
'<h2>Your Treatment Room Travels With You</h2>
<p>Domiciliary and mobile podiatry applies every rule you have learned — in a room you do not control. The fix is a purpose-built mobile waste kit and rehearsed routines, so compliance travels with you.</p>

<h3>The Mobile Waste Kit</h3>
<table>
<thead>
<tr><th>Item</th><th>Specification</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Portable sharps container</td><td>0.5–1 L, UN-approved, lockable for transport</td><td>Sharps Regulations 2013; vehicle safety</td></tr>
<tr><td>Orange and tiger bags</td><td>Separately identifiable, in a sealable holder</td><td>Segregation by patient status away from home</td></tr>
<tr><td>Rigid sealable carry container</td><td>For sealed waste bags returning to base</td><td>Vehicle containment; no loose bags</td></tr>
<tr><td>Catch pads</td><td>Disposable absorbent pads</td><td>Clippings/debris containment in uncontrolled spaces</td></tr>
<tr><td>PPE and hand rub</td><td>Gloves, aprons, masks, alcohol rub</td><td>Standard precautions everywhere</td></tr>
<tr><td>Spill kit (compact)</td><td>Absorbent granules or disinfectant, scoop, PPE</td><td>In-vehicle and on-site spillage response</td></tr>
<tr><td>Documentation wallet</td><td>Care home authorisations, patient permissions, contractor details</td><td>PRFHC/professional requirements, inspection evidence</td></tr>
</tbody>
</table>

<h3>Permissions and Authorisations</h3>
<ul>
<li><strong>Care homes:</strong> authorisation <strong>in writing</strong> from the home before disposing of any clinical waste on-site. File it; renew it when management changes.</li>
<li><strong>Private homes:</strong> permission (verbal or written) from the patient for any waste disposed of on-site. The defensible default is to remove clinical and offensive waste yourself via your own contract.</li>
<li><strong>Never</strong> place sharps or clinical waste in household bins under any circumstances.</li>
</ul>

<div class="callout callout-danger">
<h3>Never Leave Containers Behind</h3>
<p>Sharps containers used at multiple sites and by community practitioners must <strong>never be left at a patient''s home</strong>. Your container leaves with you, every visit, no exceptions. A container left in a home is an uncontrolled hazard and a Duty of Care breach.</p>
</div>

<h3>The Domiciliary Visit Sequence</h3>
<ol>
<li><strong>Before:</strong> kit stocked; pad down on a stable surface; bags accessible and identifiable</li>
<li><strong>During:</strong> standard segregation — status decides orange vs tiger; sharps to portable container immediately at point of use; nothing on floors or surfaces</li>
<li><strong>After:</strong> fold pad over debris into the correct bag; seal bags; sharps container temporary closure; hand hygiene</li>
<li><strong>Transport:</strong> sealed bags into the rigid carry container; sharps container locked upright and secured in the vehicle; clean supplies stored separately from waste — never the same bag or box</li>
<li><strong>Base:</strong> bags to your secure storage and your contractor; note fill levels; container labels still govern the three-month rule</li>
</ol>

<h3>Vehicle Discipline</h3>
<ul>
<li>Sharps container secured so it cannot tip or slide — footwell is the worst place; use a box or crate anchor</li>
<li>Waste and clean supplies in separate, closed compartments — a shared boot must have a barrier</li>
<li>Temperature: don''t leave waste baking in a hot vehicle for days; return to base same day where practicable</li>
<li>If a spillage occurs in the vehicle: stop safely, PPE on, granules or disinfectant, scoop and bag, disinfect surfaces, log the incident</li>
</ul>

<h3>Multi-Site Practitioners</h3>
<p>If you work across clinics, homes, and care homes, one portable container may serve all sites — the label still records source on assembly, and the container still expires at three months. If you treat in a clinic that has its own containers, use theirs and leave yours locked in the vehicle.</p>

<h3>The Mobile Competency Check</h3>
<ol>
<li>Kit complete against the table above — verified monthly</li>
<li>Permission/authorisation documents current for every site you serve</li>
<li>Vehicle layout: waste secured, separated from clean supplies</li>
<li>Sequences rehearsed: visit start, disposal during, packing up, spillage</li>
<li>Sharps container dates checked — the three-month rule has no mobile exemption</li>
</ol>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Your practice now has designed stations, sequenced transitions, named responsibilities, and a mobile kit that carries compliance into patients'' homes. Module 9 goes deeper into domiciliary waste law and practice.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-podiatry-practitioners'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

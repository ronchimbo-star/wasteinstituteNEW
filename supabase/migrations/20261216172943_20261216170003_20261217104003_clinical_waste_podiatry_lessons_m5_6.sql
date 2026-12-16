/*
# Populate lessons for Clinical Waste (Podiatry) course modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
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
  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'The Golden Rule: Point of Use, Point of Disposal', 20, 1,
'<h2>The Behaviour That Prevents Injuries</h2>
<p>The single most important behaviour in sharps safety is also the simplest: <strong>dispose of the sharp immediately, at the point of use, by the person who used it</strong>. The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 and HTM 07-01-aligned guidance are unambiguous: discard sharps directly into a sharps waste container immediately after and at the point of use, and only the person using the sharp disposes of it.</p>

<p>Yet recapping and carrying exposed sharps across the treatment room remain among the most common causes of needlestick injuries. Why? Because disposal was not designed into the workflow. The container was too far away, the next instrument was already being reached for, and the sharp waited — capped or not — on the trolley.</p>

<div class="callout callout-danger">
<h3>The Recapping Prohibition</h3>
<p>Recapping is prohibited unless a risk assessment has demonstrated it to be necessary and a safe recapping device is used. In podiatry practice there is almost never a legitimate reason to recap. "I was careful" is not a risk assessment, and two-handed recapping is the classic route to a needlestick.</p>
</div>

<h3>Why Distance Kills</h3>
<p>Every metre between the patient and the container is an opportunity for injury — to you, your assistant, the cleaner, and the next patient. The injury sequence is predictable:</p>
<ol>
<li>Sharp is set down on the trolley "just for a moment"</li>
<li>Attention moves to the patient or the next instrument</li>
<li>The sharp is forgotten, brushed, or picked up by someone who did not place it</li>
</ol>
<p>Point-of-use disposal removes every step of that sequence. The sharp travels directly from the treatment site into the container — no set-down, no walking, no gap.</p>

<h3>Who Disposes — and Why It Must Be You</h3>
<p>Only the person using the sharp disposes of it. This rule exists because the second person never knows the sharp''s exact position, edge orientation, or contamination. Assistants who clear trolleys are injured precisely because a practitioner left a blade "safe-looking" on the tray. If you used it, you bin it — every time.</p>

<h3>Handling Specific Podiatry Sharps</h3>
<table>
<thead>
<tr><th>Sharp</th><th>Safe Handling</th><th>Container</th></tr>
</thead>
<tbody>
<tr><td>Scalpel blade</td><td>Remove from handle with an instrument or approved remover; never fingers; dispose immediately</td><td>Orange lid</td></tr>
<tr><td>Hypodermic needle (anaesthetic)</td><td>Dispose with syringe attached if design allows; never recap; never bend or break</td><td>Yellow lid</td></tr>
<tr><td>Nail nippers / bone cutters</td><td>Reusable, but sharp-edged — if damaged or discarded, treat as sharps</td><td>Orange lid</td></tr>
<tr><td>Rotary burr</td><td>Discard worn burrs as sharps; never leave loose on trolley</td><td>Orange lid</td></tr>
<tr><td>Broken glass or ampoule fragments</td><td>Retrieve with forceps, never hands</td><td>Orange lid (yellow if medicinal)</td></tr>
</tbody>
</table>

<h3>The Temporary Closure Habit</h3>
<p>When not in use between treatment sessions, sharps containers should be stored with the lid in the <strong>temporary closed position</strong> — preventing spillage if the container is knocked over and denying access to vulnerable persons. The temporary closure takes one second; make it part of your room reset along with hand hygiene.</p>

<h3>Designing Point-of-Use Into Your Room</h3>
<ul>
<li>Each treatment area has its own container — no shared bins down the corridor</li>
<li>Positioned within arm''s reach of where the sharp is actually used, not where the trolley parks</li>
<li>Aperture visible and unobstructed — you should not need to look away from the patient to dispose</li>
<li>Temporary closure engaged between sessions; permanent lock when the fill line is reached</li>
</ul>

<h3>Practical Exercise</h3>
<p>During your next session, count how many times a sharp leaves your hand before reaching a container. Each count is a redesign opportunity: move the container, change the trolley layout, or change your sequence. Zero is the target.</p>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'Drills: Dropped Sharps, Knocked Containers, Found Needles', 15, 2,
'<h2>When the Rule Meets Reality</h2>
<p>Point-of-use disposal assumes a perfect moment. Reality offers dropped blades, knocked containers, and needles found where they should not be. This lesson gives you a rehearsed response for each.</p>

<h3>Drill 1: A Scalpel Blade Drops During Treatment</h3>
<ol>
<li><strong>Do not catch it or pick it up with fingers.</strong> Step back, keep the patient still, and keep your own hands in view</li>
<li>Retrieve with <strong>tongs or forceps</strong>, or carefully scoop with a piece of cardboard into the sharps container</li>
<li>Take a fresh sterile blade for the procedure — never continue with the dropped one</li>
<li>If the blade contaminated the floor, clean the area with disinfectant; if it contacted anything entering your waste streams, reclassify as needed</li>
<li>Log the near-miss — repeated drops of the same blade type indicate a remover or handling problem to fix</li>
</ol>

<h3>Drill 2: A Sharps Container Is Knocked Off the Trolley</h3>
<ol>
<li>Freeze the area; keep patients and staff away; check yourself and others for injury first</li>
<li>If the temporary closure held (the reason you use it), upright the container and inspect the aperture</li>
<li>If contents spilled: retrieve every item with tongs or forceps — never hands — into a compliant container</li>
<li>Disinfect the floor area; dispose of cleaning materials per their contamination</li>
<li>If the container is damaged: seal it inside a secondary rigid container, label it, and contact your contractor</li>
<li>Log the incident and re-check positioning: a container that can be knocked off is positioned wrongly</li>
</ol>

<h3>Drill 3: A Needle Is Found on the Floor After the Patient Has Left</h3>
<ol>
<li>Prevent access to the area — especially children and vulnerable visitors</li>
<li>Put on gloves and apron; retrieve with tongs or forceps into the sharps container</li>
<li>Disinfect the area thoroughly</li>
<li>Trace the source: check your session notes and instruments; was it yours, or brought in on clothing/footwear from elsewhere?</li>
<li>If a staff member was injured at any point, follow the needlestick protocol immediately (Module 6 of the Sharps Safety course covers this in depth; the first aid steps appear in this course''s FAQ)</li>
</ol>

<div class="callout callout-warning">
<h3>Unknown-Origin Needles</h3>
<p>A needle you cannot account for should be treated as the highest-risk case: full PPE, no hand contact, and a documented incident entry. Public-area needles in shared buildings or care homes must also be reported to the site manager.</p>
</div>

<h3>Drill 4: The Overfull Container Discovery</h3>
<p>You find a container past its fill line with items protruding:</p>
<ol>
<li>Do not press contents down; do not retrieve</li>
<li>Close the aperture carefully using the permanent lock if items allow; if not, do not force it</li>
<li>If the aperture cannot close safely, place the container upright inside a secondary rigid container, label it, and arrange urgent collection</li>
<li>Log the incident: whose container, why monitoring failed, what changes so it cannot recur</li>
</ol>

<h3>Making Drills Real</h3>
<p>Rehearse these drills with your team twice a year. Talk through the steps at a team meeting, then physically walk the room: who retrieves, with what, where the spill kit is, where the incident log lives. A drill performed under calm conditions is the version that executes under stress.</p>

<h3>Near-Miss Culture</h3>
<ul>
<li>Every dropped sharp, near-miss, and container knock is logged — not to blame, but to find the pattern</li>
<li>Patterns point at design faults: container too far, aperture too small, trolley too cluttered</li>
<li>Fix the design, not the person — the practitioner who reported the near-miss is the one who prevented tomorrow''s injury</li>
</ul>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'Redesigning Your Workflow So the Safe Way Is the Easy Way', 15, 3,
'<h2>Behaviour Follows Design</h2>
<p>Practitioners do not recap because they are careless; they recap because the container is two steps away and the procedure is fiddly. The durable fix is not exhortation — it is workflow design. This lesson walks through the changes that make point-of-use disposal automatic.</p>

<h3>The Workflow Audit</h3>
<p>Map one full procedure — say, scalpel debridement of a heel — and mark every point a sharp changes hands or is set down:</p>
<ol>
<li>Blade removed from sterile packaging — where does the wrapper go? (Black bag, pre-opened bin)</li>
<li>Blade mounted on handle — is the remover/forceps on the trolley, or in a drawer?</li>
<li>Procedure — where is the container relative to your working hand?</li>
<li>Blade removal after use — where does the blade go in the same motion?</li>
<li>Instrument clearance — who touches the trolley next, and what do they expect to find?</li>
</ol>
<p>Every "set down" and every "hand change" on that map is an injury opportunity. Eliminate them one by one.</p>

<h3>Design Fixes That Work</h3>
<table>
<thead>
<tr><th>Failure Point</th><th>Design Fix</th></tr>
</thead>
<tbody>
<tr><td>Container behind the practitioner</td><td>Wall bracket or trolley shelf at working-hand side, within arm''s reach</td></tr>
<tr><td>Blade remover in a drawer</td><td>Keep remover/forceps on the trolley for every procedure</td></tr>
<tr><td>Wrapper and waste bin across the room</td><td>Pedal bin at the trolley; pre-line before the patient enters</td></tr>
<tr><td>Assistant clears trolley during turnover</td><td>Practitioner clears own sharps before leaving the room — no exceptions</td></tr>
<tr><td>Shared container between two couches</td><td>One container per couch; shared containers create shared blame and shared risk</td></tr>
</tbody>
</table>

<h3>Saving Needles With Syringes Attached</h3>
<p>Where the container aperture and device design allow, dispose of the needle with the syringe attached rather than detaching it by hand. Needle-free safer devices exist for many tasks; where you regularly handle needles, ask your supplier about safer sharps — the Sharps Regulations 2013 expect employers to consider safer devices where reasonably practicable.</p>

<div class="callout callout-info">
<h3>The One-Motion Test</h3>
<p>The standard for a well-designed disposal point: from finishing the procedure to the sharp being inside the container should take <strong>one motion, with your eyes on the patient</strong>. If disposal requires you to turn, walk, or look away, redesign the station.</p>
</div>

<h3>Training New Staff on the Workflow</h3>
<ul>
<li>Induction includes a physical walkthrough of disposal for each procedure the new starter will perform</li>
<li>Competency is signed off only when point-of-use disposal is observed — not just described</li>
<li>The recapping prohibition is stated explicitly and tested: "When is recapping permitted?" — "Only after a documented risk assessment, with a safe device"</li>
</ul>

<h3>Checklist: Your Point-of-Use Standard</h3>
<ol>
<li>Every treatment position has a container within arm''s reach of the working hand</li>
<li>Blade removers and forceps live on the trolley, not in drawers</li>
<li>No sharp is ever set down on the trolley, couch, or anywhere else</li>
<li>No recapping — ever — in your practice</li>
<li>Temporary closures engaged at every session break</li>
<li>Practitioner clears own sharps before the assistant touches anything</li>
<li>Near-misses logged and fed into station redesign</li>
</ol>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>Point-of-use disposal, the recapping prohibition, rehearsed responses for dropped sharps and knocked containers, and a workflow designed so the safe way is the easy way. Module 6 turns to the waste stream podiatrists ask about most: nail clippings, skin, and tissue.</p>
</div>'),

  ('Nail Clippings, Skin, and Tissue Waste: The Podiatry-Specific Waste Stream',
   'Nail and Skin Waste: The Rules Podiatrists Ask About Most', 20, 1,
'<h2>The Stream Unique to Your Profession</h2>
<p>Podiatry generates waste that most healthcare settings never see at volume: nail clippings, skin, callus shavings, and debrided tissue. These items are not sharps, but they are still clinical or offensive waste depending entirely on the patient''s infection status. Getting them right is essential — and it is the single most-asked question in podiatry waste compliance.</p>

<div class="callout callout-info">
<h3>The Rule</h3>
<p><strong>Nail clippings and skin from patients with no confirmed or suspected infection are offensive waste — tiger bag</strong> (yellow with black stripes). <strong>Nail clippings and skin from patients with a confirmed or suspected infection are clinical waste — orange bag.</strong> The patient''s infection status decides; the material itself does not.</p>
</div>

<h3>Why the Status Rule Beats the "It Looks Dirty" Instinct</h3>
<p>Practitioners often assume clippings from a thick, discoloured, or crumbly nail must be "clinical". The instinct is understandable — but the classification question is whether infection is confirmed or suspected, not whether the nail looks unhealthy:</p>
<ul>
<li>Thickened nails from trauma, ageing, or psoriasis with no infection: <strong>tiger bag</strong></li>
<li>Nails with laboratory-confirmed dermatophyte infection, or clinically suspected and under treatment: <strong>orange bag</strong></li>
<li>Debris from a suspected infected ulcer debrided during treatment: <strong>orange bag</strong></li>
</ul>

<h3>Reading the Professional Body Guidance Correctly</h3>
<p>The Institute of Chiropodists and Podiatrists states that all infectious human tissue, and all related infectious swabs and dressings, should be placed in <strong>yellow waste sacks</strong> for safe disposal, and that all non-infectious waste may be placed in normal household refuse. Two cautions when applying this:</p>
<ul>
<li>In current HTM 07-01 practice, infectious bagged waste with no medicine contact is segregated in the <strong>orange stream</strong>; the tiger bag — not household refuse — is the route for non-infectious offensive material such as clippings and contaminated couch roll</li>
<li>"Non-infectious waste may go in household refuse" applies to genuinely uncontaminated items only; fluid-contaminated non-infectious waste (dressings, PPE, couch roll) belongs in the tiger-bag offensive stream. Where you work domiciliary, putting offensive waste into a patient''s household bin is generally not appropriate — your own sealed offensive waste, removed with permission and disposed of via your contract, is the defensible route</li>
</ul>
<p>Where professional guidance and HTM 07-01 appear to diverge, follow the stricter option and confirm your policy with your waste contractor in writing.</p>

<h3>Collecting Clippings Without Cross-Contamination</h3>
<p>The practical challenge: clippings scatter. A disciplined technique protects both classification and hygiene:</p>
<ol>
<li>Lay a disposable absorbent pad or couch roll section under the foot to catch debris</li>
<li>Work over the pad, not the floor — floor debris becomes an unclassifiable cleaning problem</li>
<li>At the end, fold the pad inward so all debris is contained</li>
<li>Place the folded pad and debris directly into the correct bag for that patient''s status — one patient, one pad, one decision</li>
<li>Gloves and any soiled swabs follow the same bag</li>
</ol>

<h3>Files, Burrs, and Reusable Instruments After Tissue Work</h3>
<ul>
<li>Single-use files and emery boards used on infected nails: <strong>orange bag</strong> after use — they cannot be decontaminated</li>
<li>Rotary burr debris and nail dust: treat as clinical waste when infection is confirmed or suspected; as offensive or general per contamination when not</li>
<li>Reusable instruments (nippers, burrs) go to decontamination — never to any waste stream unless damaged or single-use</li>
</ul>

<h3>The Podiatry Tissue Quick-Reference</h3>
<table>
<thead>
<tr><th>Item</th><th>No Infection Suspected</th><th>Infection Confirmed/Suspected</th></tr>
</thead>
<tbody>
<tr><td>Nail clippings</td><td>Tiger bag</td><td>Orange bag</td></tr>
<tr><td>Callus/corn shavings</td><td>Tiger bag</td><td>Orange bag</td></tr>
<tr><td>Debrided ulcer tissue</td><td>Tiger bag (if genuinely non-infected)</td><td>Orange bag</td></tr>
<tr><td>Catch pad / couch roll with debris</td><td>Tiger bag</td><td>Orange bag</td></tr>
<tr><td>Single-use file used on nail</td><td>Tiger bag</td><td>Orange bag</td></tr>
<tr><td>Burr dust (machine tray/filters)</td><td>Offensive/general per contamination</td><td>Orange bag</td></tr>
</tbody>
</table>

<p>If you are ever unsure of a patient''s infection status — new patient, referral letter pending, results outstanding — the safe default is the <strong>orange bag</strong>.</p>'),

  ('Nail Clippings, Skin, and Tissue Waste: The Podiatry-Specific Waste Stream',
   'Worked Cases: Fungal Nails, Ulcers, and Domiciliary Clippings', 15, 2,
'<h2>Applying the Status Rule to Real Sessions</h2>
<p>Three worked cases covering the situations where nail and skin classification actually goes wrong in practice.</p>

<h3>Case 1: The Routine Care List With One Surprise</h3>
<p>You have a morning of routine nail care. The first four patients are healthy — clippings to the <strong>tiger bag</strong>. The fifth has visibly discoloured, thickened nails and mentions a previous "fungal diagnosis". You take samples for laboratory confirmation.</p>
<ul>
<li>Until the result excludes infection, this patient''s material is <strong>suspected infectious</strong>: clippings, catch pad, gloves, file — <strong>orange bag</strong></li>
<li>If the laboratory excludes infection, subsequent routine visits return to the tiger bag</li>
<li>If infection is confirmed, orange bag continues for the course of treatment — and note the infection status in your records so the whole team segregates consistently</li>
</ul>

<div class="callout callout-info">
<h3>Flag Infection Status in the Notes</h3>
<p>The most reliable way to keep segregation consistent is to record the working infection status at the top of each treatment note — "no infection suspected" or "suspected/confirmed infection — orange stream". Any practitioner or assistant picking up the notes then classifies correctly without asking.</p>
</div>

<h3>Case 2: The Venous Ulcer Debridement</h3>
<p>An elderly patient with a venous leg ulcer, not clinically infected, attends for debridement and dressing. You debride sloughy tissue, the wound bleeds slightly, you dress it.</p>
<ul>
<li>Debrided tissue, swabs, bloodied dressings, gloves: <strong>tiger bag</strong> — fluid-contaminated but no confirmed or suspected infection</li>
<li>The scalpel blade: <strong>orange-lidded sharps container</strong> — a sharp is a sharp regardless of infection status</li>
<li>If the ulcer later becomes infected, the same items move to the orange bag for all subsequent visits</li>
</ul>
<p>The common error here is over-segregating a non-infected but bloody wound into the orange bag. Blood does not make waste infectious; infection status does. Over-segregation costs you money on every visit.</p>

<h3>Case 3: Domiciliary Nail Care</h3>
<p>You provide nail care in patients'' homes. Two questions dominate: where does the waste go, and what permission do you need?</p>
<ul>
<li><strong>Non-contaminated packaging</strong> may go in the household bin — with the patient''s knowledge/permission</li>
<li><strong>Offensive waste (clippings, contaminated pads, gloves)</strong>: the defensible route is to take it away with you in a sealed tiger bag and dispose of it through your own waste contract. If a patient asks you to use their household bin, permission (verbal or written) is required — but many practitioners'' insurers and registers expect clinical and offensive waste to be removed from the premises; check your own policy</li>
<li><strong>Clinical waste from infected patients</strong> must never enter household refuse: sealed orange bag, transported back in a dedicated sealed container in your vehicle, disposed of via your licensed carrier</li>
<li><strong>Sharps</strong> always return in your portable lockable sharps container — never in a patient''s bin, never left on site</li>
</ul>

<div class="callout callout-warning">
<h3>Care Homes Are Different</h3>
<p>Care homes have their own waste contracts and their own policies. You need <strong>authorisation in writing from the home</strong> before disposing of any clinical waste on-site. Without it, everything clinical and offensive returns with you. Ask at your first visit, file the authorisation in your waste management file, and renew it if the home''s management changes.</p>
</div>

<h3>Case 4: The Heavy Bleeder</h3>
<p>During avulsion of a highly vascular nail, bleeding exceeds the expected. Couch roll is soaked, drapes are bloodied, your apron is stained. No infection involved.</p>
<ul>
<li>Soaked couch roll, drapes, apron, gloves, swabs: <strong>tiger bag</strong> — offensive waste exists precisely for fluid-contaminated, non-infectious material</li>
<li>If the volume is large and sodden, double-bag for mechanical integrity and seal securely — bag splitting during handling is the real risk, not the classification</li>
<li>Spillage on floor or couch: clean per your spillage protocol before the next patient</li>
</ul>

<h3>The Pattern Across All Four Cases</h3>
<p>One decision — infection status — drives every bag. Sharps always to containers. Fluids without infection always to tiger. Infection always to orange. Medicines always to the yellow/blue streams. When the four rules conflict on one item, the highest-risk route wins: medicine contact outranks infection status, which outranks fluid staining.</p>'),

  ('Nail Clippings, Skin, and Tissue Waste: The Podiatry-Specific Waste Stream',
   'Setting Up a Nail Waste Station and Training the Habit', 15, 3,
'<h2>Making the Right Bin the Easy Bin</h2>
<p>Classification knowledge fails without station design. This lesson converts the rules into a physical setup and a trained habit.</p>

<h3>The Nail Waste Station</h3>
<p>For every position where nails and skin are worked on:</p>
<ol>
<li><strong>The catch pad supply</strong> — a dispenser of absorbent pads or pre-cut couch roll within reach</li>
<li><strong>The tiger-bag pedal bin</strong> — positioned on your working side, closer than any other bin, because it is correct for the majority of routine patients</li>
<li><strong>The orange-bag pedal bin</strong> — available but distinctly positioned; if space is tight, a clearly labelled second liner holder rather than a swap-out system</li>
<li><strong>The sharps container</strong> — orange lid, arm''s reach (Module 4 rules)</li>
<li><strong>The black-bag bin</strong> — for wrappers and clean paper, positioned away from the couch to avoid instinct-bin confusion</li>
</ol>

<div class="callout callout-info">
<h3>Why Tiger Closer Than Orange</h3>
<p>Most routine-clinic material is offensive, not clinical. Making tiger the nearest bin biases the room toward the correct answer most of the time, and the orange bin is deliberately engaged when infection status changes — a conscious act, which is exactly what a conscious decision should be.</p>
</div>

<h3>One Patient, One Pad, One Decision</h3>
<p>Train the habit sequence until it is automatic:</p>
<ol>
<li>Pad down before the patient''s foot is presented</li>
<li>Work over the pad; nothing on the floor</li>
<li>At the end: fold the pad inward over all debris</li>
<li>Check the notes flag: infection status — orange or tiger?</li>
<li>Pad, clippings, gloves, single-use files: into that one bag</li>
<li>Sharps: into the container in the same motion sequence (Module 5)</li>
</ol>

<h3>The Status Flag System</h3>
<p>Infection-status segregation only works if the status is visible to whoever does the disposal:</p>
<ul>
<li>Record the working status at the top of every treatment note</li>
<li>Some practices use a coloured sticker or note-flag system on the notes tray for infected/suspected patients — simple and effective</li>
<li>Update the flag when laboratory results arrive; a stale flag causes chronic over-segregation (orange for a resolved infection) or the dangerous reverse</li>
</ul>

<h3>Domiciliary Version</h3>
<p>Your mobile kit mirrors the station:</p>
<ul>
<li>Pad supply and sealable bag holder with <strong>orange and tiger bags separately identifiable</strong> — never one mixed bag roll where colours are chosen by feel</li>
<li>Portable orange-lidded sharps container, lockable for transport</li>
<li>A rigid sealable carry container for sealed waste bags returning to your base</li>
<li>Written care home authorisations and patient permission records in the vehicle file</li>
</ul>

<h3>Training and Competency</h3>
<table>
<thead>
<tr><th>Staff Group</th><th>Must Know</th><th>How Verified</th></tr>
</thead>
<tbody>
<tr><td>Podiatrists / FHPs</td><td>Status rule, streams, flag system, domiciliary permissions</td><td>Observed disposal + knowledge check</td></tr>
<tr><td>Assistants</td><td>Never touch sharps; bag by patient status; flag awareness</td><td>Observed room turnover</td></tr>
<tr><td>Reception / cleaners</td><td>Do not handle clinical bags; report found sharps; spillage escalation</td><td>Briefing + sign-off</td></tr>
</tbody>
</table>

<h3>Monthly Spot-Check</h3>
<ol>
<li>Pick three completed sessions from the week; check their bags went to the correct stream against notes</li>
<li>Ask one team member to classify three items aloud</li>
<li>Check the pads-and-bins setup is unchanged — stations drift back toward "one bin for everything" without maintenance</li>
</ol>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can classify nail, skin, and tissue waste by infection status, handle the professional-body guidance correctly, run worked cases including fungal nails and domiciliary care, and operate a station that makes correct disposal automatic. Module 7 tackles the most misclassified items of all: gloves, aprons, and PPE.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'clinical-waste-management-podiatry-practitioners'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

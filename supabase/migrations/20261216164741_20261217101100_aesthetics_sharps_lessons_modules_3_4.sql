/*
# Populate lessons for Aesthetics Sharps course modules 3-4

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 3 and 4 of the
   "Sharps Safety and Disposal for Aesthetic Practices" course.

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
  ('Sharps Container Selection, Assembly, and Fill-Line Management',
   'Container Standards and Selecting the Right Size', 20, 1,
'<h2>The Standards That Matter</h2>
<p>Not every bin sold as a "sharps container" meets the required standard. Containers used in UK healthcare settings — including aesthetic practice — must conform to:</p>
<ul>
<li><strong>BS EN ISO 23907-1</strong> for single-use sharps containers</li>
<li><strong>BS EN ISO 23907-2</strong> for reusable sharps containers</li>
</ul>
<p>The standard ensures the container is puncture-resistant, leak-proof, stable, and has a safe opening mechanism that cannot allow retrieval of contents. If your current containers carry no standard marking, replace them — they are not compliant, whatever the supplier claims.</p>

<div class="callout callout-warning">
<h3>Buying Traps</h3>
<p>General-purpose "needle disposal boxes" sold for hobbies or home use rarely meet BS EN ISO 23907. Check the container or its packaging for the standard marking before purchase, and buy through clinical suppliers whose products are traceable.</p>
</div>

<h3>Selecting Size by Practice Profile</h3>
<table>
<thead>
<tr><th>Practice Volume</th><th>Recommended Size</th><th>Rationale</th></tr>
</thead>
<tbody>
<tr><td>Mobile practitioner (1–2 days/week)</td><td>1–2 litre portable</td><td>Fits treatment bag; fills within weeks not months</td></tr>
<tr><td>Single room, mixed injectables (2–3 days/week)</td><td>3 litre</td><td>Weekly toxin clinics fill a 3L purple bin at a sensible pace</td></tr>
<tr><td>Busy clinic, daily injectables</td><td>3–5 litre per room</td><td>Handles multi-syringe filler days without mid-treatment changes</td></tr>
<tr><td>Multi-room, high volume</td><td>3–5 litre per room + spare stock</td><td>Never leave a room without a live container mid-clinic</td></tr>
</tbody>
</table>

<h3>The Under-Sizing Trap</h3>
<p>A container that fills before your next collection forces difficult decisions at the worst time — mid-appointment with an exposed needle in hand. If you routinely reach the fill line before your scheduled collection, you need either a bigger container or a more frequent collection. Do not solve the problem by overfilling; Module 5''s injury scenarios usually start exactly there.</p>

<h3>The Over-Sizing Trap</h3>
<p>Oversized containers seem economical but often sit only partly filled for months. Clinical waste in a sharps container must eventually be treated regardless of fill level, so you pay to incinerate air-space. Right-size to fill roughly within your collection interval.</p>

<h3>Practical Exercise</h3>
<ol>
<li>Check every container in your practice for the BS EN ISO 23907 marking</li>
<li>Record each container''s size and location</li>
<li>Estimate weeks-to-fill from your current collection frequency and treatment volume</li>
<li>Flag any container likely to hit the fill line before the next collection</li>
</ol>'),

  ('Sharps Container Selection, Assembly, and Fill-Line Management',
   'Assembly, Labelling, and Temporary Closure', 15, 2,
'<h2>Assembly Done Right</h2>
<p>Containers must be correctly assembled before first use, with the lid securely fastened to the base. A poorly seated lid is a hidden injury risk — it can pop free when a needle is pushed against the aperture or when the container is moved.</p>

<h3>The Assembly Record</h3>
<p>When a container is assembled, it must be <strong>dated, signed, and its location recorded</strong>. Use a permanent marker on the container itself:</p>
<ul>
<li><strong>Date assembled</strong> — so you can spot containers that have languished beyond a sensible period</li>
<li><strong>Signature or initials</strong> — accountability for correct assembly</li>
<li><strong>Location</strong> — the room or trolley position, so the container can be traced if it moves</li>
</ul>

<div class="callout callout-info">
<h3>Why the Date Matters</h3>
<p>An assembled-but-unused container is still clinical waste once it enters the disposal chain. If a container sits unfilled for months, most contractors recommend arranging its disposal rather than leaving it indefinitely — the assembly date is how you make that judgement.</p>
</div>

<h3>Temporary Closure</h3>
<p>Every compliant container has a temporary closure mechanism — a partial lock that covers the aperture when the container is not in active use. It must be employed:</p>
<ul>
<li>Between every appointment</li>
<li>Whenever the room is unattended, even briefly</li>
<li>Overnight and whenever the clinic is closed</li>
</ul>
<p>The temporary closure exists to prevent items falling out if the container tips, and to prevent unauthorised or accidental access — particularly by children, clients, or cleaning staff.</p>

<h3>Final Closure and Sealing</h3>
<p>When the fill line is reached:</p>
<ol>
<li>Engage the <strong>permanent (final) closure</strong> — the lock that cannot be reopened without destroying the container</li>
<li>Confirm the lid is fully locked by attempting to reopen it (it should resist)</li>
<li>Label with the closure date per your contractor''s requirements</li>
<li>Move to secure storage (Module 7 covers storage requirements)</li>
</ol>

<h3>Common Assembly and Labelling Mistakes</h3>
<table>
<thead>
<tr><th>Mistake</th><th>Consequence</th></tr>
</thead>
<tbody>
<tr><td>Lid clicked but not fully locked at assembly</td><td>Aperture shifts during use; needle bounce-back risk</td></tr>
<tr><td>No date or signature recorded</td><td>Cannot evidence container lifecycle; inspection finding</td></tr>
<tr><td>Temporary closure left open between clients</td><td>Spill and access risk; flagged in every audit standard</td></tr>
<tr><td>Labels or stickers obscuring the aperture or colour</td><td>Misuse and misclassification risk</td></tr>
<tr><td>Containers carried by the lid</td><td>Lid failure; contents spill</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Walk your treatment rooms now. For each container, confirm: standard marking visible, lid fully locked, assembly date and initials present, temporary closure engaged, colour unobscured. Fix anything that fails before your next client.</p>'),

  ('Sharps Container Selection, Assembly, and Fill-Line Management',
   'Fill-Line Management and Damaged Containers', 15, 3,
'<h2>The Fill Line</h2>
<p>Sharps containers must never be filled above the manufacturer''s fill line — typically around three-quarters full. The reason is mechanical: overfilling causes needles to protrude through the aperture or sit under pressure against the lid, creating a serious injury risk at the exact moment someone attempts closure.</p>

<div class="callout callout-danger">
<h3>Never Press Down</h3>
<p>Never push or shake contents down to make room. Pressing sharps into an overfilled container is one of the highest-risk actions in waste handling — it forces points against your hand through the aperture.</p>
</div>

<h3>Monitoring Fill Levels</h3>
<p>Build fill-line checks into your routine so they never depend on memory:</p>
<ul>
<li><strong>End of each clinic day:</strong> glance at every container; engage temporary closures</li>
<li><strong>Weekly:</strong> note fill level against the line; order replacements if any container will pass the line before the next collection</li>
<li><strong>Monthly audit:</strong> record fill status formally as part of your internal audit (Module 9)</li>
</ul>

<h3>When to Change a Container</h3>
<p>Change the container <strong>when the fill line is reached — never wait until it is completely full</strong> or difficult to close. A container at the fill line is ready for permanent closure; one "completely full" is already an injury hazard.</p>

<h3>If a Container Is Overfilled</h3>
<ol>
<li>Do <strong>not</strong> press contents down or attempt to remove items</li>
<li>Close the container using the temporary closure if possible; if the lid will not engage, do not force it</li>
<li>Place the container inside a secondary rigid container where possible</li>
<li>Label it clearly and contact your waste contractor for guidance before the next collection</li>
</ol>

<h3>If a Container Is Damaged</h3>
<p>A cracked base, a lid that will not lock, or a puncture from within all require the same response:</p>
<ol>
<li><strong>Do not attempt to transfer sharps</strong> to another container</li>
<li>Seal the damaged container within a secondary rigid container if possible — a rigid clinical waste bin or a purpose-made transport box</li>
<li>Label it clearly: damaged container, contents intact, handle with care</li>
<li>Contact your waste contractor for advice on safe handover</li>
</ol>

<h3>If a Container Is Knocked Over</h3>
<p>Module 4 drills this scenario in full, but the fill-line connection matters here: an overfilled or unclosed container knocked off a trolley can scatter sharps. The temporary closure and a stable, bracketed position are your prevention measures.</p>

<h3>Reusable Containers: Worth Considering?</h3>
<p>Reusable containers to BS EN ISO 23907-2 are used in some healthcare settings and may be available from your contractor. They require exchange and reprocessing protocols. For most small aesthetic clinics, single-use containers are simpler; discuss options with your contractor if sustainability targets matter to your practice (Module 10).</p>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now specify, assemble, label, monitor, and retire containers correctly. Module 4 addresses the behaviours at the sharps edge — point-of-use disposal and the end of recapping.</p>
</div>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'The Arm''s Reach Rule', 20, 1,
'<h2>The Single Most Important Behaviour</h2>
<p>The most important behaviour in sharps safety is also the simplest: <strong>dispose of the sharp immediately, at the point of use</strong>. The needle goes from the client''s skin directly into the container — no walking, no setting down, no recapping. Every deviation from that path is where injuries live.</p>

<div class="callout callout-info">
<h3>Why Distance Kills</h3>
<p>Analysis of sharps injuries consistently finds the same pattern: the injury happens <strong>between</strong> use and disposal — while carrying the sharp, while recapping, while the sharp rests temporarily on a surface. Distance from bin to couch is the variable you control.</p>
</div>

<h3>Positioning for Point-of-Use Disposal</h3>
<ul>
<li>Container within <strong>arm''s reach</strong> of the treatment position — on the trolley or in a wall bracket beside the couch</li>
<li>Visible without the practitioner leaving the injection posture</li>
<li>Temporary closure opened at the start of the appointment, engaged at the end</li>
<li>For mobile practice: portable container positioned <strong>before the first injection</strong>, not fetched mid-treatment</li>
</ul>

<h3>The Recapping Prohibition</h3>
<p>The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 prohibit recapping unless a risk assessment has demonstrated it necessary and a safe device is used. In aesthetic practice, there is almost never a legitimate reason to recap.</p>
<p>The common justifications, examined honestly:</p>
<table>
<thead>
<tr><th>Justification</th><th>Reality</th></tr>
</thead>
<tbody>
<tr><td>"The bin is across the room"</td><td>Move the bin. This is a positioning problem, not a recapping justification</td></tr>
<tr><td>"I carry several needles at once"</td><td>Use a kidney dish or tray to <strong>transport uncapped needles safely</strong> to the bin immediately after the appointment — or better, place the bin in reach</td></tr>
<tr><td>"It''s how I was trained"</td><td>Training predates the 2013 Regulations. Practice must now change</td></tr>
<tr><td>"Recapping one-handed is safe"</td><td>It is safer than two-handed but still unnecessary; the Regulations'' default is no recapping at all</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>The Two-Hand Recap</h3>
<p>Two-handed recapping — holding the cap while guiding the needle into it — is the classic cause of self-injury in aesthetic practice. It is prohibited practice and should be named explicitly in your sharps policy as a disciplinary matter.</p>
</div>

<h3>Safe Handling by Sharp Type</h3>
<h4>Hypodermic needles (botulinum toxin, fillers, skin boosters)</h4>
<p>Dispose directly after the final injection of each needle. Do not lay the needle on the couch "for later". If a needle must temporarily rest, use a designated sharps tray — never a gauze pad or couch roll from which it can slide.</p>

<h4>Microblading blades</h4>
<p>Blades are fitted to holders; dispose of the blade into the container using the holder or a compatible removal tool, never fingers. If your holder requires fingers near the blade edge, change holders.</p>

<h4>Microneedling cartridges</h4>
<p>Detach cartridges over the container aperture or with the pen pointed downward toward the bin, so a slipped cartridge falls toward the container, not the couch.</p>

<h4>Cannulas</h4>
<p>Withdraw and dispose directly; cannulas are fully capable of percutaneous injury despite their flexibility.</p>

<h3>Practical Exercise</h3>
<p>Film or observe your next full injection appointment. Count every moment the used sharp is not either in your hand heading directly to the container or already inside it. Every other moment is a redesign target: container position, trolley layout, or habit.</p>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'Dropped Sharps and Spill Response', 15, 2,
'<h2>If a Sharp Is Dropped</h2>
<p>A dropped needle during a busy botulinum toxin appointment is a genuine emergency of the mundane kind — the response must be immediate, correct, and calm:</p>
<ol>
<li><strong>Pause.</strong> Tell the client not to move their hands or feet from the couch</li>
<li><strong>Retrieve with tongs or a suitable tool</strong> if available; if using gloves, use a careful single-handed scoop motion — never stab at the needle</li>
<li><strong>Dispose directly</strong> into the correct container (purple for toxin needles, yellow for other medicinally-contaminated sharps)</li>
<li><strong>Inspect the floor area</strong> — needles can bounce and roll further than expected, under couches and trolleys</li>
<li><strong>Check yourself:</strong> gloves off, inspect hands and feet for any unnoticed injury; if any contact with skin is suspected, go straight to the needlestick protocol (Module 5)</li>
<li><strong>Note the incident</strong> in your practice records even when no injury occurred — near-misses are your best data</li>
</ol>

<div class="callout callout-warning">
<h3>The Client''s Role</h3>
<p>Tell clients at the start of treatment: "If anything falls, please keep still and tell me — don''t try to catch it." Clients reaching for dropped sharps is a real injury pattern, and a five-second briefing eliminates it.</p>
</div>

<h2>If a Container Is Knocked Over</h2>
<ol>
<li>Do not grab at it — let it settle</li>
<li>With the temporary closure engaged, a compliant container should not release contents; inspect the aperture and floor regardless</li>
<li>If contents have spilled: clear the area, retrieve sharps with tools (never bare hands), place them in a replacement container, and disinfect the floor per your cleaning protocol</li>
<li>Investigate cause: was the closure engaged? Was the container on an unstable surface? Fix the cause, not just the mess</li>
</ol>

<h3>A Needle Found in an Unexpected Location</h3>
<p>A needle found on the floor after a client has left, in laundry, in general waste, or in a treatment-room bin is a serious event:</p>
<ol>
<li>Retrieve with tools into the correct container</li>
<li><strong>Do not handle general waste or laundry further</strong> until it has been checked — a missed needle in laundry injures exactly the people your system should protect</li>
<li>Document: when found, where, which treatment likely produced it, and how it escaped the system</li>
<li>Review the escape route: was a needle left on a tray that entered general waste? Was a container bypassed at the point of use?</li>
<li>Record as a near-miss with corrective actions, and brief the team</li>
</ul>

<h3>Scenario Drills</h3>
<p>Run these three scenarios with your team annually. Ask each person to describe their exact first three actions:</p>
<table>
<thead>
<tr><th>Scenario</th><th>Key Test Point</th></tr>
</thead>
<tbody>
<tr><td>Dropped toxin needle mid-appointment</td><td>Client brief, tool retrieval, correct purple-stream disposal, self-check</td></tr>
<tr><td>Container knocked off trolley during cleanup</td><td>Let settle, closure check, spill procedure if needed, cause review</td></tr>
<tr><td>Needle found in general waste bin at day''s end</td><td>Stop further waste handling, retrieve safely, document near-miss, trace escape route</td></tr>
</tbody>
</table>

<h3>Building the Habits</h3>
<ul>
<li>Point-of-use disposal is the norm because the container is always in reach — make position the fix, not willpower</li>
<li>Temporary closures engaged between every appointment — make it part of the room-reset ritual alongside changing couch roll</li>
<li>Near-misses are welcomed reports, never blame events — the practice that hears about near-misses is the one that avoids injuries</li>
</ul>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Room Carrying',
   'Mobile Practice and Shared-Room Challenges', 15, 3,
'<h2>Mobile Aesthetic Practice</h2>
<p>Mobile injectors face the sharps challenge at its hardest: no fixed disposal point, unfamiliar rooms, and the temptation to transport capped needles home "for later". The standards do not relax because you travel — they are harder to meet, so your system must be tighter.</p>

<h3>The Mobile Kit</h3>
<ul>
<li><strong>Portable BS EN ISO 23907-compliant containers</strong> in every stream your treatments require (typically purple and yellow)</li>
<li>Containers positioned and opened <strong>before the first injection</strong> — on a stable surface at arm''s reach of the treatment chair</li>
<li>A rigid transport case for used containers — car floors and footwells are not secure storage</li>
<li>A spill kit: gloves, tongs, disinfectant wipes, and a spare container</li>
</ul>

<div class="callout callout-danger">
<h3>Never Transport Loose Sharps</h3>
<p>Used sharps must enter a compliant container at the client''s premises, before you leave. A shoebox, a drinks bottle, or a sealed glove bag in your car boot is not a sharps container — it is a future injury and, if found, a waste duty breach traceable to you.</p>
</div>

<h3>Home as a Base</h3>
<p>If you work mobile and store sealed containers at home before collection: they must be in secure storage inaccessible to children, visitors, and household members, and your waste contract must cover collection from your declared base address.</p>

<h3>Shared Rooms and Rent-a-Chair Practices</h3>
<p>Where several practitioners share a room, sharps systems fail through diffusion of responsibility. Prevent this:</p>
<ul>
<li><strong>One container set per treatment position</strong>, each assembled, dated, and signed by name — ownership is visible</li>
<li>Each practitioner responsible for engaging the temporary closure at the end of their own appointment</li>
<li>A shared-room reset checklist completed daily by the last practitioner of the day</li>
<li>Fill-line responsibility named: when a container reaches the line, the person who closes it also labels and stores it</li>
</ul>

<h3>Cleaning Staff and Non-Clinical Personnel</h3>
<p>Receptionists and cleaners are exposed to your sharps decisions even though they never inject. Protect them:</p>
<ul>
<li>Sharps must <strong>never</strong> appear in general waste, recycling, or laundry — every escape is a near-miss to record</li>
<li>Cleaning staff must be told: if you find a needle, do not touch it; report it to the clinic lead who retrieves it with tools</li>
<li>Include non-clinical staff in your needlestick first-aid briefing — they are statistically among the most exposed to found sharps</li>
</ul>

<h3>The Daily Reset Ritual</h3>
<p>End every clinic day with a two-minute check that becomes automatic:</p>
<ol>
<li>Every container: temporary closure engaged, below the fill line</li>
<li>No sharps on trolleys, trays, couches, or in kidney dishes</li>
<li>General waste bags visually checked before tying — sharps in general waste is a system failure to record</li>
<li>Sealed containers moved to secure storage</li>
</ol>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>Point-of-use disposal, no recapping, calm drill responses for dropped sharps, and a system that protects everyone who shares your space. Module 5 turns to the worst day: the needlestick injury itself.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-aesthetic-practices'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

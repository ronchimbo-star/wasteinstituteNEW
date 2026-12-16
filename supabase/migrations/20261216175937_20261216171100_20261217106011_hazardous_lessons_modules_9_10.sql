/*
# Populate lessons for Managing Hazardous Waste (Tattoo & Piercing Studios) modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "Managing Hazardous Waste in Tattoo & Piercing Studios" course, matching the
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
  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Studio Carrying',
   'Why Recapping and Carrying Cause Injuries', 20, 1,
'<h2>The Two Behaviours Behind Most Studio Injuries</h2>
<p>Nearly every avoidable sharps injury in a tattoo or piercing studio traces to one of two behaviours: <strong>recapping</strong> a needle, or <strong>carrying</strong> a used sharp to a distant container. Both convert the controlled moment — the needle leaving skin — into a fumbling, distracted one. In a hazardous-waste studio the stakes compound: the sharp may also carry chemical residue, and the client roster may mean unknown bloodborne virus status.</p>

<h3>Why Recapping Is Banned</h3>
<p>Recapping requires the two hands that just handled a contaminated sharp to guide a needle point back into a small plastic opening — by feel, often one-handed, always with the cap wobbling. Health and safety guidance for tattooing is unambiguous: needles go from skin to sharps container with <strong>no recapping and no intermediate handling</strong>.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The safe sequence is one motion: <strong>sharp out of skin → straight into the container</strong>. Every intermediate step — a cap, a bench, a walk, a pause — is a deviation from the safe system of work you are legally expected to maintain.</p>
</div>

<h3>Why Carrying Is the Quiet Killer</h3>
<ul>
<li>A cartridge or needle held in the non-dominant hand while the other hand tidies is one reflex from injury</li>
<li>Used sharps laid on the bench "for a second" get swept into cloths or brushed to the floor</li>
<li>Walking to a shared bin means passing clients, trolleys, cables with an open contaminated sharp</li>
<li>Accumulated used sharps in a tray create a loose pile of needle points that moves unpredictably</li>
</ul>

<h3>Where the Law Sits</h3>
<table>
<thead>
<tr><th>Obligation</th><th>Source</th><th>Studio Meaning</th></tr>
</thead>
<tbody>
<tr><td>Safe system of work</td><td>Health and Safety at Work etc. Act 1974</td><td>Written disposal routine: point-of-use, no recapping</td></tr>
<tr><td>Suitable receptacles at point of use</td><td>Local authority byelaws</td><td>Compliant container at every station</td></tr>
<tr><td>Risk assessment</td><td>Management of Health and Safety at Work Regulations 1999</td><td>Disposal sequence assessed and documented</td></tr>
<tr><td>COSHH control</td><td>COSHH 2002</td><td>Exposure controls include handling contaminated sharps and chemical residue</td></tr>
<tr><td>Report and investigate</td><td>RIDDOR 2013</td><td>Sharps injuries assessed for reportability; accident book always</td></tr>
</tbody>
</table>

<h3>The Reframe That Changes Behaviour</h3>
<p>Artists recap because it feels tidier or safer before cleaning. Reframe it: a used needle sitting uncapped in an open container is <strong>safer</strong> than the same needle recapped and carried. The container is the safety device — not the cap. When a whole studio internalises this, the behaviour change sticks.</p>

<h3>Practical Exercise</h3>
<p>Write down your current disposal sequence exactly as it happens — including any "occasional" recapping or carrying. Mark every step that fails the one-motion principle. That list is your gap analysis for the replacement routine in the next lesson.</p>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Studio Carrying',
   'Building the One-Motion Disposal Routine', 15, 2,
'<h2>The Standard Sequence</h2>
<ol>
<li><strong>Finish the pass.</strong> Withdraw the needle from the skin.</li>
<li><strong>Move directly to the container.</strong> Eyes on the needle point; aperture already open.</li>
<li><strong>Drop, do not push.</strong> Release the sharp into the aperture; never press contents down or push with a finger.</li>
<li><strong>Engage temporary closure</strong> when stepping away or finishing.</li>
<li><strong>Gloves off, hands washed</strong> per infection control procedure.</li>
</ol>

<h3>Handling Setups, Changes, and Piercing Tools</h3>
<ul>
<li><strong>Mid-session needle changes:</strong> old cartridge/needle to the container before the new one opens — never both in hand</li>
<li><strong>Piercing needles:</strong> straight from the ear/skin to the container; receiving tubes and used clamps (if single-use) follow</li>
<li><strong>Reusable grips, tips, tubes, clamps:</strong> to the reprocessing container — never loose in a pocket or tray</li>
<li><strong>Razors (site prep):</strong> straight to the sharps container — never a bag</li>
<li><strong>Broken cartridges or dropped needles:</strong> tongs or scoop card, never gloved fingers; the tool goes into the container with the sharp</li>
</ul>

<h3>What To Do When the Routine Breaks</h3>
<table>
<thead>
<tr><th>Situation</th><th>Safe Response</th></tr>
</thead>
<tbody>
<tr><td>Sharp dropped mid-procedure</td><td>Everyone freezes; recover with tongs/scoop into container; clean per procedure</td></tr>
<tr><td>Container not reachable</td><td>Hold point-down, step to the container — never lay it down, never hand it over</td></tr>
<tr><td>Sharp stuck in gauze</td><td>Lift the whole item, point uppermost, into the container entire</td></tr>
<tr><td>Client moves during disposal</td><td>Pause, steady, complete the motion — never rush disposal</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Never Recap — Including "Just to Move It"</h3>
<p>Every exemption artists invent — moving to the bin, tidying the trolley, protecting a colleague — has the same answer: bring the container closer, or hold point-down and carry directly. Recapping to solve a positioning problem means the positioning is wrong. Fix Module 4''s positioning rules instead.</p>
</div>

<h3>Writing It Into Your System</h3>
<ul>
<li>The five-step sequence, word for word, in your written waste and infection control procedures</li>
<li>"No recapping, no benching, no carrying" as a specific clause in guest artist agreements</li>
<li>Sequence displayed beside every sharps container — the notice is evidence a safe system existed</li>
</ul>

<h3>Practical Exercise</h3>
<p>Self-audit tomorrow: tick the five steps mentally at every disposal. Note any skipped step and why. Most artists discover the failure is step 2 — the container was not actually in reach. Fix the positioning and the routine fixes itself.</p>'),

  ('Point-of-Use Disposal and Safe Handling: Eliminating Recapping and Cross-Studio Carrying',
   'Sharps Injury Response, Reporting, and Drills', 15, 3,
'<h2>First Aid: The First Two Minutes</h2>
<ol>
<li><strong>Encourage bleeding gently</strong> under running water — do not scrub</li>
<li><strong>Wash</strong> with soap and running water for two minutes</li>
<li><strong>Do not suck</strong> the wound</li>
<li><strong>Dry and cover</strong> with a waterproof dressing</li>
<li><strong>Seek urgent medical advice</strong> — occupational health, GP, or A&E — time-sensitive preventive treatment (notably hepatitis B) may be available</li>
</ol>
<p>Blood or ink splashes to eyes, mouth, or broken skin: irrigate thoroughly and follow the same reporting path. Chemical splashes to eyes: eyewash 10+ minutes and urgent medical attention — Module 8''s exposure table.</p>

<h3>Documentation and Reporting</h3>
<ul>
<li>Every injury recorded in the <strong>accident book</strong> — however minor</li>
<li>Record the client and circumstances so exposure risk can be assessed</li>
<li>A <strong>RIDDOR 2013</strong> report to HSE is required where a sharps injury involves a needle known to contain blood contaminated with a bloodborne virus (hepatitis B, hepatitis C, or HIV) — assess each case against current HSE guidance</li>
<li>Follow-up action recorded, with the system cause identified</li>
</ul>

<div class="callout callout-danger">
<h3>Do Not Investigate Alone</h3>
<p>A needlestick from a client of unknown status is a medical event, not a studio matter — the injured person sees a clinician the same day. The system investigation happens afterwards, and always ends with "which of the five steps was skipped, and why?"</p>
</div>

<h3>Learning From Every Injury</h3>
<p>Every injury and near-miss traces to a skipped step or a positioning failure. Feed the finding back: move the container, add a mount, re-brief the team, update the procedure. Studios treating injuries as system failures rather than personal failures stop having them.</p>

<h3>Team Drills</h3>
<ul>
<li><strong>Monthly spot-check:</strong> one disposal per artist observed against the five steps</li>
<li><strong>Quarterly drill:</strong> dropped-sharp scenario; freeze-recover-clean confirmed</li>
<li><strong>Induction drill:</strong> every new artist (and guest) demonstrates point-of-use disposal before the first paid session</li>
<li><strong>Post-injury re-brief:</strong> whole team within a week, change made visible</li>
</ul>

<h3>Your Injury Response Checklist</h3>
<ol>
<li>First aid steps posted visibly (washroom door)</li>
<li>Accident book accessible and used</li>
<li>Named urgent medical contact kept with the first aid kit</li>
<li>RIDDOR decision recorded for every injury, even "not reportable"</li>
<li>Written follow-up: cause, system change, team briefing — dated and signed</li>
</ol>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>Behaviours are locked: point-of-use disposal, no recapping, no carrying, practiced injury and exposure response across all streams. Module 10 designs the studio layout that makes these behaviours automatic.</p>
</div>'),

  ('Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'Anatomy of a Compliant Workstation', 20, 1,
'<h2>The Workstation Is the Waste System</h2>
<p>Compliance is won or lost at the chair and the piercing bed. Every correct decision — sharp into container, wipe into yellow, ink cap never rinsed — is either made easy by the station layout or made hard by it. This module turns your four-stream system into physical layout.</p>

<div class="callout callout-info">
<h3>Design Principle</h3>
<p><strong>Make the right action the easy action.</strong> Disposal taking longer than two seconds, or requiring standing, turning, or opening a drawer, guarantees improvisation — and improvisation is where injuries and misclassification are born.</p>
</div>

<h3>Every Workstation Needs</h3>
<table>
<thead>
<tr><th>Item</th><th>Placement</th><th>Rule</th></tr>
</thead>
<tbody>
<tr><td>Sharps container (3–5 L)</td><td>Bench/wall mount, arm''s reach</td><td>Temporary closure between clients; label complete</td></tr>
<tr><td>Clinical pedal bin (yellow-lined)</td><td>Beside the trolley, no standing required</td><td>Pedal, lidded, washable</td></tr>
<tr><td>Waste ink route</td><td>Caps/pots to clinical bin, or designated waste ink container</td><td>Three nevers enforced</td></tr>
<tr><td>Classification notice</td><td>Facing the artist at the disposal point</td><td>Your studio''s six-step tree, laminated</td></tr>
<tr><td>Caddy</td><td>At the station</td><td>Spare yellow liners, tape, marker, tongs</td></tr>
</tbody>
</table>

<h3>The Piercing Station Difference</h3>
<p>Piercing rooms carry the same kit plus procedure-specific realities:</p>
<ul>
<li><strong>Higher sharps turnover</strong> — needles, receiving tubes, clamps; container size/cadence adjusted</li>
<li><strong>Long instruments</strong> — clamps and forceps need a container aperture and depth they cannot bridge or protrude from</li>
<li><strong>Two-operator workflow</strong> — where an assistant handles tools, both must know the routine; the assistant''s disposal is the artist''s responsibility too</li>
<li><strong>Bedside positioning:</strong> container mounted at the head of the bed on the operator''s sharps side, not on a side table behind</li>
</ul>

<h3>Layout Mistakes That Create Risk</h3>
<ul>
<li><strong>Stream bins side by side</strong> without colour/position differentiation — closest-bin errors guaranteed</li>
<li><strong>Container on movable surfaces</strong> — mid-session station moves take open containers with them</li>
<li><strong>Container behind the operator</strong> — the turn-and-bench moment</li>
<li><strong>One container shared across rooms</strong> — cross-studio carrying by design</li>
<li><strong>Fill lines hidden</strong> by stickers or cloths</li>
</ul>

<h3>A Layout That Works</h3>
<p>Tattoo station: trolley at the working side, sterile setup zone kept separate; sharps container mounted at the trolley end on the artist''s sharps-hand side, aperture facing them; yellow pedal bin beside the trolley leg. Piercing bed: same arrangement at the head of the bed. Every disposal completes without standing or turning away from the client.</p>

<h3>Practical Exercise</h3>
<p>Photograph each station from the operator''s working position. Mark container, clinical bin, other streams, and their distances. Circle any violation of the two-second rule — that is your rebuild list.</p>'),

  ('Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'Equipping, Stocking, and Maintaining Stations', 15, 2,
'<h2>The Station Setup Sequence</h2>
<ol>
<li><strong>Assemble and label</strong> the sharps container; engage temporary closure</li>
<li><strong>Line</strong> the clinical pedal bin; position tiger and chemical points per your layout</li>
<li><strong>Position</strong> everything per point-of-use rules</li>
<li><strong>Mount</strong> the classification notice where the artist actually looks</li>
<li><strong>Stock</strong> the caddy: liners, tape, marker, tongs/spill card</li>
<li><strong>Walk the disposal path</strong> — every stream reachable from the working position</li>
<li><strong>Sign off</strong> the station in the waste log</li>
</ol>

<h3>Stocking Levels</h3>
<table>
<thead>
<tr><th>Supply</th><th>Minimum</th><th>Reorder Trigger</th></tr>
</thead>
<tbody>
<tr><td>Yellow clinical liners</td><td>2 spare per station</td><td>Fewer than 2</td></tr>
<tr><td>Tiger liners (where used)</td><td>2 spare per point</td><td>Fewer than 2</td></tr>
<tr><td>Spare sharps container</td><td>1 sealed per studio</td><td>Opened for use</td></tr>
<tr><td>Labels/markers</td><td>1 per station caddy</td><td>Dry/out</td></tr>
<tr><td>Recovery tool (tongs/scoop)</td><td>1 per studio</td><td>Used — replaced same day</td></tr>
<tr><td>Spill kit components</td><td>Blood + chemical kits</td><td>Any component used</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Recovery Tool Rule</h3>
<p>Tongs and scoop cards exist so a dropped sharp is never recovered by gloved fingers. They are single-use-after-recovery: once used on a contaminated sharp, the tool goes into the sharps container with the needle, and is replaced the same day. A studio without a working recovery tool will, eventually, use fingers.</p>
</div>

<h3>Maintaining Stations Over Time</h3>
<ul>
<li><strong>Daily (closing):</strong> fill levels, closures, bags sealed/labelled/moved, bins wiped, chemical containers checked</li>
<li><strong>Weekly:</strong> sign-off check — notices, caddies, mounts, recovery tool</li>
<li><strong>Monthly:</strong> bag audits (yellow and tiger), spill drill, one disposal per artist observed</li>
<li><strong>Quarterly:</strong> container sizes vs actual fill rates; notices vs new products/services</li>
</ul>

<h3>Handling Refits, Renovations, and Guests</h3>
<ul>
<li><strong>Refit/deep clean:</strong> all waste containers sealed and removed before outside workers enter</li>
<li><strong>New station:</strong> full kit before the first paid session — never "once we see how busy"</li>
<li><strong>Guest artists:</strong> walked through the four-stream station kit and the five-step routine before their first session; noted in the guest agreement</li>
</ul>

<h3>Practical Exercise</h3>
<p>Build the station sign-off sheet: one page, every station, every required item, tick boxes. Run the first sign-off with all artists present and file it — inspection evidence from day one.</p>'),

  ('Setting Up Waste Stations at Each Workstation: Practical Studio Layout',
   'Flow, Storage Access, and the Studio-Level View', 15, 3,
'<h2>Waste Flow Through the Studio</h2>
<ol>
<li><strong>Point of use:</strong> sharps to container, consumables to the correct lane bin</li>
<li><strong>Sealing point:</strong> bags swan-necked and labelled; sharps locked at the fill line; chemical containers sealed and labelled</li>
<li><strong>Transport within the studio:</strong> sealed bags carried by hand; containers upright by the handle</li>
<li><strong>Secure storage:</strong> locked, cleanable, biohazard-signed — Module 11''s subject</li>
<li><strong>Collection:</strong> registered carrier, correct notes (transfer and consignment), copies retained</li>
</ol>

<h3>Designing the Flow Into the Floorplan</h3>
<ul>
<li>The station-to-storage route passes <strong>no client-facing space</strong> where practical</li>
<li>Storage reachable without carrying waste through the kitchen or washroom</li>
<li>Dedicated labelled spot for sealed sharps containers — above floor level, stable, never stacked loose</li>
<li>Chemical storage on the route or adjacent — chemicals move less often, but move with the same discipline</li>
<li>External collection points locked and shaded; nothing stored outside overnight with uncontrolled access</li>
</ul>

<div class="callout callout-info">
<h3>The One-Route Rule</h3>
<p>Waste takes exactly one route: station → sealing → storage → carrier. A bag taking a shortcut — reception bin, shared skip, fire-door pile — is a second, uncontrolled waste system. Inspectors who find waste in the wrong place assume there are more problems than the one visible.</p>
</div>

<h3>Multi-Storey and Shared-Building Studios</h3>
<ul>
<li><strong>Stairs:</strong> sealed bags one at a time; never stacked on steps; containers by the handle, upright</li>
<li><strong>Shared buildings:</strong> written agreement that your clinical waste never enters shared bins or communal areas — mixed building waste is a trace-back trap</li>
<li><strong>Landlord collections:</strong> a landlord''s trade waste contract never covers your clinical or chemical streams — yours alone</li>
</ul>

<h3>Your Studio-Level Checklist</h3>
<ol>
<li>Every station has the full kit, signed off in the log</li>
<li>One route from stations to storage, avoiding client-facing space</li>
<li>Storage locked, signed, cleanable, dedicated sharps shelf</li>
<li>No waste in shared building bins or external skips</li>
<li>Guest artists inducted before their first session</li>
<li>The waste map posted in the staff area, current</li>
</ol>

<h3>Practical Exercise</h3>
<p>Draw your waste flow map and mark anywhere waste could enter a second route. Eliminate each: move a bin, lock a door, remove the option. Post the map.</p>

<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>Stations are built, stocked, signed off, and connected by one route to secure storage. Module 11 covers that storage in depth — security, labelling, the collection handover, and the paperwork that proves it all.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'managing-hazardous-waste-tattoo-piercing-studios'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
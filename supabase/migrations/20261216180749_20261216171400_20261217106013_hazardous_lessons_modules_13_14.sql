/*
# Fix missing lessons in Managing Hazardous Waste course, module 13

1. Purpose
   Two lessons for module 13 ("Common Mistakes and How to Avoid Them: Real-World
   Tattoo Studio Scenarios") of the managing-hazardous-waste-tattoo-piercing-studios
   course were skipped by an earlier migration because the module title reference
   was slightly wrong, so the join matched nothing. This migration inserts them.

2. Changes
   - `lessons`: 2 rows (display_order 2 and 3) inserted for the module matched by
     course slug + module title, only when not already present.

3. Idempotency
   - NOT EXISTS guard on module + lesson title; safe to re-run.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Common Mistakes and How to Avoid Them: Real-World Tattoo Studio Scenarios',
   'Scenario Walkthroughs: What Went Wrong and Why', 15, 2,
'<h2>Five Real-World Scenarios</h2>
<p>Work each scenario before reading the analysis — the point is to practise the diagnostic, not to memorise answers.</p>

<h3>Scenario 1: The Rejected Collection</h3>
<p>A carrier refuses three yellow bags: they are labelled but the driver notes a leaking bag and an unlabelled chemical drum mixed among them.</p>
<p><strong>What went wrong:</strong> the leaking bag means sealing at three-quarters was missed or the liner failed — closing routine drift; the chemical drum in the clinical pile means the chemical route was never separated at the sealing point.</p>
<p><strong>The fix:</strong> re-brief the closing routine; chemical containers get a dedicated labelled spot with their own collection trigger; log the rejection and the fixes.</p>

<h3>Scenario 2: The Trace-Back Letter</h3>
<p>The studio receives an Environment Agency letter: bags identifiable as theirs were fly-tipped two towns over.</p>
<p><strong>What went wrong:</strong> possibly nothing — the producer is interviewed precisely to test whether their documentation is complete. The studio that produces consignment/transfer notes, the contract, verification records, and the log closes the matter in one meeting. The studio that cannot becomes part of the investigation.</p>
<p><strong>The fix:</strong> this is why the documentation system (Module 12) exists. Rehearse the five-minute document pull.</p>

<h3>Scenario 3: The Apprentice''s Needlestick</h3>
<p>An apprentice sustains a needlestick from a client''s used cartridge — they had laid the cartridge on the bench during a break, then grabbed it with gauze while tidying.</p>
<p><strong>What went wrong:</strong> the benching (step 2 of the five-step routine skipped), plus no recovery tool protocol — fingers/gauze on a contaminated sharp.</p>
<p><strong>The fix:</strong> first aid and medical assessment for the apprentice; RIDDOR assessment; accident book; full re-brief; the station layout reviewed — the container was out of reach during the break, which is a positioning failure, not a personal one.</p>

<h3>Scenario 4: The EHO Finding</h3>
<p>An inspection finds: no written waste procedures, sharps container two-thirds past the fill line, and an unlocked storage room with a missing biohazard sign.</p>
<p><strong>What went wrong:</strong> three separate system gaps — no policy ever written, no closing routine, no storage discipline. Each converts an otherwise good studio into an enforcement conversation.</p>
<p><strong>The fix:</strong> the full compliance file built in this course, the closing routine, the storage standard — all implemented within a week, with before/after photos logged as corrective evidence.</p>

<h3>Scenario 5: The Pigment in the Pipes</h3>
<p>The water company contacts the landlord about pigment discharges in the drain network traced to the studio''s unit.</p>
<p><strong>What went wrong:</strong> cap-rinsing at the washroom sink — the habit the three nevers exist to break.</p>
<p><strong>The fix:</strong> gauze-capture routine, waste ink container where the contractor supplies one, the written drain rule, and a logged re-brief of every artist.</p>

<div class="callout callout-warning">
<h3>The Common Thread</h3>
<p>In every scenario, the failure was <strong>preceded by a system gap someone could have closed quietly</strong> — a routine, a layout fix, a written rule. The lesson: your monthly audit is not bureaucracy; it is the quiet closing of gaps before they become letters, findings, or injuries.</p>
</div>

<h3>Practical Exercise</h3>
<p>Pick the scenario closest to your current weak spot. Write its fix as a dated audit action with an owner. Then run the five-minute document pull (Scenario 2''s rehearsal) this week.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Tattoo Studio Scenarios',
   'Building Mistake-Proofing Into Your Studio', 15, 3,
'<h2>From Mistakes to Defences</h2>
<p>Each common mistake has a <strong>system-level defence</strong> that makes it hard to commit, not just easy to remember not to:</p>
<table>
<thead>
<tr><th>Mistake</th><th>Mistake-Proofing Defence</th></tr>
</thead>
<tbody>
<tr><td>Clinical in black bags</td><td>Black bins physically out of the disposal zone; only correct-coloured bags stocked at stations</td></tr>
<tr><td>Ink down the drain</td><td>No sinks in treatment rooms; gauze capture stocked at the washroom</td></tr>
<tr><td>Recapping</td><td>Container mounted in reach at every station; notice displayed</td></tr>
<tr><td>Overfilling</td><td>Right-sized containers; fill line visible; closing check</td></tr>
<tr><td>Unlabelled bags</td><td>Markers at stations; labelling step inside the sealing routine</td></tr>
<tr><td>Propped storage door</td><td>Self-closer or coded lock</td></tr>
<tr><td>Unfiled notes</td><td>File lives at handover point; filing is part of the collection routine</td></tr>
<tr><td>Chemical co-storage</td><td>Bunded trays per product group; SDS Section 7 checked at purchase</td></tr>
<tr><td>Adulterated tiger bags</td><td>Tiger bins sited away from stations; monthly purity scan</td></tr>
<tr><td>Uninducted guests</td><td>Induction clause in the guest agreement; no record, no session</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Design Question</h3>
<p>For every rule in your studio, ask: <strong>"what makes the wrong action physically harder than the right one?"</strong> A reminder fades by October; a moved bin lasts forever. Audit each defence annually — layouts change, and defences drift with them.</p>
</div>

<h3>Your Mistake-Proofing Review</h3>
<ol>
<li>List your studio''s three most likely mistakes (from the self-diagnosis lesson)</li>
<li>For each, identify the system defence — not the reminder — that would make it hard to commit</li>
<li>Implement what you can this week; schedule the rest with owners and dates</li>
<li>Re-check the defences at the quarterly audit</li>
</ol>

<div class="callout callout-info">
<h3>Module 13 Complete</h3>
<p>You can now diagnose your studio against the twelve common failures, work real scenarios to their root causes, and build mistake-proofing defences into the layout itself. Module 14 — the final module — closes the loop with the audit system, inspection readiness, and the compliance calendar that keeps everything running.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'managing-hazardous-waste-tattoo-piercing-studios'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

/*
# Populate lessons for Infection Control (Podiatry) course modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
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
  ('Cleaning, Disinfection, and Sterilisation: What to Use, When, and on What',
   'The Three Levels: Clean, Disinfect, Sterilise', 20, 1,
'<h2>Three Words, Three Different Results</h2>
<p>Cleaning removes visible dirt. Disinfection kills most microorganisms. Sterilisation kills all microorganisms, including spores. Using the wrong method for the wrong item wastes time, damages equipment, and fails to protect patients — and the three terms are constantly confused in practice.</p>

<table>
<thead>
<tr><th>Level</th><th>What It Does</th><th>Typical Method</th><th>Kills Spores?</th></tr>
</thead>
<tbody>
<tr><td><strong>Cleaning</strong></td><td>Removes visible dirt, debris, and most microorganisms physically</td><td>Detergent and warm water; manual scrubbing</td><td>No</td></tr>
<tr><td><strong>Disinfection</strong></td><td>Kills most microorganisms on surfaces — not a guaranteed kill</td><td>Disinfectant solutions per manufacturer contact times</td><td>No</td></tr>
<tr><td><strong>Sterilisation</strong></td><td>Kills or removes <strong>all</strong> microorganisms, including spores</td><td>Autoclave (steam under pressure) or other validated method</td><td>Yes</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>The Sequencing Rule</h3>
<p><strong>Cleaning must happen before disinfection or sterilisation.</strong> You cannot disinfect or sterilise a dirty surface: residual organic matter shields microorganisms from the agent. A nipper that goes into the autoclave with keratin still in the joint hinge comes out with the keratin — and whatever it protected — intact. Clean first, every time, no exceptions.</p>
</div>

<h3>What Each Level Applies To in Podiatry</h3>
<table>
<thead>
<tr><th>Item Category</th><th>Required Level</th><th>Rationale</th></tr>
</thead>
<tbody>
<tr><td>Instruments that penetrate skin or contact blood (blades, needles, surgical nippers)</td><td>Sterilisation before use</td><td>Entry-point contact — highest risk</td></tr>
<tr><td>Reusable instruments contacting tissue (nippers, clippers, forceps)</td><td>Clean + sterilise between patients</td><td>Blood/tissue contact routine</td></tr>
<tr><td>Equipment contacting intact skin (drill handpieces, rests)</td><td>Clean + disinfect between patients</td><td>Lower risk, still a transmission route</td></tr>
<tr><td>Surfaces and couches</td><td>Clean + disinfect between patients</td><td>Reservoir control</td></tr>
<tr><td>Floors, walls, sinks</td><td>Cleaning, at least daily</td><td>Environmental hygiene</td></tr>
</tbody>
</table>

<h3>Cleaning Technique</h3>
<ul>
<li>Use <strong>detergent and warm water</strong> — not disinfectant alone; detergent lifts organic debris so it can be rinsed away</li>
<li>Manual cleaning: submerged where possible, brush along flutes and joints, never splashing (aerosol risk)</li>
<li>Inspect after cleaning: any visible residue means re-clean — inspection is part of cleaning</li>
<li>Dry before disinfection or packaging; residual water dilutes agents and wrecks autoclave efficacy</li>
</ul>

<h3>Disinfection Technique</h3>
<ul>
<li>Choose a disinfectant appropriate to the surface and the organisms of concern — follow the manufacturer''s <strong>contact time</strong> exactly; a wipe-and-dry in ten seconds is not disinfection for a product needing two minutes</li>
<li>Respect dilution and shelf-life: expired or over-diluted solutions are decoration</li>
<li>Ventilate per instructions; store safely away from patients and children</li>
</ul>

<h3>Sterilisation: The Autoclave</h3>
<p>Steam sterilisation under pressure is the standard for podiatry instruments. Its essentials:</p>
<ul>
<li><strong>Validated cycles</strong> — the machine must be installed, qualified, and periodically revalidated; your service records prove this</li>
<li><strong>Correct loading:</strong> clean, dry, unpacked or appropriately pouched instruments; steam must reach every surface — closed boxes and crowded trays fail sterility</li>
<li><strong>Cycle records:</strong> every cycle logged (Module 9 covers the log detail)</li>
<li><strong>Sterile storage:</strong> processed instruments stored dry, sealed, dated, and rotated</li>
</ul>

<div class="callout callout-info">
<h3>The Practical Test</h3>
<p>Ask for any item in your room: "Does it contact blood or break skin?" Yes → sterile before use. "Intact skin only?" → clean and disinfect. "Neither?" → clean. If you cannot answer, the item defaults to the highest plausible level until you can.</p>
</div>

<h3>Practical Exercise</h3>
<p>Take your Module 2 instrument inventory and add a "required level" column if you have not already. Then take ten items at random and verify the actual method used on them yesterday matched the required level. Any mismatch is your first fix.</p>'),

  ('Cleaning, Disinfection, and Sterilisation: What to Use, When, and on What',
   'Rotary Burrs, Drills, and Other Decontamination Hard Cases', 15, 2,
'<h2>The Instruments That Fight Back</h2>
<p>Some podiatry instruments resist decontamination by design. This lesson gives you protocols for the hard cases — where "just wipe it down" fails silently.</p>

<h3>Rotary Burrs and Drill Bits</h3>
<p>Rotary burrs are particularly difficult to clean: their <strong>flutes, grooves, and textured surfaces retain debris and microorganisms</strong> — keratin, blood, fungal material. Three protocol points:</p>
<ol>
<li><strong>Follow the manufacturer''s validated instructions</strong> exactly — reprocessing a burr without validation is a hope, not a method. Many burrs are designed single-use; respect that</li>
<li><strong>Clean mechanically:</strong> dedicated burr brushes, along the flutes, under magnification; inspect every flute after cleaning</li>
<li><strong>Sterilise only if validated</strong> for the burr material — some coatings degrade under autoclave conditions; an invalidated cycle destroys both the burr and the assurance</li>
</ol>

<div class="callout callout-warning">
<h3>The Visual Cleanliness Trap</h3>
<p>A burr that <em>looks</em> clean is not microbiologically clean. Debris trapped in flutes is invisible at working distance. The only defensible standards are: validated reprocessing followed to the letter, or single-use disposal. There is no third option of "looks fine, reuse it".</p>
</div>

<h3>The Drill Handpiece</h3>
<p>The motor housing cannot be immersed. Protocol: <strong>clean and disinfect the exterior between patients</strong> with a compatible wipe, paying attention to the collet area where dust accumulates. If the manufacturer permits, the collet and removable parts are cleaned per instructions. Never immerse, never autoclave a handpiece that is not designed for it.</p>

<h3>Instruments With Hinged Joints (Nippers, Cutters, Forceps)</h3>
<ul>
<li>Clean <strong>open</strong> — debris hides in closed joints</li>
<li>Ultrasonic cleaning (where your decontamination setup includes it) reaches joint interiors; follow the unit''s instructions and change solutions as directed</li>
<li>Inspect the hinge under light: pitting or retained debris means the instrument fails inspection — retire it</li>
</ul>

<h3>Dust Extraction Equipment</h3>
<p>Drill dust filters and extraction hoods accumulate the very material you are containing — contaminated keratin and microorganisms. Treat filter maintenance as decontamination: change or clean per manufacturer instructions, wearing gloves and mask, and dispose of used filters into the correct stream (clinical where infection is involved or contamination is significant).</p>

<h3>The Decontamination Product Guide</h3>
<table>
<thead>
<tr><th>Task</th><th>Agent</th><th>Key Discipline</th></tr>
</thead>
<tbody>
<tr><td>Manual instrument cleaning</td><td>Enzymatic or neutral detergent, warm water</td><td>Full immersion; brush flutes/joints; inspect after</td></tr>
<tr><td>Surface cleaning between patients</td><td>Detergent wipe, then disinfectant wipe</td><td>Contact time honoured</td></tr>
<tr><td>Handpiece exterior</td><td>Manufacturer-compatible disinfectant wipe</td><td>No immersion; collet attention</td></tr>
<tr><td>Sterilisation</td><td>Autoclave, validated cycle</td><td>Clean-dry-load; cycle log per run</td></tr>
<tr><td>Ultrasonic (if available)</td><td>Per unit instructions</td><td>Solution changes; rinse after</td></tr>
</tbody>
</table>

<h3>Your Decontamination Log</h3>
<p>For each sterilisation cycle, log: date, time, cycle type, load contents, indicator result, and operator. The log is your proof that "sterilised between patients" is a fact, not a policy statement — Module 9 turns these logs into inspection-ready records.</p>'),

  ('Cleaning, Disinfection, and Sterilisation: What to Use, When, and on What',
   'The Sterilisation Log Template and the Decon Competency Check', 15, 3,
'<h2>Proving the Cycle Happened</h2>
<p>A sterilisation policy without a log is an assertion. This lesson gives you the log template that converts daily cycles into evidence.</p>

<h3>The Sterilisation Log Template</h3>
<table>
<thead>
<tr><th>Field</th><th>Example Entry</th></tr>
</thead>
<tbody>
<tr><td>Date</td><td>12/06/2026</td></tr>
<tr><td>Time (start)</td><td>13:42</td></tr>
<tr><td>Cycle type</td><td>134°C vacuum / 121°C gravity (per your machine)</td></tr>
<tr><td>Load contents</td><td>2 × nail nippers, 1 × forceps, 4 × pouches burrs</td></tr>
<tr><td>Chemical indicator result</td><td>Pass</td></tr>
<tr><td>Physical parameters checked</td><td>Time/temp/pressure within range</td></tr>
<tr><td>Operator</td><td>Initials</td></tr>
<tr><td>Load release decision</td><td>Released / quarantined (reason)</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Release Discipline</h3>
<p>A load is "released" for use only when its indicators pass and parameters were in range. A failed or questionable cycle means the load is <strong>quarantined and reprocessed</strong> — never "probably fine". The log''s release column is the column an inspector reads first.</p>
</div>

<h3>Maintenance and Validation Records</h3>
<p>Beside the daily log, keep:</p>
<ul>
<li>Periodic service records for the autoclave</li>
<li>Annual revalidation/qualification certificates (per your engineer''s schedule)</li>
<li>Water quality/reservoir maintenance per manufacturer instructions</li>
</ul>
<p>Together with the cycle log, these prove your sterilisation is a validated process, not a machine in the corner.</p>

<h3>The Decontamination Competency Check</h3>
<p>Every person who decontaminates instruments is observed performing, and can explain:</p>
<ol>
<li>The three levels and which items require which — without notes</li>
<li>Clean-before-sterilise, with the reason (organic shielding)</li>
<li>Burr cleaning along flutes with inspection, and the single-use fallback</li>
<li>Autoclave loading rules and the release decision</li>
<li>The quarantine rule for failed cycles</li>
</ol>

<h3>Waste Interfaces of Decontamination</h3>
<p>Decontamination itself produces waste — classify it correctly:</p>
<ul>
<li>Used cleaning brushes, wipes, and towels contaminated with tissue debris: <strong>clinical or offensive by patient status and contamination</strong></li>
<li>Ultrasonic and rinse solutions: dispose per your local policy and contractor guidance — never down sinks where prohibited</li>
<li>Retired damaged instruments: <strong>sharps container</strong> (they are sharp) — never in bags</li>
<li>Pouches and packaging from sterile stock: <strong>black bag</strong> (clean waste)</li>
</ul>

<h3>Your Product and Log Checklist</h3>
<ol>
<li>Every cleaning product in use is appropriate and in date</li>
<li>Disinfectant contact times are posted where the products are used</li>
<li>Autoclave cycle log current — no blank days when the machine ran</li>
<li>Maintenance and validation certificates filed</li>
<li>Decontamination waste streams labelled at the point of disposal</li>
</ol>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now distinguish clean, disinfect, and sterilise; decontaminate the hard cases; log and release sterilisation cycles; and classify the waste decontamination itself produces. Module 4 moves from instruments to the environment around them.</p>
</div>'),

  ('Environmental Cleaning: Surfaces, Floors, Couches, and Treatment Areas',
   'The Cleaning Schedule: What Gets Cleaned and When', 20, 1,
'<h2>The Room Is a Reservoir</h2>
<p>The treatment area is where infection risk is highest. Every patient contacts the couch. Every procedure generates spatter and contamination. Every surface near the treatment area is a potential reservoir for microorganisms. Environmental cleaning is not optional housekeeping — it is a fundamental infection control requirement, and it has a schedule.</p>

<h3>The Schedule</h3>
<table>
<thead>
<tr><th>Surface / Item</th><th>Frequency</th><th>Method</th></tr>
</thead>
<tbody>
<tr><td>Couch (after paper removed)</td><td><strong>Between every patient</strong></td><td>Clean with hot soapy water or detergent wipe; disinfect; dry thoroughly</td></tr>
<tr><td>Work surfaces / trolleys</td><td><strong>Between every patient</strong> when used clinically</td><td>Detergent clean then disinfect; honour contact time</td></tr>
<tr><td>Hand wash basins and sinks</td><td>Daily (and whenever visibly soiled)</td><td>Detergent clean; disinfect taps and surrounds</td></tr>
<tr><td>Floors</td><td>Daily; immediately if contaminated</td><td>Detergent mop per your cleaning policy; dedicated colour-coded equipment</td></tr>
<tr><td>Non-high-risk surfaces (walls, doors, skirtings)</td><td>At least daily review; periodic deep clean</td><td>General-purpose detergent</td></tr>
<tr><td>Equipment (handpieces, lamps, stools)</td><td>Between patients (contact surfaces) / daily (rest)</td><td>Manufacturer-compatible detergent + disinfectant</td></tr>
<tr><td>Anything visibly contaminated</td><td><strong>Immediately</strong></td><td>Clean + disinfect before further use</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Between-Patient Reset</h3>
<p>The between-patient routine in full order: remove disposable paper sheet and place in the correct waste stream; wipe down the couch with hot soapy water and dry thoroughly; disinfect work surfaces; clean floors if contaminated; remove your gloves and apron into the correct waste stream; wash hands. The room is then — and only then — ready for the next patient.</p>
</div>

<h3>Detergent vs Disinfectant on Surfaces</h3>
<ul>
<li><strong>Clean first, always:</strong> detergent removes the organic load; disinfectant then works on what remains</li>
<li>For surfaces with no visible soil and no fluid contact, a validated detergent wipe may suffice between patients where your policy allows — but couches and work surfaces used for procedures get <strong>clean + disinfect</strong></li>
<li>Respect product <strong>contact times</strong> — posted at the point of use</li>
</ul>

<h3>Colour-Coded Cleaning Equipment</h3>
<p>Use dedicated, colour-coded cloths, mops, and buckets so bathroom and clinical cleaning never share equipment. Launder or dispose of cloths per your policy — a cloth that moved from a floor to a couch is a transmission route with a handle.</p>

<h3>Who Cleans, and Who Checks</h3>
<ul>
<li><strong>Between patients:</strong> the treating practitioner (it cannot wait for a cleaner)</li>
<li><strong>Daily clean:</strong> named staff or contracted cleaner, to a written schedule</li>
<li><strong>Checks:</strong> the daily waste-station-and-cleanliness checklist (Module 8 of the Clinical Waste course applies here too); weekly visual audit of corners, skirtings, and under-couch zones where dust accumulates</li>
</ul>

<h3>Practical Exercise</h3>
<p>Time your actual between-patient reset today. If it cannot be done properly in your turnaround interval, your scheduling — not your standard — needs adjusting. A reset skipped under time pressure is an infection control failure with a schedule excuse.</p>'),

  ('Environmental Cleaning: Surfaces, Floors, Couches, and Treatment Areas',
   'Blood and Body Fluid Spillages: The Full Protocol', 15, 2,
'<h2>Spillages Are Urgent</h2>
<p>Blood or blood-stained body fluid spills require <strong>immediate</strong> action — not at the end of the session. The spill is both an infection reservoir and a slip/injury hazard, and it must be contained before anything else in the room proceeds.</p>

<h3>The Spillage Protocol</h3>
<ol>
<li><strong>Prevent access</strong> to the area — patients and staff stay clear</li>
<li><strong>Put on apron and gloves</strong></li>
<li><strong>Apply disinfectant granules</strong> to congeal the spill, or make up disinfectant solution at <strong>10,000 ppm available chlorine</strong>, and leave for at least two minutes</li>
<li><strong>Pick up congealed material</strong> with a scoop and scraper or disposable paper towels — never hands</li>
<li><strong>Place the material in the appropriate waste bag</strong> — clinical stream if infection is involved or suspected; otherwise per the two-question rule (offensive for non-infectious blood/fluid contamination)</li>
<li><strong>Clean the area thoroughly</strong> with disinfectant solution and dry</li>
<li><strong>Dispose of equipment and PPE</strong> in the waste bag — the towels, scoop (if single-use), apron, and gloves all follow the same classification</li>
<li><strong>Damp-mop the affected area</strong> as the final step</li>
</ol>

<div class="callout callout-danger">
<h3>Do Not Use Mops to Clean Up Blood</h3>
<p>Never use mops to clean up blood. The mop becomes a contaminated reservoir that spreads the material across every surface it subsequently touches. Use disposable towels and granules; the damp-mop at the end cleans the floor <em>after</em> the spill is gone.</p>
</div>

<h3>The Spillage Kit</h3>
<p>Every treatment area (and the mobile kit) carries a spillage kit:</p>
<ul>
<li>Disinfectant granules or chlorine tablets/solution capable of 10,000 ppm available chlorine</li>
<li>Scoop and scraper (or disposable equivalents)</li>
<li>Disposable paper towels</li>
<li>Aprons and gloves</li>
<li>Clinical and offensive waste bag access (or sealable bags in the mobile kit)</li>
</ul>

<h3>Vehicle and Domiciliary Spillages</h3>
<p>The protocol is identical, with mobile amendments: stop safely before doing anything; use the compact kit; contain in sealable bags for transport back; disinfect vehicle surfaces; log the incident. Never drive with an uncontained spill in the treatment area of your vehicle.</p>

<h3>After the Spill</h3>
<ul>
<li><strong>Log the event:</strong> what spilled, from which procedure, how contained, any exposure</li>
<li><strong>Check for exposure:</strong> did any fluid contact broken skin or mucous membranes of anyone present? If yes, follow the exposure/needlestick protocol immediately</li>
<li><strong>Restock the kit</strong> the same day</li>
</ul>

<h3>Competency Check</h3>
<ol>
<li>Recite the eight protocol steps in order.</li>
<li>State the chlorine concentration and minimum contact time.</li>
<li>Name the two items that must never contact blood spills (hands, mops).</li>
<li>Classify the clean-up waste: what decides bag colour?</li>
<li>Locate your spillage kit — from where you are sitting right now.</li>
</ol>'),

  ('Environmental Cleaning: Surfaces, Floors, Couches, and Treatment Areas',
   'The Daily Cleaning Checklist and Audit', 15, 3,
'<h2>From Protocol to Routine</h2>
<p>Two checklists convert Module 4 into a daily routine that survives busy weeks: the daily cleaning checklist and the periodic cleaning audit.</p>

<h3>The Daily Cleaning Checklist</h3>
<p>Run at close of clinic; initial and date each line:</p>
<table>
<thead>
<tr><th>#</th><th>Item</th><th>Standard</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Couch fully cleaned and disinfected</td><td>No residue; frame edges and underside checked</td></tr>
<tr><td>2</td><td>Work surfaces and trolleys cleaned and disinfected</td><td>Contact time honoured; dry</td></tr>
<tr><td>3</td><td>Hand basin and taps cleaned/disinfected</td><td>Soap and hand rub restocked</td></tr>
<tr><td>4</td><td>Floors cleaned</td><td>Dedicated mop/equipment; no debris; spills already handled per protocol</td></tr>
<tr><td>5</td><td>Equipment exteriors (handpiece, lamp, stools)</td><td>Manufacturer-compatible wipes</td></tr>
<tr><td>6</td><td>Waste bins emptied/ bags to storage</td><td>Correct streams; nothing left in room overnight</td></tr>
<tr><td>7</td><td>Cleaning equipment itself cleaned</td><td>Cloths disposed or laundered; mop head per schedule</td></tr>
<tr><td>8</td><td>Spillage kit complete</td><td>Restocked same day after any use</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Who Runs It</h3>
<p>Named person per day — practitioner in solo practice, rota in teams. The initials on the sheet are audit evidence; a blank sheet at week''s end is itself a finding.</p>
</div>

<h3>The Weekly Visual Audit</h3>
<p>Five minutes, once a week, looking for what daily routines miss:</p>
<ul>
<li>Corners, skirtings, and under-couch zones — dust and debris accumulate</li>
<li>Couch seams and stitching — where organic material hides</li>
<li>Behind and under equipment — the trolley''s underside, the lamp arm</li>
<li>Cleaning equipment condition — splayed mops, grey cloths</li>
<li>Storage and bin areas — leaks, odours, build-up</li>
</ul>

<h3>The Monthly Environmental Audit</h3>
<ol>
<li>Check the daily checklist sheets are complete for every working day</li>
<li>Interview one staff member on the spillage protocol — steps 3–4 especially (concentration, contact time)</li>
<li>Inspect the spillage kit contents against the list</li>
<li>Verify cleaning product stock: in date, correct dilution devices available, contact times posted</li>
<li>Review any spillage or contamination events logged this month and their corrective actions</li>
</ol>

<h3>Your Environmental Competence Check</h3>
<ol>
<li>State the between-patient reset in order, without notes.</li>
<li>Name the two frequency rules: between patients (high-risk surfaces) and at least daily (everything else).</li>
<li>Recite the spillage protocol''s critical numbers.</li>
<li>Explain why mops never touch blood.</li>
<li>Show your completed daily checklist for this week.</li>
</ol>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>Your environment is now scheduled, spillage-ready, and audited. Module 5 turns to the patients who need all of this intensified — the high-risk foot.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'infection-control-waste-compliance-podiatry'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

/*
# Populate lessons for Podiatry Sharps course modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5 and 6 of
   the "Sharps Safety and Disposal for Podiatrists" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug
     'sharps-safety-disposal-podiatrists'.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Rotary Burrs and Nail Drills: Dust, Fume, and Special Precautions',
   'The Inhalation Hazard in Detail', 20, 1,
'<h2>What Actually Comes Off a Burr</h2>
<p>Rotary burrs and nail drills are essential podiatry tools — and their dominant hazard is not a puncture wound. They produce <strong>dust, spores, and particles that can be inhaled</strong>. The aerosolised particles can carry microorganisms, including HPV from verruca work and fungi from onychomycotic nail. Every drilling session therefore generates an exposure you cannot see, for you and for everyone sharing the room.</p>

<table>
<thead>
<tr><th>Hazard</th><th>Source</th><th>Health Effect</th></tr>
</thead>
<tbody>
<tr><td>Nail and callus dust</td><td>Mechanical reduction of nail and keratin</td><td>Respiratory irritation; sensitisation risk with repeated exposure</td></tr>
<tr><td>Fungal spores</td><td>Onychomycotic nail debris</td><td>Inhalation exposure to dermatophytes</td></tr>
<tr><td>Viral particles</td><td>Verruca tissue debris</td><td>Potential HPV exposure</td></tr>
<tr><td>Acrylic dust and fume</td><td>Nail reconstruction drill work</td><td>Respiratory irritation; sensitisation</td></tr>
<tr><td>Heat and fume</td><td>Friction at high speed, especially acrylic</td><td>Irritation of airways; burn risk at the nail plate</td></tr>
</tbody>
</table>

<div class="callout callout-danger">
<h3>The Regulatory Trigger</h3>
<p><strong>A risk assessment must be undertaken when using rotating drills and burrs.</strong> This is a specific requirement — not a general aspiration. If you use a drill or burr in any setting, you need a documented assessment covering dust, fume, and particle exposure before the next drilling session. Module 7 walks through the assessment process; this module supplies the technical content that assessment must contain.</p>
</div>

<h3>Who Is Exposed</h3>
<ul>
<li><strong>You</strong> — closest to the burr, highest exposure, longest duration</li>
<li><strong>Assistants</strong> — room-based, exposed across a full session list</li>
<li><strong>Subsequent patients</strong> — dust suspended in the room air after drilling</li>
<li><strong>Anyone sharing the building air</strong> — drilling in an unventilated small room concentrates all of the above</li>
</ul>

<h3>Practical Exercise</h3>
<p>Before the next lesson, observe one full drilling session in your practice and note: where the dust settles, where the drill operator and assistant sit relative to the burr, what ventilation and extraction are actually running, and what PPE is worn. This observation is the input data for the controls in the next lesson.</p>'),

  ('Rotary Burrs and Nail Drills: Dust, Fume, and Special Precautions',
   'Controls: LEV, PPE, and Instrument Choice', 15, 2,
'<h2>The Hierarchy Applied to Drilling</h2>
<p>Controls follow the same hierarchy you will use in Module 7: engineering controls first, administrative controls next, PPE last. For rotary instruments the hierarchy looks like this:</p>

<table>
<thead>
<tr><th>Control Level</th><th>Podiatry Application</th></tr>
</thead>
<tbody>
<tr><td>Engineering</td><td>Local exhaust ventilation at the burr site; drill-integrated extraction</td></tr>
<tr><td>Substitution</td><td>Single-use or single-patient-use burrs where decontamination is inadequate</td></tr>
<tr><td>Administrative</td><td>Session limits, room ventilation routines, cleaning schedules, training</td></tr>
<tr><td>PPE</td><td>Gloves, apron, and a mask rated for fine particle filtration</td></tr>
</tbody>
</table>

<h3>Local Exhaust Ventilation</h3>
<p><strong>Local exhaust ventilation (LEV) is recommended to reduce dust and fume inhalation.</strong> LEV captures particles at the source before they can be inhaled — either a drill handpiece with integrated extraction or an extraction arm positioned at the treatment site. Effective LEV has three parts: a capture hood close to the burr, ducting to a filter, and a fan that actually moves air. Check the filter is changed on schedule; an overloaded filter quietly converts your extraction into a decoration.</p>

<div class="callout callout-warning">
<h3>If LEV Is Not Available</h3>
<p>Where LEV is not available, use enhanced PPE and adequate room ventilation, and record in your risk assessment why LEV is absent and what compensates for it. "We open a window" is a control only if you document it and demonstrate it is adequate for the session volume. If in doubt about what is adequate for your room and drilling load, discuss the setup with your equipment supplier — and check with your waste contractor separately on debris streams.</p>
</div>

<h3>PPE That Actually Filters</h3>
<ul>
<li><strong>Gloves</strong> — standard clinical gloves, changed between patients</li>
<li><strong>Apron</strong> — disposable, changed when visibly soiled with debris</li>
<li><strong>Mask</strong> — must be suitable for fine particle filtration; check the specification with your supplier rather than assuming any mask is adequate</li>
<li><strong>Eye protection</strong> — recommended where debris can eject toward the face</li>
</ul>

<h3>Single-Use and Single-Patient-Use Instruments</h3>
<p><strong>The use of single-use (or single-patient-use) instruments should be considered</strong>, particularly for high-risk patients or where the device cannot be adequately decontaminated. Burrs with flutes, grooves, and textured surfaces are notoriously difficult to clean. Where a burr cannot be confidently decontaminated between patients, a single-patient-use approach is the safer substitution.</p>

<h3>Administrative Controls</h3>
<ul>
<li>Clean the room between patients — damp-wipe surfaces where dust settles; never dry-sweep drilling debris</li>
<li>Ventilate the room between sessions, especially in small treatment rooms</li>
<li>Schedule drilling-heavy sessions with cleaning gaps rather than back-to-back</li>
<li>Train every drill user on the exposure hazard and the controls — the Sharps Regulations 2013 training duty covers staff exposed to these hazards</li>
</ul>

<h3>Practical Exercise</h3>
<ol>
<li>Confirm what extraction you actually have — handpiece-integrated, extraction arm, or none</li>
<li>Check the filter change date on your extraction unit</li>
<li>Verify your mask specification is rated for fine particles</li>
<li>List which of your burrs are single-use, single-patient-use, and reusable</li>
</ol>'),

  ('Rotary Burrs and Nail Drills: Dust, Fume, and Special Precautions',
   'Decontamination and Disposal of Burr Dust and Debris', 15, 3,
'<h2>Reusable Instruments Must Be Decontaminated Between Patients</h2>
<p><strong>Reusable instruments must be cleaned and sterilised before use on another client.</strong> For rotary burrs this is harder than for flat instruments: flutes, grooves, and textured surfaces retain debris and microorganisms even when they look clean. A burr that has drilled an infected nail and is merely wiped cannot be considered decontaminated.</p>

<h3>The Decontamination Cycle for Burrs</h3>
<ol>
<li><strong>Clean</strong> — remove gross debris; use a cleaning process that reaches the flutes (ultrasonic cleaning where the burr material allows, or manufacturer-approved manual cleaning with brushes dedicated to the purpose)</li>
<li><strong>Inspect</strong> — under magnification where possible; reject burrs with bent shafts, dulled flutes, or retained debris</li>
<li><strong>Sterilise</strong> — autoclave per the manufacturer''s validated cycle for the burr material</li>
<li><strong>Store</strong> — in clean, covered instrument trays, protected from recontamination</li>
</ol>

<div class="callout callout-warning">
<h3>When Decontamination Cannot Be Trusted</h3>
<p>Where a burr''s design prevents adequate cleaning — deep flutes, bonded abrasives, materials that cannot tolerate autoclave cycles — the instrument must not be reused between patients. Move to <strong>single-use or single-patient-use burrs</strong> for those items. This is the substitution control your risk assessment should record.</p>
</div>

<h3>Where the Dust Goes</h3>
<p>Dust and debris from rotary burrs may be contaminated with blood, skin, and microorganisms — it is clinical waste, and it must be disposed of in the appropriate clinical waste stream:</p>
<ul>
<li>Debris wiped from the handpiece, swept from the footrest, or caught in extraction filters: <strong>clinical waste stream</strong> per your contractor''s specification</li>
<li>Damp-wipe cloths used on drilling surfaces: clinical waste stream</li>
<li>Extraction filters at change-out: handle with gloves; dispose of per the filter manufacturer''s and your contractor''s guidance</li>
<li>Never dry-sweep: sweeping aerosolises the very particles you captured — damp-wipe or vacuum with an appropriate filtered vacuum</li>
</ul>

<div class="callout callout-info">
<h3>Confirm the Stream With Your Contractor</h3>
<p>Which clinical waste stream (offensive/infectious versus other routes) your contractor requires for drilling debris varies by contractor and region. Check with your waste contractor and record the answer in your waste policy — then label the bin accordingly so the answer survives staff turnover.</p>
</div>

<h3>Rotary Burr Session Checklist</h3>
<ol>
<li>Risk assessment for rotating drills and burrs documented and current</li>
<li>LEV running with an in-date filter — or documented alternative controls</li>
<li>PPE: gloves, apron, fine-particle mask, eye protection where indicated</li>
<li>Burr class confirmed before the session: single-use, single-patient-use, or reusable-and-decontaminated</li>
<li>Debris handled as clinical waste; surfaces damp-wiped; nothing dry-swept</li>
<li>Used reusable burrs trayed for the decontamination cycle; used single-use burrs into the sharps container</li>
</ol>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You can now explain the inhalation hazard from rotary burrs and nail drills, apply the control hierarchy — LEV, PPE, instrument substitution, and administrative routines — and run a compliant decontamination and debris-disposal cycle. Module 6 covers the emergency every practice must be ready for: the needlestick injury protocol.</p>
</div>'),

  ('Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting',
   'Immediate First Aid: The First Five Minutes', 20, 1,
'<h2>Act Before You Assess</h2>
<p>A needlestick injury is a medical emergency that requires immediate, correct action. The difference between a well-managed incident and a poorly managed one can be the difference between a full recovery and a bloodborne virus transmission. The first five minutes follow HSE guidance, in this exact order:</p>

<ol>
<li><strong>Encourage the wound to bleed gently</strong>, ideally under running water</li>
<li><strong>Wash with soap and water for two minutes</strong> — but do not scrub</li>
<li><strong>Do not suck or lick the wound</strong></li>
<li><strong>Dry with a disposable paper towel and cover with a waterproof dressing</strong></li>
</ol>

<div class="callout callout-danger">
<h3>What Not to Do</h3>
<p>Do not scrub the wound — scrubbing drives contaminated material deeper into tissue. Do not suck the wound. Do not apply pressure to stop bleeding in the first moments — gentle free bleeding under running water helps flush the wound. Do not delay first aid to look for the sharp, identify the patient, or consult anyone: bleed, wash, cover, then manage the rest.</p>
</div>

<h3>The Injury Types You Will Actually See</h3>
<table>
<thead>
<tr><th>Exposure</th><th>Risk Level</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td>Hollow-bore LA needle from a patient</td><td>Highest</td><td>Blood within the bore; direct bloodborne virus exposure route</td></tr>
<tr><td>Scalpel blade used on skin or nail</td><td>High</td><td>Heavy contamination possible from debridement or nail surgery</td></tr>
<tr><td>Nipper or bone cutter cut through glove</td><td>Moderate</td><td>Solid instrument, but nail surgery blood contamination is common</td></tr>
<tr><td>Superficial scratch, no visible blood on instrument</td><td>Lower</td><td>Still follow the full protocol — you cannot verify contamination by eye</td></tr>
</tbody>
</table>

<h3>After First Aid: The Immediate Sequence</h3>
<ol>
<li>Complete the first aid steps fully</li>
<li>Report the incident to your employer or clinic lead immediately</li>
<li><strong>Seek urgent medical advice</strong> — time-sensitive preventive treatment may be available, so the same day matters</li>
<li>Document the injury in your accident book</li>
<li>Identify the sharp involved and set it aside safely for assessment where possible</li>
</ol>

<div class="callout callout-info">
<h3>Why Speed Matters</h3>
<p>For hepatitis B, post-exposure prophylaxis and vaccination pathways are time-critical; for HIV, preventive treatment is most effective when started as soon as possible after exposure. This is why "seek urgent medical advice" is not a formality — the clock starts at the injury, not at the end of your clinic session.</p>
</div>

<h3>Practical Exercise</h3>
<p>Walk your treatment room now and answer: where is the nearest running water? Where are waterproof dressings kept? Who is the named person an injured staff member reports to? Where is the accident book? Write the answers on one page and pin it near the first aid kit — injured people under stress do not improvise well.</p>'),

  ('Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting',
   'Risk Assessment and Information Gathering', 15, 2,
'<h2>Three Questions Define the Risk</h2>
<p>After first aid, the exposure risk assessment answers three questions: what was the sharp, whose blood or tissue was on it, and what treatment context did it come from? The source patient, the type of exposure, and the timing of treatment all affect risk.</p>

<h3>The Source Patient</h3>
<ul>
<li>Gather information from the source patient sensitively and confidentially</li>
<li>Relevant history includes known bloodborne virus status and risk factors</li>
<li>You must not assume status from appearance, occupation, or assumed "risk groups"</li>
<li>Where the patient''s status is unknown, the assessing clinician may recommend testing with consent — this is a medical pathway, not your negotiation</li>
</ul>

<h3>The Exposure</h3>
<table>
<thead>
<tr><th>Factor</th><th>Higher Risk</th><th>Lower Risk</th></tr>
</thead>
<tbody>
<tr><td>Instrument</td><td>Hollow-bore needle that was in a vessel</td><td>Solid needle, blade, nipper</td></tr>
<tr><td>Visibility of blood</td><td>Fresh blood on the device</td><td>No visible blood</td></tr>
<tr><td>Depth</td><td>Deep injury</td><td>Superficial scratch</td></tr>
<tr><td>Tissue involved</td><td>Penetrating wound</td><td>Intact-skin contact only</td></tr>
</tbody>
</table>

<p>A hollow-bore needle that has been inside a blood vessel carries more risk than a solid needle or a scalpel blade. In podiatry terms: the local anaesthetic needle from a nail surgery block is your highest-consequence exposure; the debrided blade is high; a glove nick from nippers is lower but not zero.</p>

<h3>Information to Record at the Time</h3>
<ul>
<li>Date, time, and location of the injury</li>
<li>The instrument involved and the procedure it was used for</li>
<li>How the injury happened — the mechanism, in plain words</li>
<li>First aid given and when</li>
<li>Source patient information available, recorded confidentially</li>
<li>Who was notified and when</li>
<li>Medical advice sought, from whom, and the outcome</li>
</ul>

<div class="callout callout-warning">
<h3>Confidentiality Cuts Both Ways</h3>
<p>Source patient information is medical data. Record it confidentially, share it only with those managing the clinical follow-up, and never let it circulate as staff-room gossip. A practice that mishandles source confidentiality adds a second incident to the first.</p>
</div>

<h3>Follow-Up Under the Sharps Regulations 2013</h3>
<p>The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 require documented injuries and a defined follow-up pathway. That means your practice needs, in advance:</p>
<ul>
<li>A named clinician or service the injured person is referred to — same day</li>
<li>A written incident form covering the record list above</li>
<li>A review step: what changed in the practice after this injury?</li>
<li>Support for the injured person through the follow-up period, including testing windows</li>
</ul>

<h3>Practical Exercise</h3>
<p>Write your practice''s follow-up pathway in four lines: who assesses, who the injured person sees, by when, and who reviews the incident afterward. If you cannot fill in a line, that gap is your first fix — before the next injury, not after.</p>'),

  ('Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting',
   'RIDDOR Reporting, Documentation, and Learning', 15, 3,
'<h2>When Is a Needlestick Reportable Under RIDDOR?</h2>
<p>A RIDDOR report is <strong>required when a sharps injury involves a needle known to contain blood contaminated with a bloodborne virus</strong> — hepatitis B, hepatitis C, or HIV. Not every sharps injury is reportable. You should assess the circumstances and outcome against HSE''s current RIDDOR guidance; the reporting duty falls on the employer where the injured person is an employee.</p>

<table>
<thead>
<tr><th>Situation</th><th>RIDDOR Reportable?</th></tr>
</thead>
<tbody>
<tr><td>Injury from a needle known to contain BBV-contaminated blood</td><td>Yes</td></tr>
<tr><td>Injury from a sharp with no known BBV contamination</td><td>Assess against current HSE RIDDOR guidance</td></tr>
<tr><td>Exposure with no piercing of the skin</td><td>Assess against current HSE RIDDOR guidance</td></tr>
<tr><td>Any injury leading to a specified outcome (e.g. hospitalisation as defined by RIDDOR)</td><td>Assess against current HSE RIDDOR guidance</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>RIDDOR Is Not the Only Record</h3>
<p>Regardless of RIDDOR reporting, <strong>all sharps injuries should be documented in your accident book</strong> and reviewed to prevent recurrence. The accident book entry, the incident form, and any RIDDOR report reference number are three separate artefacts — keep all three filed together.</p>
</div>

<h3>The Documentation Set</h3>
<ol>
<li><strong>Accident book entry</strong> — made at the time, by or with the injured person</li>
<li><strong>Incident report form</strong> — the full record listed in the previous lesson: instrument, mechanism, first aid, source information (confidential), notifications, medical outcome</li>
<li><strong>RIDDOR report</strong> — where required, with the reference number recorded in the incident file</li>
<li><strong>Follow-up record</strong> — medical outcome, any treatment, and the date the case closed</li>
<li><strong>Learning record</strong> — what changed in the practice as a result</li>
</ol>

<h3>Turning Incidents Into Prevention</h3>
<ul>
<li>Review every injury and near-miss at a defined point — monthly is a sensible rhythm for a busy practice</li>
<li>Ask the mechanism question: would point-of-use disposal, a different container position, or a blade-removal device have prevented this?</li>
<li>Feed findings into your sharps risk assessment (Module 7) and your training plan (Module 8)</li>
<li>Watch for patterns: repeated injuries from the same instrument or the same step in the procedure are a control failure, not bad luck</li>
</ul>

<div class="callout callout-warning">
<h3>The Cost of an Undocumented Injury</h3>
<p>An undocumented injury is a Sharps Regulations breach in its own right — separate from whatever caused the injury. If transmission occurred and the injury was never documented, the practice faces criminal exposure and a civil claim it cannot defend. Document everything, however minor it feels at the time.</p>
</div>

<h3>Practice Drill</h3>
<p>Run a 10-minute tabletop drill: a staff member reports an LA needlestick from a nail surgery patient. Walk the full pathway — first aid, notification, medical referral same day, source information gathering, accident book, incident form, RIDDOR assessment, follow-up review. Assign each step to a named person and note where your pathway broke down. Fix those gaps this week.</p>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can now deliver immediate needlestick first aid in the correct order, run the exposure risk assessment, maintain the full documentation set, and assess RIDDOR reportability. Module 7 steps back from the emergency to the system that prevents it: the sharps risk assessment.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-podiatrists'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

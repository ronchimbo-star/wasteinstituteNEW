/*
# Populate lessons for Aesthetics Sharps course modules 5-6

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 5 and 6 of the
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
  ('Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting',
   'Immediate First Aid: The First Five Minutes', 20, 1,
'<h2>A Needlestick Is a Medical Emergency</h2>
<p>A needlestick injury requires immediate, correct action. The difference between a well-managed incident and a poorly managed one can be the difference between a full recovery and a bloodborne virus transmission. Rehearse this protocol until it is automatic.</p>

<div class="callout callout-danger">
<h3>Immediate First Aid</h3>
<p>Based on HSE guidance, in order:</p>
<ol>
<li><strong>Encourage the wound to bleed gently</strong>, ideally under running water</li>
<li><strong>Wash with soap and running water for two minutes</strong> — do not scrub</li>
<li><strong>Do not suck or lick the wound</strong></li>
<li><strong>Do not pinch or squeeze hard</strong> — gentle bleeding only</li>
<li><strong>Dry with a disposable paper towel</strong> and cover with a <strong>waterproof dressing</strong></li>
</ol>
</div>

<h3>If Blood or Fluid Splashed Eyes, Nose, or Mouth</h3>
<ul>
<li><strong>Eyes:</strong> rinse thoroughly with clean water or sterile eye wash — remove contact lenses first if worn</li>
<li><strong>Nose:</strong> blow and rinse with water; do not sniff or swallow</li>
<li><strong>Mouth:</strong> spit out and rinse repeatedly with water; do not swallow</li>
<li><strong>Skin:</strong> wash the area with soap and running water</li>
</ul>

<h3>Then: Seek Urgent Medical Advice</h3>
<p>Time matters. Post-exposure prophylaxis for HIV and hepatitis B immunoglobulin are most effective when started quickly — within hours, not days. Contact:</p>
<ul>
<li>Your <strong>own GP or occupational health provider</strong>, or</li>
<li>The <strong>nearest A&amp;E</strong> for immediate risk assessment — many practices route needlesticks directly to A&amp;E for this reason</li>
<li>NHS 111 if unsure where to go</li>
</ul>

<div class="callout callout-info">
<h3>Why Aesthetics Practitioners Go to A&amp;E</h3>
<p>Most independent aesthetic practitioners have no occupational health department. The pragmatic, safe route for a significant exposure is the local A&amp;E, where bloodborne virus risk assessment and post-exposure prophylaxis are available immediately. Decide on this route <strong>before</strong> you ever need it, and note the nearest A&amp;E in your sharps policy.</p>
</div>

<h3>What Not to Do</h3>
<table>
<thead>
<tr><th>Do Not</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Suck or lick the wound</td><td>Introduces oral flora and does not reduce transmission risk</td></tr>
<tr><td>Scrub vigorously</td><td>Damages tissue and may drive contamination deeper</td></tr>
<tr><td>Squeeze hard to "expel blood"</td><td>Does not remove virus; increases tissue damage</td></tr>
<tr><td>Apply antiseptic and carry on</td><td>Skips risk assessment and delays time-critical prophylaxis</td></tr>
<tr><td>"Wait and see" if symptoms develop</td><td>Hepatitis B and HIV prophylaxis are time-critical; waiting forfeits protection</td></tr>
</tbody>
</table>

<h3>The Used Needle Still Matters</h3>
<p>Once first aid is underway, the sharp that caused the injury must be disposed of correctly — into the stream its contamination dictates. If it was a botulinum toxin needle, it goes in purple. The injury does not change the waste classification.</p>

<h3>Practice Preparation</h3>
<ol>
<li>Print this first-aid sequence and display it where staff can see it — the middle of an injury is not the time to recall it</li>
<li>Keep a waterproof dressing and eye wash in the first-aid kit, checked monthly</li>
<li>Note your nearest A&amp;E and its opening hours in your sharps policy</li>
<li>Ensure every team member — including reception — knows the first-aid steps</li>
</ol>'),

  ('Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting',
   'Risk Assessment: Needle, Client, and Exposure', 15, 2,
'<h2>Assessing the Exposure</h2>
<p>After first aid, a structured risk assessment determines follow-up. Three factors dominate: the needle type, the source, and the exposure route.</p>

<h3>Needle Type</h3>
<p>A <strong>hollow-bore needle</strong> that has been inside a blood vessel carries substantially more risk than a solid needle or one used only for intradermal injection. The blood volume a hollow-bore needle can carry is far greater.</p>
<table>
<thead>
<tr><th>Device</th><th>Blood Exposure</th><th>Relative Risk</th></tr>
</thead>
<tbody>
<tr><td>Hollow-bore blood draw needle (PRP)</td><td>High — designed to carry blood</td><td>Highest</td></tr>
<tr><td>Fine-bore injection needle (27G–32G)</td><td>Minimal — intradermal/subcutaneous use</td><td>Lower, not zero</td></tr>
<tr><td>Cannula</td><td>Variable — entry point blood, product residue</td><td>Moderate</td></tr>
<tr><td>Microblading blade / microneedling cartridge</td><td>Surface blood and pigment</td><td>Lower, not zero</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>"Fine-Bore" Is Not "Safe"</h3>
<p>Most aesthetic needles are fine-bore (27G to 32G), which lowers blood transfer — but transmission of hepatitis B, hepatitis C, and HIV from any percutaneous exposure to infected blood remains possible. Fine-bore reduces risk; it does not remove the need for assessment and follow-up.</p>
</div>

<h3>The Source Client</h3>
<p>Gather information <strong>with consent and without pressure</strong>:</p>
<ul>
<li>Bloodborne virus status, if the client knows it and consents to share</li>
<li>Risk factors relevant to transmission (the assessment is clinical and confidential — you are not interrogating, you are informing a medical assessment)</li>
<li>Contact details for follow-up, with consent</li>
</ul>
<p>If the client declines to share or is unreachable, treat the exposure as higher-risk by default — clinicians in A&amp;E will base prophylaxis decisions on worst-case assumptions and the exposure details.</p>

<h3>The Exposure Route</h3>
<ul>
<li><strong>Percutaneous injury</strong> (needle through skin): the classic route; depth and device type matter</li>
<li><strong>Mucous membrane splash</strong> (eyes, nose, mouth): assess volume and contact time</li>
<li><strong>Broken skin contact</strong>: assess dermatitis, cuts, abrasions present at the time</li>
</ul>

<h3>Documenting the Assessment</h3>
<p>Your accident book entry should capture, at minimum:</p>
<ol>
<li>Date, time, and person injured; the treatment being performed</li>
<li>Device involved (type, gauge, and pharmaceutical stream)</li>
<li>Exposure route and depth</li>
<li>Source client information available (with consent)</li>
<li>First aid given and at what time</li>
<li>Medical advice sought — where, when, outcome of the assessment</li>
<li>Follow-up plan and responsible person</li>
</ol>

<h3>Bloodborne Virus Basics</h3>
<ul>
<li><strong>Hepatitis B:</strong> vaccine-preventable. All clinical staff who may contact sharps should be vaccinated and document their immunity. Transmission risk from a percutaneous injury with infected blood can be as high as 1 in 3 for an unvaccinated person</li>
<li><strong>Hepatitis C:</strong> no vaccine; post-exposure testing and early treatment are effective</li>
<li><strong>HIV:</strong> post-exposure prophylaxis (PEP) is highly effective when started promptly</li>
</ul>

<div class="callout callout-warning">
<h3>Get Vaccinated</h3>
<p>Hepatitis B vaccination with documented serological confirmation is the single most effective personal protection for anyone handling sharps. If your immunity status is not documented, arranging it is a higher priority than any other action in this course.</p>
</div>'),

  ('Needlestick Injury Protocol: Immediate Response, Risk Assessment, and RIDDOR Reporting',
   'RIDDOR Reporting and the Follow-Up Record', 15, 3,
'<h2>When RIDDOR Applies</h2>
<p>Not every sharps injury is reportable. A RIDDOR report is required when a sharps injury involves a needle <strong>known to contain blood contaminated with a bloodborne virus</strong> (hepatitis B, hepatitis C, or HIV). The reporting duty is on the employer; if you are a self-employed practitioner working alone, the duty applies to you directly.</p>

<div class="callout callout-info">
<h3>The Reporting Test</h3>
<p>Ask: do we know — from the source client''s disclosure or medical evidence — that the blood involved was contaminated with a bloodborne virus? If yes, report. If the source''s status is unknown, reportable status depends on the developing circumstances and clinical outcome; document everything and take advice from HSE or your local authority environmental health team.</p>
</div>

<h3>How to Report</h3>
<ol>
<li>Report online through the HSE RIDDOR system (or by telephone for fatal or major incidents)</li>
<li>Keep the report reference number with your incident record</li>
<li>Your local authority environmental health team may also be involved for premises-related enforcement — cooperate fully</li>
</ol>

<h3>The Sharps Regulations 2013 Follow-Up Duties</h3>
<p>Beyond RIDDOR, the Sharps Regulations 2013 require employers to:</p>
<ul>
<li>Investigate the incident and identify root causes (container position? recapping habit? overfill?)</li>
<li>Take corrective action so the same injury cannot recur</li>
<li>Offer the injured person access to medical evaluation and support, including counselling where relevant</li>
<li>Record the incident and the follow-up in your accident book and management records</li>
</ul>

<h3>The Accident Book Entry</h3>
<p>Every sharps injury — RIDDOR-reportable or not — goes in the accident book. The entry is factual, complete, and dated. Injured persons should check and sign the record. This is the document an inspector, insurer, or solicitor will ask for if the incident later matters.</p>

<h3>Near-Miss Records</h3>
<p>Record near-misses too: the needle found in general waste, the container that tipped without spilling, the recap that almost happened. Near-miss data drives the fixes that prevent actual injuries. A practice that logs zero near-misses usually has a reporting culture problem, not a safety record.</p>

<h3>Supporting the Injured Person</h3>
<ul>
<li>Signpost the occupational health or A&amp;E assessment and cover its practicalities (time off, travel)</li>
<li>Arrange follow-up testing per clinical advice, and maintain confidentiality absolutely</li>
<li>Debrief the team on corrective actions without blame — the goal is a fixed system, not a culprit</li>
</ul>

<h3>Your Protocol Checklist</h3>
<ol>
<li>First-aid steps displayed in every treatment room</li>
<li>Nearest A&amp;E and its hours recorded in the sharps policy</li>
<li>Accident book available and in use</li>
<li>RIDDOR reporting route documented, with a named responsible person</li>
<li>Hepatitis B vaccination status documented for all sharps handlers</li>
<li>Annual team drill of the full protocol, first aid to follow-up</li>
</ol>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You can now respond to a needlestick from first aid through RIDDOR, with documentation that protects the injured person and the practice. Module 6 maps the specialised pharmaceutical streams that define aesthetic waste.</p>
</div>'),

  ('Pharmaceutical and Cytotoxic Sharps: Botulinum Toxin, Dermal Fillers, and Specialised Waste Streams',
   'The Purple Stream: Botulinum Toxin Sharps', 20, 1,
'<h2>Why Botox Sharps Are Different</h2>
<p>Botulinum toxin is a cytotoxic substance. Under HTM 07-01, cytotoxic and cytostatic medicine contamination must be segregated into the <strong>purple-lidded</strong> stream. This makes botulinum toxin the dividing line in aesthetic waste management: the same needle, used for filler instead of toxin, would be yellow-stream. The product defines the stream.</p>

<div class="callout callout-danger">
<h3>The Most Expensive Mistake in Aesthetic Waste</h3>
<p>Placing a botulinum toxin needle in a yellow bin contaminates the entire yellow stream. Contaminated loads can be rejected at the treatment facility, returned to you, and investigated. In repeat cases, your practice becomes the subject of regulatory attention. One bin, one appointment, one habit — the fix is a purple container within arm''s reach of every toxin procedure.</p>
</div>

<h3>What Goes in Purple</h3>
<ul>
<li>Every needle used to inject botulinum toxin</li>
<li>Every needle used to draw up botulinum toxin or its saline diluent</li>
<li>Syringes with residual botulinum toxin</li>
<li>Empty botulinum toxin vials (per your contractor''s cytotoxic waste procedure — never inside a sharps container)</li>
</ul>

<h3>The Preparation Stage Counts Too</h3>
<p>Practitioners correctly dispose of injection needles but often overlook preparation: the draw-up needle has entered the toxin vial and contacted the reconstituted product. It is a purple-stream sharp from the moment it leaves the vial. Build disposal into the preparation workflow: draw up, inject, and the needle goes directly from skin or vial into purple — never onto a tray for later.</p>

<h3>Volume Awareness</h3>
<p>A single botulinum toxin appointment may involve 20–40 injection points, and toxin clinics often run several clients back-to-back. Purple-stream volume can therefore be substantial on clinic days. Check that your purple container size matches your toxin-day reality — a container that fills mid-clinic forces improvised decisions at the worst time.</p>

<h3>Cytotoxic Handling Precautions</h3>
<ul>
<li>Gloves at preparation and disposal — standard practice for cytotoxic handling</li>
<li>If a toxin vial breaks or product spills, follow your spill procedure: gloves, absorbent containment, disposal per contractor guidance, and surface decontamination</li>
<li>Staff who are pregnant or planning pregnancy should review cytotoxic handling precautions with their GP — a prudent occupational health note for toxin-heavy practices</li>
</ul>

<h3>Quick Reference: Purple or Yellow?</h3>
<table>
<thead>
<tr><th>Item</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Needle that injected toxin into tissue</td><td>Purple</td></tr>
<tr><td>Needle that drew up diluted toxin</td><td>Purple</td></tr>
<tr><td>Syringe with toxin residue</td><td>Purple</td></tr>
<tr><td>Needle that drew up saline (toxin diluent)</td><td>Purple</td></tr>
<tr><td>Needle that drew up saline (filler diluent)</td><td>Yellow</td></tr>
<tr><td>Filler syringe or needle</td><td>Yellow</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Watch your next toxin clinic from preparation to disposal. Count every sharp the appointment generates and verify each lands purple. If any needle paused on a tray or trolley on its way to the bin, that pause is your process improvement for the week.</p>'),

  ('Pharmaceutical and Cytotoxic Sharps: Botulinum Toxin, Dermal Fillers, and Specialised Waste Streams',
   'The Yellow Stream: Fillers, Boosters, and Preparation Waste', 15, 2,
'<h2>Everything Pharmaceutical That Is Not Cytotoxic</h2>
<p>The yellow stream is the workhorse of aesthetic waste. Every dermal filler, collagen stimulator, or skin booster syringe contains pharmaceutical residue and must be segregated into yellow-lidded containers destined for incineration.</p>

<h3>What Goes in Yellow</h3>
<ul>
<li><strong>Dermal filler syringes and needles</strong> — used or opened</li>
<li><strong>Collagen stimulator syringes</strong> — PLLA, polynucleotide, and similar products</li>
<li><strong>Skin booster syringes and needles</strong></li>
<li><strong>Saline draw-up needles</strong> used with non-cytotoxic products</li>
<li><strong>Microneedling cartridges</strong> used with serums</li>
<li><strong>Microblading blades</strong> used with pigments</li>
<li><strong>Preparation syringes and needles</strong> that contacted any medicine or chemical</li>
</ul>

<h3>Empty Vials and Packaging</h3>
<p>Empty pharmaceutical vials, opened-but-unused product, and expired stock are not sharps — they follow their own route, typically incineration via your clinical waste contract. Never place a vial inside a sharps container: it can crack the container from within or jam the aperture. Ask your contractor for the correct route for pharmaceutical non-sharps and label it in your policy.</p>

<div class="callout callout-warning">
<h3>Partial Syringes Are Not "General Waste"</h3>
<p>A syringe with residual filler or a vial with remaining product is pharmaceutical waste. It must never enter general waste, and unused product must never be rinsed down a drain. Keep a dedicated route and record it in your sharps policy.</p>
</div>

<h3>Volume Profile of a Filler Clinic</h3>
<p>Dermal filler appointments generate multiple syringes, all yellow-stream. Skin boosters and collagen stimulators add further volume. A busy filler day can fill a room''s yellow container faster than a toxin day fills purple. Match container size to your busiest day, not your average one.</p>

<h3>Positioning and Staff Training for Streams</h3>
<ul>
<li>Purple and yellow containers side by side at the point of use, in consistent positions that build muscle memory</li>
<li>Colour-code quick-reference poster at every disposal point (Module 2''s table makes a ready poster)</li>
<li>New products trigger a stream-check: what stream does every new sharp belong in? Update the quick-reference before the product''s first client</li>
<li>Monthly team spot-check: three items, three answers, thirty seconds</li>
</ul>

<h3>Auditing Your Pharmaceutical Streams</h3>
<p>Module 9 builds the full audit system, but the stream-level checks start here:</p>
<ol>
<li>Weekly: open the temporary closures (never the permanent ones) and visually verify no cross-stream contamination</li>
<li>Note any yellow-lidded container with toxin possibility — it must be quarantined and your contractor informed; do not seal and send it</li>
<li>Record findings and corrective actions in your audit file</li>
</ol>

<h3>Practical Exercise</h3>
<p>List every product your practice used last week. Next to each, write the stream of every sharp it generates. Anything you cannot answer confidently is a gap to close before the next appointment.</p>'),

  ('Pharmaceutical and Cytotoxic Sharps: Botulinum Toxin, Dermal Fillers, and Specialised Waste Streams',
   'Managing Multiple Streams in a Busy Clinic', 15, 3,
'<h2>The Multi-Stream Day</h2>
<p>A realistic clinic day mixes streams: toxin in the morning, filler in the afternoon, a PRP consult at lunch. Multi-stream days are where systems fail — the container switch between clients is the weak point. Design for it:</p>

<h3>Room Setup for Stream Switching</h3>
<ul>
<li>All streams the day requires live in the room <strong>simultaneously</strong> — purple, yellow, and orange where relevant, side by side in fixed positions</li>
<li>Never "swap in" a container for a specific client — the act of swapping is the act of misclassification</li>
<li>Fixed positions: purple always left, yellow always right, for example — consistency across rooms and days</li>
</ul>

<h3>The Cross-Client Protocol</h3>
<p>Between clients, during room reset:</p>
<ol>
<li>Engage temporary closures on all containers</li>
<li>Clear trolleys of all sharps — nothing rests "for the next client"</li>
<li>Replace any container at or above the fill line before the next appointment, not after</li>
<li>Verify the stream poster matches the day''s treatment list</li>
</ol>

<h3>Staffing for Streams</h3>
<p>Where assistants or nurses prepare rooms, stream responsibility must be explicit: whoever prepares the room confirms the containers the treatment list requires. "I assumed the last person set it up" is how a toxin needle lands in yellow.</p>

<div class="callout callout-info">
<h3>The One-Bin-Fits-All Fantasy</h3>
<p>Some practices ask whether one container could serve "everything, labelled later". It cannot. Streams are treated differently at the facility, and mixing them at source is the contamination event itself. The colour code is the system — there is no simplified alternative that stays compliant.</p>
</div>

<h3>Collection Scheduling and Stream Volume</h3>
<ul>
<li>Track weekly purple and yellow fill rates for a month; you will see your true rhythm</li>
<li>Match collection frequency to the fastest-filling stream, not an average</li>
<li>For seasonal surges (pre-summer, pre-holidays), book additional collections rather than letting containers sit overfull</li>
</ul>

<h3>Cost Management Without Cutting Corners</h3>
<p>Right-sizing saves money twice: fewer rejected loads and no wasted air-space in oversized containers. The savings come from accurate volume data, not from delaying collections or squeezing containers past the fill line. Module 10 returns to sustainability; for now, build the data habit.</p>

<h3>Practical Exercise</h3>
<p>Design your clinic''s "worst day" — the day all streams run simultaneously. Write the room setup: container positions, sizes, poster locations, and the cross-client reset list. Post it in the room. Your worst day is the one your system must survive.</p>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>Purple, yellow, and orange are now mapped to every sharp your practice produces, with systems for multi-stream days. Module 7 moves to what happens after the container is sealed: storage, collection, and the documentation trail.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-aesthetic-practices'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

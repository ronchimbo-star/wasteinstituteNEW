/*
# Populate lessons for Practical Waste Segregation course, modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "Practical Waste Segregation and Staff Training" course — the Dental
   Practices and Acupuncture & Complementary Therapies sector-focus modules —
   following the established lesson HTML conventions (h2/h3/h4, tables, ul/ol,
   callout-info / callout-warning / callout-danger). Final lessons end with a
   'Module N Complete' callout-info. Concrete sector worked examples woven
   throughout.

2. Changes
   - `lessons`: 6 rows inserted (durations 20/15/15 minutes), referenced by module
     title via the course slug.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Sector Focus: Dental Practices',
   'Amalgam, Sharps, and the Dental Waste Profile', 20, 1,
'<h2>The Sector With Mercury in the Mix</h2>
<p>Dental practices generate a unique mix of waste: amalgam, sharps, infectious waste, and offensive waste. Amalgam waste is particularly important — it contains mercury and requires specialist disposal with mercury suppressant containers. Getting amalgam wrong is the most serious waste compliance failure a dental practice can make.</p>

<div class="callout callout-danger">
<h3>The Amalgam Rule</h3>
<p>Amalgam waste — capsules, excess amalgam, amalgam-contaminated items, and extracted teeth with amalgam restorations — must never go in clinical waste bags, sharps containers used for other streams, or general waste. It goes into dedicated containers with mercury suppressant (the atmosphere-suppressing wadding that prevents mercury vapour release), collected by a specialist route. Check with your waste contractor for the exact container type and collection schedule they provide.</p>
</div>

<h3>The Full Dental Waste Profile</h3>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Dental Items</th></tr>
</thead>
<tbody>
<tr><td>Amalgam waste</td><td>Mercury suppressant container (+ amalgam separator on the suction line)</td><td>Amalgam capsules, excess amalgam, triturated leftovers, extracted teeth with amalgam restorations</td></tr>
<tr><td>Sharps</td><td>Yellow-lidded sharps container (medicinal contact)</td><td>Dental needles (local anaesthetic), scalpel blades, endodontic files, burs where sharpened</td></tr>
<tr><td>Infectious waste</td><td>Clinical waste bag — orange (disinfection) or yellow (medicines/chemicals/anatomical)</td><td>Bloodied gauze, suction tubing, gloves from patients with known or suspected infection</td></tr>
<tr><td>Offensive waste</td><td>Tiger-stripe bag</td><td>Non-infectious PPE, wipes, and soft waste contaminated with bodily fluids from patients not known to have an infection</td></tr>
<tr><td>General waste</td><td>Black bag</td><td>Clean packaging, impression tray wrappers, autoclave paper with no contamination</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Amalgam Separator</h3>
<p>Amalgam also enters the waste system as slurry through the suction line. An ISO-certified amalgam separator must be fitted, and its captured amalgam is collected as specialist waste. Add "separator service check" to your annual maintenance schedule — a bypassed or full separator sends mercury straight into the drains.</p>
</div>

<h3>Walk One Filling Through the Framework</h3>
<p>An adult patient attends for a replacement amalgam filling and an extraction of a tooth with an old amalgam restoration:</p>
<ol>
<li><strong>Local anaesthetic needle</strong> → yellow-lidded sharps container (medicinal contact)</li>
<li><strong>Excess fresh amalgam and spent capsule</strong> → mercury suppressant container</li>
<li><strong>Extracted tooth with amalgam restoration</strong> → mercury suppressant container (patients may request to keep teeth, but an amalgam-retained tooth goes into the amalgam route once returned)</li>
<li><strong>Bloodied gauze, patient healthy, no infection</strong> → per your segregation policy, offensive or clinical as your contractor directs; gauze with anaesthetic residue → yellow bag</li>
<li><strong>Suction tubing and aspirator tips, bloodied</strong> → clinical waste per infection status and your policy</li>
<li><strong>Gloves and bib, no infection, no medicine</strong> → tiger-stripe bag</li>
<li><strong>Composite/antiseptic packaging</strong> → black bag</li>
</ol>
<p>Every filling produces waste in five different directions. The nurse sorting at the chair — item by item, at the moment of production — is what keeps the streams clean.</p>'),

  ('Sector Focus: Dental Practices',
   'Sharps in the Surgery and the Two-Year Audit Rule', 15, 2,
'<h2>Dental Sharps: High Frequency, High Risk</h2>
<p>Dental practice produces more sharps per patient than almost any other setting — needles, blades, endodontic files — in a small workspace, often with a nurse working across the sharps at close range. The Sharps Regulations 2013 apply in full.</p>

<h3>Surgery Sharps Discipline</h3>
<ul>
<li><strong>Yellow-lidded container within arm''s reach of the chair</strong> — the needle travels from the patient''s mouth directly into the aperture; no recap, no pass across the patient</li>
<li><strong>Free the needle</strong>: the nurse uses the container''s aperture or a safe device to disengage the needle from the syringe — never two-handed unscrewing over the patient</li>
<li><strong>Scalpel blades</strong> removed with a dedicated blade-remover device or single-handed technique into the container</li>
<li><strong>Endodontic files and burs</strong> disposed as sharps when finished with — never left loose on the tray after use</li>
<li><strong>Temporary closure</strong> engaged between patients; fill line checked before every session</li>
</ul>

<div class="callout callout-warning">
<h3>The Local Anaesthetic Moment</h3>
<p>The highest-risk dental sharps moment is the local anaesthetic injection: the needle is uncapped, used, and must travel a few inches to the container while the patient is still in the chair. Train the sequence: inject → withdraw → (no recap) → directly into the container → then assemble the next cartridge. The recap-then-carry habit causes a significant share of dental needlestick injuries.</p>
</div>

<h3>The Two-Year Audit Rule</h3>
<p>Veterinary practices, dental practices, and laboratories that produce less than 5 tonnes of clinical waste per year require audits every 2 years (larger producers audit annually — your contractor confirms your frequency). The audit demonstrates that you rigorously segregate waste at source, as the Environment Agency requires. A dental practice audit checks:</p>
<ol>
<li>Segregation at source: bag audits per stream, looking for pads/PPE in yellow and amalgam anywhere it should not be</li>
<li>Sharps containers: lid colour, fill lines, temporary closures, labelling, positioning</li>
<li>Amalgam: suppressant containers present and serviced; separator fitted, in date, and on the maintenance schedule</li>
<li>Documentation: waste transfer notes/consignment notes complete and retained (three years for hazardous waste consignment notes)</li>
<li>Training records: every clinical staff member, current</li>
<li>Storage: secure, lockable, sized to collection interval</li>
</ol>
<p>Document the audit on a dated checklist, record findings and corrective actions, and file it — it is your evidence of ongoing compliance, and it feeds the Module 14 monitoring cycle.</p>'),

  ('Sector Focus: Dental Practices',
   'Surgery Station Setup, Decontamination Room, and Drills', 15, 3,
'<h2>The Dental Station Map</h2>
<p>Set up each surgery and the decontamination room as distinct stations, with the streams each actually produces.</p>

<h3>Per Surgery</h3>
<ul>
<li><strong>Behind/at the chair</strong>: yellow-lidded sharps container mounted at working height, arm''s reach, aperture visible from the operating position</li>
<li><strong>Chair-side</strong>: mercury suppressant amalgam container in its dedicated spot</li>
<li><strong>Waste corner</strong>: pedal bins for clinical bag and tiger-stripe bag, foot-operated, lined; small general bin</li>
<li><strong>Wall</strong>: dental colour chart — the items staff actually touch: anaesthetic needles, capsules, gauze, tubing, bibs</li>
</ul>

<h3>Decontamination / Sterilisation Room</h3>
<ul>
<li>Its own station if contaminated items are handled there: clinical bag for bloodied tubing and items rejected from the washer-disinfector, general bin for clean packaging</li>
<li>Never carry loose contaminated sharps into the decon room — sharps go directly into the surgery container at the chair</li>
</ul>

<div class="callout callout-info">
<h3>The Receptionist Scenario</h3>
<p>A new receptionist tidies a surgery between patients and sweeps used gloves and gauze into the general bin. This is a training failure, not a disciplinary one: the receptionist was never shown the colour chart. Every non-clinical member of the dental team — reception, cleaning — gets the chart walkthrough, because they handle waste they did not create.</p>
</div>

<h3>Scenario Drills</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Response</th></tr>
</thead>
<tbody>
<tr><td>An extracted tooth with amalgam is set aside "for the tooth fairy"</td><td>If the patient wants it and policy allows non-amalgam teeth home, fine; an amalgam-retained tooth goes into the mercury suppressant container</td></tr>
<tr><td>A nurse recaps the anaesthetic needle to carry it to the bin behind her</td><td>Stop the habit — container moves to arm''s reach; needle disengaged directly into the aperture</td></tr>
<tr><td>Amalgam capsules found in the yellow clinical waste bag at bag check</td><td>Seal and re-classify the bag upward per contractor guidance; investigate; retrain; note in the audit file</td></tr>
<tr><td>Suction tubing with blood from a healthy patient</td><td>Clinical waste per your segregation policy (orange or yellow by composition); never general waste</td></tr>
<tr><td>Autoclave pouches, opened and clean</td><td>General waste (black bag)</td></tr>
</tbody>
</table>

<h3>Your Dental Practice Checklist</h3>
<ol>
<li>Mercury suppressant container in every surgery that places or removes amalgam</li>
<li>Amalgam separator fitted, in date, on the maintenance schedule</li>
<li>Yellow-lidded sharps container arm''s reach at every chair; no recapping anywhere</li>
<li>Clinical and offensive pedal bins in every surgery; chart on the wall</li>
<li>Two-yearly documented audit scheduled (or annually if your volumes require it — check with your waste contractor)</li>
<li>Consignment/transfer notes retained three years (hazardous waste)</li>
<li>All staff including reception and cleaning walked through the chart</li>
</ol>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>Your dental practice now handles amalgam, sharps, infectious, and offensive waste correctly — and the two-yearly audit is scheduled. Module 10 moves to the simplest profile in the course: acupuncture and complementary therapies, where consistency matters more than complexity.</p>
</div>'),

  ('Sector Focus: Acupuncture and Complementary Therapies',
   'A Simple Profile Demanding Consistency', 20, 1,
'<h2>The Simplest Profile in the Course</h2>
<p>Acupuncture and complementary therapy clinics generate sharps waste (needles), clinical waste (bloodied swabs), and offensive waste (non-infectious couch roll, wipes). The waste profile is relatively simple — but simplicity cuts both ways: there is nowhere to hide a bad habit, and solo practitioners have no colleague to catch their drift.</p>

<div class="callout callout-info">
<h3>The Acupuncture Streams</h3>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Items</th></tr>
</thead>
<tbody>
<tr><td>Sharps</td><td>Orange-lidded sharps container (no medicine contact)</td><td>Acupuncture needles — solid filiform needles used with no medicines</td></tr>
<tr><td>Clinical waste</td><td>Clinical waste bag (orange/yellow by composition)</td><td>Bloodied cotton wool and swabs from patients known to have an infection; anything with medicine contact (e.g. electro-acupuncture where medicinal products are involved — rare; check your own protocol)</td></tr>
<tr><td>Offensive waste</td><td>Tiger-stripe bag</td><td>Non-infectious couch roll, wipes, and soft waste contaminated with bodily fluids from patients not known to have an infection</td></tr>
<tr><td>General waste</td><td>Black bag</td><td>Clean couch roll, packaging, unworn gloves</td></tr>
</tbody>
</table>
</div>

<h3>The Key Colour Decision: Orange Lid</h3>
<p>Acupuncture needles are almost always <strong>orange-lidded</strong> container waste: they are sharps, they are blood-contaminated at most, and they have contacted no medicine. This surprises practitioners trained to think "anything medical is yellow". The deciding question is medicine contact, not medical context. Two exceptions to check in your own practice: moxibustion equipment and any clinic that combines acupuncture with injectable therapies (some medical acupuncturists use local anaesthetic or trigger-point injections) — those needles are yellow-lidded.</p>

<h3>Walk One Treatment Through the Framework</h3>
<p>A patient attends for a standard body acupuncture session, no medicines used:</p>
<ol>
<li><strong>Each needle on removal</strong> → orange-lidded sharps container at the couch side, disposed needle by needle as part of the close-down sequence — not gathered on a tray</li>
<li><strong>Cotton wool with a spot of blood, patient healthy</strong> → offensive stream: tiger-stripe where your accumulated quantities reach 7kg per bag per collection period; below 7kg, black bag is permitted for tattoo/piercing-style soft waste — weigh a week''s bags and confirm the route with your waste contractor</li>
<li><strong>Couch roll the patient lay on, no blood</strong> → black bag (or tiger-stripe if visibly soiled)</li>
<li><strong>Wipes used to clean the couch</strong> → tiger-stripe if soiled with bodily fluids, black bag if clean</li>
<li><strong>Needle packaging</strong> → black bag</li>
</ol>

<div class="callout callout-warning">
<h3>The Tray Habit</h3>
<p>The classic acupuncture error is removing all needles onto a tray and carrying them to a bin across the room — a bundle of loose sharps in an uncovered container. Needles go from skin directly into the sharps container at the couch, one at a time, while the patient rests. If the container cannot reach the couch, the couch moves, not the needles.</p>
</div>

<h3>Electro-Acupuncture and Cupping Notes</h3>
<ul>
<li><strong>Electro-acupuncture leads and clips</strong> are not sharps — clean and disinfect per manufacturer instructions</li>
<li><strong>Cupping equipment</strong> is reusable; the wipes and cotton from it follow the framework as above</li>
<li><strong>Bloodletting / wet-cupping (hijama)</strong> practitioners: this produces significantly more bloodied waste — every item follows the clinical/offensive questions, and blade waste is sharps; confirm your contractor''s arrangements before offering these services</li>
</ul>'),

  ('Sector Focus: Acupuncture and Complementary Therapies',
   'Small Practices, Solo Practitioners, and Portable Systems', 15, 2,
'<h2>Designed for One-Person Operations</h2>
<p>Many acupuncture and complementary therapy practitioners work alone or in very small clinics. They may not have a dedicated waste storage area, may share rooms in multi-therapy centres, or may treat in clients'' homes. The system has to be small, portable, and airtight in its documentation.</p>

<h3>The Compact Station</h3>
<ul>
<li><strong>Portable orange-lidded sharps container</strong> (small community-style boxes are designed for this) mounted or placed at the couch — never loose on the floor or windowsill</li>
<li><strong>Two pedal bins or bag holders</strong>: tiger-stripe and general, side by side</li>
<li><strong>One wall chart</strong>: the four streams with your actual items — needle, bloodied swab, couch roll, wrapper</li>
</ul>

<h3>Multi-Therapy Centres and Shared Rooms</h3>
<p>Where you rent a room in a shared centre, clarify in writing who provides which bins, who the waste contract belongs to, and whose Duty of Care documentation covers your waste. Your waste is <strong>your</strong> legal responsibility under Section 34 of the EPA 1990 — "the centre handles it" is only true if the centre genuinely holds a compliant contract that covers your streams. If in doubt, hold your own contract; a solo practitioner''s waste volumes are small and inexpensive to collect.</p>

<div class="callout callout-info">
<h3>Solo Practitioner Documentation Kit</h3>
<p>Your entire compliance file is four documents: (1) your waste contract and carrier registration check; (2) transfer/consignment notes retained three years; (3) your one-page written procedure (the colour chart plus the four questions); (4) your self-training record — you are both the trainer and the trainee, and the record proves the competence you claim.</p>
</div>

<h3>Home Visits</h3>
<p>For practitioners treating in clients'' homes:</p>
<ul>
<li>Carry a portable lockable sharps container and rigid carriers for each stream</li>
<li>All waste returns to your registered premises for storage and collection — needles and bloodied waste never go into a client''s household bins</li>
<li>Keep a log of waste returned per visit; your transfer notes must match your premises as the point of origin</li>
</ul>

<h3>Collections for Small Volumes</h3>
<ul>
<li>Small practices typically need infrequent collections — but sharps containers must still be changed at the fill line, however long that takes</li>
<li>Choose a contractor who accepts small-volume healthcare producers; many offer pay-per-collection arrangements</li>
<li>Verify carrier registration before the first collection and periodically after — the Environment Agency''s public register takes minutes to check</li>
</ul>

<h3>Practical Exercise</h3>
<p>Write your one-page procedure tonight: the four questions, your four streams, your local 7kg position (weigh your bags, note the figure), and your contractor''s details. Date and sign it. That page is your procedure, your training document, and your inspection answer, all in one.</p>'),

  ('Sector Focus: Acupuncture and Complementary Therapies',
   'Training Yourself and Your Small Team', 15, 3,
'<h2>When the Practitioner Is Also the Trainer</h2>
<p>In a small practice — often the practitioner is also the trainer — training takes the form of self-discipline plus brief sessions for any support staff (receptionists, cleaners, locum practitioners who cover your leave).</p>

<h3>The Self-Training Cycle</h3>
<ol>
<li><strong>Quarterly self-audit</strong>: run the Module 14 checklist on your own station; date and file it</li>
<li><strong>Quarterly bag check</strong>: one bag per stream before collection — look for bloodied swabs in the black bag (the classic acupuncture error) or needles anywhere but the sharps container</li>
<li><strong>Annual refresher</strong>: re-read your own one-page procedure and update it for any changes in services offered</li>
</ol>

<div class="callout callout-info">
<h3>Cover and Locums</h3>
<p>When someone covers your clinic during leave, they inherit your waste responsibilities for that week. Give them a five-minute induction: the chart, the four questions, the orange-lid rule, and where the sharps container lives. Leave the pocket card on the couch. Their errors land on your compliance record.</p>
</div>

<h3>Brief Sessions for Support Staff</h3>
<p>Receptionists and cleaners in a small clinic need exactly two things: the colour code, and the "never reach in" rule. Run the Module 6 micro-training format with three items — needle prop (safe), bloodied swab (sealed), clean wrapper — and let them sort. Ten minutes, once a year, recorded.</p>

<h3>Scenario Drills</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Response</th></tr>
</thead>
<tbody>
<tr><td>A colleague suggests all acupuncture waste is "clinical" and belongs in yellow bags</td><td>Walk the four questions: needles are sharps → orange-lidded; bloodied swabs from healthy patients → offensive/tiger or black under 7kg; only infection or medicine contact changes the stream</td></tr>
<tr><td>You notice bloodied cotton wool in the general bin after a busy day</td><td>Do not reach in — gloves and tongs to re-sort, or re-classify the bag per contractor guidance; trace why (bin position? habit?)</td></tr>
<tr><td>A patient asks to take their used needles home</td><td>Decline for used needles — they are your waste once used; provide a secure container request via your contractor if the patient self-needles at home</td></tr>
<tr><td>Your sharps container is three-quarters full two months before your next scheduled collection</td><td>Change and seal it now, label it, and contact your contractor for an interim collection — fill line rules beat collection schedules</td></tr>
</tbody>
</table>

<h3>Your Acupuncture Clinic Checklist</h3>
<ol>
<li>Orange-lidded sharps container at the couch — unless your protocol uses medicines (then yellow too)</li>
<li>Tiger-stripe and general bins side by side; 7kg position documented</li>
<li>One-page procedure written, dated, signed</li>
<li>Contract with a registered carrier; registration verified; notes retained three years</li>
<li>Home-visit kit: lockable portable sharps container, rigid carriers, return-to-premises log</li>
<li>Quarterly self-audit and bag check filed</li>
</ol>

<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>Your acupuncture or complementary therapy clinic now has a simple, consistent, fully documented waste system. Module 11 moves to the studio sector — tattoo and piercing — where sharps volume and chemical waste raise the stakes.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'practical-waste-segregation-staff-training'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

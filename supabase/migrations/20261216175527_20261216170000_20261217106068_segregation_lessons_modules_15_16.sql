/*
# Populate lessons for Practical Waste Segregation course, modules 15-16

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 15 and 16 of
   the "Practical Waste Segregation and Staff Training" course — Building a Waste
   Safety Culture, and the Final Assessment & Certification module — following the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger). Final lessons end with a 'Module N Complete'
   callout-info.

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
  ('Building a Waste Safety Culture: Leadership, Communication, and Engagement',
   'What Culture Actually Is — and How Leaders Set It', 20, 1,
'<h2>Beyond Bins and Bags</h2>
<p>Waste safety is not just about bins and bags. It is about culture — the shared values, beliefs, and behaviours that determine how people actually behave when no one is watching. Every element of this course — the colour code, the decision framework, the stations, the audits — holds only inside a culture that sustains it.</p>

<div class="callout callout-info">
<h3>The Three Elements of a Waste Safety Culture</h3>
<ol>
<li><strong>Leadership by example</strong> — the manager visibly using the correct bin</li>
<li><strong>Clear communication</strong> — regular reminders, feedback, and recognition</li>
<li><strong>Staff engagement</strong> — involving staff in problem-solving and improvement</li>
</ol>
</div>

<h3>Leadership by Example</h3>
<p>Leaders set the tone. If the practice owner or manager walks past an overfilled sharps container without comment, staff learn that it does not matter. If they stop, fix it, and thank the person who reported it, staff learn that it does matter — and that reporting is safe.</p>
<ul>
<li><strong>Use the bins yourself</strong>, visibly: bin your own gloves into the correct stream in front of staff, every day</li>
<li><strong>Respond to every report</strong> within the shift: a reported full container is a gift, not an interruption</li>
<li><strong>Never audit by ambush</strong>: walk the stations with staff, not at them</li>
<li><strong>Budget visibly</strong>: when the manager signs off containers, training time, and station equipment without complaint, staff see that compliance is funded, not resented</li>
</ul>

<div class="callout callout-warning">
<h3>The Shadow Message</h3>
<p>Every shortcut a leader takes is a lesson to the team. A manager who carries a used glove across a room to "save time" has just licensed that behaviour for everyone who saw it — whatever the poster on the wall says. Culture is set by what leaders do at the moments they think no one is watching.</p>
</div>

<h3>Worked Examples Across Sectors</h3>
<table>
<thead>
<tr><th>Sector</th><th>Culture Moment</th><th>Leadership Response That Builds Culture</th></tr>
</thead>
<tbody>
<tr><td>Care home</td><td>Night carer reports the tiger-stripe roll ran out on shift</td><td>Thank the report, restock next morning, review the checklist stock line — the reporter is praised in the team meeting</td></tr>
<tr><td>Dental practice</td><td>Nurse stops a locum from recapping an anaesthetic needle</td><td>Publicly back the nurse; the locum gets the induction; the intervention is framed as protecting the locum</td></tr>
<tr><td>Beauty clinic</td><td>Associate practitioner puts a toxin needle in the yellow bin</td><td>No blame for the report; walk the four questions together; purple container repositioned closer so the right choice is easier</td></tr>
<tr><td>Veterinary practice</td><td>Receptionist finds dressing waste in the general bin in reception</td><td>Tongs and re-sort with the receptionist present; trace the source; coach without naming; thank the finder</td></tr>
</tbody>
</table>

<h3>Why Blame Kills Compliance</h3>
<p>Blame shuts down reporting, and silence is where contamination breeds. A culture where the person who made the error hides it produces dirty streams nobody knows about; a culture where errors are surfaced and coached produces self-correcting teams. The choice is made one response at a time.</p>'),

  ('Building a Waste Safety Culture: Leadership, Communication, and Engagement',
   'Communication That Keeps Waste Safety Visible', 15, 2,
'<h2>Frequency Beats Volume</h2>
<p>One training session a year cannot hold sixteen modules of knowledge against twelve months of busy shifts. Communication keeps the course alive between sessions — and the pattern across all channels is short, specific, and frequent.</p>

<h3>The Communication Channels</h3>
<table>
<thead>
<tr><th>Channel</th><th>Cadence</th><th>Content</th></tr>
</thead>
<tbody>
<tr><td>Posters at waste stations</td><td>Permanent, refreshed quarterly</td><td>Colour chart, the local trap, the four questions</td></tr>
<tr><td>Team meetings</td><td>Monthly, 15 minutes</td><td>Micro-training (Module 6) built on audit findings (Module 14)</td></tr>
<tr><td>Newsletters/notices</td><td>Quarterly</td><td>Trend numbers: contamination down, tiger volumes up, rejections at zero — wins and next focus</td></tr>
<tr><td>One-to-one conversations</td><td>Opportunistic</td><td>Specific, private, immediate coaching after an observed error</td></tr>
<tr><td>Handover</td><td>Daily</td><td>Waste line on the handover sheet: stock, incidents, outbreak mode status</td></tr>
</tbody>
</table>

<h3>Giving Feedback That Works</h3>
<p>Feedback has two jobs: reinforce good practice and correct errors without blame. The structure for both is the same — <strong>specific, immediate, private (for corrections), and about the behaviour, not the person</strong>.</p>
<ul>
<li><strong>Reinforcing</strong>: "I saw you take the pad straight to the tiger bag — exactly right." Thirty seconds, in front of peers, names the behaviour</li>
<li><strong>Correcting</strong>: "Let''s look at that needle — where should it have gone, and what made the right bin hard to reach?" Curiosity, not accusation; the question often surfaces a station-design fault that caused the error</li>
<li><strong>Never</strong>: public correction, sarcasm, or "I''ve told you a hundred times" — each one teaches staff to hide errors</li>
</ul>

<div class="callout callout-info">
<h3>The Two-Question Coaching Move</h3>
<p>When you observe an error, ask: "Which question did the framework skip?" and "What made the right choice hard?" The first fixes knowledge; the second fixes design. Between them, they solve most of what audits find.</p>
</div>

<h3>Making the Numbers Visible</h3>
<p>Post the trend where staff gather: contamination events per cycle, tiger-stripe versus yellow volumes, collections completed without rejection. Numbers make the abstract real — and rising tiger-stripe volume becomes the team''s shared scoreboard, not an admin statistic.</p>

<h3>Engaging Staff in the Fix</h3>
<p>Engagement means involving staff in problem-solving, not just compliance:</p>
<ul>
<li>Ask the people who use a station to design its layout — they know the workflow</li>
<li>Let the team choose the chart format and write the "local trap" line themselves</li>
<li>Rota a "waste champion" per shift: not extra work, just named ownership of the station checklist</li>
<li>Invite the improvement ideas: "what one thing would make the right bin the easy bin?" — then do it, and say who suggested it</li>
</ul>'),

  ('Building a Waste Safety Culture: Leadership, Communication, and Engagement',
   'Assessing Your Culture and Sustaining It', 15, 3,
'<h2>Measuring Something Soft</h2>
<p>Culture sounds unmeasurable, but its symptoms are observable. This lesson gives you a culture assessment tool and the habits that sustain the culture once built.</p>

<h3>The Culture Assessment Tool</h3>
<p>Rate each statement honestly — 0 (never true), 1 (sometimes), 2 (always) — then total and interpret:</p>
<table>
<thead>
<tr><th>Statement</th><th>Score 0–2</th></tr>
</thead>
<tbody>
<tr><td>The manager/owner visibly uses the correct bins</td><td></td></tr>
<tr><td>Staff report problems (full containers, missing stock, wrong items) without hesitation</td><td></td></tr>
<tr><td>Reports get a same-day response and a thank-you</td><td></td></tr>
<tr><td>New and agency staff are inducted on waste on day one, every time</td><td></td></tr>
<tr><td>The monthly 15-minute session happens even in busy months</td><td></td></tr>
<tr><td>Corrections happen privately, about behaviour, not people</td><td></td></tr>
<tr><td>Staff could explain why segregation matters (cost/carbon/compliance), not just which bin</td><td></td></tr>
<tr><td>The trend numbers are posted and people know what they mean</td><td></td></tr>
<tr><td>Improvement ideas from staff get implemented and credited</td><td></td></tr>
<tr><td>Waste is on the agenda in every relevant meeting, not just audit season</td><td></td></tr>
</tbody>
</table>
<p><strong>Interpretation</strong>: 16–20 — a self-sustaining culture; protect it. 10–15 — forming; push on communication and engagement. Below 10 — the systems are carrying it alone; start with leadership visibility and reporting safety, because nothing else sticks without them.</p>

<h3>Sustaining the Culture</h3>
<ol>
<li><strong>Protect the rituals</strong>: the monthly session, the station checklist, the trend page — culture lives in rituals that survive busy weeks</li>
<li><strong>Onboard into the culture, not just the job</strong>: induction includes the why, not just the how</li>
<li><strong>Refresh the why annually</strong>: retell the cost/carbon/compliance story with your own numbers</li>
<li><strong>Renew the faces</strong>: rotate the waste champion role; new owners re-energise it</li>
<li><strong>Keep the response promise</strong>: same-day response to reports is the single highest-leverage habit in the list</li>
</ol>

<div class="callout callout-warning">
<h3>Culture Regresses Faster Than It Builds</h3>
<p>Two months of skipped meetings, unanswered reports, and visible shortcuts can undo a year of building. If the assessment score drops, treat it as a leading indicator — it falls before the audit findings rise.</p>
</div>

<h3>Your Culture Checklist</h3>
<ol>
<li>Culture assessment completed and scored this quarter</li>
<li>Same-day response to waste reports is a stated team norm</li>
<li>Trend numbers posted where staff gather</li>
<li>Waste champion rota in place</li>
<li>Assessment repeated quarterly — score tracked on the trend page</li>
</ol>

<div class="callout callout-info">
<h3>Module 15 Complete</h3>
<p>You now have the cultural layer that makes every previous module durable: leadership by example, communication rhythms, and genuine engagement. Module 16 brings the whole course together for the final assessment.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Waste Segregation Competence',
   'The Course in One Page: Revision of the Core Principles', 20, 1,
'<h2>Sixteen Modules, One System</h2>
<p>This final module brings everything together. Before the scenario-based assessment, revise the core principles — if you can teach each line below, you are ready.</p>

<h3>The Foundations (Modules 1–2)</h3>
<ul>
<li><strong>The business case</strong>: cost (offensive cheaper than clinical, general cheaper still), carbon (20:20:60 target — 20% or less incineration, 20% or less alternative treatment, 60% or more energy-from-waste/offensive), compliance (EPA 1990 s.34 Duty of Care; Environment Agency requires rigorous segregation at source, audited ongoing)</li>
<li><strong>The colour code (HTM 07-01)</strong>: yellow = infectious requiring incineration; orange = infectious suitable for alternative treatment (no anatomical/chemicals/medicines); tiger-stripe = offensive/hygiene; purple = cytotoxic/cytostatic; blue = non-hazardous medicines; red = anatomical; black = domestic</li>
</ul>

<h3>The Method (Modules 3–6)</h3>
<ul>
<li><strong>The decision framework</strong>: 1) sharp? → yellow/orange/purple lid by contact; 2) contaminated with blood/fluids? if no → black bag; 3) known or suspected infection? → clinical (yellow/orange) vs tiger-stripe; 4) medicine or chemical contact? → medicinal/cytotoxic stream overrides</li>
<li><strong>The 7kg rule</strong>: tattoo/piercing soft waste is offensive at 7kg or more per bag per collection period; under 7kg, black bag permitted</li>
<li><strong>Sharps discipline</strong>: dispose at point of use; never recap; temporary closure between uses; never retrieve; change at the fill line; label with origin and dates; Sharps Regulations 2013 duties; needlestick protocol — encourage bleeding, wash, cover, urgent medical advice, report and document</li>
<li><strong>Stations</strong>: every stream within reach at every point of production; sharps containers never on the floor; pedal bins for bags; named shift checks; secure lockable storage sized to collections</li>
<li><strong>Training</strong>: 15-minute sessions — objective, three messages, demonstration, check; competency recorded; pocket cards for agency staff; blame kills reporting</li>
</ul>

<h3>The Sectors (Modules 7–13)</h3>
<table>
<thead>
<tr><th>Sector</th><th>The Defining Rule</th></tr>
</thead>
<tbody>
<tr><td>Beauty & aesthetics</td><td>Toxin = purple (cytotoxic); fillers = yellow; combined-appointment gloves touched by both = purple route; sort at production</td></tr>
<tr><td>Care homes</td><td>Infection status decides tiger vs clinical; pads/PPE out of yellow is the big win; outbreak mode is deliberate and temporary</td></tr>
<tr><td>Dental</td><td>Amalgam never touches a bag — mercury suppressant containers and separator; anaesthetic needles yellow-lidded; audit every 2 years under 5 tonnes</td></tr>
<tr><td>Acupuncture</td><td>Needles with no medicine contact = orange-lidded; 7kg rule for bloodied swabs; portable, documented, solo-proof</td></tr>
<tr><td>Tattoo & piercing</td><td>Orange-lidded sharps; 7kg rule is central; chemicals need COSHH and a specialist route; public-facing storage security</td></tr>
<tr><td>Podiatry</td><td>Clippings = tiger-stripe (healthy patient); single-handed blade removal; written care-home authorisation and patient permission for mobile waste</td></tr>
<tr><td>Veterinary & other</td><td>Same framework; anatomical separated; chemotherapy = purple; zoonosis changes the route — take specialist advice</td></tr>
</tbody>
</table>

<h3>The System (Modules 14–15)</h3>
<ul>
<li><strong>Monitor monthly, audit formally</strong> (interval by tonnage), document findings, feed training, verify fixes, track the trend</li>
<li><strong>Culture</strong>: leadership by example, same-day response to reports, communication rhythms, staff engagement — culture regresses faster than it builds</li>
</ul>

<div class="callout callout-info">
<h3>Consignment Notes and Retention</h3>
<p>One last documentation fact before assessment: hazardous waste consignment notes are retained for <strong>three years</strong>; transfer notes for other streams per your contractor''s requirements; carrier registration verified before first collection and periodically after.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Waste Segregation Competence',
   'Scenario-Based Assessment: Make the Calls', 15, 2,
'<h2>How the Assessment Works</h2>
<p>The final assessment is a scenario-based quiz testing your ability to apply segregation principles and training techniques to real healthcare situations. Below are the scenario types you will face, with worked model answers. Work through them without looking back, then check yourself — that self-check is the practice run for the assessed quiz.</p>

<h3>Scenario Set 1: Segregation Decisions</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Model Answer</th></tr>
</thead>
<tbody>
<tr><td>A busy beauty clinic on a Saturday: a glove contacted both a toxin vial and filler. Where does it go?</td><td>Cytotoxic contamination governs — purple route. Then retrain: sort at production so items never touch both</td></tr>
<tr><td>Care home night shift: pads and PPE from a resident with no infection are in a yellow bag</td><td>Offensive waste — tiger-stripe. Re-classify the bag, coach with the infection question, feed to the monthly audit</td></tr>
<tr><td>Dental surgery: an extracted tooth with an amalgam restoration</td><td>Mercury suppressant container — never a clinical waste bag or sharps bin</td></tr>
<tr><td>Acupuncture clinic: bloodied cotton wool, patient healthy, the week''s bag weighs 5kg</td><td>Under the 7kg threshold for soft tattoo/piercing-type waste — black bag permitted; document your measurement; if volumes rise, move to tiger-stripe</td></tr>
<tr><td>Tattoo studio: cartridges gathered on the table "while the client pays"</td><td>Immediate disposal at the point of use, orange-lidded container — no pauses</td></tr>
<tr><td>Podiatry home visit: infected ulcer dressing, no consent recorded for waste disposal</td><td>Seal and return it to your registered premises under your own contract; record consent next visit</td></tr>
<tr><td>Veterinary chemotherapy drip set in the ward clinical bag</td><td>Cytotoxic (purple) stream; manage the bag as contaminated; investigate and retrain</td></tr>
</tbody>
</table>

<h3>Scenario Set 2: Training and Culture</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Model Answer</th></tr>
</thead>
<tbody>
<tr><td>An agency nurse has never seen your colour chart and starts a shift alone</td><td>Two-minute station walkthrough plus pocket card before the first task; chart does the training; note it on the record</td></tr>
<tr><td>A member of staff repeatedly puts clean wrappers in the yellow bag</td><td>Private coaching with the four questions; check whether the black bin is within reach (design); competency record; monthly drill</td></tr>
<tr><td>A rejected collection has just cost the practice £400</td><td>Formal record, root-cause bag audit, targeted 15-minute training, trend entry — and no blame-hunting: find the system cause</td></tr>
<tr><td>The manager walks past an overfilled sharps container daily</td><td>Culture failure — leadership by example is the fix; the assessment tool flags it; same-day response habits rebuilt</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Assessment Tips</h3>
<p>Answer with the framework, not memorised lists — the four questions get you to the right answer even for items you have never seen. When a scenario includes a genuinely uncertain item, the professional answer is to check with your waste contractor, never to guess into a bag.</p>
</div>'),

  ('Final Assessment and Certification: Demonstrating Waste Segregation Competence',
   'Certification and Continuing Professional Development', 15, 3,
'<h2>Your Certificate of Completion</h2>
<p>On successful completion of the final assessment, you receive your <strong>Certificate of Completion in Practical Waste Segregation and Staff Training</strong>. This certificate demonstrates your competence to employers, EHOs, commissioners, and regulators.</p>

<h3>What the Certificate Signals</h3>
<ul>
<li>You can apply the HTM 07-01 colour-coding system across all waste streams</li>
<li>You can make correct segregation decisions at the point of production, in any of the sectors covered</li>
<li>You can set up compliant waste stations and train staff to use them</li>
<li>You can monitor, audit, and continuously improve a waste compliance system</li>
<li>You can build a culture of waste safety — the layer that makes everything else durable</li>
</ul>

<div class="callout callout-info">
<h3>Where to Keep It</h3>
<p>File the certificate in your waste compliance file (Module 14) alongside training records, audit reports, and transfer/consignment notes. That folder is what you produce in minutes when an inspector asks — the certificate is its front page.</p>
</div>

<h3>Continuing Professional Development</h3>
<p>Waste regulation moves. Keep current deliberately, not accidentally:</p>
<table>
<thead>
<tr><th>What Changes</th><th>How to Stay Updated</th></tr>
</thead>
<tbody>
<tr><td>HTM 07-01 revisions</td><td>Watch for and review revisions to the Health Technical Memorandum; update your charts and policy when the colour code or classifications change</td></tr>
<tr><td>NHS Clinical Waste Strategy updates</td><td>The 20:20:60 target and its supporting guidance evolve; NHS-facing and aspiration-aligned settings should track published updates</td></tr>
<tr><td>Changes to waste regulations</td><td>Hazardous waste, Duty of Care, and classification guidance (including WM3) are amended over time — verify against current government guidance annually</td></tr>
<tr><td>Your own services</td><td>Any new treatment, product, medicine, or premises triggers a station, chart, and training review the same week (Module 2 rule)</td></tr>
</tbody>
</table>

<h3>Your Annual CPD Rhythm</h3>
<ol>
<li><strong>Annually</strong>: re-read your policy against current HTM 07-01 and government guidance; refresh this course for yourself</li>
<li><strong>Annually</strong>: re-run your culture assessment and formal audit — compare scores and trends year on year</li>
<li><strong>Ongoing</strong>: monthly micro-trainings, quarterly sorting tests, event-triggered reviews</li>
<li><strong>On change</strong>: update charts, stations, and training the same week a service changes</li>
</ol>

<h3>Closing: The Standard You Walk Past</h3>
<p>You began this course with the business case and end it with the culture that sustains it. The single sentence that carries the whole course is the one about standards: <strong>the standard you walk past is the standard you accept</strong>. Walk the rooms, check the stations, thank the reporters, teach the four questions — and correct segregation becomes what your organisation simply is.</p>

<div class="callout callout-info">
<h3>Module 16 Complete — Course Complete</h3>
<p>You have completed all sixteen modules: the business case, the colour code, the decision framework, sharps safety, station setup, train-the-trainer, seven sector protocols, monitoring and audit, and culture. Complete the final assessment to receive your Certificate of Completion in Practical Waste Segregation and Staff Training.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'practical-waste-segregation-staff-training'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

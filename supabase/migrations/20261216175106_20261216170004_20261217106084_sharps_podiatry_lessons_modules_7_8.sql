/*
# Populate lessons for Podiatry Sharps course modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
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
  ('Sharps Risk Assessment: Identifying Hazards, Evaluating Risks, and Implementing Controls',
   'The Risk Assessment Process', 20, 1,
'<h2>Not a Paperwork Exercise</h2>
<p>A risk assessment is not a paperwork exercise — it is the foundation of sharps safety. It identifies where sharps injuries can happen, evaluates the likelihood and severity, and implements controls to prevent them. A risk assessment that does not change anything in the room is a failed assessment, no matter how neatly it is filed.</p>

<h3>The Process, Step by Step</h3>
<ol>
<li><strong>Identify the hazards</strong> — which sharps, which procedures, which settings (your instrument inventory from Module 2 feeds this step directly)</li>
<li><strong>Identify who is at risk</strong> — podiatrists, assistants, cleaners, colleagues, patients, care home residents, household members at domiciliary visits</li>
<li><strong>Evaluate the risk</strong> — likelihood and severity, for each hazard and each exposed group</li>
<li><strong>Implement controls</strong> — using the hierarchy in the next lesson</li>
<li><strong>Record and review</strong> — document the assessment and update it when practices change</li>
</ol>

<div class="callout callout-info">
<h3>Who Must Be on the "At Risk" List</h3>
<p>Podiatry practices routinely underestimate this list. Beyond the clinician: assistants who clear trolleys, cleaners who handle waste bags, reception staff who might move a container, carers in a patient''s home, and household members including children and pets at domiciliary visits. If a person can physically reach a used sharp, they are on the list.</p>
</div>

<h3>Evaluating Likelihood and Severity</h3>
<table>
<thead>
<tr><th>Hazard Example</th><th>Likelihood Driver</th><th>Severity Driver</th></tr>
</thead>
<tbody>
<tr><td>LA needlestick during nail surgery</td><td>Frequency of blocks; container reach</td><td>Hollow-bore, BBV exposure potential</td></tr>
<tr><td>Scalpel blade cut while mounting</td><td>Blade changes per day; method used</td><td>Cut depth; contamination</td></tr>
<tr><td>Burr dust inhalation</td><td>Drilling hours; extraction status</td><td>Respiratory sensitisation; infectious particles</td></tr>
<tr><td>Cleaner injured by waste bag sharp</td><td>Segregation discipline; bag handling</td><td>Percutaneous exposure</td></tr>
<tr><td>Container knocked at care home</td><td>Environment stability; resident behaviour</td><td>Multiple exposed sharps; vulnerable people</td></tr>
</tbody>
</table>

<h3>The Mandated Assessments</h3>
<p>The Sharps Regulations 2013 make two assessments specifically mandatory for podiatry:</p>
<ul>
<li><strong>A risk assessment must be undertaken when using rotating drills and burrs</strong> — covering the dust, fume, and particle hazards from Module 5</li>
<li><strong>A risk assessment must be undertaken when considering recapping</strong> — which in podiatry should conclude that recapping is unnecessary and prohibited, because point-of-use disposal removes the need</li>
</ul>

<h3>Practical Exercise</h3>
<p>Draft your hazard list now: one row per sharp instrument, with the settings it is used in and the people exposed. Leave the likelihood, severity, and control columns blank — the next lesson fills them. This draft is the working copy of your practice''s sharps risk assessment.</p>'),

  ('Sharps Risk Assessment: Identifying Hazards, Evaluating Risks, and Implementing Controls',
   'The Hierarchy of Controls', 15, 2,
'<h2>Work Down the Hierarchy</h2>
<p>The hierarchy of controls ranks control types by how reliably they remove risk. Always look first at the top of the hierarchy — removing the hazard entirely — before reaching for PPE at the bottom:</p>

<table>
<thead>
<tr><th>Level</th><th>Question to Ask</th><th>Podiatry Examples</th></tr>
</thead>
<tbody>
<tr><td>1. Elimination</td><td>Can the sharp be removed from the procedure entirely?</td><td>Non-sharp debridement methods where clinically appropriate</td></tr>
<tr><td>2. Substitution</td><td>Can a safer sharp be used?</td><td>Safety-engineered needles; blade removers; single-use burrs replacing difficult-to-clean reusables</td></tr>
<tr><td>3. Engineering controls</td><td>Can equipment separate people from the hazard?</td><td>Sharps containers at point of use; wall brackets; local exhaust ventilation for drilling</td></tr>
<tr><td>4. Administrative controls</td><td>Can procedure and training reduce exposure?</td><td>Point-of-use routine; no-recapping policy; session drills; signage</td></tr>
<tr><td>5. PPE</td><td>What protection does the person wear?</td><td>Gloves, aprons, fine-particle masks, eye protection</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>PPE Is the Last Line, Not the First</h3>
<p>Gloves do not stop a hollow-bore needle — a needle that penetrates a patient penetrates a glove with ease. If your risk assessment lists PPE as the only control for a needlestick hazard, the assessment has failed. PPE complements engineering and administrative controls; it never replaces them.</p>
</div>

<h3>Worked Example: The LA Needle</h3>
<p>Applying the hierarchy to your highest-risk sharp:</p>
<ol>
<li><strong>Elimination</strong> — LA is clinically necessary for nail surgery, so elimination is not available; record that judgment</li>
<li><strong>Substitution</strong> — safety-engineered needles with shielding mechanisms, where clinically appropriate</li>
<li><strong>Engineering</strong> — yellow-lidded container within arm''s reach of the injection position; no carrying, no recapping</li>
<li><strong>Administrative</strong> — point-of-use routine, assistant prompting, needlestick drill every quarter</li>
<li><strong>PPE</strong> — gloves as standard clinical protection</li>
</ol>
<p>Record each level in the assessment, including the levels you rejected and why. An inspector reading your assessment wants to see the reasoning, not just the conclusion.</p>

<h3>Worked Example: The Rotary Burr</h3>
<ol>
<li><strong>Elimination</strong> — not available; reduction is the treatment</li>
<li><strong>Substitution</strong> — single-patient-use burrs where decontamination cannot be assured; drills with integrated extraction</li>
<li><strong>Engineering</strong> — local exhaust ventilation at the burr site</li>
<li><strong>Administrative</strong> — session ventilation routines, damp-wipe cleaning, training on the inhalation hazard</li>
<li><strong>PPE</strong> — fine-particle mask, gloves, apron, eye protection</li>
</ol>

<h3>Review Triggers</h3>
<p>Review and update the assessment when:</p>
<ul>
<li>You introduce a new instrument, product, or treatment</li>
<li>You change settings — a new care home contract, a new clinic room</li>
<li>An injury or near-miss occurs</li>
<li>Guidance changes — Sharps Regulations revisions, HSE updates</li>
<li>At minimum, annually</li>
</ul>

<h3>Practical Exercise</h3>
<p>Take the two highest-likelihood hazards from your draft assessment and run each through the five levels. If any level was skipped without a recorded reason, complete it — that reasoning is what makes the assessment defensible.</p>'),

  ('Sharps Risk Assessment: Identifying Hazards, Evaluating Risks, and Implementing Controls',
   'Documenting and Reviewing Your Assessment', 15, 3,
'<h2>The Document Itself</h2>
<p>A defensible sharps risk assessment has a predictable shape. Inspectors and insurers look for the same elements every time:</p>

<table>
<thead>
<tr><th>Section</th><th>Contents</th></tr>
</thead>
<tbody>
<tr><td>Header</td><td>Practice name, assessor name and role, date, review date</td></tr>
<tr><td>Scope</td><td>Settings covered: clinic rooms, domiciliary, care homes, nail surgery</td></tr>
<tr><td>Hazard identification</td><td>Every sharp from your instrument inventory, per setting</td></tr>
<tr><td>Who is at risk</td><td>Staff, contractors, cleaners, patients, others in each setting</td></tr>
<tr><td>Risk evaluation</td><td>Likelihood and severity per hazard; existing controls noted</td></tr>
<tr><td>Controls</td><td>The hierarchy applied per hazard, with rejected options and reasons</td></tr>
<tr><td>Action plan</td><td>Outstanding controls, owner, and deadline for each</td></tr>
<tr><td>Review</td><td>Review date and the review triggers</td></tr>
</tbody>
</table>

<h3>Adapt the Template to Your Practice</h3>
<p>Start from the template structure above and populate it from your own inventory and settings. Common adaptations:</p>
<ul>
<li><strong>Solo practitioners</strong>: include household members and patients'' household members for domiciliary work</li>
<li><strong>Practices with assistants</strong>: assess assistant tasks separately — trolley clearing and instrument reprocessing carry their own exposure routes</li>
<li><strong>Multi-site practices</strong>: one assessment per site, or one assessment with a setting appendix per site</li>
</ul>

<div class="callout callout-info">
<h3>The Action Plan Is the Assessment</h3>
<p>The most valuable page in the document is the action plan: the controls you have identified but not yet implemented, each with a named owner and a deadline. An assessment with an empty action plan either describes a perfect practice (rare) or has stopped thinking at the identification stage (common). Inspectors ask about the action plan because it shows the assessment is alive.</p>
</div>

<h3>Keeping It Current</h3>
<ul>
<li>Diarise the annual review now — not "when things quieten down"</li>
<li>Log injuries and near-misses as review triggers with the date they occurred</li>
<li>Version and date each revision; keep superseded versions for your records</li>
<li>Link the assessment to your sharps policy, training plan, and audit checklist so all four documents tell the same story</li>
</ul>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>You can now run the five-step risk assessment process, apply the hierarchy of controls to blades, needles, and burrs, and maintain a documented, reviewed assessment with a live action plan. Module 8 turns to the people who must live by it: training your team and building a sharps safety culture.</p>
</div>'),

  ('Training Your Team and Building a Sharps Safety Culture',
   'Structuring an Effective Sharps Training Session', 20, 1,
'<h2>The Regulatory Duty</h2>
<p>The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 require <strong>training for all staff who may be exposed to sharps</strong>. In a podiatry practice that includes not only podiatrists but assistants who clear trolleys and reprocess instruments, and — depending on their tasks — reception and cleaning staff who might encounter waste or containers. This module is designed for practice owners, managers, and senior podiatrists who must deliver that training effectively.</p>

<h3>The Session Structure</h3>
<p>A short, effective session — 45 to 60 minutes — covering six fixed points:</p>
<ol>
<li><strong>The sharps hazards in your practice</strong> — walk through your instrument inventory and the specific injuries each can cause</li>
<li><strong>The colour-coding system</strong> — orange, yellow, and purple lids, and which procedures send a sharp into each</li>
<li><strong>Point-of-use disposal</strong> — the container position, the arm''s-reach rule, the end-of-session sweep</li>
<li><strong>Recapping prohibition</strong> — the ban, the reason, and what to do instead</li>
<li><strong>Needlestick first aid</strong> — bleed under running water, wash two minutes without scrubbing, do not suck, dry and cover — then report</li>
<li><strong>Reporting requirements</strong> — accident book, incident form, who to tell</li>
</ol>

<div class="callout callout-info">
<h3>Different Learners, Different Methods</h3>
<p><strong>Visual aids</strong> for the colour code: a physical orange, yellow, and purple container side by side beats any slide. <strong>Hands-on demonstrations</strong> for container assembly: every trainee assembles, labels, and closes a container themselves. <strong>Scenario-based discussion</strong> for needlestick response: talk through a dropped blade and an LA needlestick out loud, step by step.</p>
</div>

<h3>The Training Template</h3>
<table>
<thead>
<tr><th>Segment</th><th>Minutes</th><th>Method</th></tr>
</thead>
<tbody>
<tr><td>Hazards in our practice</td><td>10</td><td>Walk the room with the instrument inventory</td></tr>
<tr><td>Colour coding</td><td>10</td><td>Physical containers; sorting exercise with sample items</td></tr>
<tr><td>Point-of-use disposal</td><td>10</td><td>Demonstration at the chair; trainee practice</td></tr>
<tr><td>Recapping prohibition</td><td>5</td><td>Discussion: why the ban exists; what to do instead</td></tr>
<tr><td>Needlestick first aid</td><td>10</td><td>Scenario walk-through; locate the wash point and dressings</td></tr>
<tr><td>Reporting</td><td>10</td><td>Fill a blank incident form for a worked scenario</td></tr>
</tbody>
</table>

<h3>Who Trains, and When</h3>
<ul>
<li><strong>On induction</strong> — before any staff member touches instruments or works in a treatment room</li>
<li><strong>Annually</strong> — a refresher for all sharps-exposed staff</li>
<li><strong>On change</strong> — new instruments, new containers, new settings, after any injury or near-miss</li>
</ul>

<h3>Practical Exercise</h3>
<p>Book your next training session now, and put it in the diary with the room booked and the physical containers set aside. Undated training plans do not happen; dated ones do.</p>'),

  ('Training Your Team and Building a Sharps Safety Culture',
   'Competency Checking and the Quick-Reference Guide', 15, 2,
'<h2>Attendance Is Not Competence</h2>
<p>Training records show who attended. Competency records show who can actually do it. The Sharps Regulations 2013 training duty is satisfied by training that works — and the only way to know it works is to check.</p>

<h3>The Competency Assessment</h3>
<p>For each new staff member, assess — by observation, not questionnaire — that they can:</p>
<ol>
<li>Correctly sort ten mixed sharps into the right containers (colour-code competence)</li>
<li>Assemble, label, and set a container in position with the temporary closure demonstrated</li>
<li>Perform point-of-use disposal for a blade and a needle without intermediate handling</li>
<li>State the needlestick first aid sequence unprompted, and locate the wash point and dressings</li>
<li>Complete an incident report form for a worked scenario</li>
</ol>

<table>
<thead>
<tr><th>Staff Role</th><th>Must Demonstrate</th></tr>
</thead>
<tbody>
<tr><td>Podiatrist</td><td>All five competencies, plus burr dust controls if drilling</td></tr>
<tr><td>Assistant</td><td>Sorting, container handling, end-of-session sweep, incident reporting</td></tr>
<tr><td>Reception / support</td><td>What a sharps exposure is; who to tell; not to handle found sharps</td></tr>
<tr><td>Cleaner (contract or in-house)</td><td>Not to handle waste bags containing sharps; reporting route</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Record the Date and the Assessor</h3>
<p>A competency record without a date and a named assessor is not evidence. Inspectors and insurers look for dated records tied to a named person — the same standard you already apply to consignment notes.</p>
</div>

<h3>The Quick-Reference Guide</h3>
<p>Display a one-page guide in the treatment room covering, in this order:</p>
<ul>
<li>Which container for which sharp (colour photos, not words alone)</li>
<li>The no-recapping rule and the arm''s-reach rule</li>
<li>Needlestick first aid: bleed, wash two minutes, do not suck, dry and cover, report</li>
<li>The reporting route: who, how, where the accident book lives</li>
</ul>
<p>Refresh the guide whenever an instrument, container, or procedure changes — an out-of-date guide teaches the wrong thing confidently.</p>

<h3>Practical Exercise</h3>
<p>Draft your quick-reference guide today from your own inventory and containers. Print it, laminate it, and mount it where a trainee standing at the treatment chair can read it without leaving their position.</p>'),

  ('Training Your Team and Building a Sharps Safety Culture',
   'Culture: Leadership by Example', 15, 3,
'<h2>Culture Is What Happens When Nobody Is Auditing</h2>
<p>Sharps safety is only as good as the people doing it. Systems and containers do not dispose of sharps — people do. Culture means correct disposal is the visible norm in your practice, not an inspection-day performance.</p>

<h3>Leadership by Example</h3>
<ul>
<li>The <strong>practice owner visibly uses the correct container</strong>, at the point of use, every time — staff copy what they see, not what they are told</li>
<li>The <strong>manager checks fill levels</strong> and container dates openly, as a normal weekly routine rather than a silent inspection</li>
<li>The <strong>senior practitioner corrects a colleague</strong> who leaves a sharp on the trolley — immediately, without ceremony, and without blame</li>
<li>Nobody, however senior, is exempt: a consultant-grade exception is a culture-killer</li>
</ul>

<div class="callout callout-warning">
<h3>The Shortcut That Spreads</h3>
<p>The first time a senior practitioner recaps a needle "just this once" under time pressure, the practice has learned that the rules bend under pressure. Every shortcut observed by a junior staff member is a training session in the wrong behaviour. Correct it in the moment, explain why, and move on — the correction itself is the culture.</p>
</div>

<h3>Positive Reinforcement</h3>
<p>Culture is built as much by what gets praised as by what gets corrected:</p>
<ul>
<li>Praise the person who spots a problem and reports it — a near-miss reported is an injury prevented</li>
<li>Thank the assistant who prompts a disposal — prompting is their job, and it works only if it is welcome</li>
<li>Share near-miss learnings at team meetings without naming and shaming</li>
<li>Track the improvement: fewer findings at monthly audit is a visible win worth naming</li>
</ul>

<h3>Embedding the Culture</h3>
<ol>
<li>Open each team meeting with one sharps topic for five minutes — rotate who presents</li>
<li>Include the quarterly scenario drills from Module 4 in the team calendar</li>
<li>Review the sharps audit results with the whole team, not just management</li>
<li>Make the action plan from your risk assessment visible — staff should see their reports turning into changes</li>
<li>Induct every new starter into the culture explicitly: "this is how we do it here, and here is why"</li>
</ol>

<h3>Signs the Culture Is Real</h3>
<ul>
<li>Sharps are gone from the couch before the next patient enters — nobody had to ask</li>
<li>Assistants prompt disposal without hesitation and seniors accept it without defensiveness</li>
<li>Near-misses get reported because people expect improvement, not blame</li>
<li>A visitor could watch a session and see correct disposal repeated without reminders</li>
</ul>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>You can now structure a compliant training session, assess competency by observation, maintain a quick-reference guide, and lead a culture where point-of-use disposal is the visible norm. Module 9 turns to the evidence trail: audit, documentation, and inspection readiness.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-podiatrists'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

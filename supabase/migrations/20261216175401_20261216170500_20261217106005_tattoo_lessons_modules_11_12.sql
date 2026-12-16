/*
# Populate lessons for Best Practice Tattoo Studio course modules 11-12

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 11 and 12 of
   the "Best Practice Tattoo Studio Clinical Waste Setup" course, matching the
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
  ('Training Your Team and Building a Waste Safety Culture',
   'Induction: Making Compliance a Day-One Habit', 20, 1,
'<h2>Why Training Is a Legal Expectation</h2>
<p>Your written waste policy describes a safe system of work — but a system only exists if the people in it know it. Local authority inspection checklists for tattoo studios routinely ask whether the operator has <strong>written instructions on the safe disposal of waste</strong> and evidence that staff follow them. Health and safety guidance for tattooing is blunt: <strong>write down your procedures for dealing with clinical waste</strong>. Training is how the paper and the practice become the same thing.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>An induction is not "show them where the bins are". It is a structured handover of the classification rules, the disposal routine, the injury procedure, and the paperwork — with a demonstration the new artist must pass before their first paid session.</p>
</div>

<h3>The Day-One Induction Sequence</h3>
<ol>
<li><strong>The waste map:</strong> stations, sealing points, storage, collection route — walk it physically</li>
<li><strong>The classification rules:</strong> the contact-history question, the yellow-bag list, the municipal list, the grey zones already decided with your contractor</li>
<li><strong>The five-step disposal routine:</strong> demonstrated at the chair, then performed by the new artist while you watch</li>
<li><strong>Sharps container rules:</strong> fill line, temporary closure, no retrieval, ever</li>
<li><strong>Ink rules:</strong> the three nevers — no drain, no bag, no pour-back</li>
<li><strong>Injury procedure:</strong> first aid steps, accident book, RIDDOR awareness — posted on the washroom door and walked through aloud</li>
<li><strong>The waste file:</strong> show where the policy, transfer notes, and training records live</li>
<li><strong>Sign-off:</strong> both parties sign the induction record; file it in training records the same day</li>
</ol>

<h3>Induction Sign-Off Sheet Content</h3>
<table>
<thead>
<tr><th>Element</th><th>Verified By</th></tr>
</thead>
<tbody>
<tr><td>Can classify the ten most common studio items correctly</td><td>Verbal quiz at the station</td></tr>
<tr><td>Performs the five-step disposal routine correctly</td><td>Observed at the chair</td></tr>
<tr><td>Knows the fill-line and no-retrieval rules</td><td>Verbal quiz</td></tr>
<li>Knows the three ink nevers</td><td>Verbal quiz</td></li>
<tr><td>Can describe the injury first aid steps unprompted</td><td>Verbal quiz</td></tr>
<tr><td>Knows where the waste file and spill kit are</td><td>Walked to both</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Guest Artists and Renters</h3>
<p>Guests and chair-renters are the most common induction gap in the industry — experienced artists are assumed to know. But they do not know <strong>your</strong> containers, your contractor''s rules, or your grey-zone decisions. Put the induction (however brief) in the guest agreement, run it before their first session, and keep the signed record. If an inspector asks "who trained this artist?", the answer must be a document, not a shrug.</p>
</div>

<h3>Practical Exercise</h3>
<p>Draft your induction sign-off sheet today using the table above. Run it on the next artist who joins — full-time, part-time, or guest — and file the signed sheet. That sheet is the moment training becomes evidence.</p>'),

  ('Training Your Team and Building a Waste Safety Culture',
   'Refreshers, Spot-Checks, and Keeping Knowledge Current', 15, 2,
'<h2>Knowledge Decays Faster Than Procedures Change</h2>
<p>A perfect induction in January is a faded memory by October — not because artists stop caring, but because habits drift, edge cases accumulate, and short staffing quietly rewrites routines. Refreshers exist to catch that drift before an inspector or an injury does.</p>

<h3>The Refresher Calendar</h3>
<table>
<thead>
<tr><th>Activity</th><th>Frequency</th><th>Format</th><th>Evidence</th></tr>
</thead>
<tbody>
<tr><td>Spot-check: one disposal per artist observed</td><td>Monthly</td><td>Silent observation against the five-step routine</td><td>Tick on the monthly checklist</td></tr>
<tr><td>Classification quiz: three items, whole team</td><td>Monthly</td><td>"Which bin?" — 60 seconds at handover</td><td>Logged on the same checklist</td></tr>
<tr><td>Full refresher: classification, routine, ink rules, injury procedure</td><td>Annually (and after any incident)</td><td>Thirty-minute session, all artists</td><td>Attendance sheet filed in training records</td></tr>
<tr><td>Post-incident re-brief</td><td>Within one week of any injury, spill, or misclassification found</td><td>Whole team, cause + fix presented</td><td>Re-brief note in the incident log</td></tr>
<tr><td>Policy review briefing</td><td>At every annual policy review</td><td>"What changed" summary to the team</td><td>Version note in the waste file</td></tr>
</tbody>
</table>

<h3>The Monthly Quiz That Works</h3>
<p>Pick three real items from the week''s work — a wipe, a stencil off-cut, an expired ink bottle — and ask each artist which stream. The value is not the quiz; it is that classification becomes a <strong>discussed, shared</strong> standard rather than each artist''s private guess. Log the questions asked; over a year you build a studio-specific decision list better than any generic poster.</p>

<h3>Updating Training When Things Change</h3>
<ul>
<li><strong>New product or ink brand:</strong> SDS reviewed, classification decided, team briefed — thirty minutes, logged</li>
<li><strong>New service (e.g. piercing added):</strong> station kit and routine extended, everyone trained before the first client</li>
<li><strong>New contractor or container type:</strong> walk through at handover; the closing routine updated same day</li>
<li><strong>Procedure change from an audit finding:</strong> brief the team within the week; the incident log entry and the briefing note are the evidence pair</li>
</ul>

<h3>Practical Exercise</h3>
<p>Put the refresher calendar into your studio''s compliance calendar this week — monthly spot-check and quiz, annual refresher, post-incident re-brief. Assign each activity a named owner. Unowned training does not happen.</p>'),

  ('Training Your Team and Building a Waste Safety Culture',
   'Culture: Making Compliance the Studio Default', 15, 3,
'<h2>Culture Is What Happens Unsupervised</h2>
<p>Procedures describe behaviour when someone is watching. Culture is what happens when nobody is — the Friday-evening tidy-up, the solo late session, the guest artist''s last slot. A studio with real waste culture needs no policing because the compliant way is simply how things are done here.</p>

<h3>The Four Cultural Levers</h3>
<table>
<thead>
<tr><th>Lever</th><th>How It Works</th></tr>
</thead>
<tbody>
<tr><td>Visible standards</td><td>Notices at every station, the waste map on the wall, the waste file open on the shelf — compliance is physical and present</td></tr>
<tr><td>Owned systems</td><td>Each routine (closing, refresher, audit) has a named owner; ownership beats delegation</td></tr>
<tr><td>Blameless reporting</td><td>Near-misses and misclassifications are reported freely, logged, fixed as system problems — never punished as personal ones</td></tr>
<tr><td>Client-visible professionalism</td><td>Colour-coded containers and clean stations read as competence; artists take pride in what clients can see</li></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Blameless Rule</h3>
<p>If an artist finds they misclassified something, the studio response is: <strong>thank you for telling us</strong> → re-classify safely → log it → fix the system cause (notice unclear? bin position wrong? grey zone undecided?). Punish the disclosure and you will never hear about the next one — and the failures will surface at inspection instead.</p>
</div>

<h3>Making Standards Visible</h3>
<ul>
<li>Laminated decision tree and five-step routine at every station — not one shared poster</li>
<li>The waste map and system summary in the staff area, updated when anything changes</li>
<li>A simple wall tracker for the monthly checklist — ticked boxes are surprisingly powerful culture</li>
<li>A one-line statement for clients: "We use licensed carriers and colour-coded containers for all clinical waste" — in-studio or on the website; it builds trust and artist pride alike</li>
</ul>

<h3>Rewards Without Theatre</h3>
<p>Culture does not need prizes. It needs the studio lead <strong>modelling the routine personally</strong> — sealing and labelling their own bags, doing their own fill-line checks — and naming good catches publicly ("Maya spotted the wrong-bag wipe before it left — good spot"). What the lead does, the studio becomes.</p>

<h3>Warning Signs Culture Is Slipping</h3>
<ul>
<li>Spot-checks start getting "too busy to do this month"</li>
<li>The same misclassification appears twice — the system fix did not land</li>
<li>Bags sealed but unlabelled at collection — the routine is being rushed</li>
<li>Nobody has logged a near-miss in months — either perfection or silence, and silence is more likely</li>
</ul>

<h3>Practical Exercise</h3>
<p>This week: pick one cultural lever and strengthen it. Put up the missing station notice, name the unowned routine, or hold a five-minute blameless review of the last thing that went slightly wrong. Log what you did. Culture is built in exactly such small logged moves.</p>

<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>Your team is inducted, refreshed, and owned-in — and the culture levers are set. Module 12 closes the course with the internal audit system and inspection readiness that keep the whole machine honest year after year.</p>
</div>'),

  ('Internal Audit, Inspection Readiness, and Continuous Improvement',
   'The Internal Waste Audit: Monthly and Quarterly', 20, 1,
'<h2>Compliance Is a Process, Not an Achievement</h2>
<p>Environmental Health Officers increasingly expect tattoo studios to demonstrate not just compliance, but <strong>documented compliance</strong> — audit trails, training records, and evidence that procedures are actually followed. The internal audit is the machine that produces that evidence.</p>

<h3>The Monthly Audit (10 Minutes)</h3>
<ol>
<li><strong>Sharps containers:</strong> any above the fill line? Temporary closures engaged? Labels legible and current?</li>
<li><strong>Clinical bags:</strong> correct colour, sealed at three-quarters, labelled at sealing?</li>
<li><strong>Bins:</strong> pedals working, liners correct, no clinical items in any black bag?</li>
<li><strong>Stations:</strong> notices displayed, caddies stocked, recovery tool present?</li>
<li><strong>Storage:</strong> locked, biohazard sign present, clean, bags in rigid containment, sharps above floor?</li>
<li><strong>Paperwork:</strong> last collection logged? Note filed same day?</li>
</ol>
<p>Record findings with the date and the checker''s initials. An audit with no findings is fine; an audit with no <em>record</em> is a gap.</p>

<h3>The Quarterly Audit (45 Minutes)</h3>
<ul>
<li><strong>Full mock inspection:</strong> Module 9''s sequence, end to end, including the five-minute document pull</li>
<li><strong>Spill drill:</strong> timed, logged</li>
<li><strong>Ink cupboard review:</strong> expiry check, SDS currency, grey-zone list still matching contractor guidance</li>
<li><strong>Volume review:</strong> actual bag/container counts vs collection frequency; adjust the contract if drifting</li>
<li><strong>Training check:</strong> every artist inducted/refreshed per calendar? Any guest with no signed record?</li>
</ul>

<h3>Scoring and Tracking Findings</h3>
<table>
<thead>
<tr><th>Finding</th><th>Owner</th><th>Due</th><th>Closed When</th></tr>
</thead>
<tbody>
<tr><td>Label missing on sealed bag</td><td>Station owner</td><td>Same week</td><td>Fixed + closing routine updated</td></tr>
<tr><td>Storage signage faded</td><td>Studio lead</td><td>Same day</td><td>New sign photographed</td></tr>
<tr><td>Quiz revealed two wrong answers on cleaning wipes</td><td>Lead + contractor call</td><td>This month</td><td>Grey-zone rule re-decided, team briefed</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Open-Findings Rule</h3>
<p>Findings stay open on the checklist until <strong>closed with evidence</strong> — a photo, an updated document, a logged briefing. An audit system that finds problems but never closes them is worse than none, because it documents the problems were known and ignored.</p>
</div>

<h3>Practical Exercise</h3>
<p>Build your monthly audit sheet from the six-point list above, one page, with date/checker/findings/actions columns. Run the first one this week. File it — audit number one is the hardest and the most important.</p>'),

  ('Internal Audit, Inspection Readiness, and Continuous Improvement',
   'Inspection Readiness: The EHO Visit Playbook', 15, 2,
'<h2>Before the Visit: Permanent Readiness</h2>
<p>Inspection readiness is not a scramble the night before — it is a state your studio lives in. The permanently-ready studio has:</p>
<ul>
<li>The <strong>waste management file</strong> at reception: policy, mapping table, transfer notes, carrier verification, training records, audits, incident log</li>
<li>The <strong>one-page system summary</strong> for inspectors, laminated, at the front of the file</li>
<li>Stations, storage, and signage <strong>inspection-ready every closing day</strong> — because the closing routine is the inspection standard in miniature</li>
<li>The <strong>waste map</strong> on the staff-room wall, current</li>
</ul>

<h3>On the Day: The Visit Playbook</h3>
<ol>
<li><strong>Greet and orient:</strong> hand the inspector the one-page summary; offer the tour route (stations → washroom → storage)</li>
<li><strong>Answer precisely:</strong> answer what is asked; never volunteer speculation, but never conceal — producing a requested document late is worse than producing it immediately</li>
<li><strong>Narrate the system:</strong> "Bags are sealed and labelled at each station daily, stored here, collected weekly by [carrier], notes filed same day" — the narration shows the system is designed, not accidental</li>
<li><strong>Document requests:</strong> fetch from the file calmly; the five-minute standard you drilled in the mock inspection pays off here</li>
<li><strong>Note every finding:</strong> write down each observation the officer makes, verbatim where possible</li>
<li><strong>Close professionally:</strong> thank them, ask for the report/summary in writing, and confirm any agreed timescales</li>
</ol>

<h3>Common Findings in Tattoo Studios — and Their Fixes</h3>
<table>
<thead>
<tr><th>Finding</th><th>Root Cause</th><th>Fix</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste in general refuse</td><td>Closest-bin layout; grey zones undecided</td><td>Separate bins; decide grey zones once, in writing</td></tr>
<tr><td>No written waste procedures</td><td>Policy never written or outdated</td><td>This course''s policy; review annually</td></tr>
<tr><td>Transfer notes incomplete/unavailable</td><td>No filing routine</td><td>Same-day filing; reconciliation check</td></tr>
<tr><td>Overfilled sharps containers</td><td>Fill-line checks not routine</td><td>Daily closing check; right-size containers</td></tr>
<tr><td>Insecure or unsigned storage</td><td>Door propped; signage missing</td><td>Self-closing door; sign replaced; photo evidence</td></tr>
<tr><td>Staff knowledge gaps</td><td>Training never refreshed</td><td>Refresher calendar; induction sign-offs for all</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>After the Visit</h3>
<p>Any findings become <strong>open items on your audit checklist with named owners and dates</strong> — closed with evidence, then briefed to the team. If you disagree with a finding, respond in writing after the fix, not instead of it. The studios that fare best in follow-ups are the ones whose corrective actions are documented, dated, and visibly completed.</p>
</div>

<h3>Practical Exercise</h3>
<p>Rehearse the five-minute document pull once this month: someone calls "inspection" and you produce policy, last three notes, carrier verification, training records, and the incident log from the reception file. Time it. Over five minutes means the file needs reorganising, not that you need to hurry.</p>'),

  ('Internal Audit, Inspection Readiness, and Continuous Improvement',
   'Continuous Improvement and Your Compliance Calendar', 15, 3,
'<h2>The Improvement Loop</h2>
<p>Audit findings, incidents, inspection notes, and quiz results all feed one loop:</p>
<ol>
<li><strong>Detect</strong> — a monthly or quarterly audit, a spot-check, a report from the team, an inspector''s comment</li>
<li><strong>Record</strong> — every finding logged with date and owner, however small</li>
<li><strong>Fix the system</strong> — the question is never "who slipped?" but "what made slipping easy?" — move the bin, rewrite the notice, decide the grey zone</li>
<li><strong>Brief</strong> — the team hears the change within the week</li>
<li><strong>Verify</strong> — the next audit confirms the fix held; only then does the finding close</li>
</ol>

<h3>Using Audit Data</h3>
<table>
<thead>
<tr><th>Pattern in the Data</th><th>What It Signals</th><th>Response</th></tr>
</thead>
<tbody>
<tr><td>Same finding two months running</td><td>The fix addressed the symptom, not the cause</td><td>Redesign the system element; involve the whole team</td></tr>
<tr><td>Findings cluster on one station</td><td>A layout or equipment problem</td><td>Station rebuild, not more reminders</td></tr>
<tr><td>Findings cluster after guest weeks</td><td>Induction gap for guests</td><td>Guest induction made a hard gate in the agreement</td></tr>
<tr><td>No findings for six months</td><td>Audit is drifting shallow</td><td>Refresh the checklist; have a different person run the next one</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Compliance Calendar</h3>
<p>One page, one year, everything scheduled: monthly audit and quiz, quarterly audit and drill, annual refresher, annual policy review, annual carrier verification, annual chain review, expiry check of the ink cupboard. A named owner on every line. When the calendar is followed, inspection readiness stops being an event and becomes a by-product.</p>
</div>

<h3>Your Studio''s Continuous Improvement Statement</h3>
<p>Write one paragraph for the front of your waste file, in your own words, stating: what your waste system covers, that it is audited monthly and reviewed annually, that findings are tracked to closure, and who owns it. Sign and date it. This single statement, backed by the filed evidence behind it, is what "demonstrating documented compliance" looks like in practice.</p>

<h3>The Complete System, Recapped</h3>
<ol>
<li><strong>Legal foundation:</strong> Duty of Care, byelaws, your registration conditions</li>
<li><strong>Classification:</strong> contact history decides; grey zones decided once, with the contractor</li>
<li><strong>Containers:</strong> compliant sharps containers and pedal bins at every point of use</li>
<li><strong>Behaviour:</strong> the one-motion routine, no recapping, no carrying, practiced injury response</li>
<li><strong>Ink and chemicals:</strong> the three nevers; expired stock through the chemical route</li>
<li><strong>Consumables:</strong> yellow bags, daily change, spill kit, consistent grey-zone rules</li>
<li><strong>Layout:</strong> full station kit, one waste route, secure signed storage</li>
<li><strong>Handover:</strong> registered carrier, complete notes, same-day filing, annual verification</li>
<li><strong>Byelaws:</strong> clause mapping, records on premises, EHO relationship</li>
<li><strong>Paperwork system:</strong> four documents, the log, reconciliation, renewals</li>
<li><strong>People:</strong> induction gates, refreshers, blameless culture</li>
<li><strong>Improvement:</strong> audits, findings closed with evidence, the compliance calendar</li>
</ol>

<div class="callout callout-info">
<h3>Module 12 Complete — Course Complete</h3>
<p>You now operate a complete, documented, audited waste system — from the needle leaving the skin to the carrier''s signature and beyond. Keep the calendar running, keep the file current, and every future inspection becomes a formality. Your studio, your team, your clients, and everyone downstream of your waste are protected by the system you have built.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'best-practice-tattoo-studio-clinical-waste-setup'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
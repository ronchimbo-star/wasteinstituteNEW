-- ============================================================================
-- Migration: 20261217111412_carehome_lessons_modules_16_18.sql
-- Title: Care Home Clinical Waste Management — Lessons for Modules 16-18 (part 3 of 3)
-- Course: care-home-clinical-waste-management (Waste Institute)
-- Purpose: Complete the lesson series for modules 16, 17 and 18 of the care home
--          clinical waste compliance course, and correct two content defects in
--          lessons published by the previous migration.
-- Changes: Part A inserts 9 lessons (3 per module for modules 16, 17 and 18;
--   durations 20/15/15, display_order 1/2/3):
--   Module 16 "Common Mistakes and How to Avoid Them: Real-World Care Home Scenarios"
--   Module 17 "Internal Audit: Monitoring Waste Compliance in Your Care Home"
--   Module 18 "Final Assessment and Certification: Demonstrating Care Home Waste Competence"
--   On this database those lessons were already inserted by migration
--   20261217111411 (whose VALUES list extended beyond modules 13-15), so Part A
--   inserts nothing new here; on a fresh replay of the full migration series it
--   supplies the corrected module 16-18 lessons after part 2 inserted earlier drafts.
-- Part B applies two idempotent content corrections to lessons already published:
--   1. Replaces an unclear sharps-retrieval phrase in the Module 14 PPE lesson.
--   2. Repairs a malformed table header (<strong> instead of <th>) in the Module 18
--      final assessment lesson.
--   3. Clarifies the cytotoxic stream wording in the Module 18 revision lesson.
-- Content is authored HTML (h2/h3/h4/p/strong/em/ul/ol/li/table/div callouts),
-- British English, no citation markers, no markdown. No BEGIN/COMMIT.
-- Idempotency: Part A uses INSERT ... SELECT ... WHERE NOT EXISTS on (module_id, title);
--   Parts B1-B3 use targeted REPLACE(...) guarded by position checks, so repeated
--   application makes no further changes.
-- ============================================================================

-- ---------------------------------------------------------------------------
-- Part A: lessons for modules 16-18 (idempotent insert)
-- ---------------------------------------------------------------------------

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Common Mistakes and How to Avoid Them: Real-World Care Home Scenarios', 'The Ten Most Common Waste Mistakes in Care Homes', 20, 1,
'<h2>The Ten Most Common Waste Mistakes in Care Homes</h2>
<p>Even trained staff make mistakes: a nappy in the clinical waste bag, a glove in the wrong bin, a needle left on a trolley, a clinical waste bag overfilled and split. This lesson lists the ten errors that appear again and again in care home audits and inspections — and the specific, usually structural, fix for each.</p>
<h3>The top ten</h3>
<table>
<thead>
<tr><th>#</th><th>Mistake</th><th>Root cause</th><th>Prevention</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Nappies and continence pads in the yellow or orange clinical stream</td><td>Habit and uncertainty, often inherited from staff who trained elsewhere</td><td>Re-teach the infection boundary; picture label on the continence bin</td></tr>
<tr><td>2</td><td>Overfilled sacks — past two thirds — that split in transit</td><td>Bin too small or emptied too rarely</td><td>Right-size bins and emptying frequency; make two-thirds a visible rule</td></tr>
<tr><td>3</td><td>Unlabelled bags leaving the home</td><td>No labels stocked at the point of filling</td><td>Label dispenser or pre-printed labels beside every clinical bin</td></tr>
<tr><td>4</td><td>Sharps container past the fill line</td><td>Nobody owns the check</td><td>Named daily check in the dirty utility; container replaced not topped</td></tr>
<tr><td>5</td><td>Loose sharps left on trolleys, beds or windowsills</td><td>Container not at the point of use</td><td>Wall-mounted container within arm reach of every injection or lancet site</td></tr>
<tr><td>6</td><td>Recycling contaminated with gloves or wipes</td><td>Recycling bin sited where PPE is removed</td><td>Move PPE disposal into the waste stream first; relocate or re-label bins</td></tr>
<tr><td>7</td><td>Waste store door propped open or unlocked</td><td>Keys inconvenient; carrier visits unstaffed</td><td>Key policy with named holders; staff remain present during collections</td></tr>
<tr><td>8</td><td>Tiger waste in the black bag</td><td>Black bin closer; cost-driven bad habit</td><td>Re-sit bins; brief on the false economy — one rejected load costs more than a year of correct segregation</td></tr>
<tr><td>9</td><td>Overflowing bins overnight and at weekends</td><td>No weekend or night-time emptying routine</td><td>Assign bin checks to every shift, including weekends and bank holidays</td></tr>
<tr><td>10</td><td>Food waste mixed into black bags</td><td>Missing caddy routine in kitchen</td><td>Module 13 routine: caddy at prep and clearing, locked external container, weekly minimum</td></tr>
</tbody>
</table>
<div class="callout callout-warning">
<h3>Most Mistakes Are System Mistakes</h3>
<p>Notice the pattern in the table: nearly every error traces to bin siting, bin size, kit availability or check ownership — not to a careless person. Fix the system and the person stops failing. This is the mindset that makes mistake prevention sustainable.</p>
</div>
<h3>How to use this list</h3>
<p>Walk your home against the top ten as a checklist. Score each item: never seen, occasional, or daily occurrence. Anything scored occasional or worse gets a named fix from the prevention column and a date. Repeat the walk monthly — the list doubles as the fastest internal audit in this course.</p>
<div class="callout callout-info">
<h3>Module 16 Complete</h3>
<p>You can now recognise the ten highest-frequency waste mistakes, diagnose their root causes, and apply the structural fix for each. Lesson 2 turns four of the most serious into detailed case scenarios with the investigation method attached.</p>
</div>'),
  ('Common Mistakes and How to Avoid Them: Real-World Care Home Scenarios', 'Case Scenarios: Investigating and Correcting Serious Waste Failures', 15, 2,
'<h2>Case Scenarios: Investigating and Correcting Serious Waste Failures</h2>
<p>Some waste failures are more than a mis-sorted item: they cause injury, contamination or legal exposure, and they demand a proper investigation. This lesson works through three realistic scenarios using a repeatable investigation method — what happened, why it happened, what changes — that you can apply to any incident in your home.</p>
<h3>The investigation method</h3>
<ol>
<li><strong>Make safe first:</strong> deal with injury, spillage or exposure before paperwork.</li>
<li><strong>Gather facts, not blame:</strong> what, when, where, who was involved, what they were asked to do.</li>
<li><strong>Ask why — repeatedly:</strong> keep asking until the answer is a system feature, not a person.</li>
<li><strong>Fix the system:</strong> change bin, kit, rota, training or policy; one named owner and one date.</li>
<li><strong>Record and share:</strong> incident log entry, learning shared at handover, fix verified in the next audit.</li>
</ol>
<h3>Scenario one: the needle on the trolley</h3>
<p>A cleaner finds a used lancet on the medication trolley at 7am. <strong>Make safe:</strong> nobody touches it; a trained staff member places it in a sharps container. <strong>Investigate:</strong> which round generated it, was the wall bracket empty or broken, was the container in use over the fill line? <strong>Fix:</strong> typically the container was full and a spare was not stocked — so a second wall-mounted container and a named daily fill-line check. <strong>Learn:</strong> every staff member, including cleaners, is briefed on the loose sharps protocol from Module 14.</p>
<h3>Scenario two: the split bag in the corridor</h3>
<p>An overfilled yellow sack splits while being wheeled to the store, spilling onto the corridor floor during breakfast service. <strong>Make safe:</strong> restrict the area, clean per the spillage protocol, treat spilled contents as clinical waste. <strong>Investigate:</strong> the bin was overfilled because collections moved to weekly in a cost review and Friday volumes exceed the bin. <strong>Fix:</strong> restore or renegotiate collection frequency, or add a second bin and a Friday afternoon empty — documented in the contractor KPI log from Module 11.</p>
<h3>Scenario three: the rejected collection</h3>
<p>The carrier rejects a load because tiger sacks contain visible yellow clinical waste. <strong>Make safe:</strong> re-bag what remains in the store into correct streams; never send it back out as-is. <strong>Investigate:</strong> sampling shows the mis-sorting is confined to one unit — a night team using the yellow bin for continence products because their continence bin was removed during redecoration and never returned. <strong>Fix:</strong> replace the bin immediately, re-brief the night team with the infection boundary, add the unit to the weekly bin check for a month.</p>
<div class="callout callout-danger">
<h3>Never Hide a Rejection</h3>
<p>A rejected collection is logged, escalated to the contractor and fixed — never quietly rebagged and resubmitted. Rejections are your cheapest early-warning system for contamination, and hiding one removes the evidence you need to fix the cause.</p>
</div>
<h3>Recording for learning, not for blame</h3>
<p>Your incident log should read as a list of causes and fixes, not a list of names. That tone determines whether staff report the next near-miss — and near-miss reporting is precisely what prevents the sharps injury that would otherwise reach an inspector, an RIDDOR report and a resident.</p>
<div class="callout callout-info">
<h3>Module 16 Complete</h3>
<p>You can now investigate serious waste failures with a blame-free five-step method and correct the system causes behind them. Lesson 3 closes the module with the error-proofing techniques that stop the most repeatable mistakes recurring.</p>
</div>'),
  ('Common Mistakes and How to Avoid Them: Real-World Care Home Scenarios', 'Error-Proofing: Checklists, Signals and Fixing the System Once', 15, 3,
'<h2>Error-Proofing: Checklists, Signals and Fixing the System Once</h2>
<p>A mistake corrected by coaching tends to return; a mistake prevented by design tends to stay prevented. Error-proofing — borrowing from manufacturing and safety science — means rebuilding the task so the error is difficult, obvious or impossible. This lesson gives you three error-proofing tools and a plan for applying them to your homes recurring mistakes.</p>
<h3>Tool one: the two-minute shift checklist</h3>
<p>A short printed or laminated checklist completed at the start of every shift: clinical bins below two thirds, continence bins not overflowing, sharps containers on the fill line check, waste store door locked, spill kit present. Tick-and-sign, filed weekly. The checklist does not replace judgement — it guarantees that the checks everyone intends to do actually happen on the shifts that are busy or short-staffed.</p>
<h3>Tool two: visual signals</h3>
<table>
<thead>
<tr><th>Signal</th><th>Where</th><th>What it prevents</th></tr>
</thead>
<tbody>
<tr><td>Two-thirds fill line drawn or taped inside the bin</td><td>Every clinical and continence bin</td><td>Overfilling and split sacks</td></tr>
<tr><td>Picture label showing the exact items for that bin</td><td>Every bin lid, at eye level</td><td>Mis-sorting at the point of use</td></tr>
<tr><td>Red tape or tag marking the sharps fill line</td><td>Every sharps container</td><td>Containers used past capacity</td></tr>
<tr><td>Photo of a correct waste store door displayed beside it</td><td>Waste store</td><td>Door propping, missing signage, misplaced containers</td></tr>
<tr><td>Coloured footprints or floor decals routing the waste run</td><td>Corridors between dirty utility and store</td><td>Waste carried through food or dining areas</td></tr>
</tbody>
</table>
<h3>Tool three: fix the system once</h3>
<p>When the same mistake appears three times, stop coaching and redesign the task. A continence bin that overflows daily gets a bigger bin or a second empty — not a fourth re-brief. A recycling point that collects gloves gets relocated away from the PPE bin — not a fifth poster. Keep a running mistake-and-fix log so the redesigns accumulate: six months of small structural fixes produces a home where error is genuinely hard, and the log itself is persuasive audit evidence.</p>
<div class="callout callout-warning">
<h3>Beware Fixing the Person Twice</h3>
<p>If you have briefed, coached or emailed the same team about the same error twice, the third intervention must be structural. Repeating a failed intervention is the most common waste of management effort in care homes — and the mistake keeps happening anyway.</p>
</div>
<h3>Practical Exercise</h3>
<p>Take your top three recurring mistakes from the Lesson 1 walk-through. For each, choose one tool: add a checklist line, install a visual signal, or make a structural change. Implement all three within a fortnight, then score the same three mistakes monthly for a quarter using your audit walk. Take the before-and-after scores to your next team meeting — visible wins are the cheapest culture investment there is, and the scores join your Module 17 audit file.</p>
<div class="callout callout-info">
<h3>Module 16 Complete</h3>
<p>You can now name the ten common mistakes, investigate serious failures blame-free, and error-proof the repeaters with checklists, visual signals and structural fixes. Module 17 turns these scattered checks into a formal internal audit programme that proves continuous improvement to inspectors.</p>
</div>'),
  ('Internal Audit: Monitoring Waste Compliance in Your Care Home', 'Designing Your Waste Audit Programme: Scope, Frequency and Tools', 20, 1,
'<h2>Designing Your Waste Audit Programme: Scope, Frequency and Tools</h2>
<p>Compliance is not a one-time achievement; it is a continuous process of monitoring, documenting and improving. CQC and Environmental Health Officers increasingly expect care homes to demonstrate documented compliance — audit trails, training records, and evidence that procedures are actually followed. This lesson designs the audit programme that produces that evidence without drowning your team in paperwork.</p>
<h3>The three-layer programme</h3>
<table>
<thead>
<tr><th>Layer</th><th>Frequency</th><th>Who does it</th><th>Covers</th></tr>
</thead>
<tbody>
<tr><td>Shift check</td><td>Every shift</td><td>Senior carer on duty</td><td>The two-minute checklist from Module 16: fill lines, sharps, store door, spill kit</td></tr>
<tr><td>Weekly walk</td><td>Weekly</td><td>Waste champion</td><td>The full route: bins at point of use, labels, store condition, recycling points, food caddies</td></tr>
<tr><td>Quarterly audit</td><td>Quarterly</td><td>Manager or deputy</td><td>Everything, plus paperwork: transfer notes, training matrix, incident log, contractor KPIs, trend review</td></tr>
</tbody>
</table>
<h3>Scoping the quarterly audit</h3>
<p>A complete waste audit covers five domains. Score each, because scores create trends and trends create evidence:</p>
<ol>
<li><strong>Segregation accuracy:</strong> sample bins across the home and count correct versus incorrect items; report a contamination rate per stream.</li>
<li><strong>Containers and labelling:</strong> condition, lids, labels legible and dated, sharps below fill line and mounted.</li>
<li><strong>Storage and security:</strong> lock, signage, cleanliness, capacity, sharps off the floor, no waste outside the secure area.</li>
<li><strong>Documentation:</strong> transfer notes current and retained two years, carrier registration check in date, policy reviewed within twelve months.</li>
<li><strong>People:</strong> training matrix current, spot-quiz two staff with the Module 12 question set, incident actions closed out.</li>
</ol>
<h3>Tools that keep it light</h3>
<ul>
<li><strong>One template:</strong> a single audit form used every quarter, so results are comparable over time.</li>
<li><strong>Scores out of five per domain:</strong> totals create the trend chart; narrative only for anything below standard.</li>
<li><strong>Actions with owners and dates:</strong> no finding leaves the audit without one; last quarters actions are this quarters first check.</li>
<li><strong>Photograph the fails:</strong> a photo of an overflowing bin in January and its fixed successor in February is the most compact evidence of improvement that exists.</li>
</ul>
<div class="callout callout-warning">
<h3>An Audit With No Actions Is a Photo, Not an Audit</h3>
<p>The value of an audit is entirely in what changes afterwards. If three quarters of audits produce zero actions, either the home is perfect (unlikely) or the audit is theatre. Inspectors can tell the difference — they look at the action log, not the scores.</p>
</div>
<div class="callout callout-info">
<h3>Module 17 Complete</h3>
<p>You can now design a three-layer audit programme — shift, weekly, quarterly — with scored domains, comparable templates and action accountability. Lesson 2 turns the results into the trend evidence and action tracking that inspectors read as good governance.</p>
</div>'),
  ('Internal Audit: Monitoring Waste Compliance in Your Care Home', 'Turning Audit Results into Trends, Actions and Evidence', 15, 2,
'<h2>Turning Audit Results into Trends, Actions and Evidence</h2>
<p>A single audit is a snapshot; a sequence of audits is a story. Inspectors and Environmental Health Officers respond to the story: a home that finds problems, fixes them and shows the numbers improving is demonstrating exactly the continuous improvement that governance requires. This lesson converts audit outputs into that story.</p>
<h3>Recording so results can be compared</h3>
<ul>
<li><strong>Same template, same scoring:</strong> identical domains and scales each quarter, so the numbers mean something.</li>
<li><strong>Keep the raw sheet:</strong> filed by date, with the auditors name; summaries can be reconstructed, raw sheets cannot.</li>
<li><strong>Separate score from narrative:</strong> the number tracks the trend; the notes explain it.</li>
</ul>
<h3>The trend chart</h3>
<p>Plot the total audit score per quarter on one line, and the contamination rate per stream below it. Two patterns matter more than any single score: a rising line proves improvement, and any sudden dip is an early warning — often a staffing change, a contractor change or a new product that broke a habit. Annotate the chart with what changed each quarter: new bins, refresher training, a collection schedule change. The annotations turn a chart into a narrative an inspector can follow in thirty seconds.</p>
<h3>The action log</h3>
<table>
<thead>
<tr><th>Column</th><th>Why it matters</th></tr>
</thead>
<tbody>
<tr><td>Finding and audit date</td><td>Links the action to its evidence</td></tr>
<tr><td>Risk rating</td><td>Separates the sharps issue that needs fixing today from the label refresh that can wait</td></tr>
<tr><td>Owner (named person)</td><td>Actions addressed to a team go nowhere; actions addressed to a person get done</td></tr>
<tr><td>Due date</td><td>Creates the accountability that makes the log live</td></tr>
<tr><td>Closure evidence</td><td>Photo, re-audit score or document reference proving the fix, not just an assertion</td></tr>
</tbody>
</table>
<p>Review the open actions monthly in the management meeting, and age anything overdue on the agenda until it is done or formally re-rated. The meeting minute recording that review is itself governance evidence.</p>
<h3>When an audit finds something serious</h3>
<p>A finding that poses immediate risk — an unlocked store, a sharps container past the fill line, an unlabelled clinical bag in general waste — is fixed the same day and escalated, not filed for the next meeting. The audit log then shows both the speed of the fix and the follow-up verification, which is precisely the response inspectors hope to see.</p>
<div class="callout callout-warning">
<h3>Fix It Today, File It Tomorrow</h3>
<p>Serious findings get two entries: the immediate same-day correction, and the verification at the next audit. Skipping the second entry loses the evidence of follow-through that separates a responsive home from a lucky one.</p>
</div>
<div class="callout callout-info">
<h3>Module 17 Complete</h3>
<p>You can now run a comparable audit programme, read its trends, and drive a live action log with named owners and closure evidence. Lesson 3 assembles the full compliance file and maps every document to the inspector or officer who will ask for it.</p>
</div>'),
  ('Internal Audit: Monitoring Waste Compliance in Your Care Home', 'The Compliance File: Mapping Evidence to Inspectors and Officers', 15, 3,
'<h2>The Compliance File: Mapping Evidence to Inspectors and Officers</h2>
<p>You now generate audit evidence from three directions — routine checks, training, and contractor management. This lesson consolidates it into one compliance file and maps each document to the audience that will ask for it, so that any inspection, officer visit or internal review becomes a ten-minute retrieval exercise rather than a search.</p>
<h3>The sections of the compliance file</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Primary audience</th></tr>
</thead>
<tbody>
<tr><td>Policy and responsibilities</td><td>Waste management policy, named responsible person, review dates, key-holder list</td><td>CQC inspector; Environmental Health Officer</td></tr>
<tr><td>Legal paperwork</td><td>Two years of transfer notes, seasonal note expiry diary, dated carrier registration checks, contract summary</td><td>Environment Agency; EHO; CQC governance</td></tr>
<tr><td>Training</td><td>Training matrix, competency checklists, induction records including agency</td><td>CQC inspector</td></tr>
<tr><td>Audits</td><td>Shift checklists, weekly walks, quarterly audit sheets, trend chart, action log with closures</td><td>CQC Well-led and Safe; internal management</td></tr>
<tr><td>Incidents</td><td>Waste incident and near-miss log, investigation records, sharps injury records with occupational health follow-up</td><td>CQC; RIDDOR and occupational health where applicable</td></tr>
<tr><td>Contractor</td><td>KPI scorecard, review minutes, rejection records and fixes</td><td>Management; supports any duty of care query</td></tr>
</tbody>
</table>
<h3>Cross-referencing is what sells the file</h3>
<p>The individual documents matter less than the links between them: an audit finding that references the incident that caused it, closed by an action verified in the next audit, annotated on the trend chart. That chain — event, finding, action, verification — is the documented compliance officers look for, because it cannot be written retrospectively. It can only be generated by actually running the programme.</p>
<h3>Keeping the file alive</h3>
<ol>
<li>File documents on the day they are created; never batch-file monthly.</li>
<li>Review the whole file quarterly at the same sitting as the quarterly audit.</li>
<li>Purge nothing: two-year retention for transfer notes is a minimum, and older audits show the improvement story.</li>
<li>Keep a one-page contents sheet at the front, dated, so any inspector can navigate it alone.</li>
</ol>
<h3>Practical Exercise</h3>
<p>Build the six-section file this week, then run a completeness check against the table above: for each section, record present, partial or missing, and one action to complete it. Then take the file to a colleague — a deputy, a peer manager or your waste champion — and ask them to find, in under two minutes each: the most recent transfer note, the training matrix, and the last audit action log. Anything they cannot find gets a fix. File your completeness check and the retrieval test results: they are your first quarterly audit evidence for the programme you have just built.</p>
<div class="callout callout-info">
<h3>Module 17 Complete</h3>
<p>You can now design a layered audit programme, turn results into trends and actions, and hold a live, navigable compliance file that serves inspectors, officers and your own management equally. Module 18 brings all eighteen modules together for revision, the final scenario-based assessment and your certification.</p>
</div>'),
  ('Final Assessment and Certification: Demonstrating Care Home Waste Competence', 'Course Revision: The Core Principles of Care Home Waste Management', 20, 1,
'<h2>Course Revision: The Core Principles of Care Home Waste Management</h2>
<p>This final module brings everything together. Before the scenario-based assessment, this lesson revises the core principles from all eighteen modules — the legal framework, the classification system, the colour codes, and the duties that follow the waste out of your building. Treat it as a map of the course: each section points back to the module that teaches it in full.</p>
<h3>The legal foundation (Module 1)</h3>
<ul>
<li>Your care home is a waste producer with a duty of care under section 34 of the Environmental Protection Act 1990 — from production to final disposal, even after hand-over.</li>
<li>Waste must be described accurately, transferred only to registered waste carriers, and documented with transfer notes retained for two years.</li>
<li>HTM 07-01 provides the healthcare waste standard; the CQC assesses waste within the Safe key question; Environmental Health Officers enforce the duty of care.</li>
</ul>
<h3>Classification and colour codes (Modules 2-4)</h3>
<table>
<thead>
<tr><th>Stream</th><th>Colour and EWC</th><th>Care home examples</th></tr>
</thead>
<tbody>
<tr><td>Infectious clinical waste</td><td>Orange or yellow; EWC 18 01 03</td><td>Waste from residents with known or suspected infection; PPE from precautions</td></tr>
<tr><td>Sharps</td><td>Sharps container; EWC 18 01 01</td><td>Needles, lancets, blades — at point of use, below fill line</td></tr>
<tr><td>Offensive / hygiene waste</td><td>Tiger-striped; EWC 18 01 04</td><td>Nappies, continence pads, sanitary waste, non-infectious contaminated soft waste</td></tr>
<tr><td>Waste medicines</td><td>Rigid container; EWC 18 01 09</td><td>Returned and expired medicines, witnessed and denatured per policy</td></tr>
<tr><td>Anatomical / cytotoxic</td><td>Purple-lidded cytotoxic and cytostatic containers; red for anatomical</td><td>Rare in care homes; know the boundary and who to call</td></tr>
<tr><td>Municipal and recycling</td><td>Black residual; dry mixed recyclables; food waste</td><td>Kitchen, office and staff areas under Simpler Recycling</td></tr>
</tbody>
</table>
<h3>The golden rule of classification</h3>
<p>Exposure to infection — not dirt alone — decides the stream. Waste from a resident with a known or suspected infection is clinical waste (18 01 03); waste that is merely unpleasant, from non-infectious care, is offensive waste (18 01 04). Getting this boundary right protects residents, controls cost, and is the single most examined point in the whole course.</p>
<h3>After the bin (Modules 10-12)</h3>
<ul>
<li>Seal sacks below two thirds, tie a swan neck, label with source and date; lock sharps containers at closure.</li>
<li>Store in a locked, cleansable, signed area; sharps above floor level; capacity for one missed collection.</li>
<li>Transfer only to a registered carrier against a current transfer note; audit the contractor quarterly.</li>
</ul>
<h3>People and proof (Modules 14-17)</h3>
<ul>
<li>Waste handling breaks the chain of infection — or fails to, in ways an inspector can see.</li>
<li>Train the reasoning, not just the colour; record competency in a live matrix; build the culture that makes the right way the easy way.</li>
<li>Audit on three layers, track trends and actions, and keep a compliance file that answers any inspector in ten minutes.</li>
</ul>
<div class="callout callout-info">
<h3>Module 18 Complete</h3>
<p>This revision completes the taught content. Lesson 2 walks you through five full scenarios in the style of the final assessment; Lesson 3 is the assessment itself and your route to the Certificate of Completion.</p>
</div>'),
  ('Final Assessment and Certification: Demonstrating Care Home Waste Competence', 'Scenario Walk-Throughs: Applying the Course to Real Situations', 15, 2,
'<h2>Scenario Walk-Throughs: Applying the Course to Real Situations</h2>
<p>The final assessment is scenario-based because real compliance is scenario-based: no inspector asks you to recite codes — they watch you handle a Tuesday morning. This lesson walks five scenarios end to end, showing the reasoning chain you will need in Lesson 3. Work each one before reading its solution.</p>
<h3>Scenario one: the overflowing continence bin</h3>
<p><strong>Situation:</strong> a residents en-suite continence bin is brimming over at 7am; personal care is due. <strong>Reasoning:</strong> stop care waste going into an overflowing bin — empty it first. Pad waste here is tiger (offensive), not clinical, unless infection precautions apply. An overflowing bin is a system failure: report capacity, check the two-thirds rule is being applied at closing, and fix bin size or emptying frequency. <strong>Principles tested:</strong> the infection boundary (Module 4), fill-line discipline (Module 10), mistake prevention (Module 16).</p>
<h3>Scenario two: gloves after care under precautions</h3>
<p><strong>Situation:</strong> you finish personal care for a resident with suspected norovirus. <strong>Reasoning:</strong> the resident is suspected infectious, so all waste from the room — including your PPE — is clinical waste (18 01 03), not tiger. Remove gloves by peeling inside out, apron by the neck ties, dispose directly into the clinical stream, then hand hygiene. The waste sack closes below two thirds with a swan neck and a label. <strong>Principles tested:</strong> PPE disposal (Module 14), classification (Module 2), sealing and labelling (Module 10).</p>
<h3>Scenario three: the carrier asks for the paperwork</h3>
<p><strong>Situation:</strong> a new driver collects your orange and tiger bags and asks you to confirm the waste description. <strong>Reasoning:</strong> the transfer note or seasonal note must carry the correct EWC codes — 18 01 03 for the orange, 18 01 04 for the tiger — the correct forms (sacks) and quantities. Verify the carrier registration is the one on file before hand-over; refuse an unidentified taker. <strong>Principles tested:</strong> duty of care (Module 1), transfer notes (Module 11), carrier checks (Module 11).</p>
<h3>Scenario four: the inspector asks a care assistant about dressings</h3>
<p><strong>Situation:</strong> during a CQC walkthrough, the inspector asks a care assistant where a dressing from unbroken skin goes. <strong>Reasoning:</strong> no exposure to infection means offensive (tiger) waste, not clinical — and the assistant should say why. A home whose staff answer clinical for everything is over-segregating, which costs money and signals training that never taught the reasoning. <strong>Principles tested:</strong> staff questions (Module 12), training design (Module 15).</p>
<h3>Scenario five: food, recycling and the kitchen</h3>
<p><strong>Situation:</strong> the kitchen team ask whether the cardboard delivery boxes and lunch leftovers can share a bin. <strong>Reasoning:</strong> no — Simpler Recycling requires food waste separated into its own caddy and dry recyclables into their own container, both collected separately from residual. Contaminated packaging from resident care never enters recycling. <strong>Principles tested:</strong> Simpler Recycling duties (Module 13), the sorting hierarchy (Module 13), exclusions (Module 13).</p>
<div class="callout callout-warning">
<h3>Read the Scenario Before Answering</h3>
<p>In the assessment, every scenario contains a clue that changes the answer: the words suspected infection move waste from tiger to clinical; the phrase ten or more employees triggers Simpler Recycling; a driver without identification stops the hand-over. Underline the clues first, then reason.</p>
</div>
<div class="callout callout-info">
<h3>Module 18 Complete</h3>
<p>You have now rehearsed the reasoning chain across classification, disposal, documentation, inspection and recycling. Lesson 3 is the final assessment itself — take it when you can give it thirty focused minutes.</p>
</div>'),
  ('Final Assessment and Certification: Demonstrating Care Home Waste Competence', 'Final Scenario-Based Assessment and Your Certificate', 15, 3,
'<h2>Final Scenario-Based Assessment and Your Certificate</h2>
<p>This is the concluding assessment for the course. It tests judgement, not memory: five scenarios spanning the whole course, each with a written response you compose yourself. Answer in your own words — copy the reasoning style from Lesson 2, apply it to each new situation, and check your work against the self-marking guide that follows.</p>
<h3>The assessment</h3>
<p>Allow thirty focused minutes. For each scenario, state: the correct stream or action, the reasoning, and the one thing you would change to prevent recurrence. Write your answers before reading the marking guide.</p>
<ol>
<li><strong>Scenario A:</strong> A resident under precaution for suspected C. difficile has a continence pad changed. Where does the pad and your PPE go, and why?</li>
<li><strong>Scenario B:</strong> Your tiger sacks were rejected last week because clinical waste was visible inside. Walk through your investigation and three corrections.</li>
<li><strong>Scenario C:</strong> A new waste contractor offers to halve your bill and collect everything in one truck as general waste. List the four questions you ask before considering it.</li>
<li><strong>Scenario D:</strong> An agency care assistant on their first shift is about to dispose of a dressing from a resident grazed elbow. What do they need to know before they do?</li>
<li><strong>Scenario E:</strong> Your quarterly audit score fell from 21 to 16. What do you do in the following week, and what do you show an inspector who asks about it?</li>
</ol>
<h3>Self-marking guide</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Full-credit answer includes</th></tr>
</thead>
<tbody>
<tr><td>A</td><td>Pad and PPE both to clinical waste (18 01 03) because of suspected infection; correct PPE removal sequence; hand hygiene; incident context noted per precautions</td></tr>
<tr><td>B</td><td>Make safe (re-bag correctly); investigate without blame (unit or shift pattern); fix the system cause; log and share learning; verify at next audit</td></tr>
<tr><td>C</td><td>Registration check; treatment routes per stream; one-truck mixing of clinical and offensive is a legal failure; documentation commitments; comparison against the false-economy cost of rejections</td></tr>
<tr><td>D</td><td>Unbroken skin, no infection exposure: dressing goes to tiger (offensive), not clinical; agency induction covers streams before first care task; point-of-use label confirmation</td></tr>
<tr><td>E</td><td>Read the domain scores for the drop; fix flagged findings same day if serious; action log entries with owners and dates; show the trend chart and closed actions to the inspector</td></tr>
</tbody>
</table>
<div class="callout callout-danger">
<h3>Honest Self-Assessment Only</h3>
<p>This certificate evidences your competence to an employer, an inspector and yourself. Mark honestly against the guide; a scenario scored below full credit points you straight back to the module that teaches it — that is not failure, it is the course working.</p>
</div>
<h3>Your certificate and what comes next</h3>
<p>On completing the assessment you receive the Certificate of Completion in Clinical Waste Management for Care Homes. Keep it with your compliance file, record it in the training matrix, and set a twelve-month refresher date now. Your competence expires quietly if it is not fed: run the audits, keep the file alive, and re-run this course or the refresher when your home changes — new streams, new contractors, new regulations such as the next evolution of Simpler Recycling.</p>
<h3>Practical Exercise</h3>
<p>Complete the five scenarios under timed conditions, mark yourself against the guide, and file both with your compliance evidence. Then make one commitment you can keep this quarter — a mock inspection date, a training matrix review, or the audit programme launch — and write it on the last page of the file. The Waste Institute recommends a twelve-month refresher cycle for all care home waste training.</p>
<div class="callout callout-info">
<h3>Module 18 Complete</h3>
<p>You have revised all eighteen modules, rehearsed the scenario method, and completed the final assessment — the full chain from duty of care, through classification and colour coding, to storage, carriers, CQC readiness, Simpler Recycling, infection control, training, mistake prevention and audit. Hold on to what you have built: the certificate lasts a year, but the systems you designed in these lessons last as long as you keep running them. From everyone at the Waste Institute, congratulations on completing Clinical Waste Management for Care Homes.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON m.title = l.module_title AND c.slug = 'care-home-clinical-waste-management'
WHERE NOT EXISTS (SELECT 1 FROM lessons existing WHERE existing.module_id = m.id AND existing.title = l.title);

-- ---------------------------------------------------------------------------
-- Part B: idempotent content corrections to lessons already published
-- ---------------------------------------------------------------------------

-- B1: clarify the sharps retrieval wording in the Module 14 PPE lesson
UPDATE lessons l
SET content = replace(l.content,
  'a hepatology-approved retrieval device or trained first aider protocol',
  'an approved retrieval device, never by hand, following the incident protocol')
FROM modules m
JOIN courses c ON c.id = m.course_id
WHERE l.module_id = m.id
  AND c.slug = 'care-home-clinical-waste-management'
  AND position('hepatology-approved' in l.content) > 0;

-- B2: repair the malformed table header in the Module 18 final assessment lesson
UPDATE lessons l
SET content = replace(l.content,
  '<th>Scenario</th><strong>Full-credit answer includes</strong>',
  '<th>Scenario</th><th>Full-credit answer includes</th>')
FROM modules m
JOIN courses c ON c.id = m.course_id
WHERE l.module_id = m.id
  AND c.slug = 'care-home-clinical-waste-management'
  AND position('<th>Scenario</th><strong>' in l.content) > 0;

-- B3: clarify the cytotoxic stream wording in the Module 18 revision lesson
UPDATE lessons l
SET content = replace(l.content,
  'Purple / white-lidded cytotoxic streams',
  'Purple-lidded cytotoxic and cytostatic containers; red for anatomical')
FROM modules m
JOIN courses c ON c.id = m.course_id
WHERE l.module_id = m.id
  AND c.slug = 'care-home-clinical-waste-management'
  AND position('Purple / white-lidded cytotoxic streams' in l.content) > 0;
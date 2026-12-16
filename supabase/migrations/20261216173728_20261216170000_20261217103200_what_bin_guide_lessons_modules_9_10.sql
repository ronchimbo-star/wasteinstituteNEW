/*
# Populate lessons for What Bin Guide course modules 9-10

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 9 and 10 of
   the "What Bin Does It Go In? Waste Segregation Guide for Salons & Clinics"
   course, matching the established lesson HTML conventions.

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
  ('Common Mistakes and How to Avoid Them: Real-World Scenarios',
   'The Top Ten Segregation Mistakes', 20, 1,
'<h2>Mistakes Are Systematic, Not Random</h2>
<p>Even trained staff make mistakes. The errors below recur across salons and clinics because they follow from predictable setups and pressures. Learn them here and you will recognise them forming in your own premises before they become incidents.</p>

<h3>The Top Ten</h3>
<table>
<thead>
<tr><th>#</th><th>Mistake</th><th>Consequence</th></tr>
</thead>
<tbody>
<tr><td>1</td><td>Clean packaging and wrappers in clinical waste bags</td><td>Paying clinical prices for rubbish; inflated collections</td></tr>
<tr><td>2</td><td>Bloodied items in the black bag</td><td>Compliance breach; handler exposure; traced-back loads</td></tr>
<tr><td>3</td><td>Botox and filler sharps mixed in one container</td><td>Entire stream reclassified; rejected collections</td></tr>
<tr><td>4</td><td>Overfilled sharps containers above the fill line</td><td>Injury risk; sharps protruding through apertures</td></tr>
<tr><td>5</td><td>Needles left on trolleys or recapped</td><td>The classic needlestick mechanism</td></tr>
<tr><td>6</td><td>Orange bag used for merely offensive waste</td><td>Systematically overpaying for treatment</td></tr>
<tr><td>7</td><td>Unlabelled clinical bags and undated sharps containers</td><td>Failed inspections; untraceable waste</td></tr>
<tr><td>8</td><td>Sealed waste stored unlocked or beside the back door</td><td>Public access risk; Duty of Care failure</td></tr>
<tr><td>9</td><td>No record of infection status reaching the disposal decision</td><td>Wrong-stream decisions made blind</td></tr>
<tr><td>10</td><td>Unregistered or unverified waste carrier</td><td>Your liability for waste you cannot trace</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Pattern Behind the Ten</h3>
<p>Seven of the ten are <strong>environmental</strong> — wrong bins present, missing labels, no locked store. Only two are purely knowledge gaps. Fix the environment first; training then sticks because the room supports it.</p>
</div>

<h3>Self-Diagnosis</h3>
<p>Score your premises honestly against the ten: which are present today, even occasionally? Each "sometimes" is a system property waiting to become an incident. Write them down — this list becomes the fix list for Lessons 2 and 3.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Scenarios',
   'Scenario Workshop: Six Cases Resolved', 15, 2,
'<h2>Cases From Real Salons and Clinics</h2>
<p>Each case below combines several of the top-ten mistakes — which is exactly how they occur in reality.</p>

<h3>Case 1: The Busy Saturday</h3>
<p>A packed Saturday: the tiger bag overflows, a bloodied pad goes into the black bag, and an unlabelled sharps container reaches its fill line unnoticed. <strong>Root cause:</strong> no mid-day bin check on busy days. <strong>Fix:</strong> a named person checks and changes bins at a set time on peak days; bags never tie above two-thirds.</p>

<h3>Case 2: The Combined Appointment</h3>
<p>A Botox-plus-filler appointment with one sharps container "to keep it simple". The toxin needle enters the yellow stream; the contractor rejects the collection. <strong>Root cause:</strong> one-bin convenience. <strong>Fix:</strong> two containers, fixed positions, disposal at the moment of use — never batched.</p>

<h3>Case 3: The New Starter</h3>
<p>A therapist in week one puts clean wrappers into the clinical bag because that is what was nearest. <strong>Root cause:</strong> the black bag was in another room. <strong>Fix:</strong> every room has all the bins its waste needs — presence drives behaviour.</p>

<h3>Case 4: The Unverified Carrier</h3>
<p>A cheaper collection company was engaged without checking registration. An inspection asks for carrier details; the verification does not exist. <strong>Root cause:</strong> no procurement step for waste. <strong>Fix:</strong> carrier registration verified, dated, and filed before any first collection — and re-verified at every change.</p>

<h3>Case 5: The Missing Flag</h3>
<p>A client''s infection flag sat in the notes while the therapist, uninformed, routed contaminated waste to the tiger bag. <strong>Root cause:</strong> the flag never reached the day sheet. <strong>Fix:</strong> flags visible at booking, confirmed by the therapist before treatment.</p>

<h3>Case 6: The Recapped Needle</h3>
<p>A practitioner recaps "just to carry it two steps to the bin" — and sustains the needlestick that ends their week. <strong>Root cause:</strong> bin out of arm''s reach. <strong>Fix:</strong> container at the point of use; recapping prohibited under the Sharps Regulations 2013 except with a documented risk assessment and safe device.</p>

<div class="callout callout-danger">
<h3>The Injury Lesson</h3>
<p>Case 6 is the only mistake on the list with a human cost. If a sharps injury occurs: encourage gentle bleeding under running water, wash with soap and water without scrubbing, cover with a waterproof dressing, seek urgent medical advice, report and document in the accident book, and assess RIDDOR reportability per current HSE guidance.</p>
</div>

<h3>Practical Exercise</h3>
<p>Take your self-diagnosis list from Lesson 1 and map each "sometimes" against these six cases. Every one of them is a case in waiting — assign each a fix with an owner and a date.</p>'),

  ('Common Mistakes and How to Avoid Them: Real-World Scenarios',
   'The Uncertain Item Protocol and Monthly Error Review', 15, 3,
'<h2>What to Do When You Do Not Know</h2>
<p>Every salon meets items that fit no row of the decision table: an unidentified spill-soaked object, a hybrid wrapper-and-device, a used item of unknown provenance. Guessing is the one wrong answer.</p>

<h3>The Uncertain Item Protocol</h3>
<ol>
<li><strong>Do not guess:</strong> set the item aside safely (gloved handling only if it must be moved)</li>
<li><strong>Apply the framework in order:</strong> sharp? → contaminated? → infection? → medicine contact?</li>
<li><strong>Default upward:</strong> if the framework fails, use the more hazardous plausible stream — never the black bag</li>
<li><strong>Escalate:</strong> ask your waste contractor; photograph the item if helpful</li>
<li><strong>Record and resolve:</strong> note the item, the decision, and the final classification — repeated uncertainties become rows on your decision table</li>
</ol>

<div class="callout callout-info">
<h3>Uncertainty Is a Table Gap</h3>
<p>Every "we were not sure" event means your decision table is missing a row. Treat each one as free consultancy from reality: resolve it, write it down, and it never recurs.</p>
</div>

<h3>The Monthly Error Review</h3>
<p>Fifteen minutes, first Monday of the month:</p>
<ol>
<li>Review every misrouting, near-miss, and uncertain item since last month</li>
<li>Classify each: knowledge gap, environment gap, or recording gap</li>
<li>Fix environments immediately; schedule knowledge fixes into the next huddle</li>
<li>Update the decision table and posters with any new rows</li>
<li>Sign the review — the record is your improvement evidence</li>
</ol>

<h3>The Prevention Checklist</h3>
<ol>
<li>Every room has every bin its waste needs</li>
<li>Decision table current and posted at every waste station</li>
<li>Infection flags reach the disposal decision every time</li>
<li>Sharps containers at arm''s reach, below the fill line, labelled and dated</li>
<li>Clinical bags labelled and tied at two-thirds</li>
<li>Sealed waste in a locked store, never by the back door</li>
<li>Carrier registration verified, dated, filed</li>
<li>Monthly error review running and signed</li>
</ol>

<h3>Practical Exercise</h3>
<p>Put the monthly error review in the diary now and run the first one this week — even if the first entry is "no errors recorded", the habit is the system.</p>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You now know the ten mistakes, six worked cases, and the protocol for uncertainty. Module 10 finishes the course: training your team and making correct segregation the culture, not the exception.</p>
</div>'),

  ('Training Your Team and Building a Segregation Culture',
   'The Training Session That Sticks', 20, 1,
'<h2>Everyone Who Touches Waste Is Trained</h2>
<p>Segregation is only as good as the people doing it. Therapists produce most of the waste — but receptionists empty bins, cleaners handle bags, and apprentices tidy trolleys. If any of them gets it wrong, your system is non-compliant regardless of who made the mistake.</p>

<h3>The 30-Minute Session</h3>
<table>
<thead>
<tr><th>Minutes</th><th>Segment</th><th>Method</th></tr>
</thead>
<tbody>
<tr><td>0–5</td><td>Why it matters: legality, cost, and handler safety</td><td>Plain talk with a real example</td></tr>
<tr><td>5–12</td><td>The colour code for <strong>your</strong> salon</td><td>Visual: your bins, your poster, your streams</td></tr>
<tr><td>12–20</td><td>The decision framework</td><td>Hands-on: sorting common items into your actual bins</td></tr>
<tr><td>20–26</td><td>Scenarios and uncertain items</td><td>Discussion: the six cases from Module 9</td></tr>
<tr><td>26–30</td><td>Documentation and reporting: who does what</td><td>Walk through the waste policy and incident route</td></tr>
</tbody>
</table>

<h3>Learning Styles</h3>
<ul>
<li><strong>Visual:</strong> the colour-code chart and item table — your own, not a generic hospital chart</li>
<li><strong>Kinaesthetic:</strong> physical sorting demonstrations with your actual containers</li>
<li><strong>Discussion:</strong> scenario conversations where reasoning is practised aloud</li>
</ul>

<div class="callout callout-info">
<h3>Train Roles, Not Just Therapists</h3>
<p>Reception learns: black bag only, never handle clinical bags, report anything odd. Cleaning learns: which bags they may touch, that a leaking bag is reported not re-bagged, and that sharps are never their problem to solve. The untrained roles are where systems quietly leak.</p>
</div>

<h3>Checking Understanding</h3>
<ol>
<li><strong>Ask:</strong> "Which bin does a bloodied wipe from a routine client go in?" — every person, by name</li>
<li><strong>Observe:</strong> watch one real disposal per person in a live session</li>
<li><strong>Sort test:</strong> five items, five bins, no hesitation</li>
</ol>

<h3>Practical Exercise</h3>
<p>Book the session now. Use your bins, your poster, your products — specific training produces correct habits; generic training produces vague ones.</p>'),

  ('Training Your Team and Building a Segregation Culture',
   'Competency, Quick-Reference, and the Observation Habit', 15, 2,
'<h2>From Trained to Competent</h2>
<p>Competency is demonstrated behaviour verified over weeks:</p>
<table>
<thead>
<tr><th>Stage</th><th>Evidence</th></tr>
</thead>
<tbody>
<tr><td>Week 1</td><td>Shadows all disposals; sorts the five-item test cleanly</td></tr>
<tr><td>Week 2</td><td>Independent disposal observed once per session</td></tr>
<tr><td>Week 3</td><td>Passes the scenario discussion; knows the uncertain-item protocol</td></tr>
<tr><td>Ongoing</td><td>Monthly spot-checks clean; no misrouting events</td></tr>
</tbody>
</table>

<h3>The Quick-Reference System</h3>
<p>At every waste station, laminated and current:</p>
<ul>
<li>The colour-code chart for your streams</li>
<li>The item-by-item decision table — cotton pads, wipes, gloves, wrappers, sharps, waxing strips</li>
<li>The two-question card: contaminated? infection?</li>
<li>The uncertain-item instruction: do not guess — default upward and report</li>
</ul>

<div class="callout callout-warning">
<h3>Poster Hygiene</h3>
<p>A stale poster teaches the wrong list. Review all posters quarterly with your policy: every product, service, and bag colour on the wall must match the room it hangs in.</p>
</div>

<h3>Correcting Without Blame</h3>
<p>Wrong bin spotted? Correct it in five seconds, privately where possible: name the right bin, ask what made the wrong one easy, fix the environment if that was the cause. Log actual misrouting events; do not create paperwork for training nudges. Public blame teaches hiding — and hidden errors become contaminated loads.</p>

<h3>Leadership by Example</h3>
<ul>
<li>The owner routes their own gloves to the right bin, visibly, every day</li>
<li>The manager runs the weekly two-minute sweep: gloves on surfaces, wrong items visible, labels current</li>
<li>Anyone who spots a problem is thanked — reporting culture beats silent correction</li>
</ul>

<h3>Practical Exercise</h3>
<p>Print the quick-reference set this week and place it at every waste station. Photograph each station — the photos become the baseline for your quarterly poster review.</p>'),

  ('Training Your Team and Building a Segregation Culture',
   'Making It Culture: The Final Checklist', 15, 3,
'<h2>Culture Is What Happens When You Are Not There</h2>
<p>The end state of this course is boring: correct segregation happens automatically, without supervision, because the environment makes it easy and the team expects it. Here is how to close the gap between "trained" and "culture".</p>

<h3>Signs the Culture Is Holding</h3>
<ul>
<li>Team members correct each other without waiting for a manager</li>
<li>Misroutings are reported the same day by the person who made them</li>
<li>The monthly error review finds fewer items each quarter</li>
<li>New starters adopt the standard within two weeks</li>
<li>Improvement suggestions keep arriving</li>
</ul>

<h3>Signs It Is Drifting</h3>
<ul>
<li>Corrections only ever come from the owner</li>
<li>The same misrouting recurs — training has stopped landing</li>
<li>Posters go stale; bins get moved; bags go unlabelled</li>
<li>The error review stops being signed</li>
</ul>

<h3>The Complete Segregation System</h3>
<ol>
<li><strong>Streams known:</strong> orange, tiger, black, yellow/purple sharps, blue medicines — each defined and costed</li>
<li><strong>Decisions tabled:</strong> every common item has a posted row; uncertainty has a protocol</li>
<li><strong>Rooms equipped:</strong> every bin needed, at the point of waste, hands-free where clinical</li>
<li><strong>Sharps disciplined:</strong> right container, point of use, fill line respected, never in a bag</li>
<li><strong>General waste clean:</strong> wrappers and packaging out of the clinical streams, nothing contaminated in</li>
<li><strong>Medicinal streams separated:</strong> purple/yellow/blue boundaries treated as hard edges</li>
<li><strong>Offensive waste right-sized:</strong> tiger bags used correctly, orange reserved for infection</li>
<li><strong>After the bin managed:</strong> labelled, sealed, locked, collected by a verified carrier, documented and retained</li>
<li><strong>Errors systematised:</strong> top-ten known, monthly review running, environment fixed before people blamed</li>
<li><strong>People trained:</strong> all roles, competency verified, quick-reference current, culture led from the top</li>
</ol>

<h3>Your 30-Day Action Plan</h3>
<ol>
<li>Week 1: complete the item-by-item table for your premises; fix bin presence and poster gaps</li>
<li>Week 2: label and date every container; verify carrier registration and file it</li>
<li>Week 3: train every role; run the five-item sort test with each person</li>
<li>Week 4: run the monthly error review; audit black bags and tiger bags; put the next reviews in the diary</li>
</ol>

<div class="callout callout-info">
<h3>Module 10 Complete — Course Complete</h3>
<p>You have built a complete segregation system: every stream understood, every item tabled, every room equipped, every person trained, and a culture that corrects itself. Complete the final assessment to earn your certificate — and enjoy the invoice that follows correct segregation.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'what-bin-does-it-go-in-guide-salons-clinics'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

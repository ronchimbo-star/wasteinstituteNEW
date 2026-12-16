/*
# Populate lessons for What Bin Guide course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
   the "What Bin Does It Go In? Waste Segregation Guide for Salons & Clinics"
   course, matching the established lesson HTML conventions (h2/h3/h4, tables,
   ul/ol, callout-info / callout-warning / callout-danger).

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
  ('The Colour-Coding System Explained: Why Bins Have Colours and What They Mean',
   'Why Colour Codes Exist and What They Are Worth', 20, 1,
'<h2>A System With Consequences</h2>
<p>The HTM 07-01 colour-coding system is the UK standard for healthcare waste segregation. It is not arbitrary decoration: each colour represents a specific waste type, a specific hazard level, and a specific disposal route. A yellow bag is incinerated; a black bag is not. Confusing them either wastes money on unnecessary incineration or sends contaminated waste to the wrong facility — and both are your legal problem.</p>

<div class="callout callout-info">
<h3>Your Legal Foundation</h3>
<p>Section 34 of the Environmental Protection Act 1990 makes every salon or clinic that produces waste a <strong>waste producer</strong> with a Duty of Care. Hiring a licensed contractor shares the work, never the responsibility. Correct segregation at source is your first and most visible duty.</p>
</div>

<h3>The Six Streams You Need to Know</h3>
<table>
<thead>
<tr><th>Stream</th><th>Colour</th><th>Contains</th><th>Route</th></tr>
</thead>
<tbody>
<tr><td>Infectious clinical waste</td><td>Orange bag</td><td>Items contaminated with blood/bodily fluids where infection is known or suspected</td><td>Suitably permitted treatment (often incineration)</td></tr>
<tr><td>Offensive hygiene waste</td><td>Tiger bag (yellow with black stripes)</td><td>Non-infectious items that may cause offence by appearance or odour</td><td>Deep landfill or other permitted treatment</td></tr>
<tr><td>General municipal waste</td><td>Black bag</td><td>Nothing contaminated with blood, fluids, or medicines</td><td>Normal commercial disposal</td></tr>
<tr><td>Medicinal sharps</td><td>Yellow-lidded container</td><td>Sharps with non-cytotoxic medicine contact (e.g. dermal filler)</td><td>Incineration</td></tr>
<tr><td>Cytotoxic sharps</td><td>Purple-lidded container</td><td>Sharps with cytotoxic contact (e.g. Botox)</td><td>Incineration</td></tr>
<tr><td>Waste medicines</td><td>Blue-lidded container</td><td>Unused/expired non-cytotoxic medicines</td><td>Incineration</td></tr>
</tbody>
</table>

<h3>Why Salons Get This Wrong</h3>
<p>Salon and clinic waste sits at an awkward boundary. Most items — cotton pads, wrappers, gloves — <em>could</em> belong in several streams depending on what happened to them during the treatment. The colour code exists to replace that judgement with a system. When your team knows the two questions that decide everything (contaminated? infection?), the bins sort themselves.</p>

<h3>The Cost of Guessing</h3>
<ul>
<li><strong>Over-classification:</strong> clean packaging in an orange bag means paying clinical-waste prices for rubbish</li>
<li><strong>Under-classification:</strong> bloodied items in a black bag risk prosecution and expose waste handlers to infection</li>
<li><strong>Stream mixing:</strong> one wrong item can require a whole bag or load to be reclassified</li>
</ul>

<div class="callout callout-warning">
<h3>Insurance and Inspections</h3>
<p>Environmental Health Officers inspect salons offering skin-piercing and injectable treatments, and insurers increasingly ask about waste segregation at renewal. Your colour-coded system, correctly used and documented, is the visible evidence they look for.</p>
</div>

<h3>Practical Exercise</h3>
<p>Walk your premises and list every waste container you currently have. Against each, write the stream you intend it to hold. Any container you cannot confidently name — or any colour you do not recognise from the table above — is this module''s homework.</p>'),

  ('The Colour-Coding System Explained: Why Bins Have Colours and What They Mean',
   'Reading Your Own Waste: A Walk Through a Working Day', 15, 2,
'<h2>One Day, Every Stream</h2>
<p>The fastest way to learn the colour code is to follow a typical working day and name every item as it is produced. Follow this walkthrough for a clinic offering facials, waxing, and dermal filler treatments.</p>

<h3>Morning: the facial client</h3>
<ul>
<li>Clean cotton pads used on intact skin, no blood — <strong>black bag</strong> (or tiger bag if wet with product and likely to cause offence — check your contractor''s preference)</li>
<li>Used tissues and wipes from a routine facial — <strong>black bag</strong> if dry and uncontaminated; <strong>tiger bag</strong> if visibly wet with bodily fluids</li>
<li>Product packaging, empty tubs, wrappers — <strong>black bag</strong></li>
</ul>

<h3>Midday: the waxing client</h3>
<ul>
<li>Waxing strips with tissue residue, client with no known infection — <strong>tiger bag</strong> in most instances; in small quantities some contractors accept black-bagging — confirm with yours</li>
<li>Same strips from a client with a known infection — <strong>orange bag</strong></li>
<li>Wooden spatulas, uncontaminated — <strong>black bag</strong></li>
</ul>

<h3>Afternoon: the dermal filler client</h3>
<ul>
<li>Used filler needle and syringe — <strong>yellow-lidded sharps container</strong></li>
<li>Needle wrapper, unopened and clean — <strong>black bag</strong></li>
<li>Gauze with blood, client not known to have an infection — <strong>tiger bag</strong></li>
<li>Gauze with blood, client known or suspected infection — <strong>orange bag</strong></li>
</ul>

<div class="callout callout-warning">
<h3>Notice the Pattern</h3>
<p>The same physical item — a bloodied gauze — changes stream based on <strong>one fact you must know</strong>: the client''s infection status. This is why your records matter. If you cannot answer the infection question for a client, treat the item as the more hazardous stream and fix your recording system.</p>
</div>

<h3>The Two Questions Behind Every Item</h3>
<ol>
<li><strong>Is it contaminated with blood, bodily fluids, or medicine?</strong> No → black bag. Yes → question two.</li>
<li><strong>Is the client known or suspected to have an infection?</strong> Yes → orange bag (or the relevant sharps container). No → tiger bag, unless medicine contact makes it yellow/purple.</li>
</ol>

<h3>Practical Exercise</h3>
<p>Take tomorrow''s first three appointments and, before you start, predict every waste item each will produce and its stream. Compare your predictions against reality during the day. Mismatches show exactly where your segregation knowledge — or your bins — need work.</p>'),

  ('The Colour-Coding System Explained: Why Bins Have Colours and What They Mean',
   'Setting Up Your Bins: Containers, Posters, and Positions', 15, 3,
'<h2>The Bin Is the Training</h2>
<p>Staff use whatever bins exist where they are. Segregation succeeds when the correct container is always present at the point where each type of waste is created — and fails when it is not. Setup is therefore the highest-leverage work in this course.</p>

<h3>What Each Work Area Needs</h3>
<table>
<thead>
<tr><th>Area</th><th>Containers</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Treatment room (skin-piercing or injectable)</td><td>Sharps container (correct lid colour), tiger bag or orange bag per your services, black bag</td><td>All three streams arise during treatments</td></tr>
<tr><td>Beauty/facial room (no piercing)</td><td>Black bag; tiger bag if fluids arise</td><td>No sharps expected</td></tr>
<tr><td>Reception</td><td>Black bag only</td><td>Nothing clinical generated</td></tr>
<tr><td>Staff room and toilet</td><td>Black bag; sanitary route per your arrangement</td><td>Domestic-type waste and sanitary waste</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>One Room, Three Bins</h3>
<p>A treatment room that hosts piercing or injectables needs all three general streams present at once — sharps container, clinical/offensive bag, and black bag. When only one bag is present, everything goes in it. Presence drives behaviour.</p>
</div>

<h3>Posters at the Point of Decision</h3>
<ul>
<li>A colour-code chart at every waste station, showing <strong>your</strong> containers and <strong>your</strong> services — not a generic hospital chart</li>
<li>The two-question decision card (contaminated? infection?) as the fallback for unusual items</li>
<li>Laminated, current, and cleaned with the room — a stained poster nobody reads is not a control</li>
</ul>

<h3>Labelling and Bags</h3>
<ul>
<li>Stock the correct bag colours — staff cannot segregate into a colour that is not in the room</li>
<li>Clinical waste bags must carry identification of the source (your business) and the appropriate danger symbol when filled</li>
<li>Replace bins and bags before they are overfull; bags tied at no more than two-thirds</li>
</ul>

<h3>Your Setup Checklist</h3>
<ol>
<li>Every work area has the containers its treatments produce</li>
<li>Correct bag colours stocked in every area</li>
<li>Colour-code chart and decision card at every waste station</li>
<li>Sharps container lid colour matches the services offered (yellow for medicinal, purple if Botox is performed)</li>
<li>Nothing overfull at the end of the day; bags tied at two-thirds</li>
</ol>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You now know the six streams, the two questions behind every item, and how to set up rooms so the right bin is always present. Module 2 tackles the most misclassified item in the industry: PPE.</p>
</div>'),

  ('Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'The Three Bins a Glove Can Go In', 20, 1,
'<h2>The Most Frequently Misclassified Item</h2>
<p>Personal protective equipment is the most frequently disposed-of item in any salon or clinic — and the most frequently misclassified. A pair of gloves can belong in three different bins depending on the circumstances. This lesson eliminates the confusion permanently.</p>

<h3>The Two Questions</h3>
<p>The decision depends on two questions, asked in order:</p>
<ol>
<li><strong>Is the PPE contaminated with blood or bodily fluids?</strong></li>
<li><strong>Is the client known or suspected to have an infection?</strong></li>
</ol>

<table>
<thead>
<tr><th>Contaminated?</th><th>Known Infection?</th><th>Correct Bin</th></tr>
</thead>
<tbody>
<tr><td>Yes</td><td>Yes</td><td>Orange bag — infectious clinical waste</td></tr>
<tr><td>Yes</td><td>No</td><td>Tiger bag — offensive hygiene waste</td></tr>
<tr><td>No</td><td>(Irrelevant)</td><td>Black bag — general waste</td></tr>
</tbody>
</table>

<h3>Worked Examples</h3>
<h4>Gloves worn for a facial on intact skin</h4>
<p>No blood or fluid contact. <strong>Black bag</strong> — even though they touched a client, contamination is the test, not proximity.</p>

<h4>Gloves worn during a waxing treatment</h4>
<p>Bodily fluid contact is likely. Client has no known infection. <strong>Tiger bag.</strong></p>

<h4>Gloves worn during dermal filler treatment</h4>
<p>Blood contact is routine. Client not known to have an infection. <strong>Tiger bag</strong> — the medicine is on the sharps, not the gloves, unless traces of product contacted them (then follow your contractor''s medicinal soft-waste route).</p>

<h4>Gloves worn treating a client with a suspected skin infection</h4>
<p>Contaminated plus known/suspected infection. <strong>Orange bag.</strong></p>

<h4>Aprons and oversleeves</h4>
<p>Same rules as gloves. A clean apron from a facial is black-bag waste; a blood-spattered apron follows the two questions exactly like a glove.</p>

<div class="callout callout-warning">
<h3>The Costly Default</h3>
<p>Many salons default every glove to the clinical waste bag "to be safe". The result is paying incineration prices for tens of thousands of uncontaminated gloves a year — and undermining the meaning of the orange bag, so that when genuinely infectious waste appears, it does not stand out. Correct segregation is both cheaper and safer.</p>
</div>

<h3>Why the Infection Question Matters</h3>
<p>Offensive waste and infectious waste are treated differently because they present different risks. Offensive waste may disgust but does not carry known infection risk; infectious waste requires treatment that neutralises pathogens. The infection question is answerable only if you <strong>record</strong> relevant client information — a patchy record system makes every decision conservative and expensive.</p>

<h3>Practical Exercise</h3>
<p>For each treatment on your menu, decide in advance which bin its PPE goes in, based on typical contamination and your infection-status recording. Write it into your item table. Certainty at planning time beats correctness under pressure.</p>'),

  ('Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'Real Scenarios: Masks, Oversleeves, and Mixed Contamination', 15, 2,
'<h2>The Edge Cases</h2>
<p>Gloves are the core case; PPE adds masks, aprons, oversleeves, and combinations. This lesson works through the scenarios that generate the most questions in practice.</p>

<h3>Scenario 1: the mask worn all day</h3>
<p>A therapist''s own face mask worn through several clean treatments accumulates no client contamination — <strong>black bag</strong>. A mask worn during a treatment generating airborne droplets or spatter follows the two questions like any other PPE.</p>

<h3>Scenario 2: the apron with wax and blood</h3>
<p>An apron contaminated with wax <em>and</em> blood from a routine client: the blood makes it fluid-contaminated — <strong>tiger bag</strong>. Wax alone does not create clinical risk, but combined contamination follows the more significant component. Always ask what is on the item, not what the treatment was.</p>

<h3>Scenario 3: the glove on the floor</h3>
<p>A single used glove found on the floor after a filler appointment. Contact history is uncertain — but it came from a blood-generating treatment. Default to <strong>tiger bag</strong> (or orange if infection status requires), and record the housekeeping lapse: gloves belong in the bin at the point of removal, not on surfaces.</p>

<h3>Scenario 4: PPE from a client with a notifiable infection</h3>
<p>All PPE from that appointment goes to the <strong>orange bag</strong>, plus anything else contaminated from the session. This is why infection status must be visible to whoever is disposing — a note in the client record is useless if the therapist takes their gloves to the bin without it.</p>

<h3>Scenario 5: the mixed team clear-up</h3>
<p>End of day; reception staff clearing the treatment room. They must not handle clinical bags casually. The rule for all roles: <strong>whoever produces the waste disposes of it</strong>, at the point of production, into the correct stream. Reception clears black bags only.</p>

<div class="callout callout-danger">
<h3>The One Habit That Breaks Everything</h3>
<p>Gloves removed and left on trolleys, couches, or window sills become untraceable waste — nobody later knows their contamination or infection history. The fix is behavioural and simple: gloves come off <em>into the correct bin</em>, immediately, every time.</p>
</div>

<h3>Quick-Reference Card for PPE</h3>
<ol>
<li>Look at the item: what is on it?</li>
<li>Blood or bodily fluids present? No → black bag.</li>
<li>Yes → is the client known or suspected to have an infection? Yes → orange bag.</li>
<li>No infection → tiger bag.</li>
<li>Uncertain → the more hazardous bag, and fix your recording so it does not recur.</li>
</ol>

<h3>Practical Exercise</h3>
<p>Post the card above beside every PPE bin. For one week, note any glove or apron whose bin you hesitated over — hesitation is the signal that either your records or your training have a gap. Bring the list to your team huddle.</p>'),

  ('Gloves, Aprons, and PPE: The Most Common Bin Confusion',
   'The PPE Setup Audit and Team Habits', 15, 3,
'<h2>Audit Your PPE Waste System</h2>
<p>PPE segregation fails for physical reasons more often than knowledge reasons. This lesson gives you a systematic audit so the environment makes correct disposal the default.</p>

<h3>The PPE Audit: Seven Checks</h3>
<ol>
<li><strong>Bin presence:</strong> every area where PPE is removed has the bins its PPE needs — nothing relies on walking to another room</li>
<li><strong>Bin labelling:</strong> every bin is labelled or colour-coded for its stream; no unmarked bins anywhere</li>
<li><strong>Poster currency:</strong> the two-question card and colour chart are at eye height, clean, current</li>
<li><strong>Bag supply:</strong> correct colours stocked; nobody improvises with a black bag when orange is needed</li>
<li><strong>Foot pedal lids:</strong> hands-free opening on clinical bins — hand-lifted lids contaminate hands and discourage segregation</li>
<li><strong>Infection status visibility:</strong> the therapist knows the infection flag before treatment starts, not after</li>
<li><strong>No surface gloves:</strong> zero gloves on trolleys, couches, or sills at end of day</li>
</ol>

<h3>Scoring and Fixes</h3>
<table>
<thead>
<tr><th>Finding</th><th>Typical Fix</th></tr>
</thead>
<tbody>
<tr><td>PPE removed near a single black bag</td><td>Add the clinical/offensive bag at the point of removal</td></tr>
<tr><td>Unmarked bins</td><td>Label every bin for its stream; colour-match lids where possible</td></tr>
<tr><td>Posters missing or generic</td><td>Print your own two-question card and colour chart this week</td></tr>
<tr><td>Hand-lifted lids</td><td>Foot-pedal bins for all clinical streams</td></tr>
<tr><td>Gloves on surfaces</td><td>Behavioural huddle: gloves go straight from hand to bin</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Weekly Two-Minute Sweep</h3>
<p>End of each week, walk the premises and look for three things: gloves on surfaces, wrong-coloured items visible in any bin, and any unlabelled container. Two minutes weekly prevents the slow drift that becomes an inspection finding.</p>
</div>

<h3>Building the Habits</h3>
<ul>
<li><strong>Name it when you see it:</strong> correcting a colleague''s glove route takes five seconds and prevents a month of drift</li>
<li><strong>Praise catches:</strong> when someone spots a misrouted item, thank them publicly — reporting culture beats perfect compliance theatre</li>
<li><strong>Induction includes PPE:</strong> every new team member, including reception, learns the two questions on day one</li>
</ul>

<h3>Practical Exercise</h3>
<p>Run the seven-check audit today. Photograph each waste station as your baseline. Score each check pass/fail, fix every fail this week, and re-photograph — the before/after pair becomes part of your compliance evidence.</p>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>PPE is no longer a guessing game in your salon: two questions, three bins, and a setup that makes the right choice automatic. Module 3 applies the same discipline to cotton pads, wipes, gauze, and dressings.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'what-bin-does-it-go-in-guide-salons-clinics'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

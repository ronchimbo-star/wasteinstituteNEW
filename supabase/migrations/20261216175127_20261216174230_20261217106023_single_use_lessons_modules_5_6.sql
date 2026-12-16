/*
# Populate lessons for Single-Use Equipment Safety (Tattoo & Piercing) modules 5-6

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 5
   (contaminated consumables: gloves, wipes, paper towels, cotton) and 6 (needle
   wrappers, packaging, and general waste) of the "Single-Use Equipment Safety for
   Tattoo & Piercing" course.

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
  ('Gloves, Wipes, Paper Towels, and Cotton: The Contaminated Consumables Stream',
   'Which Consumables Become Clinical Waste', 20, 1,
'<h2>The Highest-Volume Stream</h2>
<p>Sharps are the scariest stream, but consumables are the biggest. Every tattoo session consumes gloves, wipes, paper towels, cotton pads, and rinse cups — and every one of them has a defined destination decided by a single question: did it contact blood, bodily fluid, or ink?</p>

<div class="callout callout-info">
<h3>The Governing Rule</h3>
<p>HSE guidance for tattooing is explicit: blood contamination means swabs, gloves, and similar items are clinical waste and must go in a clinical waste container. Clinical/infectious waste must be kept separate from general refuse at all times — there is no volume threshold below which contamination becomes acceptable.</p>
</div>

<h3>The Consumables Inventory</h3>
<table>
<thead>
<tr><th>Item</th><th>During a Session</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Gloves worn for tattooing</td><td>Contact skin, blood, ink</td><td>Clinical</td></tr>
<tr><td>Gloves worn for phone/reception tasks</td><td>No contamination</td><td>General</td></tr>
<tr><td>Wipes used to clean skin mid-session</td><td>Blood, serum, ink</td><td>Clinical</td></tr>
<tr><td>Wipes used to pre-clean the trolley before setup</td><td>Surface only, pre-client</td><td>General (or offensive, per contractor)</td></tr>
<tr><td>Paper towels absorbing blood</td><td>Blood contact</td><td>Clinical</td></tr>
<tr><td>Paper towels drying cleaned hands</td><td>No contamination</td><td>General</td></tr>
<tr><td>Cotton pads removing excess ink</td><td>Ink plus skin contact</td><td>Clinical</td></tr>
<tr><td>Rinse cups and water used on the skin</td><td>Blood/ink contact</td><td>Clinical (liquid absorbed or per contractor)</td></tr>
<tr><td>Aprons worn during tattooing</td><td>Possible blood/ink spatter</td><td>Clinical</td></tr>
<tr><td>Stencil paper, applied to skin</td><td>Skin contact, no fluid</td><td>Clinical (conservative) or offensive per contractor</td></tr>
</tbody>
</table>

<h3>Why Contamination Decides — Not Appearance</h3>
<p>A gloved hand that wiped one small blood dot carries hepatitis B reliably enough that a cleaner handling that glove without protection is a real exposure. "It barely got any blood on it" is not a classification — contact is the classification. Studios that visually sort ("that wipe looks clean") systematically under-segregate on busy days, when the visual check is the first thing that gets skipped.</p>

<div class="callout callout-warning">
<h3>The Compounding Error</h3>
<p>One contaminated wipe in the general bin is a compliance failure. But the usual sequence is worse: the contaminated wipe sits atop the general bag, the next person drops uncontaminated packaging on top, and a full general bag now contains clinical material throughout. When the bag is tied and taken out, the studio has manufactured a contaminated general waste load — the failure your local authority officer can trace to you through the bag label.</p>
</div>

<h3>Byelaw Requirements for Treatment Waste</h3>
<ul>
<li>All waste material arising from treatment must be placed in suitable covered receptacles</li>
<li>Receptacles must be emptied at least once every working day</li>
<li>Clinical waste must be kept separate from general refuse from the moment of disposal, not sorted later</li>
</ul>

<h3>Practical Exercise</h3>
<p>At the end of your next session, look into the clinical bag and the general bin and audit yourself: list what is actually in each. If the general bin contains anything that touched skin, blood, or ink mid-session, note which item and which moment it went wrong. The pattern you find is usually one specific habit — a wipe used for the final clean tossed toward the wrong bin — and one habit is easy to fix.</p>'),

  ('Gloves, Wipes, Paper Towels, and Cotton: The Contaminated Consumables Stream',
   'Decision Rules and Worked Examples for Every Consumable', 15, 2,
'<h2>The Three-Question Sort</h2>
<p>For any consumable item, three questions resolve its destination in under five seconds:</p>
<ol>
<li><strong>Is it a sharp or could it puncture a bag?</strong> Yes → sharps container, no matter what else it contacted.</li>
<li><strong>Did it contact blood, bodily fluid, or ink during the session?</strong> Yes → clinical bag.</li>
<li><strong>Did it contact nothing contaminated, ever?</strong> Yes → general waste (or offensive waste where your contractor provides that stream).</li>
</ol>
<p>When genuinely unsure between clinical and general, choose clinical — over-segregation costs a little money; under-segregation costs compliance, safety, and sometimes enforcement.</p>

<h3>Worked Examples</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Reasoning</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Glove removed at end of tattoo, intact</td><td>Contacted skin, ink, likely blood traces</td><td>Clinical</td></tr>
<tr><td>Glove torn mid-session and replaced</td><td>Same contact profile as an intact glove</td><td>Clinical</td></tr>
<tr><td>Glove worn while receiving a delivery after the session</td><td>No session contact</td><td>General</td></tr>
<tr><td>Wipe used on the stencil before tattooing</td><td>Skin contact only, before bleeding started</td><td>Clinical (conservative default)</td></tr>
<tr><td>Wipe used to clean the machine between colours</td><td>Ink contact</td><td>Clinical</td></tr>
<tr><td>Paper towel under the needle run, dry</td><td>Placed to catch spatter in the treatment zone</td><td>Clinical — it was there to catch contamination</td></tr>
<tr><td>Paper towel used to open sterile packaging</td><td>No contamination</td><td>General</td></tr>
<tr><td>Cotton pad used with green soap on unbroken skin</td><td>Skin contact; green soap is not a medicine</td><td>Clinical (conservative) or offensive per contractor</td></tr>
<tr><td>Rinse cup water at session end</td><td>Blood and ink residue</td><td>Absorb into clinical stream or dispose per contractor; never down the sink</td></tr>
<tr><td>Empty soap bottle from the station</td><td>No blood or ink contact</td><td>General</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Treatment-Zone Presumption</h3>
<p>Where the contact history is ambiguous, the zone decides: an item inside the treatment zone during a session is presumed contaminated; an item outside the zone is not. This presumption is what makes sorting fast enough to survive a busy day — you do not interrogate every wipe, you know where it was.</p>
</div>

<h3>Liquid Waste and the Sink Rule</h3>
<p>Rinse cup water, green soap solutions used on the skin, and any liquid with blood or ink residue do not go down the sink. Absorb small volumes with paper towels into the clinical stream, or use a contractor-approved liquid clinical waste container for larger volumes. Sinks are for hand hygiene and cleaning of genuine equipment only — studios that rinse rinse-cups over the sink create both a contamination point at the basin and a Duty of Care gap.</p>

<h3>The Daily Emptying Rule</h3>
<p>Byelaws require covered receptacles to be emptied at least once every working day. In practice: clinical bags are tied and removed from stations at close of business, sharps containers are checked against fill lines, and nothing from a session is left sitting in an open receptacle overnight. Daily emptying also caps the risk of a station bag being disturbed before it is tied — the second most common contamination-spread event after removal errors.</p>'),

  ('Gloves, Wipes, Paper Towels, and Cotton: The Contaminated Consumables Stream',
   'Waste Stations at Each Workstation and the Quick-Reference Table', 15, 3,
'<h2>Making the Right Bin the Easy Bin</h2>
<p>The consumables stream succeeds or fails at the station. An artist mid-session cannot walk a wipe across the room — they need a clinical bag at arm''s length, and a general bin close enough for uncontaminated items that the wrong-bin reflex never forms. This lesson sets up the station so the correct choice is the effortless one.</p>

<h3>The Three-Container Station</h3>
<table>
<thead>
<tr><th>Container</th><th>Position</th><th>Receives</th></tr>
</thead>
<tbody>
<tr><td>Sharps container</td><td>Waist height, aperture visible, needle-side of the trolley</td><td>Needles, cartridges, blades, used razors</td></tr>
<tr><td>Clinical waste bag in holder</td><td>Beside the trolley, mouth open, on the contaminated side</td><td>Gloves, wipes, towels, cotton, caps, barriers — anything session-contaminated</td></tr>
<tr><td>General waste bin</td><td>Separate position — clean side or reception edge of the station</td><td>Clean wrappers, sterile packaging, uncontaminated paper</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why Separation Is Physical, Not Visual</h3>
<p>Three bins side by side produce mis-sorts; the clinical bag and general bin need <strong>different locations</strong> tied to different behaviours. Contaminated items are dropped where the artist already stands; clean packaging is dropped on the way to the stockroom. Layout does the training that briefings alone never complete.</p>
</div>

<h3>Quick-Reference: The Ten Most Common Consumables</h3>
<p>Print and display at every station:</p>
<table>
<thead>
<tr><th>Item</th><th>Bin</th></tr>
</thead>
<tbody>
<tr><td>Tattoo gloves (used in session)</td><td>Clinical</td></tr>
<tr><td>Wipe from the skin or machine</td><td>Clinical</td></tr>
<tr><td>Paper towel that absorbed blood</td><td>Clinical</td></tr>
<tr><td>Cotton pad with ink</td><td>Clinical</td></tr>
<tr><td>Ink cap, used</td><td>Clinical</td></tr>
<tr><td>Barrier film, used</td><td>Clinical</td></tr>
<tr><td>Needle wrapper, clean</td><td>General</td></tr>
<tr><td>Sterile packaging, clean</td><td>General</td></tr>
<tr><td>Rinse cup, used</td><td>Clinical</td></tr>
<tr><td>Anything that touched the floor</td><td>Clinical (plus disinfect the surface)</td></tr>
</tbody>
</table>

<h3>Shared-Station Responsibilities</h3>
<p>Where multiple artists rotate through one station, ownership must rotate with them:</p>
<ul>
<li><strong>Start of shift:</strong> named artist checks all three containers — bag present and open, sharps below the fill line, general bin empty enough for the day</li>
<li><strong>Between clients:</strong> the artist doing the turnover ties off and replaces the clinical bag if it is more than half full, and never leaves a session''s waste loose on the trolley</li>
<li><strong>End of shift:</strong> named artist empties receptacles per the daily rule, ties bags, and stages them for storage or collection</li>
</ul>

<h3>The Station Audit Drill</h3>
<ol>
<li>Pause mid-morning. Photograph the three containers as they actually stand.</li>
<li>Sort-check: any clinical item in general or vice versa? Any bag over three-quarters? Any item balanced on a bin rim rather than inside it?</li>
<li>Correct immediately and note what layout change would prevent a repeat — usually bin position, bag fullness, or a missing quick-reference card.</li>
</ol>

<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You now sort the highest-volume stream in the studio with a five-second rule set, run a physically separated three-container station, and audit it daily. Module 6 flips the perspective: the items that must stay <strong>out</strong> of the clinical stream — wrappers, packaging, and general waste.</p>
</div>'),

  ('Needle Wrappers, Packaging, and General Waste: What Stays Out of the Clinical Stream',
   'The General Waste Stream: What Qualifies and Why It Matters', 20, 1,
'<h2>The Stream That Saves Money</h2>
<p>A significant proportion of a tattoo studio''s waste is general municipal waste: items that never contacted blood, bodily fluids, or ink. Getting segregation right in this direction — keeping clean items <strong>out</strong> of the clinical stream — cuts disposal costs, reduces unnecessary incineration, and demonstrates to your local authority officer that your segregation is deliberate rather than habitual.</p>

<h3>What Qualifies as General Waste</h3>
<table>
<thead>
<tr><th>Item</th><th>Condition</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Needle wrapper</td><td>Opened, needle removed, wrapper itself uncontaminated</td><td>General</td></tr>
<tr><td>Cartridge packaging</td><td>Clean outer packaging, uncontaminated</td><td>General</td></tr>
<tr><td>Empty ink bottles</td><td>Fully drained, no blood contact, exterior clean</td><td>General (confirm with contractor)</td></tr>
<tr><td>Sterile supply outer boxes and film</td><td>Uncontaminated</td><td>General (recycle where clean and accepted)</td></tr>
<tr><td>Reception rubbish</td><td>Coffee cups, paper, food wrappers from non-treatment areas</td><td>General</td></tr>
<tr><td>Clean paper towels</td><td>Hand-drying only, no session use</td><td>General</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The HSE Anchor</h3>
<p>HSE guidance for tattooing says: dispose of empty containers and clinical wastes safely. The pairing matters — empty containers (wrappers, bottles, packaging) have their own route, distinct from clinical waste. A needle wrapper is an empty container, and it goes in general waste provided it has not been contaminated.</p>
</div>

<h3>Why Over-Segregation Is Also a Failure</h3>
<p>It feels safer to throw everything clinical, and many studios do. But over-segregation fails in three ways: it multiplies your clinical waste costs several-fold; it loads incinerators with clean packaging for no safety benefit; and it signals to an inspector that the studio does not actually understand its own streams — which invites deeper scrutiny of the segregation that matters. Compliance means the <strong>right</strong> item in the <strong>right</strong> stream, in both directions.</p>

<h3>The Exceptions: When Packaging Becomes Clinical</h3>
<ul>
<li>A wrapper that contacted a bloodied glove or wipe — contaminated by association</li>
<li>A wrapper that dropped onto the trolley mid-session or onto the floor — presumed contaminated</li>
<li>Outer packaging used as a work surface during setup inside the treatment zone</li>
<li>Any packaging with ink transfer from handling after pouring</li>
</ul>

<h3>Practical Exercise</h3>
<p>Weigh or bag-count your studio''s waste for three days, keeping general and clinical separate. Most studios discover their clinical bags are 30–50% packaging. That ratio is your money on the table — and the decision-tree training in Lesson 2 is how you take it back.</p>'),

  ('Needle Wrappers, Packaging, and General Waste: What Stays Out of the Clinical Stream',
   'The Decision Tree for Packaging: Clean, Contaminated, or Unsure', 15, 2,
'<h2>Four Questions for Any Package</h2>
<ol>
<li><strong>Is it a sharp or could it puncture?</strong> Yes → sharps container.</li>
<li><strong>Did it contact blood, fluid, or ink — directly or by touching something contaminated?</strong> Yes → clinical bag.</li>
<li><strong>Did it stay clean from packet to bin?</strong> Yes → general waste.</li>
<li><strong>Unsure where it was or what touched it?</strong> → clinical bag. When in doubt, do not guess — and raise the item at the next team huddle so the uncertainty disappears for future sessions.</li>
</ol>

<h3>Worked Examples</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Reasoning</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Needle wrapper opened at a clean stockroom shelf, needle carried to station on the tray</td><td>Wrapper never entered the treatment zone</td><td>General</td></tr>
<tr><td>Needle unwrapped at the station trolley, wrapper set on the trolley edge</td><td>Wrapper sat in the treatment zone — presumed contaminated</td><td>Clinical</td></tr>
<tr><td>Wrapper dropped on the floor while unwrapping</td><td>Floor contact</td><td>Clinical</td></tr>
<tr><td>Cartridge box kept by reception for ordering reference, later binned</td><td>No treatment-zone contact</td><td>General</td></tr>
<tr><td>Empty ink bottle with drips down the outside</td><td>Ink contact on the exterior</td><td>Clinical</td></tr>
<tr><td>Empty ink bottle, clean exterior, fully drained</td><td>Packaging only</td><td>General (confirm with contractor)</td></tr>
<tr><td>Sterile pouch used to hold a clean item mid-session</td><td>Entered the zone; contaminated by association</td><td>Clinical</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Trolley-Edge Habit</h3>
<p>The most common single mis-sort in tattoo studios is the needle wrapper set on the trolley edge during setup, then swept into the general bin at clean-down. The fix is behavioural, not knowledge: unwrapping happens at the stockroom shelf or on the clean side of the trolley, and the wrapper goes <strong>straight</strong> to the general bin at the moment of unwrapping — never parked in the zone. Stations that add a small general bin at the clean end of the trolley eliminate most of these misses overnight.</p>
</div>

<h3>Where the Ten Most Common Errors Come From</h3>
<p>Studios that audit their clinical bags typically find the same clean items wrongly inside:</p>
<ol>
<li>Needle wrappers parked on the trolley</li>
<li>Cartridge outer packaging</li>
<li>Sterile pouches from clean-side setup</li>
<li>Ink bottle cartons</li>
<li>Clean paper towels used for opening packaging</li>
<li>Glove box outer film</li>
<li>Delivery packaging opened in the treatment room</li>
<li>Barrier film offcuts that never entered service</li>
<li>Clean couch paper from a cancelled appointment</li>
<li>Printer/reception paper from the studio desk</li>
</ol>
<p>Every one of these is general waste — and each one in the clinical bag is money burned and incineration wasted.</p>

<h3>The Clean-Side Setup Drill</h3>
<ol>
<li>Open ALL sterile packaging at the stockroom shelf or the clean end of the trolley — never over the treatment zone</li>
<li>Drop every wrapper into the general bin at the moment of unwrapping</li>
<li>Carry items to the treatment side on a clean tray — no wrappers travel with them</li>
<li>Only items that must unwrap in the zone (e.g. last-second cartridge loading) are unwrapped there, and their wrappers go to the clinical bag by default</li>
</ol>

<h3>Contractor Confirmation</h3>
<p>Stream definitions for borderline items — couch paper, stencil paper, empty ink bottles — vary between contractors. Get the answers in writing and pin them beside the general bin. Written confirmation converts every borderline call from a guess into a policy.</p>'),

  ('Needle Wrappers, Packaging, and General Waste: What Stays Out of the Clinical Stream',
   'Right-Sizing Your Streams and the Self-Audit Checklist', 15, 3,
'<h2>The Business Case Made Real</h2>
<p>Correct general/clinical segregation is the cheapest compliance win in the studio. Clinical waste disposal costs run several times general waste rates, and much of what studios burn is clean packaging. This lesson turns the decision tree into a measured, audited routine.</p>

<h3>Measuring Your Ratio</h3>
<table>
<thead>
<tr><th>Metric</th><th>How to Capture</th><th>Healthy Signal</th></tr>
</thead>
<tbody>
<tr><td>Clinical bags per week</td><td>Count at storage, before collection</td><td>Falling after decision-tree training</td></tr>
<tr><td>General bags per week</td><td>Same count</td><td>Rising correspondingly — the split is moving, not the volume</td></tr>
<tr><td>Contamination findings</td><td>Weekly sort-check of one general bag</td><td>Trending to zero</td></tr>
<tr><td>Over-segregation findings</td><td>Weekly sort-check of one clinical bag</td><td>Falling as packaging migrates out</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Weekly Bag Check</h3>
<p>Once a week, on rotation, one staff member dons gloves and sort-checks a single general bag for clinical items and a single clinical bag for clean packaging. Five minutes, findings logged on the waste sheet. This is the cheapest early-warning system in waste management — it catches drift the week it starts, not the month an officer does.</p>
</div>

<h3>Right-Sizing Collections</h3>
<p>Segregation data feeds your collection schedule. Studios that move packaging out of the clinical stream typically find they can reduce clinical collection frequency or bin size, while general waste rises slightly. Before changing the contract, capture four weeks of post-training data — the waste contractor conversation goes very differently when you arrive with numbers rather than a hunch.</p>

<h3>Self-Audit Checklist: General vs Clinical</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th><th>Pass / Fail</th></tr>
</thead>
<tbody>
<tr><td>Unwrapping location</td><td>Sterile packaging opened clean-side; wrappers binned immediately</td><td></td></tr>
<tr><td>General bin position</td><td>Physically separated from the clinical bag at every station</td><td></td></tr>
<tr><td>Needle wrappers</td><td>None found in clinical bags at weekly check</td><td></td></tr>
<tr><td>Clean packaging</td><td>None found in clinical bags at weekly check</td><td></td></tr>
<tr><td>Clinical items</td><td>None found in general bags at weekly check</td><td></td></tr>
<tr><td>Borderline items</td><td>Contractor answers in writing, displayed beside the bins</td><td></td></tr>
<tr><td>Weekly sort-check</td><td>Logged with initials for the last four weeks</td><td></td></tr>
<tr><td>Collection frequency</td><td>Reviewed against measured volumes in the last quarter</td><td></td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Run the audit above this week. Photograph your clinical bag contents before the check, log the clean packaging found, and calculate what it cost at your clinical waste rate. Then run the clean-side setup drill for two weeks and re-audit. The before/after numbers — plus the checklist sheet — become a page in your waste policy file and a compelling slide in your team training in Module 10.</p>

<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can now keep clean packaging out of the clinical stream with a four-question decision tree, a clean-side setup drill, and a weekly audit that catches drift early. Module 7 turns to the physical design of the disposal system across the whole studio.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'single-use-equipment-safety-needles-inks-barriers'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

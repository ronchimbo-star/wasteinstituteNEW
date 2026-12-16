/*
# Populate lessons for Single-Use Equipment Safety (Tattoo & Piercing) modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 (ink caps,
   leftover ink, pigment waste) and 4 (barrier film, protective covers, plastic
   wrap) of the "Single-Use Equipment Safety for Tattoo & Piercing" course.

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist, so re-running this migration after a partial apply fills only
     the missing rows.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Ink Caps, Leftover Ink, and Pigment Waste: The Clinical Waste Stream',
   'What Counts as Ink Waste', 20, 1,
'<h2>Ink Is a Clinical Waste the Moment It Leaves the Bottle</h2>
<p>Tattoo ink looks harmless — it is a colouring agent, after all. But once ink has been poured into a cap, contacted equipment, or been exposed to the treatment environment, it can no longer be returned to the bottle, stored for reuse, or tipped down a sink. It is clinical waste, and it must be disposed of through a licensed waste provider.</p>

<div class="callout callout-info">
<h3>The Core Rule</h3>
<p>Byelaws for tattooing require that any container used to hold pigment or ink is used for <strong>only one client</strong> and disposed of together with any unused pigment or ink at the end of each treatment. Poured ink is single-use — the container and the ink leave together.</p>
</div>

<h3>The Ink Waste Inventory</h3>
<table>
<thead>
<tr><th>Item</th><th>Why It Is Ink Waste</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Ink caps with leftover pigment</td><td>Contacted the treatment environment; cannot be reused</td><td>Clinical</td></tr>
<tr><td>Ink caps that appear "clean"</td><td>Used during a session; may carry blood or bodily fluid traces</td><td>Clinical</td></tr>
<tr><td>Ink-soaked wipes and paper towels</td><td>Ink plus possible blood contact</td><td>Clinical</td></tr>
<tr><td>Ink contacted by equipment</td><td>Cross-contaminated during preparation or use</td><td>Clinical</td></tr>
<tr><td>Expired or unhygienically stored ink</td><td>No longer safe for use; must not be decanted or stored long-term</td><td>Clinical (check contractor for bulk quantities)</td></tr>
<tr><td>Empty ink bottles, fully drained, no blood contact</td><td>Packaging, not contaminated</td><td>General (confirm with contractor)</td></tr>
</tbody>
</table>

<h3>Why "It''s Just Ink" Fails</h3>
<ul>
<li>Ink caps sit inside the treatment zone where blood and serum aerosols land — a "clean-looking" cap can carry hepatitis B in dried residue for up to a week</li>
<li>Poured ink can never be verified as uncontaminated once a session has started, so it can never re-enter a sterile bottle</li>
<li>Washing ink down the sink introduces pigment and possible contaminants to the water system — a Duty of Care failure and, at volume, a water authority problem</li>
<li>Caps thrown in general waste expose refuse workers to clinical material — and traceable waste has led to enforcement against studios</li>
</ul>

<div class="callout callout-warning">
<h3>The Sink Myth</h3>
<p>Some older guidance and studio habits suggest rinsing small ink volumes away. Modern practice treats this as non-compliant: poured ink is clinical waste, drains are not a disposal route, and pigment can stain and contaminate the studio''s own plumbing. If a bulk quantity of unused ink needs disposal — for example a discontinued colour — contact your waste contractor rather than decanting to drain.</p>
</div>

<h3>Practical Exercise</h3>
<p>Empty a fresh ink cap set next time you prepare a station. Before the session, count how many caps you lay out and how much ink you pour. After the session, note how many were actually used and how much pigment was wasted. Most artists over-pour by a wide margin. That number is your starting point for the waste-minimisation techniques in Lesson 3 — and every cap you do not fill is clinical waste you never create.</p>'),

  ('Ink Caps, Leftover Ink, and Pigment Waste: The Clinical Waste Stream',
   'Managing Ink in a Busy Studio: Caps, Leftovers, and Reuse Questions', 15, 2,
'<h2>The Reuse Question, Answered Definitively</h2>
<p>Every studio asks it eventually: can leftover ink be saved? The answer is <strong>no</strong>, and the reasoning matters more than the rule, because it applies to dozens of adjacent decisions.</p>

<p>Once ink is poured into a cap, three things happen simultaneously. First, it is exposed to the air of a working studio — skin cells, dust, and aerosols from the session in progress. Second, it can contact blood or serum, invisibly, through splashes or droplets from the needle run. Third, it is legally committed: byelaws require the ink container to be used for one client only and disposed of with its unused ink at the end of each treatment. None of these is reversible after the fact, which is why no storage method — capped, cling-filmed, refrigerated, or date-labelled — can make poured ink reusable.</p>

<h3>How Many Caps Does a Session Actually Need?</h3>
<p>Over-preparation drives most ink waste. A workable baseline:</p>
<table>
<thead>
<tr><th>Session Type</th><th>Typical Caps</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td>Fine-line / script (single sitting)</td><td>2–4</td><td>One or two blacks/greys; refill rather than pre-fill a spread</td></tr>
<tr><td>Medium black-and-grey</td><td>4–6</td><td>Wash shades mixed in smaller caps, refilled from stock mid-session</td></tr>
<tr><td>Full-colour piece</td><td>6–10</td><td>Group colours by region of the design; pour small, top up often</td></tr>
<tr><td>Touch-up</td><td>1–2</td><td>Touch-ups still use fresh caps and fresh ink — never leftover stock</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Touch-Up Trap</h3>
<p>A client returns two weeks later for a touch-up. The design is the same; the temptation is to use the same colours "already mixed". There is no such thing: stored mixes are prohibited, and every touch-up session prepares fresh caps from the bottle, exactly like a first sitting. The client pays the same hygiene price as a new client — and so does your waste stream.</p>
</div>

<h3>Mid-Session Ink Handling</h3>
<ul>
<li><strong>Refill discipline:</strong> when a cap runs low, take a fresh cap, pour small, and place it in the cap holder — never "top up" a cap that has been in the zone all day with a fresh pour intended for another purpose</li>
<li><strong>Cross-contamination by tool:</strong> a mixing stick or cap-loading needle that touched one colour must never enter another — one tool per colour, or dispose and take fresh</li>
<li><strong>Drips:</strong> a bottle rim dripped onto the trolley turns the wipe clinical; a dripped-on cap turns the cap clinical even if the ink inside was "spare"</li>
<li><strong>The dropped cap:</strong> a cap that falls mid-session is clinical waste, even if the ink looks intact — it contacted the floor, and retrieving ink from it is prohibited</li>
</ul>

<h3>Worked Examples</h3>
<table>
<thead>
<tr><th>Situation</th><th>Correct Handling</th></tr>
</thead>
<tbody>
<tr><td>Half a cap of grey remains at session end</td><td>Cap and ink go into the clinical bag together; nothing is retrieved or stored</td></tr>
<tr><td>Client asks to buy the leftover ink of their colour</td><td>Decline: poured ink cannot be sold or given away — it is clinical waste the moment the session ends</td></tr>
<tr><td>Apprentice poured a full set for a cancelled appointment</td><td>If the client never arrived and the station stayed clean, the caps can be discarded to general waste per your contractor''s agreement — but the conservative and recommended default is clinical</td></tr>
<tr><td>Ink bottle tipped over mid-session</td><td>Absorb with paper towels, all into clinical; disinfect the surface; the bottle exterior is now contaminated — clean and disinfect it before it returns to the shelf</td></tr>
</tbody>
</table>

<h3>Practical Exercise</h3>
<p>Write your studio''s ink rules as five short lines — pour size, cap count per session type, refill method, the reuse prohibition, and the dropped-cap rule — and pin them above the ink shelf. Have an apprentice read them back in their own words. If any line surprises them, that line is your next training moment, and Module 10 gives you the structure for delivering it.</p>'),

  ('Ink Caps, Leftover Ink, and Pigment Waste: The Clinical Waste Stream',
   'The Ink Waste Decision Tree and Waste-Minimisation', 15, 3,
'<h2>The Decision Tree</h2>
<p>Print this four-question check and keep it at the ink station. It resolves every ink-related item your studio generates:</p>
<ol>
<li><strong>Is it a sharp?</strong> (Needle, blade, broken cap edge that could puncture) — if yes, sharps container.</li>
<li><strong>Did it contain or contact ink that left the bottle?</strong> (Caps, wipes, towels, drips, expired stock) — if yes, clinical waste.</li>
<li><strong>Is it empty packaging with no ink, blood, or fluid contact?</strong> (Drained bottles, clean wrappers, box packaging) — if yes, general waste.</li>
<li><strong>Still unsure?</strong> — clinical stream, and confirm with your waste contractor before the next collection.</li>
</ol>

<div class="callout callout-info">
<h3>Worked Examples</h3>
<p><strong>A cap with a drop of black left in it:</strong> ink left the bottle → clinical. <strong>A cap that was laid out but never filled:</strong> never contacted ink or the client — but if it sat inside the treatment zone during a session, treat it as clinical; only caps kept outside the zone and unused are general. <strong>A wipe used to wipe excess ink mid-session:</strong> ink plus skin contact → clinical. <strong>An unopened expired bottle:</strong> never contaminated, but not usable — bulk clinical disposal via contractor; do not open, empty, or rinse.</p>
</div>

<h3>Minimising Ink Waste Without Compromising Infection Control</h3>
<p>Waste minimisation here is legitimate — but only upstream of the client. Once a session starts, every poured drop is committed. The techniques below reduce waste <strong>before</strong> contamination, never by reusing or storing poured ink afterwards:</p>
<ul>
<li><strong>Pour to demand, not to habit:</strong> start with small caps or half-filled caps; refill mid-session from the bottle with a fresh cap rather than pre-filling a full set</li>
<li><strong>Right-size caps:</strong> use the smallest cap diameter that suits the needle run; large caps for washes only</li>
<li><strong>Match colour quantities to the design:</strong> a fine-line script does not need a full cap of every grey wash — mix volumes to the stencil</li>
<li><strong>Buy sizes sensibly:</strong> 15 ml and 30 ml bottles for low-use colours avoid expired surplus of 100 ml+ stock</li>
<li><strong>Rotate stock:</strong> first-in-first-out on the shelf, expiry dates checked quarterly, and short-dated bottles moved into active rotation</li>
</ul>

<div class="callout callout-warning">
<h3>The Line You Cannot Cross</h3>
<p>No technique may involve returning poured ink to the bottle, storing caps between clients, "topping up" a cap from another client''s session, or decanting to save pigment. Byelaws require ink containers to be disposed of with their unused ink after each treatment. Savings come from pouring less, not from reusing what was poured.</p>
</div>

<h3>Contaminated Surfaces and Spills</h3>
<p>Ink drips on trolleys, bottles, or gloves turn those items clinical too. During a session: wipe drips with a clinical-stream wipe, then glove and wipe disposal. After the session: the trolley surface is cleaned and disinfected as part of standard turnover — but the wipe, gloves, and any ink-soaked materials from that clean-up are clinical waste, never general.</p>

<h3>Practical Drill: The Station Reset</h3>
<p>Time your full between-client reset: gloves off into clinical, machine wrap off into clinical, barrier film into clinical, caps gathered into clinical, wipes into clinical, trolley disinfected, fresh gloves and barrier applied. Run it twice this week with a stopwatch and a colleague checking each item lands in the correct stream. Most studios find one or two items habitually miss the clinical bag — usually caps that roll onto the floor or wipes left on the armrest.</p>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now classify every ink-related item, run the decision tree, minimise poured-ink waste legitimately, and run a compliant station reset. Module 4 covers barrier film, machine wrap, and the contaminated-vs-clean boundary that governs all protective coverings.</p>
</div>'),

  ('Barrier Film, Protective Covers, and Plastic Wrap: Contaminated vs. Clean',
   'The Barrier System and Its Waste Stream', 20, 1,
'<h2>Why Cover Everything</h2>
<p>Barrier film, machine wrap, and protective covers exist for one reason: they take the contamination so the expensive, hard-to-clean equipment underneath does not have to. A tattoo machine cannot be autoclaved between clients; a clip cord cannot be disinfected reliably mid-session. So we wrap them, film them, and then throw the barrier away — correctly.</p>

<h3>The Covering Inventory</h3>
<table>
<thead>
<tr><th>Covering</th><th>Protects</th><th>After One Client</th></tr>
</thead>
<tbody>
<tr><td>Plastic film wrap around the machine body and grip</td><td>Machine housing from ink and blood spatter</td><td>Removed, balled carefully, into clinical waste</td></tr>
<tr><td>Clip cord cover (sleeve)</td><td>Cord from drag-through contamination</td><td>Removed by pulling inside-out, into clinical waste</td></tr>
<tr><td>Barrier film strips on trolley, bottle tops, lamp arm, chair headrest</td><td>Touch points from gloved, inked fingers</td><td>Peeled off, into clinical waste</td></tr>
<tr><td>Chair and couch cover</td><td>Upholstery from blood and ink</td><td>Removed, into clinical waste</td></tr>
<tr><td>Bed roll / couch paper</td><td>Client contact surface</td><td>Into clinical waste if soiled; offensive or general where your contractor agrees it is uncontaminated</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Byelaw Requirement</h3>
<p>Byelaws for tattooing require that tattoo machines and clip cords are covered with plastic which is <strong>renewed between clients</strong> and disposed of appropriately. This is not a preference or a style choice — an officer checking between clients expects to see fresh covering going on, and the old covering going into the clinical stream.</p>
</div>

<h3>Contaminated vs Clean: The Definitive Boundary</h3>
<p>The rule that decides every covering''s destination is contact:</p>
<ul>
<li><strong>Covering used during a session</strong> → clinical waste. It was inside the treatment zone; blood and ink aerosols make "looks clean" unreliable.</li>
<li><strong>Covering removed before the client arrived</strong> → general waste. It never entered service.</li>
<li><strong>Covering from a stockroom roll, unused offcut</strong> → general waste.</li>
<li><strong>Covering that dropped onto a contaminated surface mid-session</strong> → clinical waste. Contact decides, not intention.</li>
</ul>

<h3>Why "It Was Only Touching, Not Soaked" Fails</h3>
<p>Barrier film''s job is to collect contamination invisibly. Gloved fingertips transfer serum and micro-droplets of blood that are invisible but infectious. The moment a barrier has been touched by a gloved hand mid-session, it is presumed contaminated. Studios that make exceptions for "lightly used" barriers create the exact pathway by which used film ends up in general waste during a busy day — and each exception is a Duty of Care failure waiting for a traceable bag.</p>'),

  ('Barrier Film, Protective Covers, and Plastic Wrap: Contaminated vs. Clean',
   'Removal Technique That Does Not Spread Contamination', 15, 2,
'<h2>The Removal Is the Risk</h2>
<p>A used barrier is the most contamination-dense item at the station after the needle. Removing it wrongly transfers blood and ink from the film to your hands, the machine, the trolley, or the floor — turning one contained item into four contaminated ones. Removal technique is a skill, and it should be drilled like one.</p>

<h3>The Machine Wrap Removal Sequence</h3>
<ol>
<li><strong>Finish all client contact first.</strong> Nothing about removal happens while the client is still being worked on.</li>
<li><strong>Gloves on, station cleared of the client''s belongings.</strong> Have the clinical bag open and within reach before you start.</li>
<li><strong>Grip the wrap at the cleanest, uppermost edge</strong> — typically where it meets the machine top — and peel downward and inward, folding contaminated surfaces into themselves</li>
<li><strong>Do not shake, snap, or unfurl the wrap.</strong> Aerosolised dried material becomes inhalable and lands on clean surfaces.</li>
<li><strong>Ball it fully</strong> so no contaminated face is exposed, and drop it into the clinical bag without compressing the bag''s other contents</li>
<li><strong>Repeat for the clip cord cover</strong>: pinch the closed end, pull the sleeve inside-out off the cord, so the contaminated interior ends up sealed inside the removed sleeve</li>
<li><strong>Remove gloves</strong> using the glove-to-glove, skin-to-skin technique, straight into the clinical bag</li>
<li><strong>Hand hygiene</strong> before touching anything clean: fresh barriers, fresh wrap, new client setup</li>
</ol>

<div class="callout callout-danger">
<h3>The Barrier-In-The-Hand Error</h3>
<p>The most common removal injury to hygiene is the two-handed tear: grabbing a stretched strip of barrier film with both gloved hands, which snaps it and flicks residue toward your face and the room. Peel, fold, ball, drop — four movements, no snapping. If a barrier tears mid-removal and contaminates a glove or surface, that glove or wipe joins the clinical stream too; do not be tempted to finish the job bare-handed.</p>
</div>

<h3>Worked Examples</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Response</th><th>Stream</th></tr>
</thead>
<tbody>
<tr><td>Machine wrap from a completed session</td><td>Peel, ball, drop into clinical bag</td><td>Clinical</td></tr>
<tr><td>Clip cord sleeve, pulled inside-out</td><td>Drop into clinical bag</td><td>Clinical</td></tr>
<tr><td>Barrier strip peeled from lamp arm</td><td>Into clinical bag</td><td>Clinical</td></tr>
<tr><td>Fresh wrap torn off the roll, then client arrives early — unused</td><td>Keep for next client if it stayed clean, or discard to general if it touched an unclean surface</td><td>General (if genuinely unused and uncontaminated)</td></tr>
<tr><td>Wrap dropped on the floor during removal</td><td>Re-cover the machine with fresh wrap; the dropped piece goes to clinical, and the floor is cleaned and disinfected</td><td>Clinical</td></tr>
<tr><td>Couch paper, dry and unstained, single client</td><td>Dispose per contractor agreement — clinical where any soiling is possible; otherwise offensive/general</td><td>Contractor-dependent</td></tr>
</tbody>
</table>

<h3>Setting Up for Clean Removal</h3>
<ul>
<li>Clinical bag on a stand or holder beside every station, mouth held open — never a bag lying flat on the floor requiring a bend and a shake to open</li>
<li>Fresh barrier film roll, fresh wrap roll, and fresh cord sleeves stocked at each station so removal and re-covering happen in one motion</li>
<li>A "contaminated side / clean side" habit on the trolley: removed barriers land on the contaminated side until the drop, clean stock sits on the clean side, and the two never share a surface</li>
</ul>'),

  ('Barrier Film, Protective Covers, and Plastic Wrap: Contaminated vs. Clean',
   'Station Setup and the Quick-Reference Guide', 15, 3,
'<h2>Designing the Station So Correct Disposal Is Automatic</h2>
<p>The barrier waste stream goes wrong for layout reasons far more often than knowledge reasons. Every artist in your studio may know the rules; if the clinical bag is three steps away and the general bin is closer, behaviour follows the layout. This lesson fixes the layout.</p>

<h3>The Barrier-Disposal Workstation</h3>
<table>
<thead>
<tr><th>Element</th><th>Standard</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste bag in a holder</td><td>One per station, beside the trolley, mouth open, stable</td><td>Barriers drop in one-handed, mid-removal, without a bend</td></tr>
<tr><td>Sharps container</td><td>Same station, aperture visible</td><td>Needles and any sharp covering fragments go here, never the bag</td></tr>
<tr><td>General waste bin</td><td>Present but physically separated — reception side or under the clean shelf</td><td>Prevents the "closest bin" reflex for used barriers</td></tr>
<tr><td>Fresh covering stock</td><td>Wrap, film, and cord sleeves within the station''s clean zone</td><td>Removal and re-covering become one continuous, clean-handed sequence</td></tr>
<tr><td>Quick-reference card</td><td>Displayed at eye level: barrier = clinical after use</td><td>Reinforces the rule for apprentices and guest artists</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Clean/Contaminated Divide</h3>
<p>Define each station''s zones explicitly: the <strong>clean zone</strong> is where unopened sterile stock and fresh coverings live; the <strong>contaminated zone</strong> is the trolley surface during a session and the clinical bag''s side. Barriers travel in exactly one direction: contaminated zone → clinical bag. Anything that crosses from contaminated back toward clean — a dropped strip, a reused film edge — becomes clinical waste and the surface it touched is disinfected.</p>
</div>

<h3>Quick-Reference Guide: Barrier Film and Covers</h3>
<p>Display this at every station:</p>
<table>
<thead>
<tr><th>Item</th><th>After Use</th></tr>
</thead>
<tbody>
<tr><td>Machine wrap, used</td><td>Clinical bag — peel, ball, drop</td></tr>
<tr><td>Clip cord sleeve, used</td><td>Clinical bag — pull inside-out</td></tr>
<tr><td>Barrier film strips, used</td><td>Clinical bag — peel, fold, drop</td></tr>
<tr><td>Couch cover, used</td><td>Clinical bag</td></tr>
<tr><td>Unused film, wrap, or sleeve</td><td>General bin (if never contaminated)</td></tr>
<tr><td>Any covering that touched the floor</td><td>Clinical bag + disinfect the surface</td></tr>
</tbody>
</table>

<h3>The Daily Barrier Check</h3>
<ol>
<li>Clinical bag present, held open, less than three-quarters full</li>
<li>Sharps container in position, aperture clear, below the fill line</li>
<li>Fresh wrap, film, and cord sleeves stocked in the clean zone</li>
<li>General bin separated from the clinical bag</li>
<li>Quick-reference card visible and legible</li>
</ol>
<p>Any artist can run this check in under a minute at shift start. In shared studios, put initials on the checklist — shared responsibility is no responsibility, and a named check builds the culture Module 10 formalises.</p>

<h3>Practical Exercise</h3>
<p>Photograph your own station today and compare it against the table above. Move anything that fails. Then run one full client turnover while a colleague watches only the barrier items — counting how many land in the clinical bag, whether any touched the floor, and whether removal was peel-fold-ball or the two-handed snap. Correct what the observation reveals, then re-run tomorrow. Two clean observed turnovers in a row means the station layout is working.</p>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>You now run a barrier system that takes contamination off your equipment and puts it straight into the clinical stream, with removal technique that does not spread it. Module 5 extends the same discipline to the highest-volume items of all: gloves, wipes, paper towels, and cotton.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'single-use-equipment-safety-needles-inks-barriers'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

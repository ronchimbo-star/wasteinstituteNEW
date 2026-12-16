/*
# Populate lessons for Single-Use Equipment Safety (Tattoo & Piercing) modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
   the "Single-Use Equipment Safety for Tattoo & Piercing" course, matching the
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
  ('The Single-Use Principle: Why Disposable Equipment is Mandatory and What Happens After Use',
   'Why Single-Use Is the Rule in Tattoo and Piercing', 20, 1,
'<h2>The Non-Negotiable Principle</h2>
<p>In tattoo and piercing practice, the single-use principle is absolute: any item that punctures skin or contacts blood must be sterile, used once, on one client, and then disposed of safely. There is no reuse, no reprocessing, and no "it looks clean" exception. This is enforced through local authority byelaws for skin piercing and tattooing, HSE guidance, and the infection control expectations of every professional body in the industry.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>Byelaws for tattooing require that any needle, razor, or other sharp item used in treatment is disposed of in a sharps container kept out of reach of clients and the general public. Reusable equipment must be cleaned and sterilised between clients — but single-use items must <strong>never</strong> be reprocessed, no matter how carefully they are cleaned.</p>
</div>

<h3>Why the Rule Exists</h3>
<p>A used tattoo needle carries blood capable of transmitting hepatitis B, hepatitis C, and HIV. Hepatitis B can survive outside the body on surfaces and equipment for up to seven days in dried blood. Cleaning an item visibly may make it look safe — it does not make it sterile. Sterility is only achieved through validated steam autoclaving or by purchasing items pre-sterilised and single-use by design.</p>

<h3>Single-Use vs Reusable vs Single-Client-Use</h3>
<table>
<thead>
<tr><th>Category</th><th>Examples</th><th>What the Law Expects</th></tr>
</thead>
<tbody>
<tr><td>Single-use, skin-penetrating</td><td>Needles, cartridges, piercing studs, needles for Jewellery insertion</td><td>Use once, then straight into a sharps container. Never reprocessed.</td></tr>
<tr><td>Single-use, non-penetrating</td><td>Ink caps, gloves, barrier film, machine covers, wipes, paper towels, razors</td><td>Use for one client (or one task), then dispose of via the correct waste stream.</td></tr>
<tr><td>Reusable, non-penetrating</td><td>Grips with removable steel tubes, jewellery, trays, clip cords (with covers)</td><td>Clean, disinfect, and sterilise (autoclave) between clients — items that cannot be cleaned and sterilised must be single-use.</td></tr>
<tr><td>Sterile items, unopened</td><td>Sealed needle packets, unopened ink bottles</td><td>Store per manufacturer instructions; check expiry and packaging integrity before use.</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Reprocessing Trap</h3>
<p>Some studios have historically reused tattoo tips, grips, and steel tubes. That is lawful <strong>only</strong> where the item is designed for reprocessing and your studio can demonstrate: disassembly, manual cleaning, ultrasonic cleaning, disinfection, inspection under magnification, packaging, and validated autoclave sterilisation with records. If any step cannot be evidenced, the item must be single-use. Local authority officers increasingly ask to see autoclave validation logs and cleaning protocols.</p>
</div>

<h3>The Legal Framework at a Glance</h3>
<ul>
<li><strong>Local authority byelaws</strong> — govern premises registration, single-use requirements, sharps disposal at the point of treatment, and the renewal of machine coverings between clients</li>
<li><strong>Environmental Protection Act 1990, Section 34</strong> — your Duty of Care for every waste item produced, from the studio to final disposal</li>
<li><strong>Control of Substances Hazardous to Health Regulations 2002 (COSHH)</strong> — requires risk assessment and control of exposure to bloodborne pathogens</li>
<li><strong>Health and Safety at Work etc. Act 1974</strong> — the overarching duty to protect staff and clients from harm</li>
<li><strong>HTM 07-01</strong> — the UK healthcare waste standard that defines the colour-coded segregation your waste contractor relies on</li>
</ul>

<h3>Practical Exercise</h3>
<p>List every single-use item your studio consumes in one typical tattoo session: needles, cartridges, ink caps, gloves, barrier film, machine wrap, wipes, paper towels, razors, grip covers. Against each item, write the waste stream you believe it belongs in — sharps, clinical, offensive, or general. Keep the list; you will revisit and correct it as you progress through this course, and the final version becomes the core of your studio''s written waste policy.</p>'),

  ('The Single-Use Principle: Why Disposable Equipment is Mandatory and What Happens After Use',
   'The Waste Streams a Tattoo Session Produces', 15, 2,
'<h2>One Session, Four Streams</h2>
<p>A single tattoo session generates a surprising mix of waste. Sorting it correctly requires knowing the four streams and the rule that decides between them: <strong>what the item contacted</strong>.</p>

<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Typical Tattoo Studio Items</th></tr>
</thead>
<tbody>
<tr><td>Sharps waste</td><td>Rigid, puncture-resistant sharps container (orange-lidded unless medicine-contaminated)</td><td>Needles, cartridges, piercing needles, blades, used razors</td></tr>
<tr><td>Clinical / infectious waste</td><td>Clinical waste bag (orange or tiger-striped per your contractor''s scheme)</td><td>Blood- or ink-contaminated gloves, wipes, paper towels, ink caps, used barrier film, machine wrap</td></tr>
<tr><td>Offensive waste</td><td>Tiger-striped bag (where your contractor supports this stream)</td><td>Non-infectious soft waste from treatment areas — items soiled but not contaminated with blood or ink</td></tr>
<tr><td>General waste</td><td>Black bag / municipal bin</td><td>Needle wrappers (uncontaminated), sterile packaging, empty ink bottles, reception rubbish</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Deciding Question</h3>
<p>For every item, ask: <strong>"What has this contacted?"</strong> Blood or bodily fluids → clinical. Ink → clinical. Nothing contaminated, ever → general. Puncture risk → sharps container, regardless of what else it contacted.</p>
</div>

<h3>Why Segregation Matters Financially</h3>
<p>Clinical waste is incinerated or alternatively treated — it costs several times more per bag than general waste. Offensive waste sits in between. When uncontaminated packaging is thrown into clinical bags, the studio pays clinical-waste prices for general waste and increases unnecessary incineration. When contaminated items go into general waste, the opposite problem occurs: the local authority''s waste contractor, treatment staff, and refuse collectors are exposed to infection risk — and traceable bags have led to enforcement action against studios under the Duty of Care.</p>

<h3>Contaminated vs Non-Contaminated: The Full Distinction</h3>
<ul>
<li><strong>A glove worn during tattooing</strong> — clinical waste. It has contacted skin, blood traces, or ink.</li>
<li><strong>A glove worn to answer the phone</strong> — general waste. No contamination occurred.</li>
<li><strong>A barrier film covering the machine during a session</strong> — clinical waste. It has been in the treatment zone.</li>
<li><strong>A barrier film removed before the client arrived</strong> — general waste. Never used, never contaminated.</li>
<li><strong>An ink cap with leftover pigment</strong> — clinical waste. Ink cannot be returned to the bottle and must never be stored for reuse.</li>
<li><strong>An empty ink bottle, not contaminated</strong> — general waste once fully emptied and free of blood or ink contact.</li>
</ul>

<div class="callout callout-warning">
<h3>The dropped-wrapper rule</h3>
<p>Contamination is decided by contact, not intention. A sterile wrapper that falls onto a bloodied or inked surface <strong>has become contaminated</strong> and must go in the clinical bag. Wrapping it up and putting it in general waste anyway is one of the most common silent failures found during studio waste audits.</p>
</div>

<h3>Daily Volume Reality</h3>
<p>Track one full day of studio waste on a clipboard by the bins: tally each item as it is disposed of and note the stream. Studios that do this exercise are consistently surprised — most discover 20–40% of what they pay clinical-waste prices for is actually general waste, and that the true sharps count is higher than their container change frequency assumes. This data also right-sizes your collections, which reduces cost.</p>'),

  ('The Single-Use Principle: Why Disposable Equipment is Mandatory and What Happens After Use',
   'Mapping Your Studio''s Items: The Foundation Exercise', 15, 3,
'<h2>From Principle to Policy</h2>
<p>This lesson converts what you have learned into the master document your studio will actually use: an item-by-item waste map. Every compliant studio policy starts with this table, and every staff training session in Module 10 will be built from it.</p>

<h3>Build Your Waste Map</h3>
<p>Create a table with five columns and fill one row per item your studio uses. An example for a mid-size studio:</p>
<table>
<thead>
<tr><th>Item</th><th>Contacted?</th><th>Stream</th><th>Container Location</th><th>Who Checks</th></tr>
</thead>
<tbody>
<tr><td>Tattoo needle cartridge</td><td>Blood, skin, ink</td><td>Sharps (orange-lidded)</td><td>Bin beside each tattoo station</td><td>Sr. artist, end of each session</td></tr>
<tr><td>Ink cap with leftover pigment</td><td>Ink, possibly blood</td><td>Clinical</td><td>Clinical bag at each station</td><td>Sr. artist, end of each session</td></tr>
<tr><td>Glove worn during tattooing</td><td>Blood, ink</td><td>Clinical</td><td>Clinical bag at each station</td><td>Sr. artist, end of each session</td></tr>
<tr><td>Glove worn at reception</td><td>Nothing</td><td>General</td><td>General bin reception</td><td>Receptionist, daily</td></tr>
<tr><td>Used barrier film</td><td>Blood/ink traces</td><td>Clinical</td><td>Clinical bag at each station</td><td>Sr. artist, end of each session</td></tr>
<tr><td>Unused barrier film offcut</td><td>Nothing</td><td>General</td><td>General bin station</td><td>Any artist</td></tr>
<tr><td>Machine wrap</td><td>Blood/ink traces</td><td>Clinical</td><td>Clinical bag at each station</td><td>Sr. artist, end of each session</td></tr>
<tr><td>Needle wrapper (clean)</td><td>Nothing</td><td>General</td><td>General bin station</td><td>Any artist</td></tr>
<tr><td>Empty ink bottle</td><td>Ink residue only, bottle emptied</td><td>General (verify with contractor)</td><td>General bin stockroom</td><td>Studio manager, weekly</td></tr>
<tr><td>Piercing needle</td><td>Blood</td><td>Sharps (orange-lidded)</td><td>Bin in piercing room</td><td>Piercer, end of each session</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why the Map Works</h3>
<p>A written waste map does three jobs at once: it trains new staff, it answers the local authority officer''s question "how do you decide which bin?", and it forms the evidence base for the waste policy that duty-of-care documentation requires. Update it whenever you introduce a new treatment, product, or container.</p>
</div>

<h3>Drill: The Five-Item Sort</h3>
<p>Run this drill with yourself or a colleague. Pick five items at random from your waste map, physically hold each, and state aloud: what it contacted, which stream it belongs in, and where the nearest correct container is. Any hesitation over two or more items means the map — or the station layout — needs work. The goal is zero-hesitation disposal: the correct choice must be as automatic as the needle drop itself.</p>

<h3>Common First-Week Failures</h3>
<ul>
<li>Marking wrappers "general" without checking whether they touched the contaminated trolley surface</li>
<li>Treating ink caps as plastic recyclables — they are clinical waste once used</li>
<li>Forgetting razors used for shaving the treatment area are sharps, and must go in the sharps container</li>
<li>Leaving the general bin at the same station without clear separation from the clinical bag</li>
</ul>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You now understand why single-use is mandatory, the four waste streams, the deciding question for every item, and you hold a draft waste map. Module 2 tackles the stream where mistakes carry the highest human cost: needles, cartridges, and sharps.</p>
</div>'),

  ('Needles, Cartridges, and Sharps: The Highest-Risk Waste Stream',
   'Your Sharps Stream: What Goes In and Why', 20, 1,
'<h2>Defining the Stream</h2>
<p>A sharp is any item capable of puncturing or lacerating skin. In tattoo and piercing practice this is broader than many studios assume. Every one of these items must go into a rigid sharps container — never a bag, never general waste, never the clinical bin:</p>
<ul>
<li><strong>Tattoo needles and cartridges</strong> — the highest-volume sharp in any studio</li>
<li><strong>Piercing needles</strong>, including hollow needles for initial piercings</li>
<li><strong>Blades</strong> used for dermaplaning or skin prep where offered</li>
<li><strong>Used razors</strong> from shaving treatment areas</li>
<li><strong>Broken ampoules or glass</strong> contaminated with blood or ink</li>
<li><strong>Stylets and insertion taper pins</strong> used in piercing</li>
</ul>

<div class="callout callout-danger">
<h3>Why This Stream Gets the Strictest Rules</h3>
<p>A needlestick from a used tattoo needle can transmit hepatitis B, hepatitis C, or HIV. Hepatitis B vaccination of staff does not remove the risk — vaccines fail in a small percentage of people, and hepatitis C and HIV have no reliable post-exposure vaccine. The container system exists to guarantee that no other person — client, colleague, cleaner, or waste worker — ever contacts the business end of a used sharp.</p>
</div>

<h3>Which Colour Container?</h3>
<p>UK guidance for tattooing places most studio sharps in the <strong>orange-lidded</strong> container: sharps contaminated with blood, but not with medicines. Yellow-lidded containers are for sharps contaminated with medicines or pharmaceuticals. Purple-lidded containers apply only to cytotoxic medicines — rarely relevant in tattoo studios, but relevant where any cytotoxic product is handled.</p>
<table>
<thead>
<tr><th>Container</th><th>Sharps Type</th><th>Relevant to Tattoo Studios?</th></tr>
</thead>
<tbody>
<tr><td>Orange-lidded</td><td>Blood-contaminated sharps, no medicine contact</td><td>Yes — the standard for tattoo needles, cartridges, piercing needles, razors</td></tr>
<tr><td>Yellow-lidded</td><td>Sharps contaminated with medicines</td><td>Only where aftercare injections or pharmaceutical products are used — e.g. some clinics offering piercing with local anaesthetic</td></tr>
<tr><td>Purple-lidded</td><td>Cytotoxic-contaminated sharps</td><td>Rarely — only where cytotoxic medicines are handled</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Confirm With Your Contractor</h3>
<p>Waste contractors differ on how they classify mixed studio waste. Before your first collection, confirm in writing which colour container your studio''s sharps belong in and what documentation they issue. If you offer both tattooing and any pharmaceutical-adjacent service, you may need both orange and yellow containers — and staff must know which is which.</p>
</div>

<h3>Container Standards</h3>
<p>Sharps containers used in UK studios should conform to a recognised standard — historically BS 7320:1990, now covered by BS EN ISO 23907 — and must be: rigid and puncture-resistant; leak-proof on the sides and base; fitted with a lid that can be temporarily closed between uses and permanently locked when full; stable when placed on a flat surface or mounted on a bracket; and clearly labelled with the hazard marking and space for the studio''s details and the assembly date.</p>

<h3>The Needlestick Reality</h3>
<p>Most studio needlesticks do not happen during treatment. They happen during disposal: a needle protruding from an overfilled bin, a cartridge caught in the aperture, a container knocked over. The engineering controls in the rest of this module — fill limits, aperture discipline, positioning — exist because human behaviour alone has never been a sufficient barrier.</p>'),

  ('Needles, Cartridges, and Sharps: The Highest-Risk Waste Stream',
   'Positioning, Fill Limits, and the Disposal Drill', 15, 2,
'<h2>Positioning: The Arm''s-Reach Rule</h2>
<p>The sharps container must be within arm''s reach of where the needle leaves the client''s skin. Not across the room. Not in a shared corner. Not "usually nearby". The distance between needle-out-of-skin and needle-in-bin is the exposure window for every drop, bump, and fumble.</p>

<h3>Workstation Placement Standards</h3>
<ul>
<li><strong>One container per active station</strong> — sharing containers between stations creates the cross-room carry, the single highest-risk behaviour in studio sharps management</li>
<li><strong>Stable base or wall bracket</strong> — the container must not tip if knocked. Floor placement is prohibited: it invites kicks, and bending to a floor bin causes fumbles</li>
<li><strong>Safe height</strong> — roughly waist height when mounted; the aperture should be visible without stooping or stretching</li>
<li><strong>Temporary closure engaged</strong> between every use — this prevents deposited sharps from bouncing out and stops fingers entering the aperture</li>
<li><strong>Aperture visible</strong> — never position containers where lids, shelves, or lighting obscure the opening</li>
</ul>

<div class="callout callout-danger">
<h3>The Two Prohibited Behaviours</h3>
<p><strong>Never carry a used sharp across the room.</strong> If the container is not within arm''s reach, the treatment setup is wrong — fix the setup, not the walk. <strong>Never recap, bend, or break a needle.</strong> Recapping is the classic cause of self-injury; bending and breaking generate aerosolised fragments and uncontrolled sharps. Used needles travel exactly one way: directly from skin into the container.</p>
</div>

<h3>Fill-Line Management</h3>
<p>Overfilled containers are the leading cause of disposal-phase needlesticks. The "quarter-full" guidance from some local authorities is deliberately conservative: a container at one-quarter full poses far less aperture risk than one at three-quarters. At minimum, change containers when contents reach the manufacturer''s fill line — typically around three-quarters — and never force items in.</p>
<table>
<thead>
<tr><th>Fill Level</th><th>Status</th><th>Action</th></tr>
</thead>
<tbody>
<tr><td>Below 1/4</td><td>Ideal operating zone</td><td>Continue; temporary closure between uses</td></tr>
<tr><td>1/4 – 3/4</td><td>Acceptable but monitor</td><td>Check daily; order replacement if none in stock</td></tr>
<tr><td>At fill line</td><td>Change now</td><td>Permanently lock the lid, label, move to storage</td></tr>
<tr><td>Above fill line</td><td>Hazard</td><td>Stop using; do not press contents down; seal externally if needed and arrange collection</td></tr>
</tbody>
</table>

<h3>Worked Example: The Busy Saturday</h3>
<p>A three-artist studio runs back-to-back sessions. Artist A''s container hits the fill line at 2pm; the only spare container is in the stockroom; Artist A decides to "squeeze a few more in". At 5pm, Artist B deposits a cartridge, misses the aperture because contents sit above the opening, and receives a needlestick from a needle deposited three hours earlier.</p>
<p>The failure chain: no spare container staged at the station, no fill-level check at shift start, and a decision to overfill. Prevention: stock one spare container per station at all times, check fill levels at opening and close of each shift, and treat the fill line as a hard stop — "change it now" is not a suggestion.</p>

<h3>The Disposal Drill</h3>
<ol>
<li>Complete the tattoo. Needle leaves skin.</li>
<li>Hand stays on the needle. Eyes go to the aperture.</li>
<li>Engage temporary closure if the bin was left open.</li>
<li>Open aperture, deposit needle, withdraw hand.</li>
<li>Close the aperture. Move on to cleaning.</li>
</ol>
<p>Practise this sequence with an unused needle and an empty container until it is a single fluid motion. Every artist in the studio should demonstrate the drill before their first unsupervised session.</p>'),

  ('Needles, Cartridges, and Sharps: The Highest-Risk Waste Stream',
   'The Sharps Container Audit Checklist', 15, 3,
'<h2>Auditing Your Sharps System</h2>
<p>A sharps system fails quietly: a container drifts across the room, a spare is used but not reordered, a label goes blank. The monthly audit catches these drifts before an inspector, an injury, or a contaminated collection does. Use the checklist below — it takes ten minutes per studio.</p>

<h3>Monthly Sharps Container Audit</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th><th>Pass / Fail</th></tr>
</thead>
<tbody>
<tr><td>Container at every active station</td><td>One per station, within arm''s reach of the needle drop point</td><td></td></tr>
<tr><td>Correct colour</td><td>Orange unless medicine contamination applies; confirmed in writing by contractor</td><td></td></tr>
<tr><td>Standard compliance</td><td>Rigid, puncture-resistant, leak-proof, lidded (BS EN ISO 23907 / BS 7320 lineage)</td><td></td></tr>
<tr><td>Positioning</td><td>Stable or bracket-mounted, waist height, aperture visible, off the floor</td><td></td></tr>
<tr><td>Temporary closure</td><td>Engaged on every container not in active use</td><td></td></tr>
<tr><td>Fill levels</td><td>No container above the fill line; spares stocked at each station</td><td></td></tr>
<tr><td>Labels</td><td>Studio name and date completed at assembly; hazard marking legible</td><td></td></tr>
<tr><td>No prohibitions</td><td>No needles on trolleys, in bags, on trays, or in any other bin anywhere</td><td></td></tr>
<tr><td>Storage of sealed units</td><td>Above floor level, secure, out of client and visitor reach</td><td></td></tr>
<tr><td>Staff behaviour</td><td>No recapping, no cross-room carry, observed during a live session</td><td></td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>What Audits Reveal</h3>
<p>The most common audit failures in tattoo studios, in order of frequency: containers drifted away from stations (positioning), temporary closures left open (discipline), missing assembly dates on labels (documentation), and one shared container serving two stations (layout). All four are fixable the same day you find them — record the finding, the fix, and the fix date on the audit sheet.</p>
</div>

<h3>Incident Readiness</h3>
<p>Even a perfect container system should be paired with a rehearsed needlestick response. Confirm today that your studio has: current hepatitis B vaccination records for every artist; a written needlestick protocol posted where staff can see it; an accident book; and clear instructions for immediate first aid and urgent medical advice. Module 9 revisits incident management in depth — but the container audit you complete now is what prevents most incidents from happening at all.</p>

<h3>Practical Exercise</h3>
<p>Complete the audit checklist above for your real studio this week. Score each row honestly, photograph any failure before fixing it, and file the completed sheet in your waste policy folder. Repeat monthly. Over three audits you will have trend data showing whether your system is stable or drifting — exactly the evidence a local authority officer wants to see that your studio manages sharps deliberately, not accidentally.</p>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now define the sharps stream, choose the correct container colour, position containers at the point of use, manage fill lines, and audit the whole system monthly. Module 3 moves to the most tattoo-specific stream of all: ink caps, leftover pigment, and ink waste.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'single-use-equipment-safety-needles-inks-barriers'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

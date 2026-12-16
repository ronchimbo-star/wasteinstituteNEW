/*
# Populate lessons for HTM 07-01 Certificate course modules 9 and 11

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 9 and 11 of the
   "Certificate in Healthcare Waste Management" course. Module 10 is a preserved
   module with existing authored lessons and is intentionally not touched here.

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
  ('Anatomical Waste: Red Containers and Recognisable Human Tissue',
   'Anatomical Waste: Definition, Containers, and Handling', 20, 1,
'<h2>The Stream With the Strictest Rules</h2>
<p>Anatomical waste — recognisable human tissue — sits at the most sensitive end of healthcare waste management. It is recognisable to any observer as human, it is emotionally and culturally charged, and its disposal is incineration only, in dedicated red-lidded UN approved containers. Errors in this stream are never merely administrative: they distress families, staff, and — if they reach the public domain — the reputation of your organisation.</p>

<div class="callout callout-info">
<h3>The Definition</h3>
<p>Anatomical waste means recognisable human tissue: organs, limbs and body parts, and blood bags/preserves. Red containers are used exclusively for anatomical waste. Waste from theatres, mortuaries, and diagnostic procedures must be assessed against this definition at the point of production.</p>
</div>

<h3>What Is — and Is Not — Anatomical</h3>
<table>
<thead>
<tr><th>Anatomical (Red Container)</th><th>Not Anatomical — Assess Separately</th></tr>
</thead>
<tbody>
<tr><td>Organs and tissue removed in surgery</td><td>Non-recognisable tissue — classification depends on infectious status; follow WM3/HTM 07-01 assessment</td></tr>
<tr><td>Limbs, body parts, placental tissue per local policy</td><td>Body fluids not requiring anatomical routing</td></tr>
<tr><td>Blood bags and blood preserves</td><td>General soft waste from the same procedure</td></tr>
<tr><td>Foetal and other sensitive tissue per policy</td><td>Packaging, instruments for reprocessing</td></tr>
</tbody>
</table>
<p>The line that matters most is <strong>recognisability</strong>. Procedures that macerate or render tissue unrecognisable change the classification — but that decision belongs to your organisation''s policy, made with your waste contractor and, where relevant, mortuary and histopathology governance. It is never a staff-member''s improvisation.</p>

<h3>Container Requirements</h3>
<ul>
<li><strong>Red-lidded, UN approved, rigid and leak-proof</strong> containers only</li>
<li>Labelled with point of origin and the dates of assembly and disposal</li>
<li>Filled to the manufacturer''s fill line — never beyond</li>
<li>Stored securely and separately from other streams pending collection</li>
<li>Incinerated at a suitably permitted facility — no alternative treatment exists for this stream</li>
</ul>

<h3>Handling and Dignity</h3>
<p>Anatomical waste handling has a dignity dimension that other streams do not. Staff should:</p>
<ul>
<li>Use dedicated containers that are never left visible in public or patient areas</li>
<li>Close and label containers immediately after use, not at end of list</li>
<li>Follow sensitive-case policies (e.g. perinatal loss) where families are given choices about what happens to tissue — those choices are recorded in care documentation and must be honoured in the waste process</li>
</ul>

<div class="callout callout-warning">
<h3>The Two Failures Inspectors Look For</h3>
<p><strong>Anatomical material in an infectious bag</strong> — an under-treatment failure and a dignity failure. <strong>Non-anatomical waste filling red containers</strong> — which drives up cost dramatically, because red-container incineration is priced at the top of the market. Both are prevented the same way: a clear local definition, trained staff, and the red container present only where genuinely needed.</p>
</div>

<h3>Documentation</h3>
<p>Anatomical waste appears on consignment notes with its own description and EWC coding. Because quantities are small and costs are high, this stream is one of the first an auditor reconciles: containers issued, filled, collected, and documented should align. Keep the audit trail simple and current.</p>'),

  ('Anatomical Waste: Red Containers and Recognisable Human Tissue',
   'Infectious vs Non-Infectious Anatomical Waste and Routing Rules', 15, 2,
'<h2>The Sub-Division That Matters</h2>
<p>Anatomical waste can be infectious or non-infectious, and the distinction affects transport, documentation, and packaging — though not the endpoint: all anatomical waste is incinerated. Understanding the sub-division prevents both over-treatment costs and under-treatment failures.</p>

<h3>The Decision Chain</h3>
<ol>
<li><strong>Is it recognisable human tissue?</strong> Yes → red container, incineration only. No → assess under other streams.</li>
<li><strong>If anatomical: is it infectious?</strong> (Source patient infection status, or laboratory contamination.) Infectious anatomical waste carries additional hazardous-waste handling and documentation obligations.</li>
<li><strong>Is it a large item?</strong> Larger items may have specific packaging and transport requirements — agree these with your contractor in advance, not on the day.</li>
</ol>

<h3>Worked Examples</h3>
<h4>A limb amputated in theatre from a patient with no infection</h4>
<p>Anatomical, non-infectious: <strong>red container</strong>, incineration; documentation per your consignment process for the stream.</p>

<h4>Tissue from a patient with a known pyogenic infection</h4>
<p>Anatomical and infectious: <strong>red container with hazardous-waste handling</strong> — consignment note reflects the hazardous classification; storage and transport follow the stricter regime.</p>

<h4>Histopathology specimens returned from the lab after reporting</h4>
<p>Specimen disposal follows your pathology governance — typically retained for a defined period, then disposed of as anatomical waste in red containers, or processed (e.g. macerated) where policy permits. Check your local retention schedule before disposing.</p>

<h4>Placenta from a routine delivery</h4>
<p>Follow your maternity policy: many organisations route placentas to anatomical waste; some offer parental options. The policy decides — staff do not improvise at the bin.</p>

<h4>Blood bags from transfusion returns</h4>
<p>Blood bags and preserves are anatomical: <strong>red containers</strong>, per the HTM 07-01 definition.</p>

<h4>Surgical soft waste from the same procedure (swabs, drapes) with no recognisable tissue</h4>
<p>Not anatomical: assess as infectious waste — orange or yellow by composition (medicine/chemical contact forces yellow).</p>

<div class="callout callout-warning">
<h3>The Maceration Boundary</h3>
<p>Where your setting macerates non-recognisable tissue (e.g. some mortuary and histopathology processes), the output changes stream. The maceration decision, the equipment, and the disposal route for output are organisational policy items agreed with your contractor — never an individual staff choice.</p>
</div>

<h3>Storage and Transport Notes</h3>
<ul>
<li>Red containers await collection in <strong>secure, access-controlled storage</strong> — the sensitivity of the stream demands stricter access than general clinical waste</li>
<li>Containers travel upright and secured; secondary containment applies as for other rigid containers</li>
<li>Small-volume producers (clinics, some dental and community settings) should agree collection frequency with their contractor so red containers are never stored longer than necessary — dignity and odour control both improve with shorter holding times</li>
</ul>'),

  ('Anatomical Waste: Red Containers and Recognisable Human Tissue',
   'The Anatomical Waste Protocol Template', 15, 3,
'<h2>Your One-Page Protocol</h2>
<p>Use this structure to write (or verify) your anatomical waste protocol. A short, current, signed protocol beats a long, forgotten one.</p>

<h3>Protocol Sections</h3>
<ol>
<li><strong>Definition:</strong> what your organisation treats as anatomical (recognisable tissue, blood bags/preserves, plus policy items such as placentas and specimen returns)</li>
<li><strong>Container:</strong> red-lidded UN approved rigid containers; sizes stocked; locations by area</li>
<li><strong>Handling:</strong> who fills, closes, labels (origin + assembly/disposal dates), and to what fill line</li>
<li><strong>Storage:</strong> which secure area, maximum holding time, access control</li>
<li><strong>Sensitive cases:</strong> perinatal, bereavement, and religious/cultural considerations — and where family choices are documented</li>
<li><strong>Documentation:</strong> consignment note descriptions; retention (three years for hazardous consignment notes); reconciliation of containers to paperwork</li>
<li><strong>Spill or damage:</strong> secondary containment, cleaning, incident report</li>
<li><strong>Review:</strong> named owner, review date, and the audit that feeds it</li>
</ol>

<h3>Monthly Anatomical Stream Audit</h3>
<table>
<thead>
<tr><th>Check</th><th>Standard</th></tr>
</thead>
<tbody>
<tr><td>Containers present only where needed</td><td>No unused red containers lingering in low-relevance areas</td></tr>
<tr><td>Correct fill discipline</td><td>All containers at or below fill line, closed and labelled</td></tr>
<tr><td>No cross-stream contamination</td><td>No anatomical items in bags; no bag waste in red containers</td></tr>
<tr><td>Storage security</td><td>Locked area, access limited, holding times within policy</td></tr>
<tr><td>Documentation aligned</td><td>Consignment notes match containers issued and collected</td></tr>
<tr><td>Staff currency</td><td>Handling staff trained within 12 months; sensitive-case policy known to relevant teams</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Drill: The Theatre Walkthrough</h3>
<p>With a theatre or procedure team, trace one procedure end-to-end and name every waste decision: tissue to red container, sharps to sharps container, soft infectious waste to orange/yellow by composition, packaging to general. Time-bound it — the walkthrough should take fifteen minutes and ends with the team able to state the anatomical boundary without prompting.</p>
</div>

<h3>Common Findings and Fixes</h3>
<ul>
<li><strong>Red container used as a general clinical bin</strong> → relocate the container to the point where tissue is actually handled; retrain the room</li>
<li><strong>Specimens disposed before retention period</strong> → link pathology retention schedule to the waste process; add a date check to the protocol</li>
<li><strong>Holding time drifting</strong> → adjust collection frequency with your contractor; storage overflow is a scheduling problem, not a staff problem</li>
</ul>

<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You can now define anatomical waste, operate the red container stream correctly, and document it to audit standard. Module 11 turns from streams to operations — minimisation, segregation, and storage at the point of care.</p>
</div>'),

  ('Waste Minimisation, Segregation, and Storage: Practical Implementation',
   'Minimisation First: The Cheapest Waste Is Waste Never Made', 20, 1,
'<h2>The Hierarchy Starts at the Top</h2>
<p>Correct classification and colour coding matter — but they manage waste that already exists. HTM 07-01 places the waste hierarchy (reduce, reuse, recycle, recover, dispose) at the centre of sustainable healthcare waste management, which means the first operational lever is <strong>generating less waste</strong>. Every kilogram avoided saves purchase cost, disposal cost, storage space, and carbon simultaneously.</p>

<div class="callout callout-info">
<h3>Why Minimisation Leads</h3>
<p>Segregation moves waste between streams with different costs and carbon. Minimisation removes it from every calculation. In the NHS Clinical Waste Strategy, eliminating unnecessary waste is the first move — before reuse, before recycling, before any treatment decision.</p>
</div>

<h3>Practical Minimisation Levers</h3>
<table>
<thead>
<tr><th>Lever</th><th>Example Actions</th><th>Where It Applies</th></tr>
</thead>
<tbody>
<tr><td>Procurement</td><td>Right-size orders; avoid duplicated ward stock; specify minimal packaging</td><td>Pharmacy, supplies, equipment</td></tr>
<tr><td>Clinical practice</td><td>Single-use only where clinically required; appropriate dressing sizes; shorten IV sets to need</td><td>Wards, clinics, theatres</td></tr>
<tr><td>Stock rotation</td><td>FEFO (first-expiry-first-out); capture items before expiry</td><td>All storage areas</td></tr>
<tr><td>Container right-sizing</td><td>Bin sizes matched to actual volumes — no half-empty collections</td><td>Every waste station</td></tr>
<tr><td>Collection scheduling</td><td>Frequency matched to fill rates, not habit</td><td>Storage and contracts</td></tr>
</tbody>
</table>

<h3>Segregation at the Point of Care</h3>
<p>The operational rules are simple and absolute:</p>
<ul>
<li><strong>Dispose immediately, at the point of use,</strong> into the correct colour-coded UN 3291 approved bag or container</li>
<li>Bags no more than <strong>three-quarters full</strong> and within approved weight limits</li>
<li>Close bags with a ratchet tag or tape using the <strong>swan-neck</strong> technique</li>
<li>Never decant waste between containers; never top up one stream with another</li>
<li>Sharps containers on temporary lock between uses</li>
</ul>

<h3>Storage: The Rules Inspectors Check First</h3>
<ul>
<li>All waste awaits uplift in a <strong>designated, safe, lockable area</strong></li>
<li>The area is away from patient and public access, cleanable, and protected from weather where relevant</li>
<li><strong>Uplift schedules are acceptable to the care area</strong> — there should be <strong>no build-up</strong> of waste receptacles</li>
<li>Storage is organised by stream, so a mixed or mislabelled bag is visible at a glance</li>
</ul>

<div class="callout callout-warning">
<h3>The Build-Up Signal</h3>
<p>Waste accumulating beyond the storage area is a system failure, not a staffing one. It means the collection schedule no longer matches the volume — fix the contract, not just the corridor.</p>
</div>

<h3>The Volume Story Your Data Tells</h3>
<p>Minimisation is measurable. Track kilograms per stream per month from invoices; a falling total alongside stable clinical activity is evidence of success. Organisations that present this trend to management find that further minimisation requests — new bins, better containers, schedule changes — are approved faster, because the programme has credibility.</p>'),

  ('Waste Minimisation, Segregation, and Storage: Practical Implementation',
   'Waste Station Setup and Daily Discipline', 15, 2,
'<h2>The Station Is the System</h2>
<p>Segregation succeeds or fails at the waste station. A staff member making a disposal decision needs the right container, visible guidance, and a station that is clean, stocked, and safe. This lesson turns that into a buildable standard.</p>

<h3>The Standard Station</h3>
<table>
<thead>
<tr><th>Component</th><th>Standard</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste bag(s)</td><td>Correct colour(s) for streams used in that room, in a foot-operated pedal bin with liner, kept upright and secure</td></tr>
<tr><td>Offensive waste (tiger) bag</td><td>Present wherever offensive waste is generated — the most commonly missing container</td></tr>
<tr><td>Sharps container</td><td>Correct lid colour(s), within arm''s reach of the point of use, stable, never on the floor</td></tr>
<tr><td>General waste bin</td><td>Accessible but visually distinct from clinical bins to prevent cross-use</td></tr>
<tr><td>Quick-reference chart</td><td>Current, legible, item-led, at eye height</td></tr>
</tbody>
</table>

<h3>Positioning Rules</h3>
<ol>
<li>Containers sit <strong>where the waste is created</strong>, not where there happens to be floor space</li>
<li>Pedal-operated bins for clinical waste — no hand-contact lids</li>
<li>Sharps containers at working height, on brackets or stable stands, aperture unobstructed</li>
<li>Colour contrast between adjacent bins; faded containers replaced, not relabelled</li>
<li>Nothing stored on top of or beside bins that obstructs use or cleaning</li>
</ol>

<h3>Shared-Workspace Realities</h3>
<p>Where several staff use one room, ambiguity is the enemy. Assign the operational tasks explicitly:</p>
<ul>
<li><strong>Who</strong> checks the sharps container fill level, and when (start of each list/session is a common answer)</li>
<li><strong>Who</strong> changes bags and when they are changed (three-quarters rule, end of session, or visibly full — whichever comes first)</li>
<li><strong>Who</strong> restocks liners, bags, and replacement containers, and where spares live</li>
<li><strong>Who</strong> removes closed waste to storage, and by what time</li>
</ul>
<p>Write the answers on the station checklist. Unassigned tasks are unperformed tasks.</p>

<div class="callout callout-info">
<h3>The Start-of-Session Check</h3>
<p>Sixty seconds before the first patient: bags below three-quarters? Sharps below fill line, temporary closure engaged? Chart visible? Liners stocked? If any answer is no, fixing it now takes seconds; fixing it mid-session interrupts care.</p>
</div>

<h3>Bag Discipline in Practice</h3>
<ul>
<li>Swan-neck closure: twist, fold, secure with ratchet tag or tape — never knot through contents</li>
<li>Origin labelling applied as the bag leaves the room, not "later"</li>
<li>Transported to storage the same day; bags never left in corridors or lifts</li>
<li>Any bag found unlabelled or overflowing is a finding against the station, not the individual — the fix is the checklist and the rota</li>
</ul>

<h3>Right-Sizing Exercise</h3>
<p>Walk your area with last month''s invoices. Which containers are consistently under-filled at collection? Right-size them down: smaller bins, longer intervals. Which are overflowing? Right-size up or increase frequency. The exercise typically pays for itself in one quarter and materially reduces both over-treatment and build-up risks.</p>'),

  ('Waste Minimisation, Segregation, and Storage: Practical Implementation',
   'The Daily Storage Compliance Checklist', 15, 3,
'<h2>Checklists That Survive Busy Days</h2>
<p>This lesson packages the module into three checklists: a daily station check, a daily storage check, and a weekly area review. Laminate them; review them in audit; revise them when the setting changes.</p>

<h3>Daily Station Check (60 seconds, per station)</h3>
<ol>
<li>All streams generated in this room have a container present</li>
<li>Bags below three-quarters full, correct colours, seated correctly in pedal bins</li>
<li>Sharps containers below fill line, temporary closures engaged, not on the floor</li>
<li>Quick-reference chart visible and current</li>
<li>Spares (liners, bags, containers) stocked</li>
<li>No waste on floor, trolleys, or window sills</li>
</ol>

<h3>Daily Storage Check (2 minutes, per storage area)</h3>
<ol>
<li>Area locked or access-controlled as designed</li>
<li>Waste segregated by stream within storage; no loose bags on the floor</li>
<li>No bag exceeding weight or fill limits; all closed with swan-neck seals</li>
<li>Origin labels present and legible on every bag and container</li>
<li>No build-up beyond the collection schedule''s capacity</li>
<li>Area clean; spill kit stocked and in date where provided</li>
<li>Sharps containers awaiting collection sealed, in secondary containment, not in bags</li>
</ol>

<h3>Weekly Area Review (10 minutes, by the waste lead)</h3>
<table>
<thead>
<tr><th>Review Point</th><th>Look For</th></tr>
</thead>
<tbody>
<tr><td>Volume vs schedule</td><td>Collections matching fill rates; no chronic overflow or half-empty uplifts</td></tr>
<tr><td>Stream ratios</td><td>Anything drifting — e.g. yellow volume rising without a clinical reason</td></tr>
<tr><td>Station wear</td><td>Faded bins, torn charts, broken brackets, missing lids</td></tr>
<tr><td>Findings log</th><td>Repeat issues from daily checks — these become training points</td></tr>
<tr><td>Minimisation opportunities</td><td>Under-filled collections, over-ordered stock, packaging that could be reduced</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Checklist Failure Mode</h3>
<p>A checklist that is ticked without being walked becomes evidence against you: it asserts a standard that reality contradicts. Keep checks short enough to be done honestly — sixty honest seconds beats ten dishonest ones, every time.</p>
</div>

<h3>Drill: The Five-Station Sweep</h3>
<p>Time yourself performing the daily station check at five different stations. Any station that takes more than ninety seconds or requires moving things around to check is badly set out — that is a design finding. Good stations check themselves at a glance.</p>

<h3>Feeding the Audit</h3>
<p>File the completed daily checks weekly, and summarise the weekly reviews monthly. Your internal audit (Module 13) then has evidence: dates, findings, corrective actions. Inspectors and pre-acceptance auditors respond to the pattern — a short file showing consistent checking outperforms an impressive policy with no evidence behind it.</p>

<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>You can now build compliant waste stations, assign operational ownership in shared spaces, and run the daily and weekly checks that keep segregation real. Module 12 covers the containers and labels themselves — UN 3291 and beyond.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
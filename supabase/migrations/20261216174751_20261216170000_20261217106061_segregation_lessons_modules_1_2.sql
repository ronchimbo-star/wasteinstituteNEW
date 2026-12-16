/*
# Populate lessons for Practical Waste Segregation course, modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
   the "Practical Waste Segregation and Staff Training" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger). The final lesson of each module ends with a
   short 'Module N Complete' callout-info.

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
  ('The Business Case for Waste Segregation: Cost, Carbon, and Compliance',
   'The Three Drivers: Cost, Carbon, and Compliance', 20, 1,
'<h2>Why Segregation Is Not Just a Box-Ticking Exercise</h2>
<p>Waste segregation is often framed as a compliance burden — something you do because the inspector expects it. But the organisations that get segregation right discover something different: it saves money, reduces carbon emissions, and makes the whole operation run more smoothly. This module establishes the business case, built on three drivers: cost, carbon, and compliance.</p>

<div class="callout callout-info">
<h3>The Core Idea</h3>
<p>Correct segregation means paying the right disposal price for each item — not paying clinical waste prices for things that could go in offensive or general waste. Every misclassified item is money spent unnecessarily and carbon emitted for nothing.</p>
</div>

<h3>Driver 1: Cost</h3>
<p>The disposal hierarchy is also a cost hierarchy. Each stream is priced according to how it must be treated:</p>
<table>
<thead>
<tr><th>Stream</th><th>Typical Container</th><th>Treatment Route</th><th>Relative Cost</th></tr>
</thead>
<tbody>
<tr><td>Clinical/infectious waste (incineration)</td><td>Yellow bag</td><td>High-temperature incineration</td><td>Highest</td></tr>
<tr><td>Clinical/infectious waste (alternative treatment)</td><td>Orange bag</td><td>Chemical or heat disinfection</td><td>High</td></tr>
<tr><td>Offensive/hygiene waste</td><td>Tiger-stripe bag (yellow and black)</td><td>Landfill or energy-from-waste</td><td>Medium</td></tr>
<tr><td>Domestic-type waste</td><td>Black bag</td><td>Landfill or energy-from-waste</td><td>Lowest</td></tr>
</tbody>
</table>
<p>The contamination rule is what makes this bite: a single glove in the clinical waste bag can reclassify the entire bag, and a needle wrapper in the yellow bag means you are paying incineration prices for clean packaging. Multiply that across every bag a busy clinic or care home produces in a year, and the sums become significant.</p>

<h3>Driver 2: Carbon</h3>
<p>Waste treatment has a carbon footprint, and the routes differ sharply. High-temperature incineration has the highest carbon intensity; alternative treatment is moderate; energy-from-waste and offensive waste disposal have the lowest. This is precisely why the NHS Clinical Waste Strategy sets the <strong>20:20:60 target</strong>: no more than 20% of healthcare waste to high-temperature incineration, no more than 20% to alternative treatment, and 60% or more to energy-from-waste or offensive waste routes. That target can only be achieved through consistent, correct segregation at the point of production.</p>

<h3>Driver 3: Compliance</h3>
<p>The Environment Agency is explicit: healthcare practices producing waste must make sure they rigorously segregate their wastes at source, and must check and confirm through an audit that they are doing this on an ongoing basis. Under Section 34 of the Environmental Protection Act 1990, every producer holds a Duty of Care for their waste from the moment it is generated to its final disposal. Failure to segregate correctly can result in enforcement action, fines, and rejected collections.</p>

<div class="callout callout-warning">
<h3>Rejected Collections Cost Twice</h3>
<p>When a load is rejected at the treatment facility because streams were mixed, the waste often has to be re-classified and re-collected — you pay again, and the incident is documented. Repeated rejections draw regulatory attention to your organisation.</p>
</div>

<h3>Training Is the Missing Link</h3>
<p>Theory and policy do not make segregation happen — people do. A bloodied swab in the wrong bin, a sharps container left unsealed, a clinical waste bag overfilled and split: these are not policy failures, they are training failures. They are also among the most common reasons healthcare organisations fail inspection, receive rejected collections, or expose staff and patients to infection risk. Staff training is not a one-off event; it is an ongoing process of building competence, confidence, and culture. That is what this course equips you to deliver.</p>'),

  ('The Business Case for Waste Segregation: Cost, Carbon, and Compliance',
   'The 20:20:60 Target and Treatment Route Economics', 15, 2,
'<h2>Where Your Waste Actually Goes</h2>
<p>To argue the business case convincingly — to a manager, an owner, or a budget holder — you need to understand what happens to each stream after collection, and why the price difference exists.</p>

<h3>The Treatment Routes</h3>
<table>
<thead>
<tr><th>Route</th><th>How It Works</th><th>Used For</th><th>Carbon Intensity</th></tr>
</thead>
<tbody>
<tr><td>High-temperature incineration</td><td>Combustion at very high temperatures, with flue gas treatment</td><td>Cytotoxic waste, pharmaceutical waste, anatomical waste, certain infectious waste</td><td>Highest</td></tr>
<tr><td>Alternative treatment</td><td>Chemical or heat-based disinfection that renders waste non-infectious</td><td>Infectious soft waste suitable for disinfection (orange stream)</td><td>Moderate</td></tr>
<tr><td>Energy-from-waste</td><td>Combustion with energy recovery</td><td>Offensive waste (in many regions), some domestic-type waste</td><td>Lower</td></tr>
<tr><td>Landfill (non-hazardous)</td><td>Engineered landfill sites</td><td>Some offensive/hygiene waste</td><td>Lower</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why Incineration Costs More</h3>
<p>High-temperature incineration is energy-intensive and tightly regulated, so the gate fee per tonne is the highest of any route. Every kilogram you divert from incineration into a cheaper, lower-carbon route is a direct saving — provided the diversion is legal and correct. Never divert waste into a lower stream to save money if it belongs in a higher one: that is a compliance failure with far bigger costs.</p>
</div>

<h3>The 20:20:60 Target in Practice</h3>
<p>The NHS Clinical Waste Strategy target — 20% or less to high-temperature incineration, 20% or less to alternative treatment, and 60% or more to energy-from-waste or offensive waste — is a north star for any healthcare waste producer. Care homes are one of the settings where it is most achievable, because so much of their waste is offensive rather than infectious. A care home that trains staff to put nappies, incontinence pads, and non-infectious PPE into tiger-stripe bags rather than yellow bags can move the majority of its waste into the cheapest, lowest-carbon route.</p>

<h3>Segmentation of Your Own Waste</h3>
<p>You cannot manage what you do not measure. Your waste contractor''s invoices usually break down volumes by stream. Use them to build a simple monthly picture:</p>
<ul>
<li><strong>Yellow (incineration) volume</strong> — is it justified, or is non-infectious waste leaking in?</li>
<li><strong>Orange (alternative treatment) volume</strong> — does your infectious waste genuinely need disinfection rather than incineration?</li>
<li><strong>Tiger-stripe (offensive) volume</strong> — is it growing as segregation improves? That is good news.</li>
<li><strong>Black bag (general) volume</strong> — check nothing contaminated is hiding in it.</li>
</ul>

<div class="callout callout-warning">
<h3>The Contamination Multiplier</h3>
<p>One wrongly binned item does not just misprice one item — it can reprice a whole bag, or get an entire collection rejected. Contamination is the mechanism by which small training gaps become large invoices.</p>
</div>

<h3>Quick Self-Check</h3>
<ol>
<li>Which stream is the most expensive per kilogram to dispose of, and why?</li>
<li>What is the 20:20:60 target, and which stream should grow as segregation improves?</li>
<li>What happens to your disposal costs when a single glove ends up in a yellow bag?</li>
</ol>
<p>If you can answer all three confidently, you are ready to make the business case to anyone in your organisation.</p>'),

  ('The Business Case for Waste Segregation: Cost, Carbon, and Compliance',
   'Calculating Your Savings: A Practical Exercise', 15, 3,
'<h2>Build the Numbers for Your Own Organisation</h2>
<p>Arguments win meetings; numbers win budgets. This lesson walks you through a practical exercise: estimating what improved segregation could save your organisation in a year. You will need your last three waste invoices and a rough count of the bags and sharps containers you produce per week.</p>

<h3>Step 1: Establish Your Baseline</h3>
<p>From your invoices, record the following for a typical month:</p>
<ul>
<li>Number of collections and weight (or bag count) per stream: yellow, orange, tiger-stripe, black bag</li>
<li>Price per collection or per kilogram for each stream — ask your waste contractor for the unit rates if they are not itemised</li>
<li>Number of sharps containers collected and their unit price</li>
</ul>

<h3>Step 2: Find the Misclassification Opportunities</h3>
<p>Walk through your setting — treatment room, care home bedrooms, dental surgeries, wherever waste is produced — and ask one question at each bin: <strong>is everything in this bag genuinely this stream?</strong> Common findings include:</p>
<table>
<thead>
<tr><th>Common Finding</th><th>Correct Stream</th><th>Effect of the Error</th></tr>
</thead>
<tbody>
<tr><td>Clean packaging and wrappers in the yellow clinical waste bag</td><td>Black bag (general)</td><td>Paying incineration prices for domestic-type waste</td></tr>
<tr><td>Nappies or incontinence pads in yellow bags (no infection)</td><td>Tiger-stripe (offensive)</td><td>Paying clinical waste prices for offensive waste — the classic care home error</td></tr>
<tr><td>Non-infectious gloves and aprons in yellow bags</td><td>Tiger-stripe (offensive)</td><td>Same over-treatment error</td></tr>
<tr><td>A needle wrapper or packaging in the sharps container</td><td>Black bag (general)</td><td>Fills the container faster; more collections</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Worked Example: A Care Home</h3>
<p>A 40-bed care home produces roughly 35 bags of waste a week. An audit finds that 15 of the yellow bags contain only nappies, incontinence pads, and non-infectious PPE — all offensive waste. Moving those 15 bags to the tiger-stripe stream at a typical price differential of several pounds per bag saves hundreds of pounds a month and shifts around 40% of the home''s waste out of the incineration route. The same logic applies to a GP surgery segregating non-infectious couch roll, or a dental practice separating non-infectious PPE from bloodied gauze.</p>
</div>

<h3>Step 3: Estimate the Saving</h3>
<ol>
<li>Count the bags per week that are misclassified upward (in a more expensive stream than they deserve)</li>
<li>Multiply by 52 for an annual bag count</li>
<li>Multiply by the unit price difference between the wrong stream and the right stream</li>
<li>Add the avoided cost of rejected collections and re-collection, if any occurred last year</li>
</ol>

<h3>Step 4: Present It</h3>
<p>A one-page summary works best: current volumes and costs, the audit findings, the proposed saving, and the training plan that will deliver it. Frame it as three wins at once — money saved, carbon reduced, and compliance strengthened.</p>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You can now explain the three drivers of segregation — cost, carbon, and compliance — and build a savings estimate from your own invoices. Module 2 gives you the technical foundation: the full HTM 07-01 colour-coding system.</p>
</div>'),

  ('The HTM 07-01 Colour-Coding System: Every Stream, Every Container',
   'The Full Colour Code: Bags, Bins, and Containers', 20, 1,
'<h2>One Standard, Every Setting</h2>
<p>The HTM 07-01 colour-coding system is the UK standard for healthcare waste segregation. It is not optional guidance — it is the framework that determines whether your waste is treated correctly or rejected at the waste facility. Whether you run a beauty clinic, a care home, a dental surgery, or an acupuncture practice, the colours mean the same thing, which is exactly what makes the system teachable.</p>

<div class="callout callout-info">
<h3>Why Colour Coding Matters Legally</h3>
<p>Your Duty of Care under Section 34 of the Environmental Protection Act 1990 requires you to describe your waste accurately when it leaves your premises. Colour-coded segregation is how you — and everyone downstream — can see at a glance that waste has been classified correctly.</p>
</div>

<h3>The Bag and Container Colour Code</h3>
<table>
<thead>
<tr><th>Colour</th><th>Stream</th><th>Typical Contents</th><th>Treatment Route</th></tr>
</thead>
<tbody>
<tr><td>Yellow bag</td><td>Infectious waste requiring incineration</td><td>Anatomical waste, diagnostic specimens, reagent or test vials containing chemicals, waste contaminated with cytotoxic/cytostatic medicines</td><td>High-temperature incineration</td></tr>
<tr><td>Orange bag</td><td>Infectious waste suitable for alternative treatment</td><td>Infectious soft waste — must NOT contain anatomical waste, chemicals, or medicines</td><td>Chemical or heat disinfection</td></tr>
<tr><td>Tiger-stripe bag (yellow with black stripes)</td><td>Offensive/hygiene waste</td><td>Non-infectious waste contaminated with body fluids, secretions, or excretions; nappies; incontinence and sanitary waste; non-infectious PPE</td><td>Landfill or energy-from-waste</td></tr>
<tr><td>Purple container (and purple/yellow striped bags)</td><td>Cytotoxic and cytostatic waste</td><td>Waste contaminated with cytotoxic/cytostatic medicines such as botulinum toxin</td><td>Specialised high-temperature incineration</td></tr>
<tr><td>Blue container</td><td>Non-hazardous medicines</td><td>Expired or unused non-hazardous medicines, out-of-date pharmaceuticals</td><td>Incineration</td></tr>
<tr><td>Red container/lid</td><td>Anatomical waste</td><td>Body parts, organs, blood bags</td><td>Incineration</td></tr>
<tr><td>Black bag</td><td>Domestic/municipal waste</td><td>Clean packaging, wrappers, office and kitchen waste</td><td>Landfill or energy-from-waste</td></tr>
</tbody>
</table>

<h3>The Relevant EWC Codes</h3>
<p>Waste documentation references European Waste Catalogue (EWC) codes. The ones you will most often see in healthcare settings:</p>
<ul>
<li><strong>18 01 03*</strong> — sharps and wastes whose collection and disposal is subject to special requirements (hazardous clinical waste)</li>
<li><strong>18 01 04</strong> — other healthcare waste not subject to special requirements (e.g. offensive waste from human healthcare)</li>
<li><strong>18 01 08*</strong> — cytotoxic and cytostatic medicines</li>
<li><strong>18 01 09</strong> — medicines other than cytotoxic and cytostatic</li>
<li><strong>20 03 01</strong> — municipal/domestic-type waste, including some offensive hygiene waste from non-NHS settings</li>
</ul>
<p>Your waste contractor will confirm the exact codes that apply to your streams — ask them to list them on your waste documentation.</p>

<h3>How Classification Works</h3>
<p>A bag''s colour reflects two questions: <strong>is it infectious</strong> (or contaminated with a medicine), and <strong>how must it be treated?</strong> Waste is classified using the WM3 guidance on hazard classification, and the presence of a known or suspected infection moves waste from offensive into the infectious streams. If you are ever unsure how a borderline item should be classified, check with your waste contractor — they route your waste and are responsible for its correct treatment.</p>

<div class="callout callout-warning">
<h3>The Most Common Colour Errors</h3>
<p>The two most frequent mistakes across every sector: putting non-infectious contaminated waste (which belongs in tiger-stripe bags) into yellow bags, and putting clean packaging into clinical waste at all. Both are pure cost leakage, and both are fixed by training.</p>
</div>'),

  ('The HTM 07-01 Colour-Coding System: Every Stream, Every Container',
   'Yellow vs Orange: The Critical Distinction', 15, 2,
'<h2>Two Infectious Streams, Two Treatments</h2>
<p>The distinction between yellow and orange is the single most misunderstood point in the colour code, and getting it wrong either wastes money or creates a compliance failure.</p>

<div class="callout callout-info">
<h3>The Rule in One Sentence</h3>
<p><strong>Yellow</strong> requires incineration; <strong>orange</strong> may be treated by alternative methods such as chemical or heat-based disinfection.</p>
</div>

<h3>What Goes in Orange</h3>
<p>Orange bags are for infectious waste that is <strong>suitable for alternative treatment</strong>. The constraints are strict — orange waste must not contain:</p>
<ul>
<li>Anatomical waste</li>
<li>Chemicals or reagents</li>
<li>Medicines or medicinal contamination</li>
</ul>
<p>Typical orange-stream items: infectious soft waste such as bloodied dressings, swabs, gloves, and aprons from the care of patients with a known or suspected infection, where the waste contains no medicines, chemicals, or anatomical material.</p>

<h3>What Goes in Yellow</h3>
<p>Yellow bags are for infectious waste requiring incineration, including:</p>
<ul>
<li>Anatomical waste and diagnostic specimens</li>
<li>Reagent or test vials containing chemicals</li>
<li>Waste contaminated with cytotoxic or cytostatic medicines (alongside the purple/yellow striped bag arrangements your contractor specifies)</li>
<li>Infectious waste that cannot be disinfected safely</li>
</ul>

<h3>Worked Examples Across Sectors</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Decision</th><th>Reasoning</th></tr>
</thead>
<tbody>
<tr><td>A care home resident with a confirmed infection: used gloves and aprons from personal care, no medicines involved</td><td>Orange bag</td><td>Infectious soft waste, no medicines or chemicals — suitable for alternative treatment</td></tr>
<tr><td>Same care home, resident with no infection: incontinence pads and gloves</td><td>Tiger-stripe bag</td><td>Not infectious — offensive/hygiene waste</td></tr>
<tr><td>GP surgery: bloodied gauze from treating a patient with a suspected infection</td><td>Orange bag</td><td>Infectious soft waste</td></tr>
<tr><td>GP surgery: laboratory specimen vials with chemical fixative</td><td>Yellow bag</td><td>Chemical contamination — requires incineration</td></tr>
<tr><td>Dental practice: bloodied gauze from a routine extraction, patient has no infection</td><td>Orange or tiger-stripe per your segregation policy — assess infection status</td><td>Infection status decides the stream; check your policy and contractor guidance</td></tr>
<tr><td>Beauty clinic: gauze with residual lidocaine from a dermal filler procedure</td><td>Yellow bag</td><td>Medicinal contamination — incineration</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Cost of Confusing Them</h3>
<p>Putting orange-stream waste into yellow bags means paying incineration prices for waste that could be disinfected — pure over-treatment cost and avoidable carbon. The reverse is worse: putting waste that requires incineration into orange contaminates the alternative treatment process, risks a rejected load, and is a compliance failure under your Duty of Care.</p>
</div>

<h3>Teaching the Distinction to Staff</h3>
<p>Staff do not need to memorise regulations — they need two habits:</p>
<ol>
<li><strong>"Known or suspected infection?"</strong> No — tiger-stripe (offensive). Yes — continue to question 2.</li>
<li><strong>"Any medicines, chemicals, or anatomical material?"</strong> No — orange. Yes — yellow.</li>
</ol>
<p>Print these two questions at every waste station. Module 3 turns them into a complete decision framework.</p>'),

  ('The HTM 07-01 Colour-Coding System: Every Stream, Every Container',
   'Sharps Container Lid Colours and Your Display Chart', 15, 3,
'<h2>Sharps Containers Have Their Own Code</h2>
<p>Sharps waste follows the same logic as soft waste, expressed through the container lid colour. Getting lid colours right matters more than any other segregation decision, because sharps carry the highest injury and infection risk.</p>

<h3>The Three Lid Colours</h3>
<table>
<thead>
<tr><th>Lid Colour</th><th>Stream</th><th>Typical Contents</th></tr>
</thead>
<tbody>
<tr><td>Yellow-lidded</td><td>Sharps contaminated with or containing medicines or chemicals</td><td>Needles used to draw up or administer medicines, filler needles, blades with pigment or chemical contact</td></tr>
<tr><td>Orange-lidded</td><td>Sharps not contaminated with medical products, often with an infection hazard</td><td>Acupuncture needles, phlebotomy needles with no medicine contact, tattoo and piercing needles, podiatry scalpel blades</td></tr>
<tr><td>Purple-lidded</td><td>Reserved exclusively for cytotoxic/cytostatic medicines</td><td>Needles and sharps that contacted botulinum toxin or other cytotoxic medicines</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Deciding Question</h3>
<p>As with bags, the question is what the sharp has <strong>contacted</strong>. Blood alone does not make a sharp medicinal. Residual medicine or chemical does.</p>
</div>

<h3>Worked Examples</h3>
<ul>
<li><strong>Acupuncture needle</strong>, used with no medicines: orange-lidded container</li>
<li><strong>Tattoo needle and cartridge</strong>, ink only: orange-lidded container</li>
<li><strong>Podiatry scalpel blade</strong>, no medicine contact: orange-lidded container</li>
<li><strong>Dental anaesthetic needle</strong>: yellow-lidded — local anaesthetic contamination</li>
<li><strong>Insulin pen needle or glucose lancet</strong> in a care home: yellow-lidded — medicinal contact</li>
<li><strong>Botox injection needle</strong>: purple-lidded — cytotoxic medicine contact</li>
</ul>

<h3>Building Your Display Chart</h3>
<p>HTM 07-01 works only if staff can see it at the moment of disposal. Every setting should display a quick-reference chart at each waste station. Build yours in three columns:</p>
<ol>
<li><strong>The colour</strong> — a swatch or photo of each bag and container you actually use on site</li>
<li><strong>The items</strong> — the 8–12 most common waste items in your setting, listed under the correct colour</li>
<li><strong>The trap</strong> — one line naming the most common mistake for each stream in your setting (e.g. "nappies do NOT go in yellow")</li>
</ol>
<p>Tailor the chart to your sector: a dental surgery lists amalgam capsules and local anaesthetic needles; a care home lists nappies, catheter bags, and lancets; a beauty clinic lists Botox needles, filler syringes, and bloodied cotton pads.</p>

<div class="callout callout-warning">
<h3>When Streams Change</h3>
<p>If you introduce a new treatment, product, or medicine, your chart is out of date the moment the first item is produced. Make "new product introduced" a trigger to review the waste station chart the same week.</p>
</div>

<h3>Your Colour Code Checklist</h3>
<ol>
<li>Every stream in use at your setting is represented on a displayed chart</li>
<li>The chart is at eye level at every point of waste production, not just one per building</li>
<li>Every new starter is walked through the chart on induction</li>
<li>The chart is reviewed whenever treatments, products, or medicines change</li>
<li>Your waste contractor has confirmed which EWC codes apply to each stream you produce</li>
</ol>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You now know every stream, every container, and the yellow/orange distinction — and you can build a display chart for any setting. Module 3 turns the colour code into a decision framework that staff can apply instinctively to any item.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'practical-waste-segregation-staff-training'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

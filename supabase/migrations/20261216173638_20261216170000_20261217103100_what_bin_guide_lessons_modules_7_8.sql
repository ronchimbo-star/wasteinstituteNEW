/*
# Populate lessons for What Bin Guide course modules 7-8

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 7 and 8 of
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
  ('Offensive Hygiene Waste: The Tiger Bag Stream',
   'What Offensive Waste Is — and What It Is Not', 20, 1,
'<h2>The Middle Ground Stream</h2>
<p>Offensive hygiene waste is the bridge between clinical and general waste: items that are <strong>not infectious</strong> but may cause offence due to their appearance, odour, or wetness. Tiger bags — yellow with black stripes — exist precisely for this category, and getting it right is one of the biggest cost wins available to salons.</p>

<h3>The Definition in Practice</h3>
<p>Offensive/hygiene waste includes waste from healthcare and cosmetic activities that has not been assessed as infectious, but which contains or is contaminated with bodily fluids that could disgust or offend. In salon and clinic practice:</p>
<ul>
<li>Non-infectious gloves, aprons, and PPE contaminated with bodily fluids</li>
<li>Non-infectious wipes, dressings, and bandages</li>
<li>Waxing strips with tissue residue (client with no known infection)</li>
<li>Soiled cotton pads and couch roll</li>
<li>Sanitary waste (where your arrangement routes it here)</li>
</ul>

<h3>What the Tiger Bag Is Not</h3>
<table>
<thead>
<tr><th>If It Is...</th><th>Then It Goes...</th></tr>
</thead>
<tbody>
<tr><td>From a client known or suspected to have an infection</td><td>Orange bag — infectious clinical waste</td></tr>
<tr><td>Dry, clean, uncontaminated</td><td>Black bag — general waste</td></tr>
<tr><td>Contaminated with medicines</td><td>Medicinal streams</td></tr>
<tr><td>A sharp of any kind</td><td>A sharps container</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why the Stream Saves Money</h3>
<p>Offensive waste treatment is significantly cheaper than infectious clinical waste treatment. Salons that over-fill orange bags with merely offensive waste pay infectious-waste prices for non-infectious material. Correct use of the tiger bag is the single biggest routine saving in most salon waste contracts.</p>
</div>

<h3>The Infection Boundary Again</h3>
<p>The entire stream depends on the infection question. Non-infectious fluid-contaminated items: tiger bag. The same items from a client with a known or suspected infection: orange bag. This is why infection status recording (Module 3) is inseparable from waste segregation.</p>

<h3>The Small-Quantity Question</h3>
<p>Some guidance permits small quantities of offensive waste — some contractors cite thresholds around 7 kg per collection — to be disposed of via general waste, provided it is appropriately double-bagged. This varies by contractor and locality: <strong>ask your waste contractor what they accept and record the answer</strong>. Do not assume a threshold you have not confirmed.</p>

<h3>Practical Exercise</h3>
<p>List everything your premises currently puts in clinical bags. Mark each item: infectious (orange), offensive (tiger), or general (black). Most salons find their orange bag should be a tiger bag — and their invoice agrees.</p>'),

  ('Offensive Hygiene Waste: The Tiger Bag Stream',
   'Tiger Bag Scenarios and Boundary Cases', 15, 2,
'<h2>The Scenarios That Cause Hesitation</h2>

<h3>Scenario 1: the heavy waxing day</h3>
<p>A full day of waxing produces dozens of used strips. No client has a known infection. All strips to the <strong>tiger bag</strong>. If your contractor has confirmed a small-quantity general-waste allowance and you stay within it, follow their written instruction — otherwise the tiger bag is the default correct answer.</p>

<h3>Scenario 2: the wet facial towel</h3>
<p>Towels are usually laundry, not waste — rewashable items are not consumed into any waste stream. But single-use cloths saturated with fluids and not infective are <strong>tiger bag</strong>. The decision line is reuse-versus-dispose, then contamination, then infection.</p>

<h3>Scenario 3: the diaper/sanitary question</h3>
<p>Sanitary waste from staff or client facilities is offensive hygiene waste in most arrangements — typically via dedicated sanitary bins and your contractor''s sanitary route. Confirm which stream your contractor uses for sanitary waste; do not improvise.</p>

<h3>Scenario 4: the ambiguous dampness</h3>
<p>A wipe that is slightly damp with plain water or cleanser, no fluids: <strong>black bag</strong>. A wipe damp with sweat or other bodily fluids: <strong>tiger bag</strong>. Train the question: "could this item offend someone handling it?" Offensive waste is defined by perception of offence, not by infection risk.</p>

<h3>Scenario 5: the tiger bag with an orange item inside</h3>
<p>One genuinely infectious item (from an infected client) spotted inside a sealed tiger bag: do not rummage. Inform your contractor and follow their instruction — typically the bag is handled as infectious. Log the event: an infection flag that did not reach the disposal point is a recording-system fix, not just a waste fix.</p>

<div class="callout callout-warning">
<h3>Do Not Rummage</h3>
<p>Searching through tied bags to correct a single item is a hand-exposure risk with gloves never designed for it. The rule parallels sharps: never reach into a closed bag or container. Report, record, and let the contractor classify.</p>
</div>

<h3>Quick Rules for the Wall</h3>
<ol>
<li>Blood/fluids + no infection + may cause offence → tiger bag</li>
<li>Blood/fluids + infection known/suspected → orange bag</li>
<li>Dry and clean → black bag</li>
<li>Damp with plain water/cleaner only → black bag</li>
<li>Unsure → tiger bag (never black)</li>
</ol>

<h3>Practical Exercise</h3>
<p>Add the tiger bag rows to your item-by-item decision table and post it at every bag station. Where your premises generates offensive waste daily, confirm your collection frequency keeps bags well under the two-thirds tie line.</p>'),

  ('Offensive Hygiene Waste: The Tiger Bag Stream',
   'The Offensive Waste Audit and Cost Review', 15, 3,
'<h2>Auditing the Stream</h2>
<p>Offensive waste is the stream where both errors — over- and under-classification — hide in plain sight. A quarterly audit keeps it honest.</p>

<h3>The Quarterly Tiger Bag Audit</h3>
<ol>
<li><strong>Open and inspect</strong> (gloves on, safely): does the bag''s contents match its colour? Any infectious items inside? Any clean items wasted here?</li>
<li><strong>Check the orange bag:</strong> how much of it is genuinely infectious rather than merely offensive?</li>
<li><strong>Check the black bags:</strong> any fluid-contaminated items that belong in tiger bags?</li>
<li><strong>Review volumes:</strong> are bag sizes and collection frequency matched to actual generation?</li>
<li><strong>Review the infection flags:</strong> any appointments where status failed to reach the disposal decision?</li>
</ol>

<h3>Scoring the Findings</h3>
<table>
<thead>
<tr><th>Finding</th><th>Meaning</th><th>Action</th></tr>
</thead>
<tbody>
<tr><td>Orange bag mostly offensive waste</td><td>Over-classification — paying infectious prices</td><td>Retrain the two questions; fix recording</td></tr>
<tr><td>Tiger bag contains infectious items</td><td>Under-classification — compliance risk</td><td>Fix infection-flag visibility; log event</td></tr>
<tr><td>Black bag contains fluid-contaminated items</td><td>Under-classification</td><td>Decision card refresh; bin positioning</td></tr>
<tr><td>Bags consistently overfull at collection</td><td>Frequency mismatch</td><td>Adjust collection schedule or bag size</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Invoice Test</h3>
<p>Request a weight or volume breakdown from your contractor. Salons frequently discover their "clinical waste" is predominantly offensive — a reclassification conversation with the contractor, backed by your audit findings, can reduce costs without touching compliance.</p>
</div>

<h3>Checklist: The Tiger Bag Standard</h3>
<ol>
<li>Tiger bags stocked and present in every room producing fluid-contaminated non-infectious waste</li>
<li>Bags tied at two-thirds, labelled with source identification as required</li>
<li>Contractor''s position on small-quantity general-waste disposal confirmed in writing (where relevant)</li>
<li>Infection flags reach the disposal decision every time</li>
<li>Quarterly audit completed, findings logged and closed</li>
</ol>

<h3>Practical Exercise</h3>
<p>Book your first tiger bag audit for this week and put the next one in the diary for next quarter. A stream this cheap to fix should never be the one left unexamined.</p>

<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>The tiger bag is now a managed, audited stream with clear boundaries on both sides. Module 8 moves downstream: what happens to every bag and container after it is full.</p>
</div>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Labelling and Sealing Every Stream', 20, 1,
'<h2>Half the Battle Is After the Bin</h2>
<p>Correct segregation at the point of production is only half the job. Once a bag or container is full, it must be sealed, labelled, stored securely, and collected by a registered carrier — with the documentation that proves each step. This lesson covers the labelling and sealing rules per stream.</p>

<h3>Labelling Requirements by Stream</h3>
<table>
<thead>
<tr><th>Stream</th><th>Labelling</th></tr>
</thead>
<tbody>
<tr><td>Clinical waste bags (orange, tiger)</td><td>Clearly identified with the source (your business name) and the appropriate danger symbol</td></tr>
<tr><td>Sharps containers</td><td>Signed and dated at assembly; lid and label colour matching the stream; source identification</td></tr>
<tr><td>Medicinal containers</td><td>Per contractor specification; source and stream identified</td></tr>
<tr><td>General waste</td><td>Commercial waste arrangement identification as required</td></tr>
</tbody>
</table>

<h3>Sealing Rules</h3>
<ul>
<li><strong>Bags:</strong> tied at no more than two-thirds full — overfull bags split in storage and transit</li>
<li><strong>Sharps containers:</strong> permanent closure engaged at the fill line per the manufacturer''s instructions; never above the line</li>
<li><strong>All sealed items:</strong> labelled before they leave the room — "I''ll label it at the store" is how unlabelled waste reaches inspection</li>
</ul>

<div class="callout callout-info">
<h3>Why Labelling Is Legal, Not Cosmetic</h3>
<p>Source identification on clinical waste means every bag can be traced back to its producer throughout the disposal chain. If waste goes astray downstream, the label is what makes your documentation — or your liability — traceable. Unlabelled clinical bags are a standard inspection finding.</p>
</div>

<h3>The End-of-Session Routine</h3>
<ol>
<li>Bags tied at two-thirds, labelled with source and danger symbols as required</li>
<li>Sharps containers closed with temporary closure between clients; permanently closed only at the fill line</li>
<li>Sealed items moved to the secure storage area the same day</li>
<li>Nothing left on trolleys, window sills, or floors overnight</li>
</ol>

<h3>Practical Exercise</h3>
<p>Check every sealed and part-full container on your premises against the table above. Photograph your labelled bags and containers — that photo is your "compliant baseline" for future audits.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Secure Storage: The Rules for Bags and Containers', 15, 2,
'<h2>Your Premises, Your Responsibility</h2>
<p>Waste on your premises is your legal responsibility until a registered carrier takes it — and your Duty of Care continues after that. Secure storage is where most after-the-bin failures happen.</p>

<h3>Storage Rules</h3>
<ul>
<li>Sealed bags and containers stored in a <strong>secure, lockable area</strong> — inaccessible to clients, visitors, and children at all times</li>
<li>Sharps containers stored <strong>above floor level</strong> and safely out of reach</li>
<li>Containers upright; bags stacked so they cannot split or leak</li>
<li>The storage area is <strong>easily cleansable</strong>; cleaned routinely and after any spill</li>
<li>Hand hygiene facilities at or near the storage area are recommended</li>
<li>Bags not more than two-thirds full before tying, even in storage</li>
</ul>

<h3>Matching Storage to Collection Frequency</h3>
<table>
<thead>
<tr><th>Collection Frequency</th><th>What It Means for Storage</th></tr>
</thead>
<tbody>
<tr><td>Weekly</td><td>Modest accumulation; check capacity matches a week of sealed waste</td></tr>
<tr><td>Fortnightly/monthly</td><td>Size the locked space to the accumulation; watch bag integrity over time</td></tr>
<tr><td>On-demand</td><td>Suited to low volumes; never let sealed waste accumulate beyond reasonable periods</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Back Door Is Not a Store</h3>
<p>Sealed clinical bags left beside the back door "for the morning collection" fail every storage rule: not locked, not secure, not protected. If you lack a lockable space, a lockable waste cabinet sized to your collection interval is the fix — discuss it with your contractor.</p>
</div>

<h3>The Daily Storage Check</h3>
<ol>
<li>Store locked; keys held by staff only</li>
<li>Everything labelled; nothing unsealed awaiting "later"</li>
<li>No sharps on the floor; no bags split or leaking</li>
<li>Area clean; spill kit available if you generate clinical waste</li>
<li>Any anomaly resolved the same day and logged if significant</li>
</ol>

<h3>Practical Exercise</h3>
<p>Inspect your storage arrangement today against the rules above. If your answer to "is it locked and inaccessible to the public?" is anything other than an unqualified yes, that is your week''s priority fix.</p>'),

  ('Storage, Labelling, and Collection: What Happens After the Bin is Full',
   'Carriers, Documentation, and the Collection File', 15, 3,
'<h2>The Collection Is a Legal Transaction</h2>
<p>Handing waste to a carrier is a regulated transfer, not a service call. Who collects your waste, and what paperwork follows it, is the part of your system an inspector is most likely to audit on paper.</p>

<h3>Registered Carriers</h3>
<ul>
<li>Clinical waste must be transported by a <strong>registered waste carrier</strong></li>
<li>Verify the carrier''s registration before the first collection, record the verification with its date, and re-verify periodically and at any contract change</li>
<li>An unregistered carrier makes <strong>you</strong> the failure: the Duty of Care follows your waste wherever it goes</li>
</ul>

<h3>The Documentation</h3>
<table>
<thead>
<tr><th>Waste Type</th><th>Document</th><th>Retention</th></tr>
</thead>
<tbody>
<tr><td>Hazardous (medicinal, cytotoxic, infectious)</td><td>Consignment note with full written description, EWC code, quantity; consignee returns</td><td>3 years at your premises</td></tr>
<tr><td>Non-hazardous (offensive, general commercial)</td><td>Waste transfer note</td><td>Typically 2 years — confirm your arrangement</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>What a Transfer Note Identifies</h3>
<p>The waste type, container type, quantity, time and place of transfer, and the names and addresses of transferor and transferee. Keep notes on the premises and available for inspection — "the contractor keeps them" does not satisfy your Duty of Care.</p>
</div>

<h3>Choosing and Reviewing a Contractor</h3>
<ol>
<li>Registration verified and recorded — before signing, not after</li>
<li>Agreed collection frequency matched to your actual volumes</li>
<li>Agreed waste descriptions and EWC codes per stream, in writing</li>
<li>Container supply arrangements documented</li>
<li>Consignee returns arrive routinely for hazardous transfers — chase anything missing</li>
</ol>

<h3>Your Collection File</h3>
<ul>
<li>Carrier registration details with verification dates</li>
<li>Signed agreement and schedule</li>
<li>All transfer/consignment notes, filed chronologically, most recent on top</li>
<li>Consignee returns attached to their matching notes</li>
<li>Record of any rejected collections and their resolution</li>
</ul>

<h3>Practical Exercise</h3>
<p>Run the five-minute test on your collection file today: can you produce your last transfer note and, for hazardous streams, the matching consignment note and return? Any fumble is a filing-system fix for this week.</p>

<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Every stream is now labelled, sealed, stored securely, and collected with the right paperwork, retained for the right period. Module 9 confronts the mistakes that still happen — and how to build a system that catches them.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'what-bin-does-it-go-in-guide-salons-clinics'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

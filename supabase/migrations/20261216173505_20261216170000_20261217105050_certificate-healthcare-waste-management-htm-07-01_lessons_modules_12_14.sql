/*
# Populate lessons for HTM 07-01 Certificate course modules 12 and 14

1. Purpose
   Adds authored lesson content (3 lessons per module) for modules 12 and 14 of the
   "Certificate in Healthcare Waste Management" course, matching the established
   lesson HTML conventions.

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
  ('Container Selection, Labelling, and Packaging: UN 3291 and Beyond',
   'UN 3291: The Standard Behind Every Container', 20, 1,
'<h2>Why UN 3291 Matters</h2>
<p>UN 3291 is the United Nations specification for clinical waste, unregulated medical waste, and related items — the packaging standard that governs how healthcare waste bags and containers are manufactured, tested, and approved. When HTM 07-01 says waste bags and containers must be UN approved, it is this standard that makes the approval meaningful: tested for strength, puncture resistance, and leak performance, so the container survives handling, transport, and treatment without releasing its contents.</p>

<div class="callout callout-info">
<h3>The Core Rule</h3>
<p>Waste bags and containers must be <strong>UN approved</strong>. A supermarket black bag is not a general waste container for clinical settings, and an unapproved "yellow" bag is not a clinical waste bag — it is a liability with the wrong colour.</p>
</div>

<h3>What Approval Means in Practice</h3>
<table>
<thead>
<tr><th>Requirement</th><th>What It Protects Against</th></tr>
</thead>
<tbody>
<tr><td>Manufactured to UN 3291 specification</td><td>Bags splitting under weight or handling</td></tr>
<tr><td>Sharps containers to approved puncture-resistance standards (BS EN ISO 23907 family)</td><td>Needle penetration through container walls</td></tr>
<tr><td>Closure mechanisms (temporary and final)</td><td>Spillages between uses and during transport</td></tr>
<tr><td>Labelling fields</td><td>Lost traceability between producer and treatment</td></tr>
</tbody>
</table>

<h3>Sharps Container Specifics</h3>
<ul>
<li>Containers must have a <strong>handle</strong> (small community boxes are excepted) and a <strong>temporary closure</strong> mechanism — engaged whenever the box is not in use</li>
<li>Final closure locks the aperture for transport</li>
<li>Dispose at the <strong>manufacturer''s fill line</strong> — never above it</li>
<li>Label with <strong>point of origin</strong> and <strong>date of assembly and disposal</strong></li>
<li>Where <strong>re-usable sharps containers</strong> are used, organisations must have a protocol in place to assure themselves of safe use and reprocessing</li>
</ul>

<h3>Bags: Selection and Sizing</h3>
<ul>
<li>Correct colour for the stream, UN approved, and sized to the pedal bin or frame they sit in — oversized bags encourage overfilling; undersized bags tear</li>
<li>Weight limits are set by approval and handling policy: an over-weight bag is a manual-handling and containment failure in one</li>
<li>Fill to <strong>no more than three-quarters</strong> — the swan-neck closure needs material to work with</li>
</ul>

<div class="callout callout-warning">
<h3>The Substitute Container Problem</h3>
<p>When the correct container runs out, someone improvises: a shopping bag, a cardboard box, a repurposed tub. Every improvised container is a compliance failure and an injury risk. The fix is stock control at the station — spares stored where the containers are used — not tolerance of substitutions.</p>
</div>

<h3>Choosing the Right Container for the Point of Use</h3>
<p>Container choice is ergonomic as much as regulatory. A container that is too large for the room gets displaced into corridors; too small, it overflows mid-session. Match container to volume (Module 11''s right-sizing exercise) and to the stream''s handling needs: rigid, leak-proof containers for anatomical and cytotoxic streams; pedal-bin-mounted bags for clinical soft waste; bracketed sharps containers at every injection point.</p>'),

  ('Container Selection, Labelling, and Packaging: UN 3291 and Beyond',
   'Labelling and the Swan-Neck: Doing It Correctly Every Time', 15, 2,
'<h2>Labelling: The Traceability Chain</h2>
<p>Container labels should clearly identify the waste type(s) present within, and the container should be tagged or labelled in a manner that identifies the facility and place of origin. This is required by waste management facilities in accordance with Duty of Care — and it is what turns a bag of waste into documented, traceable waste.</p>

<h3>What a Complete Label Carries</h3>
<table>
<thead>
<tr><th>Field</th><th>Why It Exists</th></tr>
</thead>
<tbody>
<tr><td>Point of origin (facility, department, room)</td><td>Traceability back to producer; pre-acceptance audit alignment</td></tr>
<tr><td>Waste type / stream</td><td>Treatment facility routing; rejection avoidance</td></tr>
<tr><td>Assembly and disposal dates (sharps containers)</td><td>Proves fill-line and time-in-use discipline</td></tr>
<tr><td>Producer identification</td><td>Consignment note matching; Duty of Care chain</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Unlabelled Bag</h3>
<p>An unlabelled bag at the storage area is undocumented waste. If it cannot be traced to a room and a stream with confidence, your contractor may refuse it — and if it is accepted, your consignment descriptions may not match reality. Origin labelling happens when the bag leaves the room, every time, by the person closing it.</p>
</div>

<h3>The Swan-Neck Closure, Step by Step</h3>
<ol>
<li>Confirm the bag is no more than three-quarters full and within weight limits</li>
<li>Grip the bag''s neck and twist it to form a closed loop above the contents</li>
<li>Fold the twisted neck over into a loop — the "swan neck"</li>
<li>Secure the loop with a ratchet tag or approved tape so the closure cannot unwind</li>
<li>Apply or verify the origin label</li>
</ol>
<p>The technique matters because it seals without compressing contents: no knots pushed through waste, no punctures, no sharp edges escaping the closure.</p>

<h3>Sharps Container Labelling Routine</h3>
<ul>
<li><strong>At assembly:</strong> write the point of origin and the assembly date before first use — a container labelled after it is full invites guesswork</li>
<li><strong>At closure:</strong> add the disposal date, lock the final closure, and move it to storage in secondary containment</li>
</ul>

<h3>Worked Scenario: The Audit Query</h3>
<p>Your contractor queries a bag: origin unreadable, stream unclear. With complete labelling, the query is resolved by looking at the roster and the room''s streams in minutes. Without it, the bag becomes a disposal risk, a reclassification cost, or a rejection. The same scenario recurs at every inspection: <strong>documentation follows labelling</strong> — an inspector who can trace a bag to a room and a stream in seconds infers a working system.</p>'),

  ('Container Selection, Labelling, and Packaging: UN 3291 and Beyond',
   'Container Selection Guide and Labelling Compliance Checklist', 15, 3,
'<h2>Selection Guide by Setting</h2>
<table>
<thead>
<tr><th>Setting / Point of Use</th><th>Recommended Containers</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td>Consulting / treatment room</td><td>Pedal-bin clinical bag(s), tiger bag, sharps container(s)</td><td>Bracket or stand for sharps; chart on the wall</td></tr>
<tr><td>Ward bay</td><td>Full stream set per bay plus sharps at medicine points</td><td>Match container counts to disposal volume</td></tr>
<tr><td>Theatre</td><td>Rigid containers for anatomical; large stream bags; sharps at each zone</td><td>Position before procedures start</td></tr>
<tr><td>Community / domiciliary</td><td>Portable UN 3291 bags/boxes; small community sharps box (handle not required)</td><td>Transport upright and secured (Module 20)</td></tr>
<tr><td>Pharmacy / medicines room</td><td>Blue container, purple stream where relevant, yellow-lidded sharps</td><td>Cytotoxic presence dictates purple stock</td></tr>
</tbody>
</table>

<h3>Labelling Compliance Checklist</h3>
<ol>
<li>Every container in use carries an origin identifier legible at arm''s length</li>
<li>Stream identified by colour <strong>and</strong> label — faded containers replaced, not relabelled</li>
<li>Sharps containers: assembly date written before first use; disposal date at closure</li>
<li>Bags: swan-neck closure plus ratchet tag/tape; origin label applied before storage</li>
<li>Labels match consignment/transfer documentation descriptions</li>
<li>No improvised or substituted containers anywhere in the setting</li>
<li>Spares stock maintained at points of use to prevent substitution</li>
</ol>

<div class="callout callout-info">
<h3>The Two-Minute Label Audit</h3>
<p>Walk one storage area and pick five containers at random. Can each be traced — from its label alone — to a room, a stream, and (for sharps) a lifecycle date? Five out of five is the standard; anything less is a training or stock-control finding.</p>
</div>

<h3>Drill: The Assembly Race</h3>
<p>Time two staff assembling and labelling a fresh pedal bin liner and a fresh sharps container. Assembly plus complete labelling should take under a minute. If it takes longer because labels are stored away from the containers, move the labels — friction at setup is where labelling discipline dies.</p>

<h3>Reusable Container Protocols</h3>
<p>Where your organisation uses re-usable sharps containers, your protocol must assure safe use and reprocessing: who exchanges containers, how full ones are transported and decontaminated, what evidence of reprocessing is retained, and how the audit trail works. File the protocol with your waste documentation and review it with the contractor annually.</p>

<div class="callout callout-info">
<h3>Module 12 Complete</h3>
<p>You can now specify compliant containers, run the swan-neck and labelling routines correctly, and audit labelling across your setting. Module 13 turns to the audit programme that proves all of this works.</p>
</div>'),

  ('Consignment Notes, Transfer Notes, and Waste Documentation',
   'The Documentation System: Consignment Notes and Transfer Notes', 20, 1,
'<h2>Paperwork Is the Compliance</h2>
<p>In waste law, what you cannot show, you cannot prove. Every waste movement needs the correct document: waste transfer notes for non-hazardous transfers and consignment notes for hazardous waste. Consignment notes must include a <strong>full written description of the waste including the correct EWC code, segregation method, and quantities</strong>, and hazardous waste consignment notes track the waste from producer through collection to disposal.</p>

<div class="callout callout-info">
<h3>Retention</h3>
<p>Records must be maintained for the mandatory period — <strong>typically three years for hazardous waste consignment notes</strong>. Retention is not optional archiving: an inspector who cannot see the notes treats the transfers as undocumented.</p>
</div>

<h3>What a Consignment Note Actually Describes</h3>
<table>
<thead>
<tr><th>Field</th><th>Where It Comes From</th></tr>
</thead>
<tbody>
<tr><td>Producer and premises</td><td>Your organisation and the collection address</td></tr>
<tr><td>Full written description</td><td>Your streams as segregated — accurate naming matters</td></tr>
<tr><td>EWC / List of Waste codes</td><td>Classification of each stream (e.g. 18 01 xx healthcare codes)</td></tr>
<tr><td>Quantity</td><td>Weights or counts from the collection</td></tr>
<tr><td>Carrier and destination</td><td>Registered carrier; permitted treatment facility</td></tr>
</tbody>
</table>

<h3>EWC and List of Waste Codes</h3>
<p>Healthcare wastes sit mainly in the 18 01 xx (waste from natal care, diagnosis, treatment or prevention of disease in humans) chapter, with offensive-type wastes and municipal fractions in other chapters (e.g. 20 03 01 mixed municipal waste). Some wastes carry two or more LoW codes — mirror entries where classification depends on the waste''s properties. If you receive or move multi-coded wastes, <strong>all</strong> relevant LoW codes must appear on the consignment note or transfer note, and any site handling them must be permitted for all of the individually identified codes.</p>

<div class="callout callout-warning">
<h3>The Description Drift Problem</h3>
<p>Descriptions decay: a new stream is added on the ground and the consignment note still says what the contract said three years ago. Mismatched descriptions are a classic audit and inspection finding — and they undermine your pre-acceptance audit too. Reconcile documents against actual streams at least annually and after every contract or service change.</p>
</div>

<h3>Who Does What</h3>
<ul>
<li><strong>Producer (you):</strong> accurate descriptions, correct codes, quantities, retention</li>
<li><strong>Carrier:</strong> registered transport; notes completed and copies returned</li>
<li><strong>Receiver:</strong> permitted facility; acceptance or rejection recorded</li>
</ul>
<p>Your Duty of Care means you verify the other parties: check carrier registration and the receiving facility''s permit (Module 15 covers the audit of the whole chain).</p>'),

  ('Consignment Notes, Transfer Notes, and Waste Documentation',
   'Codes, Quantities, and Record-Keeping in Practice', 15, 2,
'<h2>Getting Descriptions Right at Source</h2>
<p>Consignment note quality is decided before the carrier arrives — by how well your streams are named, coded, and counted. This lesson works through the practical mechanics.</p>

<h3>Worked Examples</h3>
<h4>A routine mixed clinical waste collection from a clinic</h4>
<p>The note should describe each stream collected: infectious soft waste (orange), infectious waste for incineration (yellow), offensive/hygiene waste (tiger), sharps by container colour, plus quantities for each. A single "clinical waste" line covering four physically separate streams is a description failure waiting for an audit.</p>

<h4>A cytotoxic collection</h4>
<p>Hazardous waste: consignment note with the specific description and codes for cytotoxic-contaminated items, quantities, and the permitted destination for high-temperature incineration. Retain for three years.</p>

<h4>Offensive waste in volume (care home example)</h4>
<p>Describe as offensive/hygiene waste with the applicable code — not as municipal waste. The description must match the reality that this stream is healthcare-derived and segregated at source.</p>

<h4>Multi-coded waste</h4>
<p>Where a stream''s classification depends on properties (mirror entries), both/all relevant codes appear on the note. If your organisation passes such waste on internally between sites, every relevant code travels on the paperwork.</p>

<div class="callout callout-warning">
<h3>Quantities: Estimate Honestly</h3>
<p>Where weights are not measured, use your contractor''s documented conversion approach (bag counts to weights) consistently, and state the method. An estimate that always rounds conveniently downward is a finding; a consistent, documented estimation method is normal practice.</p>
</div>

<h3>The Record-Keeping System</h3>
<table>
<thead>
<tr><th>Record</th><th>Retention</th><th>Organisation Tip</th></tr>
</thead>
<tbody>
<tr><td>Hazardous waste consignment notes</td><td>Three years (mandatory period)</td><td>Chronological folder or digital archive per site; index by date and carrier</td></tr>
<tr><td>Waste transfer notes (non-hazardous)</td><td>Per current requirements — commonly held for at least two years</td><td>Annual note where applicable, with supporting collections listed</td></tr>
<tr><td>Pre-acceptance audit reports</td><td>Current version plus history</td><td>Kept with the contract file; consistent with consignment descriptions</td></tr>
<tr><td>Carrier registration checks</td><td>Each check dated</td><td>Screenshot/printout filed at check time</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Five-Minute Test</h3>
<p>Can you produce, within five minutes: your last three consignment notes, the current transfer note covering non-hazardous streams, and your pre-acceptance audit report? If not, the system — not the storage — needs redesign. Inspectors ask for documents in minutes, not days.</p>
</div>

<h3>Digital or Paper — Either, Consistently</h3>
<ul>
<li>Paper: one folder per site, chronological, indexed; duplicates of carrier copies filed on receipt</li>
<li>Digital: scanned into a dated folder structure with consistent filenames; backups confirmed</li>
<li>Hybrid: define which system is authoritative — two half-systems equal no system</li>
</ul>'),

  ('Consignment Notes, Transfer Notes, and Waste Documentation',
   'The Documentation Checklist and Inspection File', 15, 3,
'<h2>Building the File Inspectors Ask For</h2>
<p>This lesson assembles the documentation module into a checklist and a filing structure you can stand up in a day.</p>

<h3>The Documentation Checklist</h3>
<ol>
<li><strong>Every collection documented:</strong> consignment notes for hazardous streams, transfer notes for non-hazardous — nothing moved on a handshake</li>
<li><strong>Descriptions accurate:</strong> streams named as they actually are; EWC/LoW codes correct; multi-coded wastes carry all relevant codes</li>
<li><strong>Quantities recorded</strong> by a consistent, stated method</li>
<li><strong>Retention respected:</strong> three years for hazardous consignment notes; nothing destroyed early</li>
<li><strong>Carrier verified:</strong> registration checked and filed at first collection and periodically after</li>
<li><strong>Pre-acceptance audit current</strong> and consistent with the descriptions on your notes</li>
<li><strong>Container labelling matches paperwork</strong> — origins and streams line up</li>
<li><strong>Rejections and incidents documented</strong> with resolutions</li>
</ol>

<h3>Filing Structure (Physical or Digital)</h3>
<table>
<thead>
<tr><th>Section</th><th>Contents</th><th>Update Frequency</th></tr>
</thead>
<tbody>
<tr><td>1. Contracts</td><td>Waste contract, carrier details, permits</td><td>On change</td></tr>
<tr><td>2. Consignment notes</td><td>Hazardous transfers, chronological, indexed</td><td>Every collection</td></tr>
<tr><td>3. Transfer notes</td><td>Non-hazardous transfers</td><td>Annually/every collection</td></tr>
<tr><td>4. Audits</td><td>Pre-acceptance and internal audit reports</td><td>Per audit schedule</td></tr>
<tr><td>5. Checks</td><td>Carrier registration verifications, dated</td><td>At checks</td></tr>
<tr><td>6. Incidents</td><td>Rejections, spillages, injuries, resolutions</td><td>On occurrence</td></tr>
</tbody>
</table>

<h3>Drill: The Random Retrieval</h3>
<p>Ask a colleague to pick any date from the last twelve months. Your task: produce that month''s consignment and transfer documentation in under five minutes. Run this quarterly. The first run exposes the gaps; the third run proves the system.</p>

<h3>The Annual Reconciliation</h3>
<p>Once a year, lay three things side by side: your streams as operated (Module 11''s station reality), your container labelling, and your consignment/transfer descriptions. Where they diverge — a stream described as something it no longer is, a code that changed, a volume line that never matches — correct the paperwork and retrain the ground in the same week. Divergence never resolves itself.</p>

<div class="callout callout-info">
<h3>Module 14 Complete</h3>
<p>You can now specify consignment and transfer documentation accurately, code and describe your streams correctly, and maintain a file that answers inspectors in minutes. Module 15 covers the partners on the other end of those documents — carriers and treatment facilities.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'certificate-healthcare-waste-management-htm-07-01'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );
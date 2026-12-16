/*
====================================================================
 Migration: 20261217111440_duty_lessons_modules_1_4.sql
 Course:    duty-of-care-waste-transfer-notes
            (Duty of Care & Waste Transfer Notes Explained)

 PURPOSE:
   Populates the lesson content for Modules 1 to 4 of the Duty of
   Care & Waste Transfer Notes course. Each module receives exactly
   three lessons (durations 20/15/15 minutes, display_order 1/2/3).

 CHANGES:
   - Module 1: "The Duty of Care Explained: Who It Applies To and
     What It Requires" - 3 lessons.
   - Module 2: "Waste Transfer Notes: What They Are and When They
     Are Required" - 3 lessons.
   - Module 3: "Completing a Waste Transfer Note: Required
     Information and Common Errors" - 3 lessons.
   - Module 4: "Describing Waste Accurately: EWC Codes, SIC Codes,
     and Waste Classification" - 3 lessons.
   Total: 12 lesson rows inserted.

 IDEMPOTENCY:
   Modules are matched by course slug + exact module title. A lesson
   is only inserted where no existing lesson with the same title
   exists for that module (WHERE NOT EXISTS), so re-running this
   migration inserts nothing and changes nothing.

 NOTES:
   - No transaction wrapper (no BEGIN/COMMIT); applied via the
     Supabase migration runner.
   - All lesson content is authored HTML following the Waste
     Institute callout and heading conventions.
====================================================================
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES

('The Duty of Care Explained: Who It Applies To and What It Requires',
'The Legal Foundation: EPA 1990 Section 34 and the Duty of Care',
20, 1,
'<h2>Where the Duty of Care Comes From</h2>
<p>Every organisation that produces, keeps, carries, treats or disposes of waste in the United Kingdom operates under one central legal obligation: the <strong>duty of care</strong>. That duty is set out in <strong>section 34 of the Environmental Protection Act 1990</strong> (EPA 1990), and it is the foundation on which every transfer note, consignment note and carrier check covered in this course ultimately rests. It applies to healthcare waste producers of every size: GP surgeries, dental practices, care homes, podiatry and physiotherapy clinics, tattoo and piercing studios, beauty premises and veterinary practices.</p>
<p>Section 34 applies to <em>any person who imports, produces, carries, keeps, treats or disposes of controlled waste, or who acts as a waste broker</em>. You do not need to be a large organisation to be caught: a single-practitioner clinic is under precisely the same duty as an NHS trust, and there is no minimum quantity below which the duty falls away.</p>
<h3>What &quot;All Reasonable Steps&quot; Actually Means</h3>
<p>The modern test, introduced through the Waste (England and Wales) Regulations 2011 and their equivalents in Scotland, Wales and Northern Ireland, requires waste holders to take <strong>all reasonable steps</strong> and exercise <strong>all reasonable care</strong> to ensure that:</p>
<ul>
<li>waste is transferred only to an <strong>authorised person</strong> — in practice, a carrier registered on the relevant public register;</li>
<li>every transfer is accompanied by a <strong>written description</strong> of the waste, sufficient to enable its safe handling and onward treatment;</li>
<li>waste is <strong>kept securely</strong> while it remains on your premises; and</li>
<li><strong>records</strong> of every transfer are retained for the statutory retention period.</li>
</ul>
<p>The word &quot;reasonable&quot; matters enormously. Regulators do not expect perfection, but they do expect a documented, consistent system: checks completed before a carrier is engaged, accurate descriptions of everything that leaves site, and paperwork that can be produced on request.</p>
<table>
<thead><tr><th>Statutory requirement under s.34</th><th>What it means in a healthcare setting</th></tr></thead>
<tbody>
<tr><td>Transfer only to authorised persons</td><td>Verify the carrier&apos;s registration on the public register before the first collection, and record the check</td></tr>
<tr><td>Provide a written description</td><td>Accurate waste description and EWC code on every waste transfer note</td></tr>
<tr><td>Keep waste securely</td><td>Lidded, UN-approved containers, stored in a dedicated, secure area pending collection</td></tr>
<tr><td>Retain records</td><td>Transfer notes kept for two years; consignment notes kept for three years</td></tr>
</tbody>
</table>
<div class="callout callout-warning">
<h3>The Duty Cannot Be Delegated</h3>
<p>Engaging a licensed waste contractor does not transfer your legal responsibility to them. Even where a contractor handles everything, your organisation remains a waste producer with its own duty of care. A contract clause saying the contractor takes full responsibility has no effect on your statutory position.</p>
</div>
<div class="callout callout-danger">
<h3>Breach Is a Criminal Offence</h3>
<p>Failure to comply with section 34 is a criminal offence. Conviction can bring an unlimited fine, and fixed penalty notices may be offered in appropriate cases as an alternative to prosecution. Neither outcome is confined to carriers: producers are prosecuted regularly for transferring waste to unregistered carriers or for misdescribing waste.</p>
</div>
<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You now understand the legal foundation of the duty of care: section 34 of the EPA 1990, the meaning of &quot;all reasonable steps&quot;, and the four practical obligations it creates. In the next lesson we look at precisely who within and around your organisation counts as a waste producer, holder or broker — because identifying your role is the first step in evidencing compliance.</p>
</div>'),

('The Duty of Care Explained: Who It Applies To and What It Requires',
'Who Counts as a Waste Producer, Holder and Broker in a Healthcare Setting',
15, 2,
'<h2>The Cast of the Waste Chain</h2>
<p>The duty of care attaches to <em>roles</em>, not to job titles, and a single organisation can hold more than one role at once. Understanding which role you occupy in any given transaction determines exactly which obligations you must meet.</p>
<ul>
<li><strong>Producer</strong> — the person whose activities produce the waste. In a healthcare context, this is the practice, clinic or premises generating clinical waste through its own activities, including the treatment of patients.</li>
<li><strong>Holder</strong> — the producer, or any other person who is in possession of the waste. If waste from three practices is consolidated in a shared bin store, whoever controls that store is a holder of the combined waste.</li>
<li><strong>Carrier</strong> — anyone who transports waste in the course of a business. Registered carriers appear on the public register held by the Environment Agency (or NRW, SEPA or NIEA as appropriate).</li>
<li><strong>Broker</strong> — someone who arranges waste transfers between other parties without necessarily touching the waste. Brokers dealing with healthcare waste must also be registered.</li>
</ul>
<table>
<thead><tr><th>Role</th><th>Healthcare example</th><th>Core obligation</th></tr></thead>
<tbody>
<tr><td>Producer</td><td>A dental practice generating sharps and amalgam waste</td><td>Correct classification, secure storage, authorised transfer, records</td></tr>
<tr><td>Holder</td><td>A health centre managing a communal waste store used by several practices</td><td>Secure containment and accurate description of consolidated waste</td></tr>
<tr><td>Carrier</td><td>A clinical waste collection company</td><td>Registration, correct transport documentation, delivery to a permitted site</td></tr>
<tr><td>Broker</td><td>An intermediary arranging collections for a group of clinics</td><td>Registration as a broker and accurate transfer documentation</td></tr>
</tbody>
</table>
<h3>Shared Premises and Multiple Producers</h3>
<p>Multi-tenant health centres and beauty salons within shared buildings raise a common trap. Each practice remains the <strong>producer of its own waste</strong>. Where waste is combined into one container, each producer still needs its own transfer documentation or a properly structured multi-producer arrangement — the existence of a shared bin does not dissolve anyone&apos;s individual duty.</p>
<div class="callout callout-info">
<h3>Waste from Patient Treatment Belongs to the Practice</h3>
<p>Materials produced as a result of treating a patient — dressings, sharps, used gloves — are the producer&apos;s waste, not the patient&apos;s. The practice is responsible for classifying, storing and documenting them from the moment they are discarded, even though they originated in a patient&apos;s care.</p>
</div>
<div class="callout callout-warning">
<h3>Beware Inadvertent Brokerage</h3>
<p>If your organisation routinely arranges waste collections for other businesses — for example, a salon group head office booking collections for individual branches — you may be acting as a waste broker. Brokers must be registered, and an unregistered broker exposes every producer in the chain to enforcement risk.</p>
</div>
<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You can now identify whether your organisation is acting as a producer, holder, carrier or broker — often more than one at once — and you understand why shared premises create shared risks. Next, we move to the document that sits at the heart of every lawful transfer: the waste transfer note, what it is, and when you are legally required to have one.</p>
</div>'),

('The Duty of Care Explained: Who It Applies To and What It Requires',
'The Four Practical Obligations and How to Evidence Each One',
15, 3,
'<h2>From Statute to Daily Practice</h2>
<p>Section 34 of the EPA 1990, read with the Waste (England and Wales) Regulations 2011, resolves into four practical obligations. When the Environment Agency inspects a healthcare waste producer, it is these four things — and the evidence behind them — that are examined.</p>
<table>
<thead><tr><th>Obligation</th><th>Evidence an inspector expects</th><th>Typical failure seen in practice</th></tr></thead>
<tbody>
<tr><td>Secure containment and storage</td><td>UN-approved containers, closed lids, a designated storage area protected from weather and unauthorised access</td><td>Overfull sharps bins, open sacks in a corridor, waste left outside without security</td></tr>
<tr><td>Accurate waste description</td><td>EWC codes and full descriptions on every transfer note matching the waste actually in the bins</td><td>Generic &quot;clinical waste&quot; labels with no EWC code, or codes copied from a contractor template</td></tr>
<tr><td>Transfer to authorised persons</td><td>A dated record of the carrier registration check on the public register</td><td>A carrier engaged years ago and never re-checked, or no record of the check at all</td></tr>
<tr><td>Complete record keeping</td><td>Transfer notes retained for two years, consignment notes for three, retrievable on request</td><td>Paperwork held only by the contractor, with no copies on the producer&apos;s file</td></tr>
</tbody>
</table>
<h3>Evidence Beats Assertion</h3>
<p>Regulators assess the <em>documentation</em>, not intentions. If your organisation does all the right things but cannot produce records, an inspector is entitled to conclude the duty has not been met. Every obligation above should map to a document, a named person and a review date.</p>
<div class="callout callout-warning">
<h3>The Chain Extends Beyond Your Gate</h3>
<p>Reasonable care includes asking where your waste ultimately goes. A producer who hands waste to a registered carrier has met the immediate obligation, but persistent ignorance of the downstream destination — particularly where rates are suspiciously cheap — has been treated by courts as a failure to exercise all reasonable care.</p>
</div>
<div class="callout callout-info">
<h3>HTM 07-01 Context</h3>
<p>For NHS and NHS-aligned settings, <strong>HTM 07-01 (Safe Management of Healthcare Waste)</strong> translates these statutory obligations into operational detail: waste stream segregation, colour-coded containers and audit tools. It is guidance rather than statute, but following it is strong evidence that all reasonable steps are being taken.</p>
</div>
<h3>Practical Exercise: Map Your Duty of Care</h3>
<ol>
<li>Draw a simple flow diagram of every waste stream leaving your premises, from point of production to collection point.</li>
<li>Against each stream, note: the EWC code used, the container type, the storage location, the carrier name and their registration number.</li>
<li>Identify one stream where you cannot currently produce supporting evidence — that is your first compliance gap to close.</li>
</ol>
<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>This module has covered the statutory foundation of the duty of care: who the law applies to, the four practical obligations, and the evidence required for each. You should now be able to map your own organisation against all four obligations. Module 2 turns to the first key document: what a waste transfer note actually is, and when one is legally required.</p>
</div>'),

('Waste Transfer Notes: What They Are and When They Are Required',
'What a Waste Transfer Note Is and What It Must Achieve',
20, 1,
'<h2>The Document Behind Every Lawful Transfer</h2>
<p>A <strong>waste transfer note</strong> (WTN) is the legal document that records the transfer of non-hazardous waste from one party to another. Its requirement flows directly from the duty of care in section 34 of the EPA 1990 and the Waste (England and Wales) Regulations 2011: a holder transferring waste must prepare a written description of it and ensure the transfer is properly documented.</p>
<p>Three things a WTN must achieve:</p>
<ul>
<li><strong>Evidence of authorised transfer</strong> — it records who transferred the waste, to whom, and confirms the receiving carrier is registered.</li>
<li><strong>A description sufficient for safe handling</strong> — anyone receiving the waste, from the collection operative to the treatment site, must be able to tell what it is and handle it safely.</li>
<li><strong>A traceable chain of custody</strong> — if waste is later found fly-tipped, the WTN is the producer&apos;s primary defence that they transferred it lawfully.</li>
</ul>
<table>
<thead><tr><th>WTN element</th><th>Purpose</th><th>Why inspectors care</th></tr></thead>
<tbody>
<tr><td>Parties and addresses</td><td>Identifies transferor (you) and transferee (the carrier)</td><td>Establishes who owed the duty at each point</td></tr>
<tr><td>Carrier registration number</td><td>Links the document to the public register</td><td>Confirms the transfer was to an authorised person</td></tr>
<tr><td>EWC code and description</td><td>Defines the waste precisely</td><td>Misdescription is itself a duty of care breach</td></tr>
<tr><td>Quantity and container type</td><td>Shows the volume and packaging of the load</td><td>Enables verification against the waste actually carried</td></tr>
</tbody>
</table>
<h3>Transfer Note or Consignment Note?</h3>
<p>A transfer note covers <strong>non-hazardous</strong> waste. Where waste is hazardous — for example infectious clinical waste — a <strong>hazardous waste consignment note</strong> is required instead, with additional tracking and retention obligations covered in Module 5. Confusing the two regimes is one of the most frequent documentation errors in healthcare settings.</p>
<div class="callout callout-info">
<h3>The WTN Protects You Most When Things Go Wrong Elsewhere</h3>
<p>Producers rarely need their transfer notes until something bad happens downstream: a load fly-tipped by a rogue carrier, or a treatment site found non-compliant. At that point a complete, accurately described WTN is the difference between a defensible position and a prosecution file.</p>
</div>
<div class="callout callout-warning">
<h3>A Delivery Note Is Not a Transfer Note</h3>
<p>Contractor schedules, invoices and bin delivery notes do not satisfy the duty of care. They usually lack the statutory description, EWC codes and registration details. If your only paperwork is an invoice, you do not have compliant documentation.</p>
</div>
<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You can now define the waste transfer note, state the three things it must achieve, and distinguish it from a consignment note. The next lesson addresses the trigger question every practice asks: when, exactly, is a transfer note required — every collection, or once a year?</p>
</div>'),

('Waste Transfer Notes: What They Are and When They Are Required',
'When a Transfer Note Is Required: Every Movement Off Site',
15, 2,
'<h2>One Transfer, One Document</h2>
<p>The default rule is simple: <strong>a waste transfer note is required for every movement of non-hazardous waste from your premises</strong>. Each collection by a registered carrier is a separate transfer and, absent a valid season ticket, needs its own documentation. There is no exemption based on volume — a single small bag of offensive waste is transferred just as formally as a full consignment.</p>
<table>
<thead><tr><th>Collection pattern</th><th>Documentation required</th></tr></thead>
<tbody>
<tr><td>Ad hoc one-off collection</td><td>A single waste transfer note for that collection</td></tr>
<tr><td>Regular scheduled collections of identical waste</td><td>A season ticket (annual transfer note) covering the agreement, renewed every 12 months</td></tr>
<tr><td>Occasional deep-clear or project waste on top of a season ticket</td><td>A separate WTN for the additional movement if it falls outside the season ticket&apos;s waste types or frequency</td></tr>
<tr><td>Movement within your own premises</td><td>No WTN needed — the duty of care documentation obligation arises on transfer between parties, not internal moves</td></tr>
</tbody>
</table>
<h3>What Counts as a &quot;Movement&quot;</h3>
<p>A movement is the handing of waste from one party to another. Loading your own waste into your own vehicle to take it to a permitted site is still a transfer to yourself and, as a registered carrier would be required for business transport, needs documentation too. Handing waste to a neighbour&apos;s skip without paperwork is a transfer without a note — an offence.</p>
<div class="callout callout-info">
<h3>Season Tickets Preview</h3>
<p>Where collections repeat with the same parties, same waste and same frequency, Module 6 explains the season ticket: a single annual transfer note covering multiple movements. Even then, each collection still happens under that ticket&apos;s terms, and the ticket must be reviewed at least every 12 months.</p>
</div>
<div class="callout callout-warning">
<h3>Frequent Inspection Trigger</h3>
<p>A common enforcement scenario: a practice holds one transfer note from three years ago and assumes it covers ongoing collections. Inspectors treat collections after the note&apos;s validity as undocumented transfers — a live duty of care breach, remedied only by immediate correction and a full paper trail.</p>
</div>
<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You now know that every off-site movement needs a transfer note unless covered by a valid season ticket, and that internal moves and invoices are not substitutes. Next: the different formats documentation can take — written, electronic, and multi-producer — and who must sign what.</p>
</div>'),

('Waste Transfer Notes: What They Are and When They Are Required',
'Written, Electronic and Multi-Producer Transfer Notes: Formats and Signatures',
15, 3,
'<h2>Paper, Pixels and Shared Collections</h2>
<p>The law requires a transfer note in <strong>written form</strong>, but that does not mean paper. Electronic transfer notes are fully acceptable provided the document contains all required information, is kept in a durable form capable of being retrieved, and can be produced to the regulator on request. Many clinical waste contractors operate customer portals for exactly this purpose; the producer&apos;s obligation is to keep their own retrievable copy, not to rely on the contractor&apos;s portal alone.</p>
<table>
<thead><tr><th>Format</th><th>Requirements</th><th>Producer&apos;s action</th></tr></thead>
<tbody>
<tr><td>Paper duplicate-book WTN</td><td>Signed by both parties at transfer; carbon copy retained</td><td>File the producer copy immediately; check both signatures present</td></tr>
<tr><td>Electronic WTN (portal or PDF)</td><td>All statutory fields completed; stored durably and retrievable</td><td>Download and archive copies; do not depend solely on contractor systems</td></tr>
<tr><td>Season ticket (annual WTN)</td><td>Covers repeated identical transfers; reviewed every 12 months</td><td>Hold the ticket, plus a per-collection record confirming each movement occurred</td></tr>
</tbody>
</table>
<h3>Who Signs and When</h3>
<p>On a standard WTN, the <strong>transferor</strong> (the producer) and the <strong>transferee</strong> (the receiving carrier) each sign. The transferor&apos;s signature is the legally significant one for duty of care purposes: it confirms you have described the waste accurately and believe the recipient is authorised. Unsigned notes — a surprisingly common finding — are incomplete documents that offer no defence.</p>
<h3>Multi-Producer Rounds</h3>
<p>Where one carrier collects from many small producers on a round (common for beauty premises and clinics), documentation can be structured so each producer is named and identified on the note. Each producer must still be able to show their waste was described and transferred lawfully — being &quot;on a round&quot; is not, by itself, a defence.</p>
<div class="callout callout-warning">
<h3>Signature Discipline</h3>
<p>Train staff that whoever hands waste to the carrier must confirm the note is completed and signed before the vehicle leaves. A lorry driving away with unsigned paperwork has left your premises with an undocumented transfer.</p>
</div>
<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>This module has covered what a WTN is, when one is required, and the acceptable formats and signatures. You should now know to retain retrievable copies and to insist on signed documents at the point of collection. Module 3 gets practical: the exact fields every transfer note must carry, and the errors inspectors see most often.</p>
</div>'),

('Completing a Waste Transfer Note: Required Information and Common Errors',
'The Required Fields on a Waste Transfer Note, Field by Field',
20, 1,
'<h2>What Must Appear on the Note</h2>
<p>Whether paper or electronic, every waste transfer note must carry a defined set of information. Missing fields are not technicalities: an incomplete note fails to document the transfer, and both parties to it are exposed.</p>
<table>
<thead><tr><th>Required field</th><th>What to enter</th><th>Common mistake</th></tr></thead>
<tbody>
<tr><td>Transferor details</td><td>Full name and address of your organisation (the producer)</td><td>Using a head-office address that does not match the producing premises</td></tr>
<tr><td>Transferee details</td><td>Full name and address of the receiving carrier or dealer</td><td>Naming the parent company rather than the actual registered carrier</td></tr>
<tr><td>Carrier/broker registration numbers</td><td>The registration number shown on the public register for the vehicle operator collecting the waste</td><td>Left blank, or carrying a lapsed number nobody has re-checked</td></tr>
<tr><td>Description of the waste</td><td>The waste type in plain words — e.g. &quot;offensive/hygiene waste from a dental practice&quot;</td><td>Vague wording such as &quot;waste&quot; or &quot;general rubbish&quot;</td></tr>
<tr><td>EWC (List of Waste) codes</td><td>The correct six-digit code(s), e.g. 18 01 03*, 18 01 04, 20 03 01</td><td>Copied default codes that do not match the actual bins collected</td></tr>
<tr><td>Quantity</td><td>Number of containers and approximate weight or volume</td><td>&quot;One load&quot; with no usable measure</td></tr>
<tr><td>Physical form and packaging</td><td>Solid/liquid/paste; UN-approved container, sack, etc.</td><td>Form left unticked or inconsistent with the container used</td></tr>
<tr><td>SIC code of the transferor</td><td>The Standard Industrial Classification code for your activity</td><td>Outdated or guessed codes</td></tr>
<tr><td>Place, date and time of transfer</td><td>Where and when the waste changed hands</td><td>Pre-dated or post-dated paperwork from bulk-signed books</td></tr>
<tr><td>Signatures</td><td>Transferor and transferee signatures</td><td>One or both signatures missing</td></tr>
</tbody>
</table>
<div class="callout callout-info">
<h3>SIC Codes: Where to Find Yours</h3>
<p>Your SIC (Standard Industrial Classification) code describes your business activity — for example, general medical practice activities has its own SIC code, as do dental practice and hairdressing activities. The official SIC 2007 list is published by Companies House and the Office for National Statistics; use the code that genuinely matches your activity rather than a contractor&apos;s default.</p>
</div>
<div class="callout callout-warning">
<h3>Completeness Is Checked Against Reality</h3>
<p>Inspectors compare transfer notes with what is actually on site: container types, waste streams and quantities. A perfectly worded note describing waste that does not match the bins is treated as a misdescription, not a clerical slip.</p>
</div>
<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now list every field a compliant transfer note must carry and the mistake most often made in each. The next lesson catalogues the errors that appear most frequently in enforcement files — and, more importantly, how each is fixed.</p>
</div>'),

('Completing a Waste Transfer Note: Required Information and Common Errors',
'The Ten Most Common Transfer Note Errors and How to Correct Them',
15, 2,
'<h2>Errors Inspectors Actually Find</h2>
<p>Duty of care enforcement files show the same documentation errors repeatedly. Learning to recognise them is the fastest route to avoiding them.</p>
<table>
<thead><tr><th>#</th><th>Common error</th><th>How to correct it</th></tr></thead>
<tbody>
<tr><td>1</td><td>Vague description with no EWC code</td><td>Amend the template; require code and full description before signature</td></tr>
<tr><td>2</td><td>Wrong EWC code for the stream collected</td><td>Reconcile codes against each bin type on site with the contractor</td></tr>
<tr><td>3</td><td>Missing carrier registration number</td><td>Verify on the public register and complete the field before collection</td></tr>
<tr><td>4</td><td>Registration not re-checked for years</td><td>Diarise an annual register check; keep dated evidence</td></tr>
<tr><td>5</td><td>Missing signatures</td><td>Refuse collection until the note is signed by both parties</td></tr>
<tr><td>6</td><td>Quantity recorded as &quot;one load&quot;</td><td>Record container counts and approximate weight</td></tr>
<tr><td>7</td><td>SIC code missing or wrong</td><td>Look up the correct SIC 2007 code and fix all templates</td></tr>
<tr><td>8</td><td>Stale season ticket still in use</td><td>Review and renew at 12 months; re-describe the waste</td></tr>
<tr><td>9</td><td>Hazardous waste documented on a WTN</td><td>Move infectious/sharps/cytotoxic streams onto consignment notes</td></tr>
<tr><td>10</td><td>Copies held only by the contractor</td><td>Download or copy every note into your own two-year compliance file</td></tr>
</tbody>
</table>
<div class="callout callout-danger">
<h3>Misdescription Harms Both Parties</h3>
<p>When waste is described inaccurately, both the producer and the carrier can commit an offence. The producer&apos;s signature on a misdescribed note is treated as their own misstatement — &quot;the contractor filled it in&quot; is not a defence.</p>
</div>
<div class="callout callout-warning">
<h3>Correcting a Retrospective Gap</h3>
<p>If you discover old collections were undocumented, do not back-date paperwork — creating false records is a separate offence. Instead, document the finding, fix the process, renew the arrangements, and retain a dated internal note showing the correction. Honest remediation is treated far more favourably than fabrication.</p>
</div>
<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now spot the ten most common transfer note errors and know the correction for each, including the correct way to remediate historical gaps. The final lesson of this module covers the skill that prevents most of these errors at source: writing waste descriptions that stand up to inspection.</p>
</div>'),

('Completing a Waste Transfer Note: Required Information and Common Errors',
'Writing Waste Descriptions That Stand Up to Inspection',
15, 3,
'<h2>The Description Is the Heart of the Note</h2>
<p>The written description must be sufficient to enable the waste to be <strong>handled safely and treated appropriately</strong> by everyone in the chain. A compliant description typically combines three elements: the <strong>type</strong> of waste, the <strong>activity or source</strong> that produced it, and the correct <strong>EWC code</strong>.</p>
<table>
<thead><tr><th>Poor description</th><th>Compliant description</th></tr></thead>
<tbody>
<tr><td>&quot;Clinical waste&quot;</td><td>&quot;Infectious clinical waste (sharps) from dental treatment — 18 01 03*&quot;</td></tr>
<tr><td>&quot;Black bag waste&quot;</td><td>&quot;Mixed municipal waste from a physiotherapy clinic — 20 03 01&quot;</td></tr>
<tr><td>&quot;Hygiene bags, as normal&quot;</td><td>&quot;Offensive/hygiene waste from treatment rooms — 18 01 04 (non-hazardous)&quot;</td></tr>
<tr><td>&quot;General rubbish plus some medical stuff&quot;</td><td>Split into separate lines, one per stream, each with its own code and quantity</td></tr>
</tbody>
</table>
<h3>Principles for Writing Descriptions</h3>
<ul>
<li><strong>One line per stream.</strong> If the collection includes sharps, dressings and domestic-type waste, each is described and coded separately.</li>
<li><strong>Say the source activity.</strong> &quot;From dental treatment&quot; tells the treatment site what to expect; &quot;from our clinic&quot; tells them nothing.</li>
<li><strong>Never soften hazardous waste.</strong> Describing infectious waste as &quot;hygiene waste&quot; to save money is misdescription — an offence, not a saving.</li>
<li><strong>Match the code to the words.</strong> A description of infectious waste with a non-hazardous code fails on inspection, whatever the paperwork says.</li>
<li><strong>Keep quantities honest.</strong> Counts of containers and approximate weights let the downstream site reconcile the load.</li>
</ul>
<div class="callout callout-warning">
<h3>Marketing Language Has No Place on a WTN</h3>
<p>Terms like &quot;eco waste&quot;, &quot;energy waste&quot; or contractor product names are not waste descriptions. If a contractor&apos;s template uses them, ask for the underlying EWC codes and full descriptions in writing.</p>
</div>
<div class="callout callout-info">
<h3>Testing Your Description</h3>
<p>A useful test: could a person who has never seen your premises handle each waste stream safely, and decide its treatment route, using only your description? If not, the description is not sufficient for the purposes of the duty of care.</p>
</div>
<h3>Practical Exercise: Rewrite Three Descriptions</h3>
<ol>
<li>Take the last three transfer notes or collection documents your organisation received.</li>
<li>Score each description against the test above: does it state type, source activity and EWC code, and could a stranger handle the waste safely?</li>
<li>Rewrite any failing descriptions in the compliant format shown in the table, and send the corrected wording to your contractor for use on future notes.</li>
</ol>
<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>Module 3 has taken you through every required field, the ten most common errors, and the craft of writing compliant descriptions. You should now be able to audit your own paperwork against these standards. Module 4 examines the classification system underneath it all: EWC codes, SIC codes and waste classification.</p>
</div>'),

('Describing Waste Accurately: EWC Codes, SIC Codes, and Waste Classification',
'Inside the List of Waste: Structure and Healthcare Chapter 18',
20, 1,
'<h2>How the EWC Is Organised</h2>
<p>The <strong>European Waste Catalogue</strong> — now the UK <strong>List of Waste</strong> — assigns every waste a six-digit code. The structure is hierarchical:</p>
<ul>
<li>The <strong>first two digits</strong> identify the chapter — the industry or source. Chapter 18 covers waste from human or animal health care; chapter 20 covers municipal wastes.</li>
<li>The <strong>middle two digits</strong> identify the subgroup — the type of waste within that industry.</li>
<li>The <strong>final two digits</strong> identify the specific waste.</li>
</ul>
<p>Codes marked with an <strong>asterisk</strong> (for example 18 01 03*) are <strong>hazardous</strong>. Chapter 18 also contains <em>mirror entries</em> — pairs of codes where the hazardous variant carries the asterisk and its non-hazardous twin does not, with the correct choice depending on the properties of the actual waste.</p>
<table>
<thead><tr><th>Code</th><th>Waste</th><th>Status</th></tr></thead>
<tbody>
<tr><td>18 01 01</td><td>Sharps (except 18 01 03)</td><td>Non-hazardous</td></tr>
<tr><td>18 01 02</td><td>Body parts and organs including blood bags</td><td>Non-hazardous</td></tr>
<tr><td>18 01 03*</td><td>Wastes whose collection and disposal is subject to special requirements to prevent infection</td><td>Hazardous</td></tr>
<tr><td>18 01 04</td><td>Wastes whose collection and disposal is not subject to special requirements (e.g. dressings, plaster casts, IV bags)</td><td>Non-hazardous</td></tr>
<tr><td>18 01 06</td><td>Chemicals other than those in 18 01 05</td><td>Non-hazardous</td></tr>
<tr><td>18 01 08*</td><td>Cytotoxic and cytostatic medicines</td><td>Hazardous</td></tr>
<tr><td>18 01 09</td><td>Medicines other than those in 18 01 08</td><td>Non-hazardous</td></tr>
</tbody>
</table>
<div class="callout callout-info">
<h3>Why the Code Drives Everything Else</h3>
<p>The EWC code determines whether a transfer note or a consignment note is needed, how the waste must be packed, which treatment route is lawful, and what it costs to dispose of. Getting the code wrong corrupts every document downstream of it.</p>
</div>
<div class="callout callout-warning">
<h3>Classification Is a Legal Decision, Not a Label</h3>
<p>Choosing between a mirror pair — such as 18 01 03* versus 18 01 04 — requires assessing the properties of the actual waste, not copying whatever the previous contractor used. Where the assessment is genuinely uncertain, take documented technical advice before describing the waste.</p>
</div>
<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>You now understand the six-digit structure of the List of Waste, the meaning of asterisked hazardous entries and mirror pairs, and the key chapter 18 healthcare codes. The next lesson moves to the municipal chapter — 20 01 xx and 20 03 xx — which is where many healthcare producers go wrong.</p>
</div>'),

('Describing Waste Accurately: EWC Codes, SIC Codes, and Waste Classification',
'Municipal and Mixed Codes in Healthcare Settings: 20 01 xx and 20 03 xx',
15, 2,
'<h2>Not Everything in a Clinic Is Chapter 18</h2>
<p>Healthcare producers generate streams that belong to <strong>chapter 20 (municipal wastes)</strong>: domestic-type waste from waiting rooms and staff areas, recyclables, and mixed municipal waste from general operations. Using a chapter 18 code for genuinely domestic waste — or, more dangerously, a chapter 20 code for clinical waste — misclassifies the waste and breaches the duty of care.</p>
<table>
<thead><tr><th>Code</th><th>Waste</th><th>Typical healthcare source</th></tr></thead>
<tbody>
<tr><td>20 01 01</td><td>Paper and cardboard</td><td>Waiting-room literature, packaging from consumables</td></tr>
<tr><td>20 01 02</td><td>Glass</td><td>Staff-area bottles and jars</td></tr>
<tr><td>20 01 21*</td><td>Fluorescent tubes and other mercury-containing waste</td><td>Lighting from any healthcare premises</td></tr>
<tr><td>20 01 27*</td><td>Paint, inks, adhesives and resins containing dangerous substances</td><td>Maintenance wastes, some tattoo and beauty studio consumables</td></tr>
<tr><td>20 01 32</td><td>Medicines other than those in 20 01 31*</td><td>Returned non-hazardous medicines in municipal-type settings</td></tr>
<tr><td>20 03 01</td><td>Mixed municipal waste</td><td>General waste from waiting rooms, offices and staff areas</td></tr>
</tbody>
</table>
<h3>Choosing Between Chapter 18 and Chapter 20</h3>
<p>The test is the <strong>properties of the waste and how it is produced</strong>, not the room it was discarded in. Waste produced as a direct result of healthcare treatment (dressings, IV bags, contaminated gloves) belongs in chapter 18. Domestic-type waste from the same premises that presents no infection or chemical risk belongs in chapter 20. This is why segregation at the point of disposal matters: once streams are mixed, the mixed stream must be classified as the worst constituent.</p>
<div class="callout callout-warning">
<h3>Mixing Upgrades the Classification</h3>
<p>If clinical waste finds its way into the general waste bags, the whole load is no longer genuinely 20 03 01. Either the contamination is removed before collection, or the documentation must honestly reflect the contaminated status — describing a visibly contaminated load as mixed municipal waste is misdescription.</p>
</div>
<div class="callout callout-info">
<h3>Special Municipal Codes to Watch</h3>
<p>Two chapter 20 codes catch healthcare producers out: <strong>20 01 21*</strong> for fluorescent tubes (hazardous, consignment-note territory) and <strong>20 01 27*</strong> for certain paints and adhesives used in maintenance or studio work. Both are hazardous codes hidden inside a non-hazardous chapter.</p>
</div>
<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>You can now distinguish chapter 18 clinical streams from chapter 20 municipal streams, name the key 20 01 xx and 20 03 xx codes, and explain why mixing streams upgrades classification. The final lesson of this module completes the classification picture with SIC codes and hazardous properties.</p>
</div>'),

('Describing Waste Accurately: EWC Codes, SIC Codes, and Waste Classification',
'SIC Codes, Hazardous Properties and Completing the Full Classification',
15, 3,
'<h2>Three Layers of a Complete Description</h2>
<p>A fully classified waste is described by <strong>EWC code</strong> (what it is), <strong>SIC code</strong> (what activity produced it) and — for hazardous wastes — its <strong>hazardous properties</strong> (why it is hazardous). Transfer notes require the first two; consignment notes and consignees commonly require evidence of the third.</p>
<h3>SIC Codes on the Transfer Note</h3>
<p>The SIC (Standard Industrial Classification, UK SIC 2007) code identifies the economic activity of the transferor. It is drawn from the official published list, and the code entered must genuinely match the producing activity — a dental practice uses the dental practice code, not a generic administrative code.</p>
<h3>Hazardous Properties: The HP Codes</h3>
<p>Hazardous wastes are classified by fifteen hazardous property codes, HP1 to HP15. The ones most relevant to healthcare waste include:</p>
<table>
<thead><tr><th>HP code</th><th>Hazardous property</th><th>Healthcare example</th></tr></thead>
<tbody>
<tr><td>HP 9</td><td>Infectious</td><td>Sharps and waste contaminated with body fluids requiring special requirements to prevent infection</td></tr>
<tr><td>HP 10</td><td>Toxic for reproduction</td><td>Cytotoxic and cytostatic medicines (18 01 08*)</td></tr>
<tr><td>HP 6</td><td>Acute toxicity</td><td>Certain waste medicines and chemicals</td></tr>
<tr><td>HP 14</td><td>Ecotoxic</td><td>Some disinfectants and chemical wastes</td></tr>
<tr><td>HP 15</td><td>Waste capable of exhibiting a hazardous property</td><td>Wastes that only show a hazard in particular conditions</td></tr>
</tbody>
</table>
<div class="callout callout-info">
<h3>The Classification Cascade</h3>
<p>Use the EWC code to decide hazardous or non-hazardous status first. For asterisked and mirror entries, assess the hazardous properties to fix the correct code. The final code then dictates the documentation regime: transfer note for non-hazardous, consignment note for hazardous.</p>
</div>
<div class="callout callout-warning">
<h3>Document Your Reasoning</h3>
<p>For mirror entries — the classic case being dressings split between 18 01 03* and 18 01 04 — keep a short written note of why your organisation classifies the stream as it does. A documented, reasoned decision is powerful evidence of all reasonable steps; an unexplained code copied from a template is not.</p>
</div>
<h3>Practical Exercise: Classify Six Streams</h3>
<ol>
<li>List the six main waste streams your organisation produces.</li>
<li>For each, assign the EWC code, confirm hazardous or non-hazardous status, and note the HP code(s) where relevant.</li>
<li>Look up your organisation&apos;s correct SIC 2007 code and compare it with what currently appears on your transfer notes.</li>
<li>Correct any mismatch and record the classification rationale in your compliance file.</li>
</ol>
<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>Module 4 has equipped you to navigate the List of Waste, apply chapter 18 and chapter 20 codes correctly, and complete a classification with SIC codes and hazardous properties. With classification mastered, Module 5 addresses the regime that governs your most dangerous streams: hazardous waste and consignment notes.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON m.title = l.module_title AND c.slug = 'duty-of-care-waste-transfer-notes'
WHERE NOT EXISTS (SELECT 1 FROM lessons existing WHERE existing.module_id = m.id AND existing.title = l.title);

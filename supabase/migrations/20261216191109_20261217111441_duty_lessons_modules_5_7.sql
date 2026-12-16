/*
====================================================================
 Migration: 20261217111441_duty_lessons_modules_5_7.sql
 Course:    duty-of-care-waste-transfer-notes
            (Duty of Care & Waste Transfer Notes Explained)

 PURPOSE:
   Populates the lesson content for Modules 5 to 7 of the Duty of
   Care & Waste Transfer Notes course. Each module receives exactly
   three lessons (durations 20/15/15 minutes, display_order 1/2/3).

 CHANGES:
   - Module 5: "Hazardous Waste and Consignment Notes: When They
     Are Required and How to Complete Them" - 3 lessons.
   - Module 6: "Season Tickets and Annual Waste Transfer Notes:
     When They Can Be Used" - 3 lessons.
   - Module 7: "Record Keeping: What to Keep, For How Long, and How
     to Organise It" - 3 lessons.
   Total: 9 lesson rows inserted.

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

('Hazardous Waste and Consignment Notes: When They Are Required and How to Complete Them',
'Hazardous Waste in Healthcare: The Consignment Note Regime',
20, 1,
'<h2>When the Rules Change: Hazardous Waste</h2>
<p>Module 2 covered the transfer note regime for non-hazardous waste. A parallel, stricter regime applies to <strong>hazardous waste</strong>: the consignment note system, established under the Hazardous Waste (England and Wales) Regulations 2005 and their equivalents elsewhere in the UK. In healthcare settings, the streams most commonly moving onto consignment notes include:</p>
<ul>
<li><strong>Infectious clinical waste</strong> classified as 18 01 03* — wastes whose collection and disposal is subject to special requirements to prevent infection (typically orange-bag and sharps streams assessed as infectious);</li>
<li><strong>Cytotoxic and cytostatic medicines</strong> (18 01 08*) — always hazardous, always consignment-note territory;</li>
<li><strong>Fluorescent tubes and batteries</strong> (20 01 21*, 20 01 33*) from premises maintenance;</li>
<li><strong>Waste medicines and chemicals</strong> classified hazardous after assessment.</li>
</ul>
<table>
<thead><tr><th>Regime</th><th>Applies to</th><th>Document</th><th>Retention</th></tr></thead>
<tbody>
<tr><td>Duty of care / transfer note</td><td>Non-hazardous waste</td><td>Waste transfer note (or season ticket)</td><td>2 years</td></tr>
<tr><td>Hazardous waste regime</td><td>Hazardous waste, including infectious clinical waste</td><td>Consignment note</td><td>3 years</td></tr>
</tbody>
</table>
<h3>Notification and Premises Registration</h3>
<p>Historically, premises producing more than 500 kg of hazardous waste in a year were required to <strong>notify</strong> as a hazardous waste producer with the environment regulator. That 500 kg threshold notification requirement no longer applies in England, but premises in Scotland and Northern Ireland may still need to register, and the principles of tracking remain. Whatever the jurisdiction, the operating rule for a healthcare producer is the same: know which of your streams are hazardous, and ensure every hazardous movement travels on a consignment note.</p>
<div class="callout callout-danger">
<h3>Sharps and Orange-Bag Waste Are Usually Hazardous</h3>
<p>Most practices find that their sharps and soft infectious clinical waste falls under 18 01 03* once properly assessed. If those streams have been travelling on transfer notes rather than consignment notes, the documentation has been non-compliant for every collection — a significant remediation task and a live enforcement risk.</p>
</div>
<div class="callout callout-info">
<h3>HTM 07-01 Alignment</h3>
<p>HTM 07-01 sets out how NHS-aligned organisations segregate and describe infectious waste, and its assessments feed directly into the classification decisions that decide whether 18 01 03* or 18 01 04 applies. Using HTM 07-01 methodology is strong evidence of reasonable steps.</p>
</div>
<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You can now identify which healthcare waste streams trigger the consignment note regime and understand the difference between the two documentation systems. The next lesson walks through the consignment note itself, part by part.</p>
</div>'),

('Hazardous Waste and Consignment Notes: When They Are Required and How to Complete Them',
'Completing a Consignment Note: Parts A, B and C Explained',
15, 2,
'<h2>The Three-Part Document</h2>
<p>A hazardous waste consignment note is structured in parts, each completed by a different party at a different stage of the movement. For a standard single movement from a healthcare producer:</p>
<table>
<thead><tr><th>Part</th><th>Completed by</th><th>Key content</th></tr></thead>
<tbody>
<tr><td>Part A — Notification</td><td>Consignor (the producer)</td><td>Producer and premises details, consignee (treatment site), waste description, EWC codes, quantity, hazardous property codes (HP), process generating the waste</td></tr>
<tr><td>Part B — Carrier</td><td>First carrier, and each subsequent carrier</td><td>Carrier name, registration number, vehicle registration, date and signature on collection</td></tr>
<tr><td>Part C — Consignee</td><td>The receiving permitted site</td><td>Receipt details, quantity received, treatment code, date; the consignee returns a copy and reports movements to the regulator</td></tr>
</tbody>
</table>
<h3>Practical Points for the Producer</h3>
<ul>
<li><strong>You complete Part A before collection.</strong> The description, codes, quantities and HP codes must be accurate; you sign to confirm they are.</li>
<li><strong>Every carrier in the chain signs Part B.</strong> If a collection involves a transfer between two vehicles, each carrier completes their section.</li>
<li><strong>Retain your copies.</strong> The consignee&apos;s Part C completion closes the movement, but the producer&apos;s copy of all parts must be retained for three years regardless.</li>
<li><strong>Unique consignment note codes.</strong> Each note carries a unique reference in a prescribed format; systems generate these, and duplicate or malformed codes are a flag for inspectors.</li>
</ul>
<div class="callout callout-warning">
<h3>The Producer Owns Part A</h3>
<p>Although contractors often complete consignment notes on the producer&apos;s behalf, the legal responsibility for the accuracy of Part A rests with the consignor. Review every Part A before signing: codes, quantities and HP codes must match the waste actually leaving site.</p>
</div>
<div class="callout callout-danger">
<h3>No Note, No Movement</h3>
<p>A carrier without a correctly completed consignment note should not leave your premises with hazardous waste. Allowing the collection to proceed anyway makes you a party to an undocumented hazardous waste movement.</p>
</div>
<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>You have now seen the full consignment note structure and your obligations as consignor at each part. The final lesson of this module addresses the retention period and the records that complete the hazardous waste file.</p>
</div>'),

('Hazardous Waste and Consignment Notes: When They Are Required and How to Complete Them',
'Retention, Registers and the Three-Year Hazardous Waste File',
15, 3,
'<h2>Three Years, Not Two</h2>
<p>Records of hazardous waste movements must be kept for <strong>three years</strong> — one year longer than the two-year rule for non-hazardous transfer notes. The longer period reflects the greater risk hazardous waste poses and the longer horizon over which regulators may investigate an incident.</p>
<table>
<thead><tr><th>Record type</th><th>Minimum retention</th><th>Who must keep it</th></tr></thead>
<tbody>
<tr><td>Consignment notes (all parts)</td><td>3 years</td><td>Producer (consignor), carriers, consignee</td></tr>
<tr><td>Consignee returns / register summaries</td><td>3 years</td><td>Producer holds copies relating to their movements</td></tr>
<tr><td>Producer registration details (where applicable)</td><td>3 years alongside movements</td><td>Producer</td></tr>
<tr><td>Classification assessments (HP code reasoning)</td><td>3 years, aligned with the notes</td><td>Producer</td></tr>
</tbody>
</table>
<h3>What a Complete Hazardous Waste File Looks Like</h3>
<ol>
<li>Every consignment note for the last three years, with all parts completed and signed, retrievable within a working day.</li>
<li>The classification rationale for each hazardous stream: which EWC code, why, and which HP codes were assessed.</li>
<li>Evidence of carrier registration checks covering the period.</li>
<li>Correspondence with the consignee where quantities or descriptions were queried.</li>
</ol>
<div class="callout callout-info">
<h3>Electronic Filing Is Acceptable</h3>
<p>Scanned or portal-held consignment notes satisfy retention requirements provided they are complete, legible, and retrievable on request. Best practice is a local download: portals change, and producers who relied solely on a former contractor&apos;s system have lost their records when access ended.</p>
</div>
<div class="callout callout-warning">
<h3>Contractor Changeovers Are the Danger Zone</h3>
<p>When a practice changes waste contractor, insist on the transfer of all historical consignment note copies covering your premises before the old contract closes. Records lost in a changeover cannot be reconstructed later, and the retention clock keeps running regardless.</p>
</div>
<h3>Practical Exercise: Build the Three-Year File</h3>
<ol>
<li>Collect every hazardous waste consignment note relating to your premises for the past three years, including copies of Parts A, B and C where issued.</li>
<li>Check each note for completeness: signatures on all parts, correct EWC and HP codes, and quantities.</li>
<li>Create (or update) a one-page classification rationale for each hazardous stream and file it with the notes.</li>
<li>Diarise the destruction dates: nothing in this file may be destroyed until its three years have elapsed.</li>
</ol>
<div class="callout callout-info">
<h3>Module 5 Complete</h3>
<p>This module has covered when consignment notes are required, how the three-part document is completed, and the three-year retention file that must sit behind every hazardous movement. Module 6 turns to the documentation shortcut many producers ask about: season tickets.</p>
</div>'),

('Season Tickets and Annual Waste Transfer Notes: When They Can Be Used',
'What a Season Ticket Is and the Conditions for Using One',
20, 1,
'<h2>One Document, Many Collections</h2>
<p>A <strong>season ticket</strong> is a waste transfer note that covers a series of transfers rather than a single movement. It exists because applying the full transfer note formalities to every weekly collection from the same premises, of the same waste, to the same carrier, would create paperwork without adding information. Season tickets are lawful, widely used by healthcare producers, and subject to strict conditions.</p>
<h3>The Conditions</h3>
<p>A season ticket can be used only where all of the following hold true throughout its life:</p>
<ul>
<li>The <strong>same parties</strong> are involved: the same producer (transferor) and the same registered carrier (transferee).</li>
<li>The <strong>same waste types</strong> are collected, described by the same EWC codes and descriptions.</li>
<li>The collections follow the <strong>same frequency or pattern</strong> stated in the ticket.</li>
<li>The ticket is <strong>renewed or reviewed at least every 12 months</strong>, with the waste description and carrier details re-verified.</li>
</ul>
<table>
<thead><tr><th>Season ticket element</th><th>Requirement</th></tr></thead>
<tbody>
<tr><td>Waste description and EWC codes</td><td>Full, accurate description of every stream covered — identical standards to a single-movement WTN</td></tr>
<tr><td>Carrier registration number</td><td>Verified on the public register at issue and at every annual review</td></tr>
<tr><td>Frequency of collection</td><td>Stated explicitly (e.g. &quot;weekly collections of the streams described&quot;)</td></tr>
<tr><td>Duration</td><td>Maximum 12 months before renewal; annual review of all details</td></tr>
<tr><td>Coverage limits</td><td>Only covers movements matching the described types, quantities and pattern</td></tr>
</tbody>
</table>
<div class="callout callout-danger">
<h3>Hazardous Waste Is Different</h3>
<p>Season tickets in this form apply to <strong>non-hazardous</strong> waste transfers. Hazardous waste movements — infectious clinical waste under 18 01 03*, cytotoxic medicines under 18 01 08* — travel on consignment notes, which track each movement individually. A season ticket never substitutes for a consignment note.</p>
</div>
<div class="callout callout-info">
<h3>Check What Your &quot;Ticket&quot; Actually Covers</h3>
<p>Many producers assume their contractor&apos;s annual paperwork is a season ticket without reading it. Verify that it names your organisation, describes the actual streams with EWC codes, states the collection frequency, carries the carrier registration number, and is dated within the last 12 months.</p>
</div>
<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You now understand what a season ticket is, the five conditions that must hold throughout its life, and its boundary with the consignment note regime. The next lesson covers what happens when circumstances change mid-year — the situation that most often invalidates tickets.</p>
</div>'),

('Season Tickets and Annual Waste Transfer Notes: When They Can Be Used',
'When a Season Ticket Stops Working: Changes, Exclusions and Renewals',
15, 2,
'<h2>Tickets Break Silently</h2>
<p>A season ticket is only valid while its underlying facts remain true. Because nothing visible happens when the facts change, invalid tickets are among the most common documentation failures inspectors find. The ticket does not &quot;expire with a warning&quot; — it simply stops covering movements.</p>
<table>
<thead><tr><th>Change</th><th>Effect on the ticket</th><th>Action required</th></tr></thead>
<tbody>
<tr><td>New waste stream introduced (e.g. a new treatment service adds sharps)</td><td>New stream is not covered by the ticket&apos;s description</td><td>Issue a separate WTN for the new stream and amend the next annual ticket</td></tr>
<tr><td>Collection frequency changes (weekly to fortnightly, or extra collections)</td><td>Movements outside the stated pattern are uncovered</td><td>Renew the ticket reflecting the new frequency before the change takes effect</td></tr>
<tr><td>Carrier or subcontractor changes</td><td>Same parties condition broken from the first uncovered collection</td><td>New season ticket with the new carrier&apos;s verified registration number</td></tr>
<tr><td>Waste reclassified (e.g. stream moves to 18 01 03*)</td><td>Ticket covers the old description only; hazardous regime applies</td><td>Consignment notes for the reclassified stream; revise all documentation</td></tr>
<tr><td>Twelve months elapse without review</td><td>Ticket lapses; subsequent collections are undocumented</td><td>Renew immediately and document the review</td></tr>
</tbody>
</table>
<div class="callout callout-warning">
<h3>The Silent-Lapse Trap</h3>
<p>The most frequent scenario in enforcement files: a ticket issued three years ago, a carrier who changed subcontractor two years ago, and a practice that added a new clinic room last year — all unknown to the paperwork. Each uncovered collection is a separate breach of the duty of care.</p>
</div>
<div class="callout callout-info">
<h3>Build the Review Into the Year</h3>
<p>Diary the ticket review 60 days before its anniversary. Use the review to re-verify the carrier on the public register, walk the site to confirm the described streams still match reality, and update frequencies. A dated review record converts the ticket from a standing assumption into evidence.</p>
</div>
<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>You can now recognise the five changes that break a season ticket and the corrective action each requires. The final lesson of this module shows how to audit a season ticket against live site conditions — the check that catches problems before an inspector does.</p>
</div>'),

('Season Tickets and Annual Waste Transfer Notes: When They Can Be Used',
'Auditing a Season Ticket: A Practical Compliance Check',
15, 3,
'<h2>Treat the Ticket as a Claim to Verify</h2>
<p>A season ticket is a claim that your collections are uniform. Auditing it means comparing that claim against the site as it is today, not as it was when the ticket was signed. A structured audit takes under an hour and catches the overwhelming majority of season ticket failures.</p>
<h3>The Six-Point Season Ticket Audit</h3>
<ol>
<li><strong>Identity.</strong> Does the ticket name your organisation and the producing premises correctly?</li>
<li><strong>Age.</strong> Is it dated within the last 12 months? If not, it has lapsed and every collection since the anniversary is undocumented.</li>
<li><strong>Streams.</strong> Walk the site with the ticket in hand. Does every bin and stream on site appear in the ticket&apos;s description with a correct EWC code? Is any described stream no longer produced?</li>
<li><strong>Frequency.</strong> Do the actual collections match the stated pattern? Check recent collection logs or contractor visit records.</li>
<li><strong>Carrier.</strong> Verify the named carrier&apos;s registration number on the public register today; confirm the vehicle actually attending is operated by that carrier.</li>
<li><strong>Copies.</strong> Is a copy of the current ticket held in your own compliance file, retrievable without the contractor&apos;s help?</li>
</ol>
<table>
<thead><tr><th>Audit finding</th><th>Severity</th><th>Immediate action</th></tr></thead>
<tbody>
<tr><td>Ticket over 12 months old</td><td>High</td><td>Renew now; document the review date</td></tr>
<tr><td>Stream on site missing from the description</td><td>High</td><td>Separate WTN for that stream; amend ticket at next renewal</td></tr>
<tr><td>Carrier registration lapsed or wrong entity</td><td>Critical</td><td>Suspend collections until a registered carrier and new ticket are in place</td></tr>
<tr><td>Description matches site reality</td><td>Pass</td><td>Record the audit date and result in the compliance file</td></tr>
</tbody>
</table>
<div class="callout callout-info">
<h3>Audit Frequency</h3>
<p>Once a year, aligned to the ticket renewal, is the minimum for stable premises. Audit after any service change, refurbishment, new clinic room or contractor change — the events that break tickets between anniversaries.</p>
</div>
<div class="callout callout-warning">
<h3>Record the Audit, Not Just the Intention</h3>
<p>An audit that leaves no record does not exist as far as a regulator is concerned. Keep a one-page audit sheet per ticket per year: date, auditor, findings, actions and completion date.</p>
</div>
<h3>Practical Exercise: Run the Audit on Your Own Ticket</h3>
<ol>
<li>Locate your current season ticket and complete all six audit points above.</li>
<li>Score each point pass/fail, noting evidence for every pass.</li>
<li>For every failure, write the corrective action, assign an owner and a completion date, and file the sheet.</li>
</ol>
<div class="callout callout-info">
<h3>Module 6 Complete</h3>
<p>Module 6 has taken you from the definition and conditions of season tickets, through the changes that invalidate them, to a practical six-point audit you can run annually. Module 7 addresses the discipline that holds all of this together: record keeping.</p>
</div>'),

('Record Keeping: What to Keep, For How Long, and How to Organise It',
'The Retention Rules: Two Years, Three Years and Beyond',
20, 1,
'<h2>The Statutory Clock</h2>
<p>Retention periods for waste documentation are set by the duty of care regulations and the hazardous waste regulations respectively. They are minimums — retaining longer is always permitted and often wise.</p>
<table>
<thead><tr><th>Record</th><th>Minimum retention</th><th>Counted from</th></tr></thead>
<tbody>
<tr><td>Waste transfer notes (non-hazardous)</td><td>2 years</td><td>The date of the transfer</td></tr>
<tr><td>Season tickets</td><td>2 years from expiry of the ticket period</td><td>The end of the 12-month ticket</td></tr>
<tr><td>Hazardous waste consignment notes</td><td>3 years</td><td>The date of the movement</td></tr>
<tr><td>Carrier registration check evidence</td><td>2 years (best practice: for as long as the carrier is used)</td><td>The date of the check</td></tr>
<tr><td>Classification rationale (EWC/HP decisions)</td><td>3 years, aligned with related notes</td><td>The date of the assessment</td></tr>
</tbody>
</table>
<h3>Why Retention Is Enforced Seriously</h3>
<p>The retention rules exist so that the waste chain can be reconstructed years later. When a load is found fly-tipped or a treatment site is investigated, regulators work backwards through transfer and consignment notes. A producer who cannot produce the paperwork for a transfer made 18 months ago is treated as having no documentation for it at all.</p>
<div class="callout callout-danger">
<h3>Two Years Is a Floor, Not a Target</h3>
<p>Destroying paperwork the day it turns two years old is lawful but poor practice. Complaints, civil claims and local authority queries routinely surface after the statutory period; keeping records for three to five years costs almost nothing and closes the gap.</p>
</div>
<div class="callout callout-info">
<h3>Count Carefully</h3>
<p>Retention runs from the <strong>date of transfer</strong>, not the date of filing, invoicing or contract renewal. A transfer note dated 3 March covers a transfer on 3 March; its two years end on 3 March two years later — not two years from when it entered your filing system.</p>
</div>
<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>You now know the statutory retention periods for every core waste record and why regulators take them seriously. The next lesson moves from durations to content: exactly which documents make up a complete duty of care file.</p>
</div>'),

('Record Keeping: What to Keep, For How Long, and How to Organise It',
'The Complete Compliance File: Every Document Your Organisation Should Hold',
15, 2,
'<h2>Beyond the Notes Themselves</h2>
<p>Transfer and consignment notes are the spine of the compliance file, but a complete duty of care file contains several supporting documents that inspectors routinely ask for. Missing supporting evidence weakens even perfectly kept notes.</p>
<table>
<thead><tr><th>File section</th><th>Contents</th><th>Retention</th></tr></thead>
<tbody>
<tr><td>Transfers</td><td>All transfer notes and season tickets, signed copies of both parties</td><td>2 years minimum</td></tr>
<tr><td>Hazardous movements</td><td>All consignment notes, all parts, plus consignee confirmations</td><td>3 years minimum</td></tr>
<tr><td>Carrier due diligence</td><td>Dated public register check records; carrier certificates; verification of upper-tier status</td><td>Life of relationship plus 2 years</td></tr>
<tr><td>Classification</td><td>EWC code schedule for the site; HP code rationale for hazardous streams</td><td>3 years minimum</td></tr>
<tr><td>Storage and handling</td><td>Site waste storage procedure; container audit records; spill procedure</td><td>Current version plus previous</td></tr>
<tr><td>Training</td><td>Staff waste training records and dates</td><td>Current plus previous 2 years</td></tr>
<tr><td>Contracts</td><td>Waste contracts and service schedules showing who is responsible for what</td><td>Life of contract plus 2 years</td></tr>
</tbody>
</table>
<h3>Who Holds What</h3>
<p>A recurring weakness in multi-site organisations is assuming the contractor or head office holds the file. The duty of care sits with each producing premises: every site must be able to produce its own complete file independently. Where a group provides central support, the local file still exists — retrievable within a working day.</p>
<div class="callout callout-warning">
<h3>Portals Are Not Archives</h3>
<p>Contractor customer portals are convenient for day-to-day checking, but access ends with the contract. Download copies of every note and ticket into your own storage on receipt; a closed portal account is the most common way organisations lose their entire documentation history.</p>
</div>
<div class="callout callout-info">
<h3>One Working Day Test</h3>
<p>Apply this standard to the whole file: if an inspector arrived tomorrow morning, could any document in the file be produced within one working day? Anything that fails the test is effectively missing.</p>
</div>
<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>You can now enumerate the seven sections of a complete compliance file and their retention periods, and understand why every producing premises must hold its own copy of everything. The final lesson of this module turns the file into a working system.</p>
</div>'),

('Record Keeping: What to Keep, For How Long, and How to Organise It',
'Organising, Auditing and Reconstructing Waste Records',
15, 3,
'<h2>From Pile to System</h2>
<p>A compliance file only protects you if it is organised. The gold standard is simple, chronological and duplicated: <strong>one chronological file per site per year</strong>, backed up electronically, indexed so any document can be found in minutes.</p>
<h3>Practical Organisation</h3>
<ul>
<li><strong>Chronological order.</strong> File each document as it arrives, oldest at the front. Chronology matches how inspectors and lawyers read records.</li>
<li><strong>Index page.</strong> A single sheet listing each document with its date and type turns a two-hour search into a two-minute retrieval.</li>
<li><strong>Electronic backup.</strong> Scan or download every paper document; store by year and site in a folder structure mirroring the paper file.</li>
<li><strong>Destruction diary.</strong> Record the earliest lawful destruction date for each document so nothing is destroyed early — or hoarded indefinitely.</li>
</ul>
<h3>Annual Self-Audit</h3>
<p>Once a year, reconcile the file against reality: check every collection in the period has documentation, every note is signed and complete, the carrier check is current, and the destruction diary is accurate. Gaps found in a self-audit can be remediated; the same gaps found by an inspector are findings.</p>
<h3>Reconstructing Missing Records</h3>
<p>Where records are missing, reconstruct what can be evidenced: contractor copies, invoices and collection logs. Write a dated memo recording the gap, the reconstruction attempt and the process fix. Never create replacement documents that purport to be originals — fabricating waste records is an offence and converts a documentation gap into a dishonesty issue.</p>
<div class="callout callout-danger">
<h3>Never Backdate</h3>
<p>Backdating or re-creating &quot;missing&quot; transfer notes as if originals have been found is treated as fabrication. Remediation must always be transparent: describe the gap honestly, evidence what exists, and show the corrected process.</p>
</div>
<div class="callout callout-info">
<h3>Succession Planning for the File</h3>
<p>Name a deputy who knows where the file is and how it is organised. Files held in one person&apos;s head disappear with that person&apos;s departure — a frequent cause of wholesale record loss in small practices.</p>
</div>
<h3>Practical Exercise: Audit and Index Your File</h3>
<ol>
<li>Assemble all waste documentation for your premises covering the last two years (three for hazardous movements).</li>
<li>Sort chronologically, create an index page, and note any gaps by month.</li>
<li>For each gap, list the reconstruction sources you will pursue, with dates.</li>
<li>Create the destruction diary entries for every document in the file.</li>
</ol>
<div class="callout callout-info">
<h3>Module 7 Complete</h3>
<p>Module 7 has covered retention periods, the seven sections of a complete file, and the organisation and audit habits that keep it defensible. Module 8 moves to the checks that must happen before any of this paperwork is signed: verifying your waste carrier.</p>
</div>'),

('Final Assessment and Certification: Demonstrating Duty of Care Competence',
'Placeholder — replaced by final content batch',
20, 1,
'<h2>Placeholder</h2><p>This placeholder lesson is replaced by the modules 8-10 migration.</p>
<div class="callout callout-info"><h3>Module 10 Complete</h3><p>Placeholder.</p></div>'),

('Final Assessment and Certification: Demonstrating Duty of Care Competence',
'Placeholder — replaced by final content batch',
15, 2,
'<h2>Placeholder</h2><p>This placeholder lesson is replaced by the modules 8-10 migration.</p>
<div class="callout callout-info"><h3>Module 10 Complete</h3><p>Placeholder.</p></div>'),

('Final Assessment and Certification: Demonstrating Duty of Care Competence',
'Placeholder — replaced by final content batch',
15, 3,
'<h2>Placeholder</h2><p>This placeholder lesson is replaced by the modules 8-10 migration.</p>
<div class="callout callout-info"><h3>Module 10 Complete</h3><p>Placeholder.</p></div>')

) AS l(module_title, title, duration, display_order, content)
  ON m.title = l.module_title AND c.slug = 'duty-of-care-waste-transfer-notes'
WHERE NOT EXISTS (SELECT 1 FROM lessons existing WHERE existing.module_id = m.id AND existing.title = l.title);

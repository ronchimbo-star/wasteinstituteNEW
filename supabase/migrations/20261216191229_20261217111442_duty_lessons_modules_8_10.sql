/*
====================================================================
 Migration: 20261217111442_duty_lessons_modules_8_10.sql
 Course:    duty-of-care-waste-transfer-notes
            (Duty of Care & Waste Transfer Notes Explained)

 PURPOSE:
   Populates the lesson content for Modules 8 to 10 of the Duty of
   Care & Waste Transfer Notes course. Each module receives exactly
   three lessons (durations 20/15/15 minutes, display_order 1/2/3).

 CHANGES:
   - Cleanup: deletes any placeholder lesson rows previously created
     against Module 10 ("Final Assessment and Certification:
     Demonstrating Duty of Care Competence") so that the real
     lessons can be inserted below. Only rows titled
     'Placeholder — replaced by final content batch' are removed;
     genuine content is never touched.
   - Module 8: "Checking Your Waste Carrier: Authorisation,
     Registration, and Due Diligence" - 3 lessons.
   - Module 9: "Enforcement and Penalties: What Happens When Duty
     of Care Is Breached" - 3 lessons.
   - Module 10: "Final Assessment and Certification: Demonstrating
     Duty of Care Competence" - 3 lessons.
   Total: 9 lesson rows inserted.

 IDEMPOTENCY:
   Modules are matched by course slug + exact module title. A lesson
   is only inserted where no existing lesson with the same title
   exists for that module (WHERE NOT EXISTS), so re-running this
   migration inserts nothing and changes nothing. The placeholder
   delete is scoped by exact title and is naturally idempotent.

 NOTES:
   - No transaction wrapper (no BEGIN/COMMIT); applied via the
     Supabase migration runner.
   - All lesson content is authored HTML following the Waste
     Institute callout and heading conventions.
====================================================================
*/

DELETE FROM lessons
WHERE module_id IN (
  SELECT m.id FROM modules m
  JOIN courses c ON c.id = m.course_id
  WHERE c.slug = 'duty-of-care-waste-transfer-notes'
    AND m.title = 'Final Assessment and Certification: Demonstrating Duty of Care Competence'
)
AND title = 'Placeholder — replaced by final content batch';

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES

('Checking Your Waste Carrier: Authorisation, Registration, and Due Diligence',
'The Public Register: How to Check a Waste Carrier Properly',
20, 1,
'<h2>Why the Carrier Check Is the Cornerstone</h2>
<p>Transferring waste to an unauthorised person is one of the most serious breaches of the duty of care under section 34 of the EPA 1990 — and the breach for which producers are most often prosecuted. The defence is straightforward in principle: before the first transfer, and periodically thereafter, check the carrier on the <strong>public register</strong> of waste carriers, brokers and dealers, and keep evidence of the check.</p>
<h3>How to Perform the Check</h3>
<ul>
<li><strong>England:</strong> the Environment Agency public register of waste carriers, brokers and dealers, searchable free of charge online.</li>
<li><strong>Wales:</strong> Natural Resources Wales register; <strong>Scotland:</strong> SEPA; <strong>Northern Ireland:</strong> NIEA.</li>
<li>Search by the <strong>carrier&apos;s registered name or registration number</strong>. Confirm the <strong>status is active</strong>, the registration is <strong>upper tier</strong> (required for anyone carrying others&apos; waste commercially), and that the details match the company actually collecting your waste.</li>
<li><strong>Record the check</strong>: date of search, registration number, status shown, and who performed it. A screenshot or saved PDF with visible date is ideal evidence.</li>
</ul>
<table>
<thead><tr><th>Check element</th><th>What to confirm</th><th>Red flag</th></tr></thead>
<tbody>
<tr><td>Registration status</td><td>Active on the public register today</td><td>&quot;Expired&quot;, &quot;revoked&quot; or no result found</td></tr>
<tr><td>Tier</td><td>Upper tier (commercial transport of others&apos; waste)</td><td>Lower tier only — insufficient for carrying waste as a business service</td></tr>
<tr><td>Trading name match</td><td>The name on the vehicle/invoice matches the registered entry</td><td>Invoice name differs from registered name with no explanation</td></tr>
<tr><td>Broker status</td><td>Brokers arranging your collections are also registered</td><td>An intermediary with no broker registration</td></tr>
</tbody>
</table>
<div class="callout callout-danger">
<h3>&quot;The Truck Looked Professional&quot; Is Not a Check</h3>
<p>Branded vehicles, uniforms and printed certificates are trivially faked. Rogue operators target small healthcare premises with convincing vehicles and suspiciously low rates. Only the public register confirms authorisation.</p>
</div>
<div class="callout callout-info">
<h3>Cost Signals</h3>
<p>Clinical waste disposal is genuinely expensive because infectious waste requires specialist treatment. Quotes dramatically below market rate are a classic indicator of illegal waste operations. If it looks too cheap, walk away and check harder.</p>
</div>
<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>You now know how to check a carrier on the public register, which tier to require, and the red flags that signal unauthorised operators. The next lesson addresses what happens when a carrier loses registration or goes out of business while holding your agreement.</p>
</div>'),

('Checking Your Waste Carrier: Authorisation, Registration, and Due Diligence',
'Ongoing Due Diligence: Lapses, Subcontractors and Carrier Changes',
15, 2,
'<h2>One Check Is Not Forever</h2>
<p>A registration that was valid on the day you checked can lapse, be revoked, or be held by a company that later dissolves. Reasonable care under section 34 is therefore <strong>continuous</strong>: the check must be repeated and the arrangement monitored.</p>
<table>
<thead><tr><th>Event</th><th>Risk</th><th>Required response</th></tr></thead>
<tbody>
<tr><td>Annual cycle elapses</td><td>Registration may have lapsed unnoticed</td><td>Re-verify on the public register; diarise annually as a minimum</td></tr>
<tr><td>Carrier uses subcontractors</td><td>Your waste may travel with an unregistered third party</td><td>Obtain written confirmation of subcontractor registration; verify on the register</td></tr>
<tr><td>Vehicle at the gate is unfamiliar</td><td>Collection may not be by the registered carrier</td><td>Challenge before loading; verify the operator against your records</td></tr>
<tr><td>Carrier goes into administration</td><td>Service stops; waste accumulates on site</td><td>Activate a contingency arrangement and secure stored waste immediately</td></tr>
<tr><td>Registration number changes</td><td>Old number on paperwork and season ticket</td><td>Update the ticket and templates with the current number</td></tr>
</tbody>
</table>
<h3>Subcontracting Is a Hidden Chain</h3>
<p>Larger carriers routinely subcontract rounds. When that happens, your waste is carried by an organisation you never checked. Ask in writing whether subcontracting occurs, obtain the subcontractor&apos;s registration details, and verify them on the register — then repeat when the subcontractor changes.</p>
<div class="callout callout-warning">
<h3>The Unfamiliar Vehicle Rule</h3>
<p>Train the person who signs the paperwork: no signed note, no loading, until the vehicle and driver are matched to the registered carrier on your file. A polite &quot;one moment while I check the registration&quot; is entirely reasonable and is precisely what all reasonable steps looks like.</p>
</div>
<div class="callout callout-info">
<h3>Contingency Planning Counts</h3>
<p>If your carrier fails and waste accumulates because no alternative was arranged, regulators treat unmanaged accumulation as a separate duty of care concern (secure storage) on top of the service failure. Keep a second pre-checked carrier as a contingency.</p>
</div>
<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>You can now maintain due diligence over the life of a carrier relationship: annual re-verification, subcontractor checks, vehicle verification and contingency planning. The final lesson of this module packages these behaviours into a written policy.</p>
</div>'),

('Checking Your Waste Carrier: Authorisation, Registration, and Due Diligence',
'Writing a Carrier Due Diligence Policy for Your Organisation',
15, 3,
'<h2>Policy Converts Practice into Evidence</h2>
<p>A short written policy — one to two pages — turns carrier due diligence from individual habits into an organisational control. It is also the single most persuasive document you can show an inspector: it demonstrates that &quot;all reasonable steps&quot; are designed into how you operate, not improvised.</p>
<h3>What the Policy Should Contain</h3>
<ol>
<li><strong>Scope.</strong> Which roles must check carriers (reception, practice manager, facilities) and which arrangements they cover, including brokers and subcontractors.</li>
<li><strong>The check.</strong> The register to be used, what must be confirmed (active status, upper tier, name match), and the evidence to retain (dated screenshot or PDF, registration number).</li>
<li><strong>Frequency.</strong> Check before first use, re-check at least annually, and re-check on any change of carrier, subcontractor or registration number.</li>
<li><strong>Paperwork linkage.</strong> The registration number on every transfer note, season ticket and consignment note must match the register entry.</li>
<li><strong>Escalation.</strong> What to do when a check fails: suspend collections, escalate to the named responsible person, and record the decision.</li>
<li><strong>Contingency.</strong> A named alternative pre-checked carrier for service failures.</li>
</ol>
<table>
<thead><tr><th>Policy element</th><th>Owner</th><th>Review cycle</th></tr></thead>
<tbody>
<tr><td>Pre-engagement register check</td><td>Practice manager</td><td>Every new carrier</td></tr>
<tr><td>Annual re-verification</td><td>Practice manager</td><td>Diary date, annually</td></tr>
<tr><td>Vehicle and driver verification at collection</td><td>Trained collection signer</td><td>Every collection</td></tr>
<tr><td>Policy itself</td><td>Named duty of care lead</td><td>Annually or on regulatory change</td></tr>
</tbody>
</table>
<div class="callout callout-warning">
<h3>Policy Without Records Is Worse Than Nothing</h3>
<p>A policy that is never followed is evidence against you: it shows you knew the standard. Either resource the policy properly or do not publish it — and once published, audit compliance with it annually.</p>
</div>
<div class="callout callout-info">
<h3>Training Makes the Policy Real</h3>
<p>Every person who signs for a collection must be trained on the policy and the unfamiliar-vehicle rule. HTM 07-01 and the duty of care code of practice both emphasise that front-line staff behaviour — not head-office documents — determines whether reasonable care is actually exercised.</p>
</div>
<h3>Practical Exercise: Draft Your Policy</h3>
<ol>
<li>Draft a one-page carrier due diligence policy covering the six elements above, adapted to your organisation&apos;s roles.</li>
<li>Run a register check on your current carrier today and attach the dated evidence to the policy as the worked example.</li>
<li>Brief every member of staff who signs for collections, and record the training date.</li>
</ol>
<div class="callout callout-info">
<h3>Module 8 Complete</h3>
<p>Module 8 has covered the public register check, continuous due diligence including subcontractors, and a written policy framework. Module 9 turns to the consequences of getting any of this wrong: enforcement, penalties and prosecution.</p>
</div>'),

('Enforcement and Penalties: What Happens When Duty of Care Is Breached',
'The Enforcement Toolkit: Inspections, Notices and Fixed Penalty Notices',
20, 1,
'<h2>Who Enforces and How</h2>
<p>Duty of care enforcement is carried out primarily by the <strong>Environment Agency</strong> (and NRW, SEPA and NIEA in the devolved administrations), with local authorities and, in serious fly-tipping cases, the police also holding powers. For a healthcare waste producer, the most likely enforcement journey begins with an <strong>inspection</strong>: a regulator visit examining your waste storage, segregation, documentation and carrier checks.</p>
<h3>The Toolkit in Escalating Order</h3>
<table>
<thead><tr><th>Measure</th><th>What it is</th><th>When typically used</th></tr></thead>
<tbody>
<tr><td>Advice and guidance</td><td>Verbal or written direction to correct failures</td><td>Minor, first-time, quickly remediated issues</td></tr>
<tr><td>Fixed penalty notice</td><td>A monetary penalty offered as an alternative to prosecution for defined duty of care offences</td><td>Lower-level breach where prosecution is not in the public interest but a sanction is warranted</td></tr>
<tr><td>Enforcement notice</td><td>A formal notice requiring specified steps within a timescale</td><td>Ongoing non-compliance requiring structural correction</td></tr>
<tr><td>Caution</td><td>A formal admission accepted in place of prosecution</td><td>Sufficient evidence but prosecution not warranted; may be disclosed in checks</td></tr>
<tr><td>Prosecution</td><td>Criminal proceedings for breach of the duty of care</td><td>Serious, repeated, deliberate or negligent breaches</td></tr>
</tbody>
</table>
<h3>Fixed Penalty Notices for Duty of Care Breaches</h3>
<p>Where a producer has failed to meet the duty of care — for example transferring waste without a transfer note, or to an unregistered carrier — the regulator may offer a <strong>fixed penalty notice</strong> as an alternative to prosecution. Paying it discharges liability for that offence but does not fix the underlying failure: continuing non-compliance leads back to prosecution.</p>
<div class="callout callout-warning">
<h3>A Fixed Penalty Is Not a Licence</h3>
<p>Accepting a fixed penalty notice for a documentation failure, then continuing the same practice, removes any benefit of accepting the notice. The regulator treats repeated offending far more severely, and the earlier notice becomes an aggravating feature at sentencing.</p>
</div>
<div class="callout callout-danger">
<h3>Court Sanctions Are Unlimited</h3>
<p>Conviction for a duty of care offence on indictment carries an <strong>unlimited fine</strong>. Courts also routinely make <strong> confiscation orders</strong> under proceeds of crime legislation where offenders profited from illegal waste activity, and can disqualify directors in serious cases.</p>
</div>
<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You can now describe the full enforcement toolkit, from advice through fixed penalty notices to prosecution, and understand how each measure is used. The next lesson examines what makes regulators escalate — the aggravating and mitigating factors at the heart of sentencing.</p>
</div>'),

('Enforcement and Penalties: What Happens When Duty of Care Is Breached',
'From Inspectors to Court: How Prosecutions Are Built and Sentenced',
15, 2,
'<h2>How a Case Grows</h2>
<p>Most duty of care prosecutions share a pattern: a trigger event (often fly-tipped waste traced back to its producer), a paper trail that fails under scrutiny, and aggravating features that turn a regulatory problem into a criminal case.</p>
<h3>The Regulator&apos;s Evidence</h3>
<ul>
<li><strong>The waste itself.</strong> Fly-tipped loads are searched for identifiable material — envelopes, prescription packaging, branded documents — which leads directly to the producer.</li>
<li><strong>Your documentation.</strong> Transfer notes, consignment notes and carrier check records are seized and examined. Missing, unsigned, misdescribed or stale documents become the prosecution&apos;s foundation.</li>
<li><strong>Interviews.</strong> Producers are interviewed under caution; claims such as &quot;we assumed the contractor handled it&quot; are tested against the duty of care code of practice.</li>
</ul>
<h3>Aggravating and Mitigating Factors</h3>
<table>
<thead><tr><th>Aggravating (increases severity)</th><th>Mitigating (reduces severity)</th></tr></thead>
<tbody>
<tr><td>Waste handed to an unregistered or bogus carrier</td><td>Documented register checks before engagement</td></tr>
<tr><td>Waste misdescribed to reduce costs</td><td>Honest descriptions and documented classification reasoning</td></tr>
<tr><td>Previous warnings or fixed penalties ignored</td><td>No previous enforcement history</td></tr>
<tr><td>Records missing, unsigned or fabricated</td><td>Complete, organised, promptly produced records</td></tr>
<tr><td>Environmental harm actually caused</td><td>Prompt self-reporting and remediation</td></tr>
</tbody>
</table>
<div class="callout callout-danger">
<h3>Traceability Works Both Ways</h3>
<p>Healthcare waste is among the easiest waste to trace: prescription labels, practice letterheads and patient-adjacent materials identify producers precisely. Fly-tipped clinical waste almost always finds its way back to its source — which is why complete transfer documentation is your only defence when it does.</p>
</div>
<div class="callout callout-info">
<h3>The Producer&apos;s Best Defence Is the File</h3>
<p>Where a producer can produce signed, accurate transfer notes, a current register check and honest descriptions, enforcement frequently ends at advice or no action. The compliance file you built in Module 7 is what converts a traced fly-tip from a prosecution into an explanation.</p>
</div>
<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>You now understand how prosecutions are built, the evidence regulators rely on, and the factors that push a case toward escalation or closure. The final lesson shows you how to respond when enforcement contacts your organisation.</p>
</div>'),

('Enforcement and Penalties: What Happens When Duty of Care Is Breached',
'Responding to Enforcement: Inspections, Interviews and Remediation',
15, 3,
'<h2>When the Regulator Calls</h2>
<p>How an organisation behaves in the first days of enforcement contact materially affects the outcome. Panic, obstruction and improvisation all aggravate; preparation, honesty and rapid remediation all mitigate.</p>
<h3>If an Inspection Arrives</h3>
<ul>
<li><strong>Produce the file.</strong> You have one working day&apos;s retrieval standard from Module 7; use it. Producing complete records promptly is itself mitigation.</li>
<li><strong>Walk the site honestly.</strong> Show storage areas as they are. Concealing problems converts a regulatory issue into a credibility issue.</li>
<li><strong>Note everything.</strong> Record who attended, what was examined, what was asked and what was promised.</li>
</ul>
<h3>If an Interview Under Caution Is Proposed</h3>
<p>An interview under caution means the regulator is considering prosecution. Obtain legal advice before attending, answer questions honestly, and bring the compliance file. Misleading a regulator is treated far more seriously than the underlying paperwork failure.</p>
<h3>Remediation Done Right</h3>
<table>
<thead><tr><th>Situation</th><th>Correct response</th></tr></thead>
<tbody>
<tr><td>Historic undocumented transfers discovered</td><td>Dated memo recording the gap; new compliant documentation from today; no fabricated records</td></tr>
<tr><td>Carrier found unregistered</td><td>Suspend collections immediately; engage a verified carrier; document the change</td></tr>
<tr><td>Waste misdescribed on old notes</td><td>Correct classification with documented reasoning; re-describe all streams going forward</td></tr>
<tr><td>Enforcement notice received</td><td>Comply within the timescale; keep evidence of each step; respond in writing</td></tr>
</tbody>
</table>
<div class="callout callout-warning">
<h3>Never Fabricate, Never Backdate</h3>
<p>The single worst response to a documentation problem is creating the paperwork that should have existed. Fabrication converts a procedural breach into dishonesty — a category of offending that courts and regulators punish disproportionately and that ends careers.</p>
</div>
<div class="callout callout-info">
<h3>Cooperation Is Mitigation</h3>
<p>Sentencing guidance rewards genuine cooperation: self-reporting, prompt remediation and transparency about gaps. An organisation that fixes its own failures and documents the fix is in a categorically different position from one that waits to be caught.</p>
</div>
<h3>Practical Exercise: Build Your Enforcement Response Plan</h3>
<ol>
<li>Draft a one-page plan naming: who greets an inspector, who produces the compliance file, who is the single point of contact for the regulator, and who takes legal advice.</li>
<li>Verify the compliance file can meet the one-working-day standard by retrieving three named documents today and timing it.</li>
<li>Add the plan to the compliance file and brief the named staff.</li>
</ol>
<div class="callout callout-info">
<h3>Module 9 Complete</h3>
<p>Module 9 has covered the enforcement toolkit, how prosecutions are built and sentenced, and how to respond to inspections and interviews with honesty and speed. Module 10 brings the course together in the final assessment.</p>
</div>'),

('Final Assessment and Certification: Demonstrating Duty of Care Competence',
'Consolidating the Duty of Care: The Complete Compliance Picture',
20, 1,
'<h2>Nine Modules, One System</h2>
<p>This course has built a single, connected compliance system. Before assessment, consolidate how each module contributes:</p>
<table>
<thead><tr><th>Module</th><th>What it established</th><th>The artefact it produces</th></tr></thead>
<tbody>
<tr><td>1. The duty of care explained</td><td>Section 34 EPA 1990; all reasonable steps; roles in the waste chain</td><td>Role identification and four-obligation map</td></tr>
<tr><td>2. Waste transfer notes</td><td>What a WTN is; when one is required; formats and signatures</td><td>Signed notes for every off-site movement</td></tr>
<tr><td>3. Completing a WTN</td><td>Required fields; common errors; compliant descriptions</td><td>Accurate, complete documentation templates</td></tr>
<tr><td>4. Waste classification</td><td>EWC structure; chapters 18 and 20; SIC and HP codes</td><td>Site EWC schedule and classification rationale</td></tr>
<tr><td>5. Consignment notes</td><td>When the hazardous regime applies; Parts A, B, C; 3-year retention</td><td>Consignment note file with all parts</td></tr>
<tr><td>6. Season tickets</td><td>Conditions of use; what breaks a ticket; the six-point audit</td><td>Current ticket plus dated audit records</td></tr>
<tr><td>7. Record keeping</td><td>Retention rules; the seven-section file; organisation and audit</td><td>The complete compliance file</td></tr>
<tr><td>8. Carrier checks</td><td>Public register checks; ongoing due diligence; written policy</td><td>Dated register check evidence and policy</td></tr>
<tr><td>9. Enforcement</td><td>The enforcement toolkit; how cases are built; response discipline</td><td>Enforcement response plan</td></tr>
</tbody>
</table>
<div class="callout callout-info">
<h3>The System Test</h3>
<p>A compliant organisation can answer four questions in one sentence each: Is every waste stream classified with a correct EWC code? Is every movement documented on the right instrument? Is every carrier verified on the public register? Can every record be produced within one working day? Four yes answers mean the duty of care is being met.</p>
</div>
<div class="callout callout-warning">
<h3>Compliance Decays</h3>
<p>Everything you have built decays without maintenance: tickets lapse, carriers deregister, streams change. The annual cycle — ticket review, register re-check, file audit, policy review — is what keeps a compliant organisation compliant.</p>
</div>
<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>You have consolidated all nine preceding modules into a single picture of duty of care compliance. The next lesson prepares you for the format and scope of the final assessment.</p>
</div>'),

('Final Assessment and Certification: Demonstrating Duty of Care Competence',
'Preparing for the Final Assessment: Format, Scope and Study Strategy',
15, 2,
'<h2>What the Assessment Covers</h2>
<p>The final assessment draws on all ten modules, weighted toward the practical documentation skills that define competent practice:</p>
<ul>
<li><strong>Duty of care foundations</strong> — section 34 EPA 1990, all reasonable steps, roles and obligations.</li>
<li><strong>Transfer notes</strong> — required fields, when required, formats, signatures and the two-year retention rule.</li>
<li><strong>Classification</strong> — EWC codes including 18 01 03*, 18 01 04, 18 01 08* and 20 03 01; SIC codes; hazardous properties.</li>
<li><strong>Consignment notes</strong> — when they apply, Parts A, B and C, and the three-year retention rule.</li>
<li><strong>Season tickets</strong> — the conditions of use, the 12-month review, and what invalidates a ticket.</li>
<li><strong>Carrier due diligence</strong> — the public register, upper tier, ongoing checks.</li>
<li><strong>Enforcement</strong> — fixed penalty notices, prosecution, aggravating and mitigating factors.</li>
</ul>
<h3>Study Strategy</h3>
<table>
<thead><tr><th>Priority</th><th>Area</th><th>Revision approach</th></tr></thead>
<tbody>
<tr><td>Highest</td><td>Retention periods (2 years / 3 years)</td><td>Drill until automatic — they appear in several contexts</td></tr>
<tr><td>Highest</td><td>WTN required fields</td><td>Recite the ten-field list from Module 3</td></tr>
<tr><td>High</td><td>Key EWC codes</td><td>Memorise 18 01 03*, 18 01 04, 18 01 08*, 20 03 01 and what each covers</td></tr>
<tr><td>High</td><td>Season ticket conditions</td><td>Rehearse the five conditions and five ticket-breakers</td></tr>
<tr><td>Medium</td><td>Enforcement measures</td><td>Know the escalation ladder from advice to prosecution</td></tr>
</tbody>
</table>
<div class="callout callout-info">
<h3>Use Your Own Site as the Revision Aid</h3>
<p>The strongest preparation is applying each module to your own premises: the practical exercises in each module produced artefacts — a classification schedule, an audited ticket, a due diligence policy. Reviewing your own artefacts tests the same knowledge the assessment tests.</p>
</div>
<div class="callout callout-warning">
<h3>Numbers Get Mixed Up Under Pressure</h3>
<p>Candidates most often confuse: 2-year versus 3-year retention; transfer note versus consignment note regimes; and upper versus lower tier registration. Create a one-page summary card distinguishing them and review it immediately before the assessment.</p>
</div>
<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>You now know the assessment&apos;s scope, weighting and the highest-yield revision priorities. The final lesson completes the course with the certification pathway and your ongoing obligations after certification.</p>
</div>'),

('Final Assessment and Certification: Demonstrating Duty of Care Competence',
'After Certification: Maintaining Competence and the Annual Compliance Cycle',
15, 3,
'<h2>Certification Is a Snapshot</h2>
<p>Passing the final assessment demonstrates competence at a point in time. The duty of care, however, is continuous — and so is the compliance maintenance it requires. Certification should be the start of an annual cycle, not the end of the work.</p>
<h3>The Annual Compliance Cycle</h3>
<table>
<thead><tr><th>Frequency</th><th>Activity</th><th>Source module</th></tr></thead>
<tbody>
<tr><td>Every collection</td><td>Verify vehicle/driver against the registered carrier; ensure signed, complete notes</td><td>Modules 2, 3, 8</td></tr>
<tr><td>Quarterly</td><td>Container and storage area check; training refreshers for new staff</td><td>Modules 1, 7</td></tr>
<tr><td>Annually</td><td>Season ticket review and renewal; carrier register re-check; file audit; policy review</td><td>Modules 6, 7, 8</td></tr>
<tr><td>Annually</td><td>Classification re-verification against site reality (streams, EWC codes, HP codes)</td><td>Module 4</td></tr>
<tr><td>On change</td><td>Contractor change, new service, refurbishment, regulatory change — reassess affected documentation immediately</td><td>All modules</td></tr>
</tbody>
</table>
<h3>Keeping Current with the Law</h3>
<p>The duty of care framework evolves: guidance is updated by the environment regulators, HTM 07-01 is revised for NHS-aligned settings, and enforcement priorities shift. Subscribe to regulator updates and review your policy annually against the current duty of care code of practice.</p>
<div class="callout callout-info">
<h3>Refresher Training</h3>
<p>Best practice is refresher training at least every two years, and immediately for any member of staff who signs for waste collections. New starters should be trained before their first collection signature, not after.</p>
</div>
<div class="callout callout-warning">
<h3>The Most Common Post-Certification Failure</h3>
<p>Organisations pass training, then allow the season ticket to lapse and the register check to go stale. The knowledge was present; the diary system was not. Before you finish this course, put every recurring date from the annual cycle into a live calendar with named owners.</p>
</div>
<h3>Practical Exercise: Schedule Your First Compliance Year</h3>
<ol>
<li>Take every recurring activity in the annual cycle table and enter it into your organisation&apos;s calendar with a named owner for each.</li>
<li>Set the season ticket review and carrier re-check 60 days before their respective anniversaries.</li>
<li>Confirm the compliance file passes the one-working-day test today, and diarise the next file audit.</li>
</ol>
<div class="callout callout-info">
<h3>Module 10 Complete</h3>
<p>This module consolidated the whole course, prepared you for the assessment, and set out the annual cycle that keeps competence alive after certification. You are now ready to complete the final assessment and certify your duty of care competence — and, more importantly, to run the system it describes.</p>
</div>')

) AS l(module_title, title, duration, display_order, content)
  ON m.title = l.module_title AND c.slug = 'duty-of-care-waste-transfer-notes'
WHERE NOT EXISTS (SELECT 1 FROM lessons existing WHERE existing.module_id = m.id AND existing.title = l.title);

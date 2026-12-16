/*
# Populate lessons for Podiatry Sharps course modules 3-4

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 3 and 4 of
   the "Sharps Safety and Disposal for Podiatrists" course, matching the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger).

2. Changes
   - `lessons`: 6 rows inserted, referenced by module title via the course slug
     'sharps-safety-disposal-podiatrists'.

3. Idempotency
   - Lessons are only inserted when a lesson with the same module + title does not
     already exist.
*/

INSERT INTO lessons (module_id, title, content, duration, display_order)
SELECT m.id, l.title, l.content, l.duration, l.display_order
FROM modules m
JOIN courses c ON c.id = m.course_id
JOIN (VALUES
  ('Sharps Container Selection, Assembly, and Fill-Line Management',
   'Choosing Compliant Containers', 20, 1,
'<h2>What Makes a Container Compliant</h2>
<p>Not all sharps containers are created equal. The wrong container — too small, too large, wrong lid colour, non-compliant standard — creates risks at every stage: during use, during closure, during storage, and during collection. Before anything else, verify the standards:</p>

<table>
<thead>
<tr><th>Standard</th><th>What It Covers</th></tr>
</thead>
<tbody>
<tr><td>BS EN ISO 23907-1</td><td>Single-use sharps containers</td></tr>
<tr><td>BS EN ISO 23907-2</td><td>Reusable sharps containers</td></tr>
<tr><td>UN 3291</td><td>UN certification for clinical waste, sharps, and related waste transport</td></tr>
<tr><td>BS7320</td><td>UK sharps container specification</td></tr>
</tbody>
</table>

<p>Your containers must comply with <strong>UN 3291 and BS7320</strong> (or BS EN ISO 23907). Check the certification marking on the container itself — if a container in your practice carries no standard marking, replace it.</p>

<div class="callout callout-info">
<h3>The Podiatry Default</h3>
<p><strong>Orange-lidded sharps containers are the standard for podiatry sharps</strong> — infectious waste not contaminated with medicines. Blades, nippers, and single-use instruments used on nails and skin generally belong here. Yellow-lidded containers are for sharps contaminated with medicines (not cytotoxic); purple-lidded for cytotoxic/cytostatic waste.</p>
</div>

<h3>The Three Streams You May Need</h3>
<table>
<thead>
<tr><th>Lid Colour</th><th>Stream</th><th>Podiatry Examples</th></tr>
</thead>
<tbody>
<tr><td>Orange</td><td>Infectious sharps, no medicine contact</td><td>Scalpel blades, nippers (single-use), rasps, burrs, file guides — used on skin and nail without any medicine</td></tr>
<tr><td>Yellow</td><td>Medicine-contaminated sharps</td><td>Local anaesthetic needles and cartridges, anything contacting LA during nail surgery</td></tr>
<tr><td>Purple</td><td>Cytotoxic/cytostatic contamination</td><td>Not routine in podiatry; relevant only if you handle cytotoxic medicines — check with your waste contractor</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Local Anaesthetic Rule</h3>
<p>A needle that has drawn up or injected local anaesthetic has contacted a <strong>medicinal product</strong>. It goes in the yellow-lidded container — along with the spent LA cartridge, which is a medicinal waste, not an ordinary sharp. During nail surgery you therefore need <strong>both</strong> an orange and a yellow container within reach. If your nail surgery setup has only an orange bin, the LA needle will end up in the wrong stream by the end of the list.</p>
</div>

<h3>Choosing the Right Size</h3>
<ul>
<li><strong>1–2 litre containers</strong> suit domiciliary and care home visiting kits — compact, transport-friendly, but they fill fast in busy weeks</li>
<li><strong>3–5 litre containers</strong> are the workhorse for most treatment rooms</li>
<li><strong>Larger containers</strong> risk sitting half-full for months; remember the three-month maximum use rule applies regardless of fill level</li>
</ul>

<h3>Positioning: Never on the Floor</h3>
<p>Containers must <strong>not be stored on the floor at any time</strong>. Floor placement invites kicks, tips, and crawler or pet access. Wall brackets or a stable trolley position within arm''s reach of the treatment chair is the standard. For domiciliary work, carry a foldable stand or use a stable chair-height surface agreed with the patient before you start.</p>

<h3>Practical Exercise</h3>
<ol>
<li>Check every container in your practice for its standard markings (UN 3291 / BS7320 / BS EN ISO 23907)</li>
<li>Confirm each room and kit has the correct lid colours for the procedures performed there</li>
<li>Confirm no container sits on the floor</li>
<li>Flag any container that is the wrong colour for its setting — that is a contamination waiting to happen</li>
</ol>'),

  ('Sharps Container Selection, Assembly, and Fill-Line Management',
   'Assembly, Labelling, and the Temporary Closure', 15, 2,
'<h2>Assembly Is a Safety Procedure</h2>
<p>Containers must be <strong>correctly and securely assembled following the manufacturer''s instructions</strong> — not in a hurry between patients, not partially clicked together. A poorly assembled container can separate when lifted, spilling sharps. Most containers use a two-piece design where the lid locks onto the base with a positive click; if it does not click fully home on every side, do not use it.</p>

<h3>Label Fully on Assembly</h3>
<p>Labels must be <strong>completed fully on assembly, including date and source</strong>, to enable a clear audit trail. An unlabelled container in a shared clinic cannot be traced to the practitioner or room that filled it — and inspectors treat missing labels as a documentation failure.</p>

<table>
<thead>
<tr><th>Label Field</th><th>What to Write</th><th>Why</th></tr>
</thead>
<tbody>
<tr><td>Date of assembly</td><td>The day you assembled the container</td><td>Starts the three-month maximum use clock</td></tr>
<tr><td>Source / practice details</td><td>Practice name and location (room if shared)</td><td>Audit trail; required by the carrier</td></tr>
<tr><td>Your name or initials</td><td>Who assembled it</td><td>Accountability</td></tr>
</tbody>
</table>

<h3>The Temporary Closure Mechanism</h3>
<p>Every compliant container has a temporary closure — a second position of the lid aperture that blocks the opening without final sealing. When not in use between treatment sessions, sharps containers should be <strong>stored with the lid in the temporary closed position</strong> to prevent spillage of sharps if the container is knocked over, or access by vulnerable persons. Permanent closure happens only once, at final seal, when the container is retired for collection.</p>

<div class="callout callout-warning">
<h3>Temporary Closure Is a Habit, Not an Occasion</h3>
<p>The most common assembly-related failure is a container left in permanent open position all day "because we''re using it constantly". Between patients — every gap, every break, every end of session — the temporary closure goes on. If a vulnerable person or a pet can reach the container, the temporary closure is the only thing between them and the sharps inside.</p>
</div>

<h3>Where Containers Sit During Use</h3>
<ul>
<li>Within <strong>arm''s reach of the treatment chair</strong> — on the trolley or a wall bracket</li>
<li>Visible from your working position without turning away from the patient</li>
<li>On a stable surface or bracket — <strong>never on the floor</strong></li>
<li>Temporary closure engaged between patients</li>
<li>For domiciliary visits: brought to the chair at the start, removed with you at the end, never left unattended in a patient''s home</li>
</ul>

<h3>Practical Exercise</h3>
<p>Take a new container and walk through the full routine: assemble it with a positive click on every side, complete the label with date and source, set it in position, and practise toggling the temporary closure one-handed. If you cannot operate the closure one-handed while gloved, reposition the container — that one-handed action is exactly what happens between patients.</p>'),

  ('Sharps Container Selection, Assembly, and Fill-Line Management',
   'Fill Lines, the Three-Month Rule, and Retiring a Container', 15, 3,
'<h2>The Three-Quarters Rule</h2>
<p>Dispose of the container when it is <strong>no more than three-quarters full</strong>, shown by a fill line on each container. This is the single most common fill-level failure in podiatry practices: containers used until they are packed to the aperture. Overfilling increases the risk of sharps injuries and spillages — a needle or blade can protrude through the aperture and catch the next hand that passes.</p>

<div class="callout callout-info">
<h3>Why Three-Quarters, Not Full</h3>
<p>The fill line leaves room to close the lid safely, room for the temporary closure to engage, and a buffer against settling during transport. A container filled to the brim cannot be sealed without pressing down — and <strong>pressing down sharps is itself an injury mechanism</strong>.</p>
</div>

<h3>The Three-Month Rule</h3>
<p>Avoid prolonged use of sharps containers — <strong>maximum period of use three months, even if not full</strong>. The assembly date on the label is what makes this rule enforceable. A half-full container that has been open in a quiet room since March is still retired in June: contents are transferred-with-the-container (never decanted), the container is permanently closed, labelled, and stored for collection. If a container reaches three months frequently without filling, your container is oversized for your volume — size down at the next order.</p>

<h3>The Retirement Routine</h3>
<ol>
<li>Check the fill line: no more than three-quarters full</li>
<li>Engage and lock the <strong>permanent closure</strong> — once locked, it never reopens</li>
<li>Confirm the label is complete: date of assembly, source, closure date where the label provides for it</li>
<li>Move the sealed container to your <strong>secure, lockable storage</strong> area — away from patient and public access</li>
<li>Book the collection or place it in your scheduled storage for the carrier</li>
</ol>

<h3>Container Audit Checklist</h3>
<p>Use this checklist monthly in every room and every mobile kit:</p>
<table>
<thead>
<tr><th>Check</th><th>Pass Criteria</th></tr>
</thead>
<tbody>
<tr><td>Standard marking</td><td>UN 3291 / BS7320 / BS EN ISO 23907 visible</td></tr>
<tr><td>Lid colour matches setting</td><td>Orange for routine podiatry; yellow where medicines are used; both in nail surgery</td></tr>
<tr><td>Assembly and label</td><td>Label complete with date and source; container assembled correctly</td></tr>
<tr><td>Fill level</td><td>Below the three-quarters fill line</td></tr>
<tr><td>Age</td><td>Within three months of the assembly date</td></tr>
<tr><td>Position</td><td>Arm''s reach, stable, never on the floor</td></tr>
<tr><td>Temporary closure</td><td>Engaged between patients</td></tr>
<tr><td>Storage</td><td>Sealed containers held in a lockable area until collection</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>Overfilled or Damaged Containers</h3>
<p>Do not attempt to transfer sharps to another container, and never press contents down or retrieve items. For an overfilled container, close it with the temporary closure if possible, place it in a secondary rigid container, and contact your waste contractor for advice. For a damaged container, seal it inside a secondary rigid container, label it clearly, and contact your waste contractor. Document the incident and review your fill-level monitoring.</p>
</div>

<div class="callout callout-info">
<h3>Module 3 Complete</h3>
<p>You can now select compliant containers, assemble and label them correctly, run the temporary closure habit, and retire containers on the three-quarters and three-month rules. Module 4 covers the behaviour that makes the container work: point-of-use disposal and the elimination of recapping.</p>
</div>'),

  ('Safe Handling and Point-of-Use Disposal: Eliminating Recapping and Cross-Room Carrying',
   'The Point-of-Use Principle', 20, 1,
'<h2>Dispose at the Chair, Every Time</h2>
<p>The single most important behaviour in sharps safety is also the simplest: <strong>dispose of the sharp immediately, at the point of use</strong>. Yet recapping and carrying exposed sharps across the treatment room remain among the most common causes of needlestick injuries — in podiatry as in every healthcare discipline.</p>

<p>The Health and Safety (Sharp Instruments in Healthcare) Regulations 2013 <strong>prohibit recapping</strong> unless a risk assessment has demonstrated it necessary and a safe device is used. In podiatry practice, there is almost never a legitimate reason to recap. The sharps container should sit within arm''s reach so the sharp goes straight from the patient into the bin.</p>

<div class="callout callout-danger">
<h3>The Two Banned Behaviours</h3>
<p><strong>Recapping</strong>: two-handed recapping is the classic injury mechanism — the needle that went into the patient meets the hand holding the cap. <strong>Cross-room carrying</strong>: an exposed sharp carried across the room, down a corridor, or to "the bin later" turns one controlled disposal point into several uncontrolled journey risks. Both are eliminated by one arrangement: the container within arm''s reach of the chair.</p>
</div>

<h3>Setting Up the Treatment Room</h3>
<p>What each treatment area needs:</p>
<ul>
<li>A sharps container for blades, needles, and other sharps — correct lid colour for the procedures performed there</li>
<li>Positioned <strong>within arm''s reach</strong>, stable, and at a safe height — wall bracket or trolley, never the floor</li>
<li>Visible from your working position, so disposal does not require turning away from the patient</li>
<li>Temporary closure engaged between patients</li>
<li>For nail surgery: <strong>both orange and yellow containers</strong> in reach, so the LA needle never has to wait</li>
</ul>

<h3>Safe Handling by Instrument Type</h3>
<table>
<thead>
<tr><th>Sharp</th><th>Rule</th></tr>
</thead>
<tbody>
<tr><td>Scalpel blades</td><td>Dispose of immediately after use; never recap or manipulate by hand; use a blade remover or forceps to detach if the handle design requires it</td></tr>
<tr><td>Needles (LA)</td><td>Dispose of immediately, never recap; needle and spent cartridge go to the yellow stream</td></tr>
<tr><td>Nail nippers, bone cutters</td><td>Reusable instruments — handle carefully to avoid cuts, then into the decontamination cycle, never left on the couch or draped over the trolley</td></tr>
<tr><td>Single-use burrs and files</td><td>Dispose at the point of use into the sharps container</td></tr>
<tr><td>Reusable burrs and drill bits</td><td>Straight into the instrument tray for cleaning and sterilisation — a used burr left in debris is a hidden sharp</td></tr>
</tbody>
</table>

<h3>Making Disposal Automatic</h3>
<ul>
<li>Fixed container position — same place, every room, every session; muscle memory is a control</li>
<li>Blade removers or forceps mounted beside the container if your blade-handling routine requires a device</li>
<li>Assistant training: the assistant''s role in a busy list is to watch for a sharp waiting on the couch and prompt disposal</li>
<li>End-of-session check: couch, trolley, footrest, and drapes cleared of sharps before the room resets</li>
</ul>

<div class="callout callout-info">
<h3>Why This Beats Every Other Control</h3>
<p>Point-of-use disposal removes the whole class of "transport and intermediate handling" injuries in one move. Every later module — needlestick protocol, risk assessment, audit — builds on this behaviour being in place. If you take one operational change from this course, make it this one.</p>
</div>'),

  ('Safe Handling and Point-of-Use Disposal: Eliminating Recapping and Cross-Room Carrying',
   'Scenario Drills: When Something Goes Wrong', 15, 2,
'<h2>Rehearse Before You Need It</h2>
<p>Point-of-use disposal prevents most incidents — but not all. A sharp gets dropped, a container gets knocked, a patient''s family moves your trolley. The practices that handle these well have rehearsed the response. Work through each scenario below and confirm your own answer before reading on.</p>

<h3>Scenario 1: A Dropped Scalpel Blade Mid-Treatment</h3>
<p>You are debriding and the blade detaches and falls.</p>
<ol>
<li><strong>Do not attempt to pick it up with your hands.</strong> Use tongs or forceps to retrieve the blade, or carefully use a piece of cardboard or paper to scoop it up</li>
<li>Place it directly into the sharps container</li>
<li>Do not attempt to recap or manipulate the blade</li>
<li>If the blade is contaminated, treat it as a contamination event and clean the area thoroughly with disinfectant</li>
</ol>

<h3>Scenario 2: The Sharps Container Is Knocked Off the Trolley</h3>
<p>A container tips during a busy session.</p>
<ol>
<li>Stand still and look before moving — identify every sharp on the floor</li>
<li>Retrieve each with forceps or a scoop-and-cardboard technique, directly into a container</li>
<li>Inspect the fallen container: if the lid or seam is damaged, retire it per the damaged-container routine (secondary rigid container, label, contact your waste contractor)</li>
<li>Reposition the container so the same knock cannot recur — and record the near-miss</li>
</ol>

<h3>Scenario 3: A Needle Found on the Floor After the Patient Has Left</h3>
<ol>
<li>Clear the room of other people first</li>
<li>Retrieve with forceps, not fingers, directly into the container</li>
<li>Trace the origin: which patient, which procedure, which instrument</li>
<li>If there is any possibility someone was injured by it — staff, patient, cleaner — the needlestick protocol in Module 6 applies, including source tracing and documentation</li>
<li>Record the event and review how the sharp escaped disposal</li>
</ol>

<div class="callout callout-warning">
<h3>Found Sharps From Outside Your Practice</h3>
<p>Care homes and shared premises occasionally present needles that are not yours. Never handle unknown sharps bare-handed; retrieve with forceps into your own container, and report per that setting''s incident procedure. Your Duty of Care covers sharps you produce — but the retrieval technique is the same.</p>
</div>

<h3>Running the Drill With Your Team</h3>
<ul>
<li>Run each scenario as a 5-minute tabletop drill once a quarter</li>
<li>Alternate who leads the response — assistants as well as podiatrists</li>
<li>End every drill with one question: "what would we change so this cannot recur?"</li>
<li>Log the drill in your training records — it counts as sharps training under the 2013 Regulations</li>
</ul>'),

  ('Safe Handling and Point-of-Use Disposal: Eliminating Recapping and Cross-Room Carrying',
   'Point-of-Use Systems for Domiciliary and Care Home Visits', 15, 3,
'<h2>Taking the System on the Road</h2>
<p>Point-of-use disposal is harder away from your clinic — but the principle does not change. The sharp goes from the patient into a container, with no intermediate handling, in every setting.</p>

<h3>The Mobile Kit Standard</h3>
<ul>
<li>A <strong>transport-approved, lockable sharps container</strong> (typically 1–2 litre) carried in every visit kit</li>
<li>Positioned at the chair before the first instrument is opened — on a stable, chair-height surface agreed with the patient</li>
<li>A designated sharp-safe work surface: one cleared, wipeable area where instruments live during the appointment</li>
<li>Gauze, forceps, or a blade-removal aid in the kit for blade handling</li>
</ul>

<div class="callout callout-danger">
<h3>Never Leave a Container Behind</h3>
<p>The sharps container you bring is the sharps container that leaves with you. A container left at a care home "for the weekly visit" is uncontrolled storage in a building you do not manage, among people who did not assemble or label it. Every used sharp leaves with you, in your container, in your locked transport box.</p>
</div>

<h3>Care Home Specifics</h3>
<ul>
<li>Agree the chair-side setup with staff at the start of each visit — but do not rely on their systems; yours travels with you</li>
<li>Watch for residents who may approach the treatment area — position the container out of resident reach, with the temporary closure engaged</li>
<li>Brief the carer present on what the container is and that it must not be moved</li>
<li>On leaving: temporary closure engaged, container into the locked transport box, instruments trayed for decontamination</li>
</ul>

<h3>Domiciliary Visit Routine</h3>
<ol>
<li>Before entry: confirm the work surface and where the container will sit</li>
<li>During treatment: all disposals at the chair; nothing wrapped "to deal with later"</li>
<li>After treatment: end-of-appointment check of couch, floor, and drapes for sharps</li>
<li>Before leaving: container checked, temporary closure engaged, into the locked box</li>
</ol>

<h3>Building Your Own Checklist</h3>
<table>
<thead>
<tr><th>Stage</th><th>Check</th></tr>
</thead>
<tbody>
<tr><td>Arrival</td><td>Container out, positioned, stable, out of reach of others</td></tr>
<tr><td>During</td><td>Every disposal at the chair; temporary closure during any break</td></tr>
<tr><td>End</td><td>Room sweep for sharps; container closed; kit bag checked</td></tr>
<tr><td>Transport</td><td>Container upright in the locked box; instruments secured for decontamination</td></tr>
<tr><td>Base</td><td>Container stored in your secure storage area; added to the collection schedule</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Module 4 Complete</h3>
<p>You can now run point-of-use disposal in the clinic, respond to dropped sharps and knocked containers with rehearsed drills, and carry the same system into domiciliary and care home visits. Module 5 returns to rotary burrs and nail drills — the special precautions for dust, fume, and decontamination.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'sharps-safety-disposal-podiatrists'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

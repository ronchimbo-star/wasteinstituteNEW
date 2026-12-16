/*
# Populate lessons for Practical Waste Segregation course, modules 11-12

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 11 and 12 of
   the "Practical Waste Segregation and Staff Training" course — the Tattoo &
   Piercing Studios and Podiatry & Chiropody sector-focus modules — following the
   established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
   callout-warning / callout-danger). Final lessons end with a 'Module N Complete'
   callout-info. Concrete sector worked examples woven throughout.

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
  ('Sector Focus: Tattoo and Piercing Studios',
   'The Studio Waste Profile: Sharps, Ink, and Chemicals', 20, 1,
'<h2>Four Streams Under One Roof</h2>
<p>Tattoo and piercing studios generate sharps, clinical waste, offensive waste, and hazardous chemical waste. The waste profile is complex, the sharps volume per client is high, and the regulations are specific. Studios also sit in a distinctive legal position: soft waste from body-piercing and tattooing practice is explicitly covered by the 7kg offensive-waste rule, so quantity determines the stream.</p>

<div class="callout callout-info">
<h3>The Studio Streams</h3>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Studio Items</th></tr>
</thead>
<tbody>
<tr><td>Sharps</td><td>Orange-lidded sharps container</td><td>Tattoo needles, cartridges, piercing needles — no medicine contact</td></tr>
<tr><td>Clinical waste</td><td>Clinical waste bag (orange/yellow by composition)</td><td>Contaminated gloves, wipes, paper towels, leftover ink that has contacted equipment</td></tr>
<tr><td>Offensive waste</td><td>Tiger-stripe bag</td><td>Non-infectious soft waste contaminated with body fluids from clients not known to have an infection — where generated in quantities of 7kg or more</td></tr>
<tr><td>Chemical waste</td><td>Specialist route per contractor</td><td>Solvents, disinfectants, and other chemicals — requires COSHH assessment and specialist disposal</td></tr>
<tr><td>General waste</td><td>Black bag</td><td>Clean packaging, paper towels with no contamination, sterile field wrappers before use</td></tr>
</tbody>
</table>
</div>

<h3>The 7kg Rule Belongs to Studios</h3>
<p>Soft waste from body-piercing or tattooing practice — swabs, small dressings, cotton wool contaminated with body fluids — can normally be assumed to present no risk of infection, unless an indication to the contrary is provided by a healthcare professional. However, as waste contaminated with non-infectious body fluids is capable of causing offence, it is classed as <strong>offensive waste where generated in quantities of 7kg or more</strong>. Only where such waste is generated in small quantities (less than 7kg in one bag in any collection period) may it go into the black-bag (general waste) stream.</p>
<ul>
<li><strong>Weigh your bags.</strong> A busy studio producing one bag of bloodied wipes and swabs per day almost certainly exceeds 7kg per bag per collection period → tiger-stripe bag, contracted collection</li>
<li>A small studio producing a handful of swabs per week may sit under the threshold → black bag permitted</li>
<li>Re-weigh when volumes change (new artist, busier season); document your measurement and your chosen route</li>
</ul>

<div class="callout callout-warning">
<h3>The Infection Exception</h3>
<p>The "normally no infection risk" assumption inverts if a client discloses, or visibly presents, a transmissible infection or an open infected wound. Waste from that client''s session is clinical waste, not offensive — segregate it accordingly, without identifying the client on the bag.</p>
</div>

<h3>Walk One Session Through the Framework</h3>
<p>A client attends for a forearm tattoo and an ear piercing:</p>
<ol>
<li><strong>Tattoo needle and cartridge</strong> → orange-lidded sharps container at the workstation, immediately after use</li>
<li><strong>Piercing needle</strong> → orange-lidded sharps container at the piercing point</li>
<li><strong>Gloves, wipes, paper towels with ink and trace blood</strong> → clinical waste or offensive stream per the infection question and the 7kg rule — a busy studio''s accumulated bag goes tiger-stripe</li>
<li><strong>Leftover ink that has contacted equipment (dropper caps, ink caps with residue)</strong> → per your protocol; ink that has contacted blood/broken skin follows the contaminated soft waste route, never decanted back into stock bottles (single-use ink caps are the standard)</li>
<li><strong>Green soap and disinfectant residues</strong> → small quantities per your COSHH assessment; bulk or expired chemicals → specialist chemical route — check with your waste contractor</li>
<li><strong>Clean packaging, barrier film backing</strong> → black bag</li>
</ol>'),

  ('Sector Focus: Tattoo and Piercing Studios',
   'COSHH, Chemical Waste, and Studio Sharps Discipline', 15, 2,
'<h2>Chemicals: The Studio''s Extra Duty</h2>
<p>Unlike most sectors in this course, studios handle significant chemical inventories — green soap, surface disinfectants, stencil solutions, inks — and therefore carry <strong>COSHH</strong> (Control of Substances Hazardous to Health) duties alongside waste duties.</p>

<h3>COSH Fundamentals for Studios</h3>
<ul>
<li>Keep a COSHH inventory of every chemical product on site, with safety data sheets (SDS) available</li>
<li>Assess the risk of each product''s use and its disposal route: most used disinfectant solutions in small quantities go down the foul drain per the SDS; concentrated, expired, or bulk chemicals do not</li>
<li>Store chemicals away from sharps and clinical waste; never decant waste chemicals into food or drink containers</li>
<li>Expired or unwanted bulk chemicals, solvents, and concentrated disinfectants are <strong>hazardous chemical waste</strong> — specialist collection; check with your waste contractor before disposing of any chemical you cannot route from its SDS</li>
</ul>

<div class="callout callout-danger">
<h3>Never Mix Chemical Waste With Clinical Waste</h3>
<p>Chemicals in a clinical waste bag contaminate the treatment route and can get the whole load rejected — and chemicals poured into sharps containers or bags endanger everyone downstream. Chemical waste follows its own specialist route, documented on your waste notes.</p>
</div>

<h3>Studio Sharps Discipline</h3>
<p>Studios generate more sharps per client than any sector in this course, often in open workspaces with clients present:</p>
<ul>
<li><strong>Orange-lidded container at every workstation</strong> — within arm''s reach of the needle machine and the piercing chair</li>
<li><strong>Immediate disposal</strong>: needles and cartridges go in the moment they leave the client — never gathered on the table "while the client is still in the chair"</li>
<li><strong>Temporary closure</strong> engaged between clients — studios have visitors and children passing through; an open sharps container in a public-facing studio is a serious hazard</li>
<li><strong>Never retrieve</strong>: a dropped cartridge is collected with tongs, not fingers</li>
<li><strong>Fill lines</strong> checked at the start and end of every artist''s shift; sealed containers labelled with the studio name, point of origin, and dates</li>
</ul>

<h3>Scenario Worked Examples</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Response</th></tr>
</thead>
<tbody>
<tr><td>An artist sweeps used cartridges from the table into a bag at the end of the session</td><td>Stop the habit — every cartridge goes into the orange-lidded container immediately; re-sort the bag with tongs and retrain</td></tr>
<tr><td>A piercing needle drops on the floor mid-procedure</td><td>Tongs or dustpan — never fingers — into the sharps container; use a fresh sterile needle for the client</td></tr>
<tr><td>A client discloses hepatitis C after the session</td><td>Their session''s waste is clinical waste; follow your infection control procedure for the equipment and surfaces; document and take advice</td></tr>
<tr><td>Half a litre of expired concentrated disinfectant</td><td>Hazardous chemical waste — specialist collection per your contractor; never the foul drain, never a bag</td></tr>
<tr><td>The studio''s weekly bloodied-wipes bag weighs 9kg</td><td>Offensive waste — tiger-stripe bag and contracted collection; 7kg threshold exceeded</td></tr>
</tbody>
</table>'),

  ('Sector Focus: Tattoo and Piercing Studios',
   'Studio Station Setup and the Licensing Interface', 15, 3,
'<h2>A Station at Every Workstation</h2>
<p>Studios differ from clinical settings in one structural way: waste is produced at multiple independent workstations, each run by a different artist. Every workstation is its own waste station.</p>

<h3>Per Workstation</h3>
<ul>
<li>Orange-lidded sharps container, arm''s reach, never on the floor, temporary closure between clients</li>
<li>Two small bag holders or bins: contaminated soft waste stream (tiger-stripe or clinical per your infection/quantity assessment) and general waste</li>
<li>A laminated mini-chart: needle → sharps bin; bloodied wipes → [your documented stream]; clean packaging → black bag</li>
</ul>

<h3>Studio-Level Provisions</h3>
<ul>
<li><strong>Storage</strong>: a lockable area for sealed bags and sharps containers — studios are public-facing; storage security is non-negotiable</li>
<li><strong>Chemical point</strong>: a dedicated, signed area for chemicals awaiting specialist collection, with SDS folder adjacent</li>
<li><strong>Documentation</strong>: waste notes retained three years (hazardous items); your 7kg measurement recorded and dated</li>
<li><strong>Licensing</strong>: most local authorities license tattooing and piercing premises, and waste management features in licensing conditions and inspections. Keep your waste contract, notes, training records, and COSHH folder ready for the licensing officer — the file answers the inspection before it is asked</li>
</ul>

<div class="callout callout-info">
<h3>Training Across Artists</h3>
<p>Studios run on freelancers and guest artists — train them on arrival, not eventually. A laminated card at each station plus a two-minute walkthrough covers a guest artist''s first shift. Your studio''s waste record includes the artist''s errors; your induction protects you.</p>
</div>

<h3>Scenario Drills</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Response</th></tr>
</thead>
<tbody>
<tr><td>A guest artist brings no waste supplies and uses your bins without induction</td><td>Induct before they tattoo; supply the station; document the briefing</td></tr>
<tr><td>A parent with a child waits while the artist''s container sits open</td><td>Temporary closure engaged the moment the needle is down — no exceptions in public-facing areas</td></tr>
<tr><td>Ink caps with blood residue are put in the general bin</td><td>Re-sort with tongs, re-classify the bag, retrain: anything that contacted blood or broken skin follows the contaminated route</td></tr>
<tr><td>The piercing needle is left on the receiving tray while payment is taken</td><td>Immediate disposal at the point of use — the client''s payment is not a waste-management pause button</td></tr>
</tbody>
</table>

<h3>Your Studio Checklist</h3>
<ol>
<li>Orange-lidded sharps container at every workstation, closures used</li>
<li>7kg measurement documented; soft waste routed accordingly</li>
<li>COSHH inventory and SDS folder current</li>
<li>Chemical waste route confirmed with your waste contractor</li>
<li>Lockable storage sized to collection interval</li>
<li>Guest artist induction card in use</li>
<li>Waste file ready for licensing inspection: contract, notes, training, COSHH</li>
</ol>

<div class="callout callout-info">
<h3>Module 11 Complete</h3>
<p>Your studio now manages four streams correctly — sharps, contaminated soft waste, chemicals, and general — with the 7kg rule measured and documented. Module 12 moves to podiatry, where mobile work creates its own consent rules.</p>
</div>'),

  ('Sector Focus: Podiatry and Chiropody Practices',
   'The Podiatry Waste Profile: Blades, Clippings, and Bloodied Dressings', 20, 1,
'<h2>Diverse but Manageable</h2>
<p>Podiatry practices generate sharps (scalpel blades, needles), clinical waste (bloodied dressings), offensive waste (nail clippings, skin), and municipal waste (packaging). The waste profile is diverse but manageable with the right protocols — and the stream decisions are made at every patient''s feet, often by a single practitioner.</p>

<div class="callout callout-info">
<h3>The Podiatry Streams</h3>
<table>
<thead>
<tr><th>Stream</th><th>Container</th><th>Items</th></tr>
</thead>
<tbody>
<tr><td>Sharps</td><td>Orange-lidded sharps container (no medicine contact)</td><td>Scalpel blades, needles, nail nippers that have drawn blood or are contaminated — dispose as sharps after use</td></tr>
<tr><td>Clinical waste</td><td>Clinical waste bag</td><td>Bloodied dressings, swabs, and any item contaminated with blood from a patient known to have an infection</td></tr>
<tr><td>Offensive waste</td><td>Tiger-stripe bag</td><td>Nail clippings, skin, and soft waste contaminated with bodily fluids from patients not known to have an infection</td></tr>
<tr><td>Municipal waste</td><td>Black bag</td><td>Clean packaging, wrappers, general clinic rubbish</td></tr>
</tbody>
</table>
</div>

<h3>Nail Clippings: The Signature Podiatry Question</h3>
<p>Nail clippings and skin from patients not known to have an infection are offensive waste — tiger-stripe bag. They are capable of causing offence, which is precisely what the offensive classification exists for, but they present no infection risk from a healthy patient. Clippings from a patient with a confirmed or suspected infection (fungal, bacterial, or viral — including suspected mycotic infections being treated) follow the clinical route per your policy; check your segregation policy and confirm the borderline cases with your waste contractor.</p>

<div class="callout callout-warning">
<h3>The Scalpel Moment</h3>
<p>The classic podiatry sharps risk is blade removal: a bloodied scalpel blade being removed from the handle by hand. Use a single-handed technique or blade-remover device, blade directly into the orange-lidded container. Never pass a loaded handle across the room, and never leave used blades on the trolley "until the end of the clinic".</p>
</div>

<h3>Walk One Clinic Through the Framework</h3>
<ol>
<li><strong>Routine nail care, healthy patient</strong>: clippings → tiger-stripe; clean packaging → black bag</li>
<li><strong>Callus reduction with a blade</strong>: blade → orange-lidded container immediately after use; skin debris → tiger-stripe</li>
<li><strong>Dressing change on a venous ulcer, patient has no infection</strong>: bloodied dressing → tiger-stripe (contaminated, not infectious)</li>
<li><strong>Same ulcer, patient has a suspected wound infection</strong>: dressing and gloves → clinical waste bag</li>
<li><strong>Verrutop or similar chemical application</strong>: items with chemical/medicinal residue → follow the product''s disposal guidance and your contractor''s direction; sharps that contacted the medicine → yellow-lidded container</li>
<li><strong>Local anaesthetic for nail surgery (PNA/Wedge)</strong>: needle → yellow-lidded container (medicinal contact); phenol items per your chemical protocol and contractor guidance</li>
</ol>
<p>Five streams touched in one ordinary morning. The practitioner who sorts at the chair, item by item, keeps every bag clean.</p>'),

  ('Sector Focus: Podiatry and Chiropody Practices',
   'Mobile and Domiciliary Practice: Consent and Portability', 15, 2,
'<h2>Taking the Waste System on the Road</h2>
<p>Mobile and domiciliary practitioners need portable waste systems — and the legal question changes when waste is produced away from your registered premises. You cannot simply leave clinical waste in a care home''s bins or a patient''s household waste.</p>

<h3>The Consent Rules</h3>
<p>The professional guidance for podiatry (PRFHC) is explicit: registrants should have <strong>authorisation in writing from care homes</strong> when disposing of clinical waste on-site, and <strong>permission (verbal or written) from patients</strong> when disposing of waste at their home.</p>
<ul>
<li><strong>Care homes</strong>: obtain written authorisation naming your practice and the waste you will leave; keep it in your contract file; renew annually</li>
<li><strong>Private homes</strong>: obtain and record permission — a line in your consent form at first visit covers it; note it per patient</li>
<li><strong>Either way</strong>: the waste must be correctly bagged and sealed, and the receiving location must genuinely be able to store and dispose of it through their own contract</li>
<li>If neither consent nor a compliant route exists, the waste returns with you to your registered premises for your own collection — always the fallback</li>
</ul>

<div class="callout callout-info">
<h3>Why Consent Matters Legally</h3>
<p>Healthcare waste placed into another party''s bins becomes part of their waste stream and their Duty of Care. Without their consent, you are passing your legal duties to someone who has not agreed to carry them — and whose contract may not cover healthcare waste at all. Care home clinical waste contracts are priced on agreed volumes; unlogged additions cost them money and goodwill.</p>
</div>

<h3>The Portable Kit</h3>
<ul>
<li><strong>Portable sharps container</strong> (orange-lidded; add yellow-lidded if you administer anaesthetic or medicated products), carried in a secured box in the vehicle</li>
<li><strong>Rigid, lidded carriers</strong> for each soft waste stream used, lined and labelled</li>
<li><strong>Return-to-premises log</strong>: date, patient/visit, waste types and approximate volumes — so your transfer documentation matches your point of origin</li>
<li><strong>Vehicle rules</strong>: secured upright containers, out of passenger reach, never loose in the boot with the equipment</li>
</ul>

<h3>Worked Examples</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Response</th></tr>
</thead>
<tbody>
<tr><td>Nail cutting at a patient''s home, clippings and a wrapper produced</td><td>Permission recorded at first visit; clippings sealed into your carrier and returned to your premises unless the patient''s household route is agreed — your log records what happened</td></tr>
<tr><td>Routine podiatry in a care home day room</td><td>Written authorisation on file; waste into the home''s correct streams per your agreement; volumes within the agreed scope</td></tr>
<tr><td>Blade change at a patient''s kitchen table</td><td>Blade directly into your portable orange-lidded container — never the household bin, even with permission</td></tr>
<tr><td>Infected ulcer dressing change at home</td><td>Clinical waste stream; sealed in your carrier; returned unless a compliant consented route exists</td></tr>
</tbody>
</table>'),

  ('Sector Focus: Podiatry and Chiropody Practices',
   'Podiatry Station Setup and Drills', 15, 3,
'<h2>The Podiatry Treatment Room</h2>
<p>A fixed podiatry room serves four streams in a compact space. The layout:</p>
<ul>
<li><strong>Couch side</strong>: orange-lidded sharps container (plus yellow-lidded if anaesthetic or medicated products are used), wall-mounted or on a stand, arm''s reach — never on the floor</li>
<li><strong>Waste corner</strong>: tiger-stripe pedal bin and clinical waste pedal bin side by side, foot-operated, lined; small general bin for packaging</li>
<li><strong>Wall</strong>: podiatry colour chart — blade, clippings, bloodied dressing, wrapper, with the infection question printed in plain language</li>
</ul>

<div class="callout callout-info">
<h3>The Blade and the Bin Together</h3>
<p>Podiatry''s two riskiest items — the scalpel blade and the bloodied dressing — are produced in the same motion. Train the close-down sequence: blade into the container (single-handed), dressing into its stream, gloves into tiger-stripe (healthy patient) or clinical bag (infection), clippings into tiger-stripe. Four bins, fifteen seconds, zero contamination.</p>
</div>

<h3>Multi-Podiatrist Rooms</h3>
<p>Where several podiatrists share a room, apply the Module 5 shared-workspace rules: named start-of-shift and end-of-shift checks on the checklist, fill-line checks before each clinic session, and stock checks on liners and containers. Associates and visiting practitioners get the two-minute induction — their waste is your room''s record.</p>

<h3>Scenario Drills</h3>
<table>
<thead>
<tr><th>Scenario</th><th>Correct Response</th></tr>
</thead>
<tbody>
<tr><td>A podiatrist removes blades by hand at the end of the clinic, blades carried loose on a tray</td><td>Stop: single-handed removal or blade remover, blade directly into the container at the couch; retrain the close-down sequence</td></tr>
<tr><td>Clippings from a healthy patient are binned in the yellow clinical bag</td><td>Move to tiger-stripe; coach with the infection question; this is the sector''s most common over-classification</td></tr>
<tr><td>A dressing from a patient with a suspected infected wound goes in tiger-stripe</td><td>Re-classify upward to clinical waste; the suspected infection governs; coach the question sequence</td></tr>
<tr><td>A domiciliary visit produces waste at a home with no recorded permission</td><td>Seal and return it to your premises under your contract; record permission on the next visit''s consent</td></tr>
<tr><td>A nail nippers drops and draws blood on the floor during debridement</td><td>Tongs or dustpan — never fingers; dispose per contamination; clean per infection control; injury protocol if skin was broken</td></tr>
</tbody>
</table>

<h3>Your Podiatry Checklist</h3>
<ol>
<li>Orange-lidded container at the couch (yellow-lidded added where medicines are used)</li>
<li>Tiger-stripe and clinical pedal bins side by side; chart on the wall</li>
<li>Single-handed blade removal trained for every practitioner</li>
<li>Clippings verified in tiger-stripe, not yellow (quarterly bag check)</li>
<li>Mobile kit: portable containers, rigid carriers, return-to-premises log</li>
<li>Written care-home authorisations on file, renewed annually</li>
<li>Patient permission recorded for at-home waste disposal</li>
</ol>

<div class="callout callout-info">
<h3>Module 12 Complete</h3>
<p>Your podiatry practice now runs clean streams in the room and on the road, with consent rules documented. Module 13 widens the lens to veterinary practices, laboratories, and the remaining healthcare settings.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'practical-waste-segregation-staff-training'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

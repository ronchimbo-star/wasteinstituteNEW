/*
# Populate lessons for Piercing Aftercare course modules 1-2

1. Purpose
   Adds the authored lesson content (3 lessons per module) for modules 1 and 2 of
   the "Cleaning & Disinfection Protocols for Piercing Aftercare" course, matching
   the established lesson HTML conventions (h2/h3/h4, tables, ul/ol, callout-info /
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
  ('The Infection Control Foundation: Why Cleaning and Waste Are Inseparable in Piercing Practice',
   'The Chain of Infection: Where Piercing Breaks the Skin', 20, 1,
'<h2>A Wound in a Contaminated Room</h2>
<p>Piercing is the controlled creation of a wound. That simple fact drives everything in this course. The skin is the body''s primary barrier against microorganisms, and a piercing deliberately breaches it. Bacteria such as staphylococci and streptococci live harmlessly on intact skin — but once that barrier is broken, they can enter tissue and cause anything from a superficial local infection to sepsis. Bloodborne viruses, including hepatitis B, hepatitis C, and HIV, can be transmitted if contaminated equipment or hands contact the wound.</p>
<p>Cleaning, disinfection, and waste management are not three separate topics. They are three links in one defensive chain. A studio that cleans impeccably but bins bloodied wipes in an open general waste bin has a broken chain. A studio with perfect bins but a couch wiped once a day has a broken chain too. This module shows you where your defences sit.</p>

<div class="callout callout-info">
<h3>Key Principle</h3>
<p>The chain of infection has six links: infectious agent, reservoir (source), route of transmission, portal of entry, susceptible host, and portal of exit. Infection requires <strong>all six</strong> links to connect. Your job is to break at least one link at every stage of every procedure.</p>
</div>

<h3>The Six Links Mapped to Piercing Practice</h3>
<table>
<thead>
<tr><th>Link</th><th>In a Piercing Studio</th><th>How You Break It</th></tr>
</thead>
<tbody>
<tr><td>Infectious agent</td><td>Bacteria, viruses, fungi on skin, surfaces, and equipment</td><td>Cleaning and disinfection reduce the load; sterilisation removes it</td></tr>
<tr><td>Reservoir</td><td>Couch, work surfaces, floors, waste bins, the client''s own skin flora</td><td>Environmental cleaning schedules; prompt waste disposal</td></tr>
<tr><td>Route of transmission</td><td>Hands, shared equipment, splashes, airborne droplets</td><td>Hand hygiene; single-use gloves; safe equipment handling</td></tr>
<tr><td>Portal of entry</td><td>The fresh piercing wound itself</td><td>Sterile needles and jewellery; aseptic technique</td></tr>
<tr><td>Susceptible host</td><td>Every client with a new piercing</td><td>Aftercare advice; clean environment at exit</td></tr>
<tr><td>Portal of exit</td><td>Blood and fluid on used consumables and sharps</td><td>Immediate containment in clinical waste and sharps containers</td></tr>
</tbody>
</table>

<div class="callout callout-warning">
<h3>The Most Overlooked Link</h3>
<p>Practitioners think hardest about the portal of entry (sterile needles, sterile jewellery) and most casually about the portal of exit. Yet every bloodied wipe, contaminated glove, and used needle leaving the procedure area is an exit route carrying live organisms. Waste that sits in an open bin in the treatment room keeps the chain intact — often for hours. Correct waste disposal is infection control, not housekeeping.</p>
</div>

<h3>Why Piercing Is Uniquely High-Risk</h3>
<p>Compared with many beauty treatments, piercing combines three risk factors at once: a deliberate breach of the skin barrier, frequent contact with blood, and jewellery that is inserted deep into tissue and left in place for weeks. A piece of contamination on inserted jewellery is not wiped away in five minutes — it sits in the wound. This is why the sterilisation standard for piercing jewellery is absolute, and why the consumables around the procedure are treated as clinical waste without exception.</p>
<p>Infections following piercing range from local redness and discharge to deep-seated cartilage infections and systemic illness. Cartilage piercings are particularly unforgiving: the poor blood supply means infections can be hard to treat and can permanently deform the ear.</p>

<h3>Practical Exercise</h3>
<p>Walk your treatment area and sketch the chain of infection as it exists in your studio today:</p>
<ol>
<li>Where are the reservoirs? List every surface the client or your hands touch during a procedure.</li>
<li>What is the route of transmission? Trace your hand movements from client to bin and back.</li>
<li>Where is the portal of exit? Identify every item that leaves a procedure carrying blood or fluid, and where it goes first.</li>
</ol>
<p>Keep your sketch — Module 3 will use it to build your cleaning schedule.</p>'),

  ('The Infection Control Foundation: Why Cleaning and Waste Are Inseparable in Piercing Practice',
   'Standard Precautions: The Rules That Apply to Every Client', 15, 2,
'<h2>Precautions Without Exceptions</h2>
<p>Standard Infection Prevention and Control Precautions (SICPs) are the baseline rules that apply to <strong>every client, every procedure, every time</strong> — whether or not you believe an infection is present. You cannot see hepatitis C on a client''s skin. You cannot know a client''s staphylococcus status. That uncertainty is precisely why standard precautions are unconditional.</p>
<p>The core principle: treat the blood and bodily fluids of every client as potentially infectious. This single assumption, applied consistently, makes the decision framework for cleaning and waste dramatically simpler — because you stop guessing client by client.</p>

<h3>The Precautions That Matter for Cleaning and Waste</h3>
<table>
<thead>
<tr><th>Precaution</th><th>What It Requires</th><th>Where It Breaks the Chain</th></tr>
</thead>
<tbody>
<tr><td>Hand hygiene</td><td>Wash before and after every client, after glove removal, after waste handling</td><td>Route of transmission</td></tr>
<tr><td>Safe management of equipment</td><td>Sterile needles and jewellery; clean or single-use everything else</td><td>Portal of entry</td></tr>
<tr><td>Safe disposal of waste</td><td>All treatment waste into clinical waste; sharps into sharps containers at point of use</td><td>Portal of exit</td></tr>
<tr><td>Safe management of spillages</td><td>Immediate containment and disinfection of blood and fluid spills</td><td>Reservoir</td></tr>
<tr><td>PPE</td><td>Gloves and aprons for procedures; removed before touching anything clean</td><td>Route of transmission</td></tr>
<tr><td>Environmental cleaning</td><td>Surfaces cleaned between clients and on a documented schedule</td><td>Reservoir</td></tr>
</tbody>
</table>

<h3>The Two Questions That Decide Every Bin</h3>
<p>Under standard precautions, sorting waste becomes two yes/no questions:</p>
<ol>
<li><strong>Did this item contact blood or bodily fluid — or the piercing site?</strong> If yes, it is clinical waste. If no, ask the second question.</li>
<li><strong>Is it a sharp, or has it contacted a medicine or chemical?</strong> Sharps go in sharps containers (colour depends on contamination — Module 6); medicinally contaminated items follow the yellow or purple stream.</li>
</ol>
<p>Everything else — clean packaging, untouched wrappers, paper used for clean tasks — is general waste. The full byelaw position for piercing is stricter than for many sectors: all waste arising from treatment must be handled and disposed of as clinical waste, and Module 5 covers exactly where that line falls.</p>

<div class="callout callout-info">
<h3>Why This Beats Client-by-Client Guessing</h3>
<p>Some studios try to sort waste by "risk" of the client. That approach fails at inspection and fails in practice: staff hesitate, make exceptions, and eventually make mistakes. Standard precautions replace judgement calls with one consistent rule. The correct bin becomes a property of the <strong>item</strong>, not of the client.</p>
</div>

<h3>Common Gaps in Standard Precautions</h3>
<ul>
<li>Gloves worn while answering the phone or opening clean stock, then returned to the procedure</li>
<li>Hand hygiene skipped after binning waste ("my gloves were on")</li>
<li>Waste bins left open during procedures, allowing aerosols and splashes to reach the contents</li>
<li>Couches cleaned between clients but light switches, door handles, and trolley handles never touched</li>
<li>Sharps containers available in the room but not within arm''s reach of the procedure</li>
</ul>
<p>Each of these is a small, invisible break in your own discipline — and each is exactly what an Environmental Health Officer looks for.</p>

<h3>Practical Exercise</h3>
<p>For your last five procedures, write down every item you discarded and which bin it actually went into. Then apply the two questions above to each item. Note every mismatch between what happened and what standard precautions require. This list becomes your personal correction plan for Module 5.</p>'),

  ('The Infection Control Foundation: Why Cleaning and Waste Are Inseparable in Piercing Practice',
   'Mapping Your Studio: A Chain-of-Infection Walkthrough', 15, 3,
'<h2>From Theory to Floor Plan</h2>
<p>This lesson converts the concepts from Lessons 1 and 2 into a working map of your own studio. By the end you will have three artefacts you will reuse throughout this course: a risk map, a contact list, and a waste-route diagram.</p>

<h3>Step 1: Draw the Risk Map</h3>
<p>Sketch your treatment area and mark three zones:</p>
<table>
<thead>
<tr><th>Zone</th><th>Definition</th><th>Typical Items</th><th>Cleaning Standard</th></tr>
</thead>
<tbody>
<tr><td>Critical zone</td><td>Surfaces the sterile field or wound could contact</td><td>Couch surface, trolley top, instrument trays</td><td>Clean and disinfect between every client</td></tr>
<tr><td>Semi-critical zone</td><td>Surfaces hands touch during procedures</td><td>Trolley handles, light positions, equipment controls</td><td>Clean and disinfect daily at minimum; between clients when visibly soiled</td></tr>
<tr><td>Non-critical zone</td><td>Surfaces clients and staff touch outside the procedure</td><td>Door handles, chairs, reception items, floors</td><td>Routine daily cleaning</td></tr>
</tbody>
</table>

<h3>Step 2: List the Hand-Contact Points</h3>
<p>During a procedure, your gloved hands touch far more than the client. Walk through one procedure mentally and write down every surface your hands or gloves contact: the cassette or packaging, the clamp, the skin marker, the wipe packet, the bin pedal or rim, the jewellery packet, the trolley. Each contact point is a transmission route from the wound to a surface that will outlive the appointment. Anything on that list either gets disinfected between clients, is covered with a single-use barrier, or must never be touched during a procedure.</p>

<div class="callout callout-warning">
<h3>The Bin Is Part of the Procedure</h3>
<p>The waste container is the single most frequently touched — and least frequently cleaned — surface in a treatment room. A glove brushes the rim of an open bag carrying bloodied wipes, then returns to the sterile field. Closing this loop is simple: use foot-operated pedal bins, keep bags closed when not in use, and position containers so items drop in without hand contact. Module 7 covers the full workstation layout.</p>
</div>

<h3>Step 3: Trace the Waste Route</h3>
<p>For each waste type produced in your studio, trace its journey from the moment of discard to collection:</p>
<ol>
<li><strong>Sharps:</strong> needle → sharps container (point of use) → sealed and labelled → secure storage → licensed carrier</li>
<li><strong>Clinical waste:</strong> bloodied wipe or glove → clinical waste bag in pedal bin → sealed at three-quarters full → point-of-origin label → secure storage → licensed carrier</li>
<li><strong>General waste:</strong> clean wrapper → black bag → normal commercial refuse</li>
</ol>
<p>For each arrow in the route, ask: can a child, client, or member of the public reach this at any point? Can the contents leak or spill? Is the container the correct colour and type? Every weak arrow is both an infection route and a compliance failure.</p>

<h3>Your Studio Walkthrough Checklist</h3>
<ul>
<li>Risk map drawn with critical, semi-critical, and non-critical zones marked</li>
<li>Hand-contact point list completed for one full procedure</li>
<li>Waste route traced for sharps, clinical waste, and general waste</li>
<li>Every bin and container in the treatment area identified by colour and purpose</li>
<li>Gaps noted: surfaces without a cleaning owner, bins without lids, contact points without barriers</li>
</ul>

<div class="callout callout-info">
<h3>Module 1 Complete</h3>
<p>You can now see your studio as a chain of infection and know the six points where cleaning and waste break it. Module 2 turns to the technical vocabulary of that defence: the difference between cleaning, disinfection, and sterilisation — and which level each item in your studio actually requires.</p>
</div>'),

  ('Cleaning vs. Disinfection vs. Sterilisation: What to Use, When, and on What',
   'Three Levels of Decontamination: Clean, Disinfect, Sterilise', 20, 1,
'<h2>Not All "Clean" Means the Same Thing</h2>
<p>Three words are used loosely in most studios and precisely in regulations. Mixing them up wastes money, damages equipment, and — critically — leaves clients exposed.</p>
<table>
<thead>
<tr><th>Level</th><th>What It Does</th><th>Typical Method</th><th>Applies To</th></tr>
</thead>
<tbody>
<tr><td>Cleaning</td><td>Removes visible dirt, organic matter, and most microorganisms — but does not kill all of them</td><td>Detergent and warm water, then dry</td><td>Floors, walls, general surfaces; always the first step before disinfection</td></tr>
<tr><td>Disinfection</td><td>Kills most microorganisms on a surface, but not necessarily spores</td><td>Bleach solution (1000 ppm available chlorine), 70% isopropanol, approved disinfectant wipes</td><td>Work surfaces, couches, equipment contacting intact skin</td></tr>
<tr><td>Sterilisation</td><td>Kills <strong>all</strong> microorganisms, including spores</td><td>Autoclave (heat) or validated chemical process</td><td>Needles, jewellery, clamps, anything penetrating skin</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>The Non-Negotiable Rule</h3>
<p>You cannot disinfect a dirty surface. Organic matter — blood, serum, ink, wax — shields microorganisms from disinfectants and can neutralise them chemically. Cleaning always comes first: remove the soil, then disinfect. Skipping straight to the bleach spray is one of the most common and most dangerous shortcuts in the industry.</p>
</div>

<h3>The Byelaw Requirements</h3>
<p>Local authority byelaws for skin-piercing translate this hierarchy into specific duties:</p>
<ul>
<li>Tables, couches, and seats used by clients must have a <strong>smooth impervious surface</strong>, disinfected <strong>immediately after use</strong> and at the end of each working day</li>
<li>Any furniture used in treatment must be covered with a <strong>disposable paper sheet, changed for each client</strong></li>
<li>Needles, metal instruments, and any equipment used in treatment or for handling needles must be <strong>sterile until used</strong></li>
<li>Walls, doors, floors, and ceilings must be kept clean and in good enough repair to be cleaned effectively</li>
</ul>

<h3>Mapping Your Inventory to the Three Levels</h3>
<p>Take every item in your treatment area and assign it a level. Most studios find the exercise reveals items they have never consciously classified:</p>
<ul>
<li><strong>Sterilise:</strong> piercing needles, jewellery inserted into fresh piercings, clamps and forceps that touch the site, any reusable instrument that penetrates or contacts broken skin</li>
<li><strong>Disinfect:</strong> couch surfaces, trolley tops, work surfaces, headrests, anything contacting intact skin or gloved hands during procedures</li>
<li><strong>Clean only:</strong> floors, walls, door frames, storage exteriors, reception furniture</li>
<li><strong>Single-use, then dispose:</strong> needles, paper couch rolls, gauze, cotton buds, gloves — cleaning these is never an option</li>
</ul>

<div class="callout callout-warning">
<h3>The Item That Cannot Be Disinfected</h3>
<p>Some items cannot survive any decontamination method — foam cushions, cracked couch covers, damaged trolleys with seams and fabric. These are permanent reservoirs. The correct response is replacement, not more bleach. An impervious, smooth couch surface is a byelaw requirement precisely because fabric cannot be disinfected reliably.</p>
</div>

<h3>Practical Exercise</h3>
<p>Build your inventory table now: three columns (item, level required, current method used). Mark every row where the current method falls below the required level. Those rows are your Module 3 action list.</p>'),

  ('Cleaning vs. Disinfection vs. Sterilisation: What to Use, When, and on What',
   'Choosing the Right Product: Detergent, Bleach, and Alcohol in Practice', 15, 2,
'<h2>Three Products, Three Jobs</h2>
<p>Most studios need only three decontamination products, used correctly. Problems arise when one product is used for every job.</p>
<table>
<thead>
<tr><th>Product</th><th>Use It For</th><th>Do Not Use It For</th><th>Contact Time</th></tr>
</thead>
<tbody>
<tr><td>General-purpose detergent and warm water</td><td>Cleaning all surfaces before disinfection; floors; daily cleaning of non-critical surfaces</td><td>Killing organisms on its own — detergent cleans, it does not disinfect</td><td>Until visibly clean, then dry</td></tr>
<tr><td>Bleach solution (1000 ppm available chlorine)</td><td>Disinfecting high-risk treatment surfaces after cleaning; blood spill areas at higher strength</td><td>Unsealed metal surfaces (corrodes), skin, jewellery, porous material</td><td>Per manufacturer; surface must stay wet, then be rinsed and dried where required</td></tr>
<tr><td>70% isopropanol (IPA)</td><td>Non-disposable equipment contacting blood that cannot be sterilised; small item wipes</td><td>Surfaces with visible organic soil — alcohol fixes protein onto surfaces</td><td>Full evaporation time; surface must stay visibly wet</td></tr>
</tbody>
</table>

<h3>Worked Examples</h3>

<h4>A bloodied wipe has left a smear on the trolley top</h4>
<p>Clean first with detergent and warm water to remove the organic soil. Then disinfect with bleach solution at 1000 ppm. Using alcohol directly would fix the protein residue and leave organisms protected. <strong>Detergent, then bleach.</strong></p>

<h4>The couch between clients, no visible soil</h4>
<p>The byelaw position is unambiguous: disinfect immediately after use regardless of appearance. Wipe with hot soapy water, dry thoroughly, disinfect, and change the disposable paper sheet. <strong>Disinfect every time.</strong></p>

<h4>Your reusable clamps after a procedure</h4>
<p>They penetrated skin — they need sterilisation, not disinfection. Clean, inspect, package, and autoclave per your validated cycle. Alcohol soaking is not a substitute for sterilisation of skin-penetrating instruments. <strong>Autoclave.</strong></p>

<h4>A dropped, packaged needle before use</h4>
<p>The packaging integrity is compromised; the contents can no longer be assumed sterile. Discard it as clinical waste (it is still a sharp once exposed) and open a fresh sterile unit. Never "clean" a needle that entered a fresh package. <strong>Discard.</strong></p>

<div class="callout callout-danger">
<h3>Bleach and Mixing</h3>
<p>Never mix bleach with other cleaning products — particularly those containing acids or ammonia, which can release dangerous gases. Bleach solutions also degrade: make up fresh solution at the correct dilution rather than topping up an old bottle, and store concentrates locked away. Check your product''s guidance for the correct dilution to reach 1000 ppm available chlorine.</p>
</div>

<h3>Contact Time: The Forgotten Variable</h3>
<p>A disinfectant that is wiped off after two seconds has not disinfected anything. The surface must remain visibly wet for the product''s stated contact time. In practice this means: apply generously, walk away, come back, then dry. Spraying and immediately wiping is cleaning theatre, not disinfection.</p>

<h3>Storage and Replenishment Rules</h3>
<ul>
<li>Label every spray bottle with contents, dilution, and date made up</li>
<li>Never decant chemicals into unlabelled bottles</li>
<li>Keep concentrates in a locked or restricted store, away from the treatment area</li>
<li>Stock single-use disinfectant wipes for the couch if contact-time discipline is hard to maintain</li>
<li>Keep safety data sheets (SDS) for every product in your COSHH file</li>
</ul>

<h3>Practical Exercise</h3>
<p>Photograph every cleaning product currently in your treatment area. Against each, write: what it is, what the label claims, what job it is actually being used for, and what job it should be doing. Discard or relabel anything failing the test.</p>'),

  ('Cleaning vs. Disinfection vs. Sterilisation: What to Use, When, and on What',
   'Your Decontamination Decision Tree', 15, 3,
'<h2>One Tree for Every Item</h2>
<p>This lesson assembles Modules 1 and 2 into a single decision tree. Print it, laminate it, and put it where stock is unpacked — because the moment to classify an item is when it arrives, not when you are holding it over a bin.</p>

<h3>The Decision Tree</h3>
<ol>
<li><strong>Will it penetrate skin or contact broken skin?</strong> Yes → it must be sterile at the point of use. Single-use disposable, or autoclaved reusable. No exceptions.</li>
<li><strong>If not skin-penetrating: is it single-use by design?</strong> (Needles, cartridges, gauze, cotton buds, paper couch covers.) Yes → use once, then dispose in the correct stream.</li>
<li><strong>Is it a hard surface or reusable equipment contacting intact skin?</strong> → Clean with detergent, then disinfect. Between clients for critical surfaces; daily minimum for the rest.</li>
<li><strong>Is it a floor, wall, or general non-critical surface?</strong> → Detergent clean on a scheduled frequency.</li>
<li><strong>Has any of the above contacted blood or visible soil?</strong> → Cleaning must precede disinfection, and the soil goes into clinical waste, not general waste.</li>
</ol>

<h3>Frequency Schedule: Who Does What, When</h3>
<table>
<thead>
<tr><th>Task</th><th>Frequency</th><th>Owner</th></tr>
</thead>
<tbody>
<tr><td>Couch: clean, dry, disinfect, fresh paper sheet</td><td>Between every client and at end of day</td><td>Practitioner performing the procedure</td></tr>
<tr><td>Trolley top, work surfaces, headrest</td><td>Between clients when soiled; disinfected at end of day</td><td>Practitioner; end-of-day by duty cleaner</td></tr>
<tr><td>Floors</td><td>Daily mop with detergent</td><td>Named duty</td></tr>
<tr><td>Sinks and basins</td><td>Daily with standard detergent</td><td>Named duty</td></tr>
<tr><td>Door handles, light switches, shared equipment</td><td>Daily</td><td>Named duty</td></tr>
<tr><td>Sharps container check and clinical bag seal check</td><td>Start and end of every shift</td><td>Opening/closing practitioner</td></tr>
</tbody>
</table>

<div class="callout callout-info">
<h3>Why "Named Duty" Matters</h3>
<p>"Someone cleans the floors" means no one cleans the floors. Every frequency row needs a name attached — a person, not a role title. When the schedule is checked in Module 10''s audit, the first question is always "who?"</p>
</div>

<h3>Drill: The Thirty-Second Sort</h3>
<p>Run this drill with your team monthly. Hold up (or name) ten items in sequence and have each team member call out the disposal or decontamination action:</p>
<ul>
<li>Used needle → sharps container, immediately, point of use</li>
<li>Bloodied cotton bud → clinical waste bag</li>
<li>Clean needle packaging → general waste</li>
<li>Glove worn during the procedure → clinical waste</li>
<li>Glove worn to answer the phone → general waste</li>
<li>Blood smear on trolley → detergent clean, then bleach disinfect, wipe to clinical waste</li>
<li>Dropped sterile cassette → discard whole unit; exposed needle to sharps container</li>
<li>Used clamp → clean, inspect, package, autoclave</li>
<li>Wax or ink residue on couch → remove soil first, then disinfect</li>
<li>Fresh blood spill → spillage protocol (Module 3)</li>
</ul>

<h3>Your Action Checklist Before Module 3</h3>
<ol>
<li>Inventory table complete: every item assigned a decontamination level</li>
<li>Three-product system in place: detergent, 1000 ppm bleach, 70% IPA — correctly labelled</li>
<li>Contact times checked against product guidance and posted at the sink</li>
<li>Frequency schedule written with named owners for every row</li>
<li>Decision tree printed and displayed</li>
</ol>

<div class="callout callout-info">
<h3>Module 2 Complete</h3>
<p>You now know which decontamination level every item in your studio requires, which product does each job, and the schedule that makes it happen. Module 3 takes this framework into the treatment area itself — surfaces, couches, floors, and the spillage protocol you hope never to need.</p>
</div>')
) AS l(module_title, title, duration, display_order, content)
  ON c.slug = 'cleaning-disinfection-protocols-piercing-aftercare'
  AND m.title = l.module_title
  AND NOT EXISTS (
    SELECT 1 FROM lessons existing
    WHERE existing.module_id = m.id AND existing.title = l.title
  );

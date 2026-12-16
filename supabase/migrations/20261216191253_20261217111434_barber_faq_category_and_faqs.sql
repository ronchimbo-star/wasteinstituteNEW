-- =====================================================================
-- Migration: 20261217111434_barber_faq_category_and_faqs.sql
-- Title:     Barber Shop Waste - FAQ Category and 12 FAQs
-- Purpose:   Create the 'Barber Shop Waste' FAQ category and populate
--            it with 12 published FAQs supporting the Waste Institute
--            course 'barber-shop-waste-management' (byelaw compliance,
--            hair clippings disposal, sharps, EHO inspection readiness).
-- Changes:   - Inserts faq_categories row (slug 'barber-shop-waste',
--              display_order 25) only if the slug does not exist.
--            - Inserts 12 FAQs into that category with display_order
--              1-12 and published = true, idempotent on
--              (category_id, question).
--            - FAQs authored from the course module content; all
--              [citation:N] markers stripped; single quotes escaped.
-- Idempotency: Category insert guarded by WHERE NOT EXISTS on slug;
--            FAQ insert guarded by WHERE NOT EXISTS on (category_id,
--            question).
-- =====================================================================

INSERT INTO faq_categories (name, slug, description, display_order)
SELECT 'Barber Shop Waste', 'barber-shop-waste', 'Waste questions for barber shops: byelaw compliance, hair clippings, sharps and EHO inspection readiness.', 25
WHERE NOT EXISTS (SELECT 1 FROM faq_categories WHERE slug = 'barber-shop-waste');

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES
  ('Do barber shops have to register with the local council?', 'In many areas of England, yes. You may have to register with your local council if you run a hairdressing or barbering business so that they can check you are following health and safety rules. Where registration applies, you must display a copy of your certificate where it can be easily seen by customers. Requirements vary by council, so confirm your own authority''s position and keep the certificate displayed and current.', 1),
  ('How should I dispose of hair clippings in my barber shop?', 'Byelaws are explicit about sweepings: hair and litter must be placed in suitable covered receptacles and emptied at least once a day. In practice, use a covered hair caddy at every workstation, sweep hair into it between clients, and empty it into your sealed waste store at close of trade. Hair clippings are commercial waste — never put them in domestic kerbside collections, especially if you also work from home or mobile.', 2),
  ('Is hair clippings waste clinical waste?', 'No. Ordinary hair clippings from routine haircuts are not clinical waste. Clinical classification is triggered by risk — sharps, or waste contaminated with blood where infection risk exists. Hair clippings are classified within the municipal/commercial streams (20 01 xx / 20 03 xx EWC codes); the 18 01 xx clinical codes apply only where blood or sharps are involved.', 3),
  ('What is my duty of care as a barber shop waste producer?', 'Section 34 of the Environmental Protection Act 1990 requires you to classify your waste correctly, store it securely, transfer it only to a registered waste carrier, document every transfer with a waste transfer note, and retain those notes for at least two years. The duty stays with you even after the waste leaves your shop — if your bags are fly-tipped, the Environment Agency will ask what checks you made.', 4),
  ('How do I check my waste carrier is legitimate?', 'Ask for the carrier''s registration number and verify it on the Environment Agency public register (or the equivalent register in Scotland, Wales or Northern Ireland) before the first collection and at least annually afterwards. Confirm the registration is current, note its expiry, ask which facilities receive your waste, and check they supply accurate transfer notes. Unregistered "man with a van" collectors are the most common route to fly-tipping liability for barbershops.', 5),
  ('How long must I keep waste transfer notes?', 'At least two years. Every transfer of waste from your shop must be accompanied by an accurate written description — type of waste, quantity, EWC codes and the parties involved — and both parties must sign. File each note on the day of collection in a dated folder (physical or scanned) so you can produce it within minutes during an inspection.', 6),
  ('Do I need a sharps container in a barber shop?', 'Only if your services can produce sharps — cut-throat razor work, dermarolling, or any needle-based treatment. Where sharps arise, they must go directly into a BS 7320-conformant, UN-approved sharps container at the point of use, never into a bin bag. Close the container permanently at the three-quarters fill line and arrange collection through a licensed clinical waste provider. If you offer no such services, document that decision instead.', 7),
  ('What happens if a client is cut and bleeds during a shave?', 'Seal any blood-soaked wipes or dressings in a bag and apply the clinical waste test: waste with blood present and infection risk follows the clinical route (18 01 xx EWC codes) with appropriate bags and a licensed collection. Sharps from the service go straight into the sharps container. Small bloodied wipes without infection risk can usually stay in general waste — but write the decision down in advance as a shop policy so staff act consistently.', 8),
  ('Does Simpler Recycling apply to barber shops?', 'Yes. Since 31 March 2025, workplaces in England with 10 or more full-time equivalent employees must separate dry recyclables (paper, card, plastic, metal) and food waste where relevant from general waste. From 31 March 2027 the requirement extends to micro-businesses with fewer than 10 FTE, which covers most barbershops. Set up a labelled mixed dry recyclables container at your stock cupboard and update your waste contract and transfer note descriptions accordingly.', 9),
  ('Can I put leftover hair dye or bleach down the drain?', 'Only small trace residues. Colour rinsed from tools and bowls with copious water is generally acceptable to drain in line with water company guidance. Bulk or concentrated chemicals — unused bleach, oxidiser, concentrated disinfectant — must never be poured down the drain: where the safety data sheet and quantity indicate, they are hazardous/special waste requiring a licensed collection and consignment paperwork. Never mix chemicals when clearing up.', 10),
  ('What will the EHO check during a barbershop inspection?', 'Environmental Health Officers check byelaw compliance (cleanliness of premises, equipment and operatives), covered waste receptacles emptied at least daily, secure and overflowing-free waste storage, correct registration displayed where required, waste transfer notes and carrier registration, and staff training records. Expect an unannounced walk-round that includes the waste store, followed by a request to see documentation.', 11),
  ('What documents should I have ready for an EHO inspection?', 'Keep one current compliance file containing: your local authority registration certificate (displayed publicly as required); two years of waste transfer notes plus carrier registration checks; any clinical waste consignment notes; your COSHH assessment and safety data sheets; dated, signed staff training records; and your quarterly self-inspection sheets and collection logs. A coherent, up-to-date file is itself evidence that waste compliance is actively managed.', 12)
) AS f(question, answer, display_order)
  ON fc.slug = 'barber-shop-waste'
WHERE NOT EXISTS (
  SELECT 1 FROM faqs existing WHERE existing.category_id = fc.id AND existing.question = f.question
);
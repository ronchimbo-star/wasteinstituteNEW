/*
====================================================================
 Migration: 20261217111443_duty_faqs.sql
 Course:    duty-of-care-waste-transfer-notes
            (Duty of Care & Waste Transfer Notes Explained)

 PURPOSE:
   Creates the "Duty of Care & Transfer Notes" FAQ category and
   inserts the ten course FAQs covering duty of care, transfer
   notes, consignment notes, EWC codes, retention, carrier checks
   and enforcement.

 CHANGES:
   1. Inserts FAQ category:
      - name:          'Duty of Care & Transfer Notes'
      - slug:          'duty-of-care-transfer-notes'
      - display_order: 26
      - description:   'Duty of care and waste documentation
        questions: transfer notes, consignment notes, EWC codes,
        retention and enforcement.'
      Only inserted if the slug does not already exist.
   2. Inserts 10 FAQs into that category (published = true,
      display_order 1-10), idempotent on (category_id, question).

 IDEMPOTENCY:
   The category insert is guarded by WHERE NOT EXISTS on slug; the
   category UUID is resolved by lookup, not hardcoded. Each FAQ is
   guarded by WHERE NOT EXISTS on (category_id, question), so
   re-running inserts nothing and changes nothing.

 NOTES:
   - No transaction wrapper (no BEGIN/COMMIT); applied via the
     Supabase migration runner.
   - All content is British English, regulatory-precise UK tone.
====================================================================
*/

INSERT INTO faq_categories (name, slug, description, display_order)
SELECT 'Duty of Care & Transfer Notes', 'duty-of-care-transfer-notes',
       'Duty of care and waste documentation questions: transfer notes, consignment notes, EWC codes, retention and enforcement.',
       26
WHERE NOT EXISTS (
  SELECT 1 FROM faq_categories WHERE slug = 'duty-of-care-transfer-notes'
);

INSERT INTO faqs (category_id, question, answer, display_order, published)
SELECT fc.id, f.question, f.answer, f.display_order, true
FROM faq_categories fc
JOIN (VALUES

('Do I need a new waste transfer note for every collection, or does one cover the whole year?',
'<p>By default, a <strong>waste transfer note is required for every movement</strong> of non-hazardous waste from your premises — each collection is a separate transfer. However, if your collections repeat with the <strong>same parties, the same waste types and the same frequency</strong>, you can use a <strong>season ticket</strong>: a single annual transfer note covering the series of movements. The ticket must be reviewed or renewed at least every 12 months, and any change to the waste, the carrier or the collection pattern falls outside it. Hazardous waste, including infectious clinical waste, never travels on a season ticket — it requires a consignment note for each movement.</p>', 1),

('How long do I have to keep waste transfer notes and consignment notes?',
'<p>The minimum retention periods are: <strong>waste transfer notes for non-hazardous waste — 2 years</strong>, counted from the date of transfer; and <strong>hazardous waste consignment notes — 3 years</strong>, counted from the date of the movement. Season tickets should be kept for 2 years from the end of their 12-month period. These are minimums, not targets: keeping records for three to five years is best practice because complaints, insurance queries and investigations frequently arise after the statutory period expires. Records must also be retrievable — you should be able to produce any document within one working day of a regulator asking.</p>', 2),

('What is the difference between a waste transfer note and a consignment note?',
'<p>A <strong>waste transfer note</strong> documents transfers of <strong>non-hazardous</strong> waste under the duty of care in section 34 of the Environmental Protection Act 1990. A <strong>consignment note</strong> documents movements of <strong>hazardous waste</strong> under the Hazardous Waste Regulations, and is more detailed: the producer completes Part A (description, EWC codes, hazardous property codes, quantity), each carrier completes Part B, and the receiving treatment site completes Part C to confirm receipt and treatment. The classification of your waste decides which document applies — infectious clinical waste classified under EWC code 18 01 03* and cytotoxic medicines under 18 01 08* always require consignment notes, never plain transfer notes.</p>', 3),

('Which EWC codes apply to clinical waste from my practice?',
'<p>The most commonly used healthcare codes are in <strong>chapter 18</strong> (waste from human or animal health care): <strong>18 01 03*</strong> for wastes whose collection and disposal is subject to special requirements to prevent infection (hazardous — typically infectious soft clinical waste and sharps assessed as infectious); <strong>18 01 04</strong> for wastes not subject to special requirements such as dressings, plaster casts and IV bags (non-hazardous); <strong>18 01 02</strong> for body parts and organs; <strong>18 01 08*</strong> for cytotoxic and cytostatic medicines (hazardous); and <strong>18 01 09</strong> for other medicines. Genuinely domestic waste from waiting rooms and staff areas falls under <strong>chapter 20</strong>, most often <strong>20 03 01</strong> (mixed municipal waste). The choice between mirror entries such as 18 01 03* and 18 01 04 depends on the properties of the actual waste, and the reasoning should be documented.</p>', 4),

('How do I check that my waste carrier is properly registered?',
'<p>Check the carrier on the <strong>public register of waste carriers, brokers and dealers</strong> maintained free of charge by the environment regulator — the Environment Agency in England, Natural Resources Wales in Wales, SEPA in Scotland and NIEA in Northern Ireland. Confirm the registration is <strong>active</strong>, is <strong>upper tier</strong> (required for carrying other people&apos;s waste commercially), and that the registered name matches the company actually collecting your waste. Record the check: date, registration number, status shown and who performed it. Repeat the check at least annually and whenever the carrier, subcontractor or registration number changes. Branded vehicles and certificates are not evidence — only the register is.</p>', 5),

('Does hiring a licensed waste contractor remove my legal responsibility for the waste?',
'<p>No. The duty of care under <strong>section 34 of the Environmental Protection Act 1990</strong> cannot be delegated. Even when a registered contractor handles collection, transport and disposal, your organisation remains the waste producer and must still take all reasonable steps: describing the waste accurately, ensuring it is transferred to an authorised person, keeping it securely, and retaining records. If your waste is later fly-tipped, regulators trace it back to you and examine <em>your</em> documentation — a contractor&apos;s promise to &quot;take full responsibility&quot; has no legal effect on your statutory position.</p>', 6),

('What happens if my waste ends up fly-tipped — am I liable?',
'<p>You can be. Fly-tipped waste is searched for identifiable material, and clinical waste is particularly traceable through prescription packaging, practice letterhead and branded items. If the waste is traced to your organisation, the regulator examines whether you met your duty of care: was there a signed transfer note with an accurate description and correct EWC code, and was the carrier verified on the public register at the time? If your paperwork is complete and the carrier was registered, you have a strong defensible position. If documentation is missing, unsigned or misdescribed — or the carrier was never checked — you can face a fixed penalty notice or prosecution, with fines for duty of care breach up to unlimited amounts.</p>', 7),

('What is a season ticket and when can my practice use one?',
'<p>A <strong>season ticket</strong> is a waste transfer note covering a series of repeated transfers instead of a single movement. It can be used only where the <strong>same producer and the same registered carrier</strong> are involved throughout, the <strong>same waste types</strong> (described with the same EWC codes) are collected, the collections follow the <strong>same stated frequency</strong>, and the ticket is <strong>reviewed or renewed at least every 12 months</strong>. It covers only movements matching its description and pattern — adding a new waste stream, changing the collection frequency or switching carrier all break the ticket, and movements after that point are undocumented until new paperwork is issued. Season tickets apply to non-hazardous waste only; hazardous waste movements require individual consignment notes.</p>', 8),

('What are the penalties for breaching the duty of care?',
'<p>Enforcement escalates with the seriousness of the breach. Minor, promptly remedied failures typically attract <strong>advice and guidance</strong>. Defined duty of care offences — such as transferring waste without documentation or to an unregistered carrier — may be dealt with by a <strong>fixed penalty notice</strong> as an alternative to prosecution. More serious or repeated breaches lead to <strong>enforcement notices</strong>, formal cautions, or <strong>prosecution</strong>: conviction can bring an <strong>unlimited fine</strong>, and courts may also make confiscation orders where offenders profited from illegal waste activity. Aggravating factors include misdescribing waste to cut costs, ignoring earlier warnings, and missing or fabricated records; documented register checks, honest descriptions and complete, promptly produced records all mitigate.</p>', 9),

('What information must appear on a waste transfer note?',
'<p>A compliant transfer note must carry: the full name and address of the <strong>transferor</strong> (your organisation) and the <strong>transferee</strong> (the carrier); the carrier&apos;s <strong>registration number</strong>; a full <strong>description of the waste</strong> including the correct <strong>EWC code</strong> for each stream; the <strong>quantity</strong> (container count and approximate weight); the <strong>physical form and packaging</strong>; your <strong>SIC code</strong>; the <strong>place, date and time</strong> of the transfer; and <strong>signatures of both parties</strong>. The description must be sufficient for anyone in the chain to handle the waste safely — vague wording like &quot;clinical waste&quot; or &quot;general rubbish&quot; with no EWC code is the most common failure inspectors find, and both parties to a misdescribed note can commit an offence.</p>', 10)

) AS f(question, answer, display_order)
  ON fc.slug = 'duty-of-care-transfer-notes'
WHERE NOT EXISTS (
  SELECT 1 FROM faqs existing
  WHERE existing.category_id = fc.id AND existing.question = f.question
);

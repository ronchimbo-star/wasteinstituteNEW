/*
# Fix malformed table cell markup in five authored lessons

1. Purpose
   Corrects five hand-authored HTML table fragments that contained malformed cell
   tags (stray characters inside closing/opening td tags, and th used in place of
   td). Content meaning is unchanged; only the markup is repaired.

2. Changes
   - `lessons`: 5 rows updated via targeted replace() on unique malformed substrings.
     Beauty course: "Wax Pots, Liners, and Waxing Waste", "Nail Bar Waste: Dust,
     Acetone, and Sharp Tools", "Chemical Waste Streams and Your Chemical Inventory".
     Data-driven course: "Reporting Segregation Performance to Boards and Customers",
     "Building Your Reusable Data Pack".

3. Idempotency
   - Each replace() only alters rows still containing the malformed substring; once
     repaired, re-running the migration is a no-op.
*/

UPDATE lessons
SET content = replace(content,
  '<td>General waste (or hygiene where agreed)</td strips></tr>',
  '<td>General waste (or hygiene where agreed)</td></tr>')
WHERE title = 'Wax Pots, Liners, and Waxing Waste'
  AND content LIKE '%</td strips>%';

UPDATE lessons
SET content = replace(content,
  '<td>Unused or expired products (monomer, primer, gels)</td      >Unopened or part-used chemicals</td>',
  '<td>Unused or expired products (monomer, primer, gels)</td><td>Unopened or part-used chemicals</td>')
WHERE title = 'Nail Bar Waste: Dust, Acetone, and Sharp Tools'
  AND content LIKE '%</td      >%';

UPDATE lessons
SET content = replace(content,
  '<td>Lash / brow tints (aniline derivatives)</td<      ><td>Harmful, sensitising</td>',
  '<td>Lash / brow tints (aniline derivatives)</td><td>Harmful, sensitising</td>')
WHERE title = 'Chemical Waste Streams and Your Chemical Inventory'
  AND content LIKE '%</td<      >%';

UPDATE lessons
SET content = replace(content,
  '<td>Risk note</th>',
  '<td>Risk note</td>')
WHERE title = 'Reporting Segregation Performance to Boards and Customers'
  AND content LIKE '%<td>Risk note</th>%';

UPDATE lessons
SET content = replace(content,
  '<td>Provenance note</th>',
  '<td>Provenance note</td>')
WHERE title = 'Building Your Reusable Data Pack'
  AND content LIKE '%<td>Provenance note</th>%';
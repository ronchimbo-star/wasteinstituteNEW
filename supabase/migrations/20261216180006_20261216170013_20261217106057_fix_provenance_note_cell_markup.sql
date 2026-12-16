/*
# Fix remaining malformed table cell in "Building Your Reusable Data Pack"

1. Purpose
   Repairs the one malformed cell markup not caught by the previous corrective
   migration (the substring differed slightly from the pattern used there):
   "<td>5. Provenance note</th>" should close with </td>.

2. Changes
   - `lessons`: 1 row updated via replace() on the malformed substring.

3. Idempotency
   - The replace() only alters rows still containing the malformed substring;
     once repaired, re-running the migration is a no-op.
*/

UPDATE lessons
SET content = replace(content,
  '<td>5. Provenance note</th>',
  '<td>5. Provenance note</td>')
WHERE title = 'Building Your Reusable Data Pack'
  AND content LIKE '%<td>5. Provenance note</th>%';
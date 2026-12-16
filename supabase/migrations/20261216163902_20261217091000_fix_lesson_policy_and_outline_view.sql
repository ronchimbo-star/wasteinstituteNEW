/*
# Fix lesson access policy + public outline view

1. Purpose
   The previous migration kept a branch in the lessons SELECT policy that made
   lesson rows visible to everyone on published courses. Because row-level
   security cannot hide individual columns, that branch would still have exposed
   `lessons.content` to anonymous visitors. This migration removes that branch.

2. Changes
   - `lessons` SELECT policy now requires the caller to hold access
     (enrolled/completed enrollment or staff role) — non-entitled users see ZERO
     lesson rows through the table.
   - `public.lesson_outlines` view recreated WITHOUT security_invoker so it runs
     with the owner's rights and serves lesson METADATA (title, duration, order,
     video, resources — never content) publicly for marketing and dashboards.

3. Security
   - Content is unreachable for non-entitled users at the database level.
   - Metadata-only exposure via the view is intentional and public.
*/

DROP POLICY IF EXISTS "Lesson content requires enrollment or staff" ON lessons;

CREATE POLICY "Lesson content requires enrollment or staff"
ON lessons FOR SELECT
TO anon, authenticated
USING (
  public.can_access_lesson_content(id)
);

CREATE OR REPLACE VIEW public.lesson_outlines AS
SELECT
  l.id,
  l.module_id,
  l.title,
  l.duration,
  l.display_order,
  l.video_url,
  l.resources
FROM lessons l;

GRANT SELECT ON public.lesson_outlines TO anon, authenticated;

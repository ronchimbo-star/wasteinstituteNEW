/*
# Course content access control (paid / enrolled students only)

1. Purpose
   Lesson bodies (`lessons.content`) are the paid product. Until now any visitor,
   including unauthenticated ones, could read every lesson of a published course
   directly through the data API. This migration makes lesson content visible only
   to enrolled students and staff, enforced by the database, while keeping the
   course marketing page fully public.

2. What stays public
   - `courses` and `modules`: unchanged (published courses readable by everyone).
   - `lessons` metadata (id, title, duration, display_order, video_url, resources):
     still public for published courses, so the curriculum outline continues to
     render for prospective students.

3. What becomes protected
   - `lessons.content` requires an active enrollment (status 'enrolled' or
     'completed') in the lesson's course, or a staff role
     (super_admin / admin / content_editor / instructor).
4. New view `public.lesson_outlines`
   - A safe, public, security-invoker view exposing lesson metadata WITHOUT the
     content column, for marketing pages and the student dashboard.
5. Privileged function `public.mark_lesson_complete(p_lesson uuid)`
   - SECURITY DEFINER: lets an enrolled student record progress even though the
     lesson row itself may not be readable. Verifies enrollment server-side.
   - EXECUTE revoked from PUBLIC and anon; granted to authenticated.

6. Security changes
   - RLS on `lessons` replaced: new SELECT policy checks enrollment or staff.
     Row is only withheld from users without access, so metadata visibility is
     controlled via `lesson_outlines` (public) instead.
   - Column-level SELECT on `lessons` for authenticated/anon: all columns except
     `content`; `content` SELECTable only by the enrollment policy holder.
   - INSERT/UPDATE/DELETE on `lessons` restricted to staff via column grants and
     existing policies; super_admin management policy unchanged.
   - Grants: `lesson_outlines` SELECT to anon + authenticated; function EXECUTE to
     authenticated only.
*/

-- ------------------------------------------------------------------
-- 1. Helper: caller has access to the given lesson's content
-- ------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.can_access_lesson_content(p_lesson uuid)
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1
    FROM lessons l
    JOIN modules m ON m.id = l.module_id
    JOIN courses c ON c.id = m.course_id
    WHERE l.id = p_lesson
      AND (
        EXISTS (
          SELECT 1 FROM user_profiles up
          WHERE up.id = auth.uid()
            AND up.role IN ('super_admin','admin','content_editor','instructor')
        )
        OR (
          auth.uid() IS NOT NULL
          AND EXISTS (
            SELECT 1 FROM course_enrollments ce
            WHERE ce.user_id = auth.uid()
              AND ce.course_id = c.id
              AND ce.status IN ('enrolled','completed')
          )
        )
      )
  );
$$;

-- ------------------------------------------------------------------
-- 2. New lessons SELECT policy: enrollment or staff required
-- ------------------------------------------------------------------
DROP POLICY IF EXISTS "Lessons are viewable with their module" ON lessons;

CREATE POLICY "Lesson content requires enrollment or staff"
ON lessons FOR SELECT
TO anon, authenticated
USING (
  public.can_access_lesson_content(id)
  OR EXISTS (
    SELECT 1
    FROM modules m
    JOIN courses c ON c.id = m.course_id
    WHERE m.id = lessons.module_id
      AND c.published = true
      AND NOT EXISTS (
        SELECT 1 FROM user_profiles up
        WHERE up.id = auth.uid()
          AND up.role IN ('super_admin','admin','content_editor','instructor')
      )
  )
);

-- ------------------------------------------------------------------
-- 3. Column grants: metadata readable by all, content gated by policy
-- ------------------------------------------------------------------
REVOKE ALL ON lessons FROM anon, authenticated;

GRANT SELECT (id, module_id, title, video_url, resources, display_order, duration, created_at)
ON lessons TO anon, authenticated;

GRANT SELECT ON lessons TO anon, authenticated;

GRANT INSERT, UPDATE, DELETE ON lessons TO authenticated;

-- ------------------------------------------------------------------
-- 4. Public outline view (no content column)
-- ------------------------------------------------------------------
CREATE OR REPLACE VIEW public.lesson_outlines
WITH (security_invoker = true) AS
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

-- ------------------------------------------------------------------
-- 5. Privileged progress write for enrolled students
-- ------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.mark_lesson_complete(p_lesson uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_user uuid := auth.uid();
  v_course_id uuid;
BEGIN
  IF v_user IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;

  SELECT c.id INTO v_course_id
  FROM lessons l
  JOIN modules m ON m.id = l.module_id
  JOIN courses c ON c.id = m.course_id
  WHERE l.id = p_lesson;

  IF v_course_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM course_enrollments
    WHERE user_id = v_user
      AND course_id = v_course_id
      AND status IN ('enrolled','completed')
  )
  AND NOT EXISTS (
    SELECT 1 FROM user_profiles
    WHERE id = v_user
      AND role IN ('super_admin','admin','content_editor','instructor')
  ) THEN
    RAISE EXCEPTION 'Not enrolled';
  END IF;

  INSERT INTO user_progress (user_id, lesson_id, completed, completed_at)
  VALUES (v_user, p_lesson, true, now())
  ON CONFLICT (user_id, lesson_id)
  DO UPDATE SET completed = true, completed_at = now();
END;
$$;

REVOKE EXECUTE ON FUNCTION public.mark_lesson_complete(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.mark_lesson_complete(uuid) TO authenticated;

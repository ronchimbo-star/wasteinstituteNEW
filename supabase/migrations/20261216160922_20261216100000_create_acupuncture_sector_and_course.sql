-- Create Acupuncture sector and course
INSERT INTO sectors (name, slug, description, display_order, show_in_public)
VALUES ('Acupuncture', 'acupuncture', 'Clinical waste management training for acupuncture practitioners, clinics, and mobile therapists.', 5, true)
ON CONFLICT (slug) DO NOTHING;

INSERT INTO courses (title, slug, description, featured_image, sector_id, price, original_price, duration, level, published, seo_title, seo_description, seo_keywords, syllabus, target_audience)
SELECT
  'Clinical Waste Management for Acupuncturists: Sharps Safety, HTM 07-01 Compliance & Practice Audit',
  'acupuncture-clinical-waste-management',
  'Master acupuncture clinical waste compliance. Sharps disposal, HTM 07-01 colour coding, EHO inspections & audit-ready policies. Certified course.',
  '/course-acupuncture-hero.webp',
  s.id,
  87, 167,
  '10 modules, approx. 6-8 hours, self-paced',
  'All Levels',
  true,
  'Clinical Waste Management for Acupuncturists | Waste Institute',
  'Master acupuncture clinical waste compliance. Sharps disposal, HTM 07-01 colour coding, EHO inspections & audit-ready policies. Certified course.',
  'acupuncture clinical waste management course, sharps disposal acupuncture, HTM 07-01 acupuncture, acupuncture waste compliance UK, acupuncture sharps container, clinical waste segregation acupuncture, acupuncture EHO inspection, acupuncture practice waste policy, needlestick injury acupuncture, acupuncture waste audit, yellow clinical waste bags acupuncture, acupuncture sharps bin BS 7320, mobile acupuncturist waste disposal, acupuncture infection control waste, what bin do acupuncture needles go in, how to dispose of acupuncture needles UK, acupuncture clinical waste regulations, sharps container requirements acupuncture clinic, acupuncture waste management policy template',
  '[{"title":"The Legal Framework for Acupuncture Waste: Duty of Care, Byelaws, and Your Responsibilities"},{"title":"Waste Classification for Acupuncturists: Clinical, Offensive, and Municipal Streams"},{"title":"Sharps Safety and Disposal: Containers, Handling, and Needlestick Protocols"},{"title":"Blood Spillage and Contaminated Waste: Protocols for Acupuncture Practice"},{"title":"Setting Up Your Waste Management System: Bins, Storage, and Collection Contracts"},{"title":"Mobile and Domiciliary Acupuncture: Waste Management on the Move"},{"title":"Infection Control and Waste: The Inseparable Link"},{"title":"Documentation, Audit, and Inspection Readiness"},{"title":"Training Your Team and Building a Safety Culture"},{"title":"Continuous Improvement and Sustainable Waste Practices"}]'::jsonb,
  'Acupuncturists in private practice, mobile practitioners conducting domiciliary visits, clinic owners and practice managers, multi-disciplinary practices employing acupuncturists, anyone preparing for local authority registration or EHO inspection'
FROM sectors s
WHERE s.slug = 'acupuncture'
ON CONFLICT (slug) DO NOTHING;

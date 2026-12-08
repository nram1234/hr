-- A-31 · Demo data. Idempotent (deterministic ids + on conflict do nothing) — safe to re-run.
-- Run with: cd scripts && node db.mjs seed   (reads SEED_PASSWORD from ../.env → current_setting('seed.password'))
--
-- Tenants : نايل تك (NILE-TECH, Africa/Cairo, weekend Fri+Sat) with the people from the designs,
--           مجموعة الريادة (RIYADA, Asia/Riyadh) to prove isolation, + the companies on the Super Admin Tenants page.
-- Logins  : every Nile Tech person below + hr@riyada.test + sa@hrsaas.test, all with SEED_PASSWORD.
--           Emails use the reserved .test TLD (designs show nile-tech.com) so no real mailbox is ever contacted.
-- Dates   : attendance history is generated for the last ~3 weeks relative to today; leave/holiday values are
--           SEED VALUES ONLY — HR/legal must check them against the labour law in force (Q4).

create or replace function pg_temp.uid(k text) returns uuid language sql immutable as
  $$ select md5('hr-seed:' || k)::uuid $$;

create or replace function pg_temp.mk_user(k text, p_email text) returns uuid language plpgsql as $$
declare v uuid := pg_temp.uid('user:' || k);
begin
  insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
      raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
      email_change_token_new, email_change)
  values ('00000000-0000-0000-0000-000000000000', v, 'authenticated', 'authenticated', p_email,
      extensions.crypt(current_setting('seed.password'), extensions.gen_salt('bf')), now(),
      '{"provider":"email","providers":["email"]}', '{}', now(), now(), '', '', '', '')
  on conflict (id) do nothing;
  insert into auth.identities (provider_id, user_id, identity_data, provider, created_at, updated_at, last_sign_in_at)
  values (v::text, v, jsonb_build_object('sub', v::text, 'email', p_email, 'email_verified', true), 'email', now(), now(), now())
  on conflict do nothing;
  return v;
end;
$$;

create or replace function pg_temp.lat(meters double precision) returns double precision language sql immutable as
  $$ select 30.0285 + meters / 111320.0 $$;

do $seed$
declare
  t      uuid := pg_temp.uid('tenant:nile');
  tr     uuid := pg_temp.uid('tenant:riyada');
  v_today date;
  r      record;
  d      date;
  h      int;
  v_ts_in  timestamptz;
  v_ts_out timestamptz;
  v_mode text;
  v_site uuid;
  v_base time;
  v_end  time;
  v_lat  double precision;
  v_lng  double precision;
begin
  if coalesce(current_setting('seed.password', true), '') = '' then
    raise exception 'seed.password not set (SEED_PASSWORD in hrapp/supabase/.env)';
  end if;

  -- ── plans ──────────────────────────────────────────────────────────────────
  insert into public.plans (id, code, name_ar, name_en, max_employees, currency, sort_order, features) values
    (pg_temp.uid('plan:starter'),    'starter',    'Starter',    'Starter',    20,   null, 1, '{"branches":1}'),
    (pg_temp.uid('plan:growth'),     'growth',     'Growth',     'Growth',     50,   null, 2, '{"branches":3,"remote":true,"field_visits":true}'),
    (pg_temp.uid('plan:business'),   'business',   'Business',   'Business',   200,  null, 3, '{"branches":null,"projects":true,"evaluations":true,"payroll_export":true}'),
    (pg_temp.uid('plan:enterprise'), 'enterprise', 'Enterprise', 'Enterprise', null, null, 4, '{"360":true,"integrations":true,"sla":true}')
  on conflict (code) do nothing;

  -- ── tenants ────────────────────────────────────────────────────────────────
  insert into public.tenants (id, name, name_en, code, country, timezone, default_locale, weekend_days, status, plan_id) values
    (t,  'نايل تك',        'Nile Tech',     'NILE-TECH', 'EG', 'Africa/Cairo', 'ar', '{5,6}', 'active', pg_temp.uid('plan:business')),
    (tr, 'مجموعة الريادة', 'Riyada Group',  'RIYADA',    'SA', 'Asia/Riyadh',  'ar', '{5,6}', 'active', pg_temp.uid('plan:enterprise'))
  on conflict (id) do nothing;
  insert into public.tenants (id, name, name_en, code, country, timezone, status, plan_id, trial_ends_at) values
    (pg_temp.uid('tenant:rokn'),   'رُكن ماركت',      'Rokn Market',     'ROKN-MKT',  'EG', 'Africa/Cairo', 'past_due',  pg_temp.uid('plan:growth'),   null),
    (pg_temp.uid('tenant:shifaa'), 'عيادات الشفاء',   'Shifaa Clinics',  'SHIFAA',    'AE', 'Asia/Dubai',   'trial',     pg_temp.uid('plan:growth'),   '2026-12-14 23:59+04'),
    (pg_temp.uid('tenant:delta'),  'لوجستيات الدلتا', 'Delta Logistics', 'DELTA-LOG', 'EG', 'Africa/Cairo', 'active',    pg_temp.uid('plan:business'), null),
    (pg_temp.uid('tenant:bokra'),  'أكاديمية بكرة',   'Bokra Academy',   'BOKRA',     'EG', 'Africa/Cairo', 'suspended', pg_temp.uid('plan:starter'),  null),
    (pg_temp.uid('tenant:zaatar'), 'مطاعم زعتر',      'Zaatar',          'ZAATAR',    'KW', 'Asia/Kuwait',  'active',    pg_temp.uid('plan:growth'),   null)
  on conflict (id) do nothing;

  insert into public.subscriptions (id, tenant_id, plan_id, seats, status, current_period_start, current_period_end, provider) values
    (pg_temp.uid('sub:nile'),   t,  pg_temp.uid('plan:business'),   200,  'active',    '2026-01-01', '2027-01-01', 'manual'),
    (pg_temp.uid('sub:riyada'), tr, pg_temp.uid('plan:enterprise'), 1000, 'active',    '2026-03-15', '2027-03-15', 'manual'),
    (pg_temp.uid('sub:rokn'),   pg_temp.uid('tenant:rokn'),   pg_temp.uid('plan:growth'),   50,  'past_due',  '2026-11-27', '2026-12-27', 'manual'),
    (pg_temp.uid('sub:shifaa'), pg_temp.uid('tenant:shifaa'), pg_temp.uid('plan:growth'),   50,  'trial',     '2026-11-30', '2026-12-14', null),
    (pg_temp.uid('sub:delta'),  pg_temp.uid('tenant:delta'),  pg_temp.uid('plan:business'), 200, 'active',    '2026-02-20', '2027-02-20', 'manual'),
    (pg_temp.uid('sub:bokra'),  pg_temp.uid('tenant:bokra'),  pg_temp.uid('plan:starter'),  20,  'suspended', '2026-11-01', '2026-12-01', 'manual'),
    (pg_temp.uid('sub:zaatar'), pg_temp.uid('tenant:zaatar'), pg_temp.uid('plan:growth'),   50,  'active',    '2026-01-09', '2027-01-09', 'manual')
  on conflict (id) do nothing;
  insert into public.invoices (id, tenant_id, subscription_id, number, amount, currency, status, period_start, period_end, issued_at, paid_at) values
    (pg_temp.uid('inv:1187'), t, pg_temp.uid('sub:nile'), 'INV-2026-1187', 0, 'EGP', 'paid', '2026-12-01', '2026-12-31', '2026-12-01', '2026-12-01'),
    (pg_temp.uid('inv:1198'), pg_temp.uid('tenant:rokn'), pg_temp.uid('sub:rokn'), 'INV-2026-1198', 0, 'EGP', 'open', '2026-11-27', '2026-12-27', '2026-12-02', null),
    (pg_temp.uid('inv:1204'), pg_temp.uid('tenant:delta'), pg_temp.uid('sub:delta'), 'INV-2026-1204', 0, 'EGP', 'paid', '2026-12-03', '2027-02-20', '2026-12-03', '2026-12-03')
  on conflict (id) do nothing;

  -- ── Super Admin ────────────────────────────────────────────────────────────
  insert into public.platform_admins (user_id) values (pg_temp.mk_user('sa', 'sa@hrsaas.test')) on conflict do nothing;

  -- ── Nile Tech structure ────────────────────────────────────────────────────
  insert into public.branches (id, tenant_id, name_ar, name_en, address) values
    (pg_temp.uid('br:hq'),    t, 'المقر · القاهرة الجديدة', 'HQ · New Cairo', 'التجمع الخامس، القاهرة الجديدة'),
    (pg_temp.uid('br:maadi'), t, 'فرع المعادي',            'Maadi branch',   'المعادي، القاهرة'),
    (pg_temp.uid('br:alex'),  t, 'فرع الإسكندرية',         'Alexandria branch', 'سموحة، الإسكندرية')
  on conflict (id) do nothing;
  insert into public.sites (id, tenant_id, branch_id, name_ar, name_en, kind, location, radius_m, client_name, allowed_methods) values
    (pg_temp.uid('site:hq'),    t, pg_temp.uid('br:hq'),    'المقر · القاهرة الجديدة', 'HQ · New Cairo', 'branch', 'SRID=4326;POINT(31.4913 30.0285)', 100, null, '{gps,wifi}'),
    (pg_temp.uid('site:maadi'), t, pg_temp.uid('br:maadi'), 'فرع المعادي',            'Maadi branch',   'branch', 'SRID=4326;POINT(31.2569 29.9602)', 80,  null, '{gps}'),
    (pg_temp.uid('site:alex'),  t, pg_temp.uid('br:alex'),  'فرع الإسكندرية',         'Alexandria',     'branch', 'SRID=4326;POINT(29.9553 31.2156)', 120, null, '{gps}'),
    (pg_temp.uid('site:rokn'),  t, null, 'رُكن ماركت · التجمع',  'Rokn Market · Tagamoa', 'client', 'SRID=4326;POINT(31.4700 30.0074)', 150, 'رُكن ماركت', '{gps}'),
    (pg_temp.uid('site:nileh'), t, null, 'مستشفى النيل',         'Nile Hospital',         'client', 'SRID=4326;POINT(31.2357 30.0444)', 200, 'مستشفى النيل', '{gps}'),
    (pg_temp.uid('site:obour'), t, null, 'مخازن العبور',         'Obour Warehouses',      'client', 'SRID=4326;POINT(31.4700 30.2283)', 250, 'مخازن العبور', '{gps}'),
    (pg_temp.uid('site:baladi'),t, null, 'كافيه بلدي · الزمالك', 'Baladi Café · Zamalek', 'client', 'SRID=4326;POINT(31.2243 30.0626)', 100, 'كافيه بلدي', '{gps}')
  on conflict (id) do nothing;
  insert into public.departments (id, tenant_id, name_ar, name_en, min_presence) values
    (pg_temp.uid('dep:mobile'),  t, 'الموبايل',         'Mobile',     4),
    (pg_temp.uid('dep:sales'),   t, 'المبيعات',         'Sales',      null),
    (pg_temp.uid('dep:design'),  t, 'التصميم',          'Design',     null),
    (pg_temp.uid('dep:support'), t, 'الدعم الفني',      'Support',    2),
    (pg_temp.uid('dep:ops'),     t, 'العمليات',         'Operations', null),
    (pg_temp.uid('dep:hr'),      t, 'الموارد البشرية',  'HR',         null),
    (pg_temp.uid('dep:mgmt'),    t, 'الإدارة',          'Management', null)
  on conflict (id) do nothing;
  insert into public.shifts (id, tenant_id, name_ar, name_en, start_time, end_time, grace_minutes, break_minutes, flexible, required_minutes) values
    (pg_temp.uid('sh:morning'), t, 'صباحي ٩–٥',  'Morning 9–5',  '09:00', '17:00', 15, 60, false, null),
    (pg_temp.uid('sh:evening'), t, 'مسائي ٣–١١', 'Evening 3–11', '15:00', '23:00', 15, 60, false, null),
    (pg_temp.uid('sh:flex'),    t, 'مرن',        'Flexible',     null,    null,    null, 60, true, 480)
  on conflict (id) do nothing;

  -- ── Nile Tech people (designs) ─────────────────────────────────────────────
  create temp table seed_people (k text primary key, ar text, en text, email text, dep text, mgr text, wt text, sh text,
    title text, roles text[], device text, br text, hired date) on commit drop;
  insert into seed_people values
    ('hala',      'هالة رمضان',     'Hala Ramadan',     'hala.ramadan',     'hr',      null,      'office', 'morning', 'مديرة الموارد البشرية', '{hr,company_admin}', 'iPhone 15 Pro', 'hq', '2015-02-01'),
    ('amr',       'عمرو الشريف',    'Amr El-Sherif',    'amr.elsherif',     'mgmt',    null,      'office', 'morning', 'المدير التنفيذي',       '{executive}',        'iPhone 15',     'hq', '2014-06-01'),
    ('mohamed',   'محمد علي',       'Mohamed Ali',      'mohamed.ali',      'mobile',  'hala',    'office', 'morning', 'Mobile Team Lead',      '{team_lead,project_manager}', 'Pixel 8', 'hq', '2016-09-01'),
    ('tarek',     'طارق سعيد',      'Tarek Saeed',      'tarek.saeed',      'sales',   'hala',    'office', 'morning', 'مدير المبيعات',         '{team_lead}',        'Galaxy S24',    'hq', '2017-01-15'),
    ('reem',      'ريم حسن',        'Reem Hassan',      'reem.hassan',      'design',  'hala',    'hybrid', 'morning', 'Design Lead',           '{team_lead}',        'iPhone 15',     'hq', '2018-04-01'),
    ('hoda',      'هدى نبيل',       'Hoda Nabil',       'hoda.nabil',       'support', 'hala',    'office', 'morning', 'مشرفة الدعم الفني',     '{team_lead}',        'Galaxy A54',    'hq', '2019-03-10'),
    ('ahmed',     'أحمد سمير',      'Ahmed Samir',      'ahmed.samir',      'mobile',  'mohamed', 'hybrid', 'morning', 'Flutter Developer',     '{}',                 'iPhone 14',     'hq', '2022-03-01'),
    ('karim',     'كريم مجدي',      'Karim Magdy',      'karim.magdy',      'mobile',  'mohamed', 'office', 'morning', 'Flutter Developer',     '{}',                 'Pixel 7',       'hq', '2023-01-08'),
    ('sara',      'سارة محمود',     'Sara Mahmoud',     'sara.mahmoud',     'mobile',  'mohamed', 'hybrid', 'morning', 'QA Engineer',           '{}',                 'iPhone 13',     'hq', '2021-07-01'),
    ('youssefh',  'يوسف حسن',       'Youssef Hassan',   'youssef.hassan',   'mobile',  'mohamed', 'office', 'morning', 'Backend Developer',     '{}',                 'Galaxy S22',    'hq', '2022-10-01'),
    ('laila',     'ليلى إبراهيم',   'Laila Ibrahim',    'laila.ibrahim',    'mobile',  'mohamed', 'office', 'morning', 'Product Designer',      '{}',                 'iPhone 12',     'hq', '2024-02-01'),
    ('mona',      'منى خالد',       'Mona Khaled',      'mona.khaled',      'sales',   'tarek',   'field',  'flex',    'مندوبة مبيعات',         '{}',                 'Galaxy S23',    'hq', '2021-05-01'),
    ('omar',      'عمر طارق',       'Omar Tarek',       'omar.tarek',       'sales',   'tarek',   'field',  'flex',    'مندوب مبيعات',          '{}',                 'iPhone 12',     'hq', '2023-08-01'),
    ('mahmoud',   'محمود رشاد',     'Mahmoud Rashad',   'mahmoud.rashad',   'sales',   'tarek',   'office', 'morning', 'أخصائي مبيعات',         '{}',                 'Redmi Note 13', 'maadi', '2020-11-01'),
    ('rana',      'رنا فؤاد',       'Rana Fouad',       'rana.fouad',       'ops',     'tarek',   'field',  'flex',    'منسقة عمليات',          '{}',                 'Redmi Note 12', 'hq', '2022-06-01'),
    ('nour',      'نور عادل',       'Nour Adel',        'nour.adel',        'design',  'reem',    'remote', 'morning', 'UI Designer',           '{}',                 'iPhone 11',     'hq', '2023-03-01'),
    ('youssefa',  'يوسف عبدالله',   'Youssef Abdallah', 'youssef.a',        'support', 'hoda',    'office', 'evening', 'أخصائي دعم فني',        '{}',                 'Galaxy A34',    'hq', '2024-05-01'),
    ('islam',     'إسلام فتحي',     'Islam Fathy',      'islam.fathy',      'support', 'hoda',    'office', 'evening', 'أخصائي دعم فني',        '{}',                 'Oppo A78',      'hq', '2024-09-01'),
    ('sherif',    'شريف عماد',      'Sherif Emad',      'sherif.emad',      'support', 'hoda',    'office', 'morning', 'أخصائي دعم فني',        '{}',                 'Galaxy A14',    'hq', '2025-01-15');

  for r in select * from seed_people loop
    insert into public.employees (id, tenant_id, user_id, employee_no, full_name_ar, full_name_en, email, job_title,
        department_id, branch_id, work_type, hybrid_schedule, shift_id, hired_at, status)
    values (pg_temp.uid('emp:' || r.k), t, pg_temp.mk_user(r.k, r.email || '@niletech.test'),
        'NT-' || lpad((abs(hashtext(r.k)) % 900 + 100)::text, 3, '0'), r.ar, r.en, r.email || '@niletech.test', r.title,
        pg_temp.uid('dep:' || r.dep), pg_temp.uid('br:' || r.br), r.wt::public.work_type,
        case when r.wt = 'hybrid' then '{"sun":"office","mon":"office","tue":"remote","wed":"office","thu":"remote"}'::jsonb end,
        pg_temp.uid('sh:' || r.sh), r.hired, 'active')
    on conflict (id) do nothing;
    insert into public.user_roles (tenant_id, user_id, role)
    select t, pg_temp.uid('user:' || r.k), x::public.app_role from unnest(r.roles) x
    on conflict do nothing;
    insert into public.devices (id, tenant_id, employee_id, device_hash, platform, model, os_version, status, approved_at)
    values (pg_temp.uid('dev:' || r.k), t, pg_temp.uid('emp:' || r.k), 'seed-device-' || r.k || '-0000000000',
        case when r.device like 'iPhone%' then 'ios' else 'android' end, r.device,
        case when r.device like 'iPhone%' then '18.1' else '14' end, 'active', now() - interval '30 days')
    on conflict (id) do nothing;
  end loop;
  for r in select * from seed_people where mgr is not null loop
    update public.employees set manager_id = pg_temp.uid('emp:' || r.mgr) where id = pg_temp.uid('emp:' || r.k) and manager_id is null;
  end loop;
  -- Nour asked to bind a new phone (Overview alert / Employees "طلب تغيير معلّق")
  insert into public.devices (id, tenant_id, employee_id, device_hash, platform, model, os_version, status)
  values (pg_temp.uid('dev:nour-new'), t, pg_temp.uid('emp:nour'), 'seed-device-nour-new-000000', 'android', 'Samsung A54', '14', 'pending')
  on conflict (id) do nothing;
  -- field employees' client sites
  insert into public.employee_sites (tenant_id, employee_id, site_id) values
    (t, pg_temp.uid('emp:mona'), pg_temp.uid('site:rokn')),  (t, pg_temp.uid('emp:mona'), pg_temp.uid('site:baladi')),
    (t, pg_temp.uid('emp:omar'), pg_temp.uid('site:rokn')),  (t, pg_temp.uid('emp:omar'), pg_temp.uid('site:obour')),
    (t, pg_temp.uid('emp:rana'), pg_temp.uid('site:nileh')), (t, pg_temp.uid('emp:rana'), pg_temp.uid('site:obour'))
  on conflict do nothing;
  insert into public.location_consents (tenant_id, employee_id, text_version, platform)
  select t, pg_temp.uid('emp:' || k), 'v1', 'ios' from seed_people on conflict do nothing;

  -- ── holidays (Egypt 2026–27, approximate Islamic dates — SEED ONLY, HR must verify) ──
  insert into public.holidays (tenant_id, date, name_ar, name_en) values
    (t, '2026-01-07', 'عيد الميلاد المجيد', 'Coptic Christmas'),
    (t, '2026-01-25', 'عيد الشرطة وثورة يناير', 'Police Day / January Revolution'),
    (t, '2026-03-20', 'عيد الفطر', 'Eid al-Fitr'), (t, '2026-03-21', 'عيد الفطر', 'Eid al-Fitr'), (t, '2026-03-22', 'عيد الفطر', 'Eid al-Fitr'),
    (t, '2026-04-13', 'شم النسيم', 'Sham El-Nessim'),
    (t, '2026-04-25', 'عيد تحرير سيناء', 'Sinai Liberation Day'),
    (t, '2026-05-01', 'عيد العمال', 'Labour Day'),
    (t, '2026-05-26', 'وقفة عرفات', 'Arafat Day'),
    (t, '2026-05-27', 'عيد الأضحى', 'Eid al-Adha'), (t, '2026-05-28', 'عيد الأضحى', 'Eid al-Adha'), (t, '2026-05-29', 'عيد الأضحى', 'Eid al-Adha'),
    (t, '2026-06-16', 'رأس السنة الهجرية', 'Islamic New Year'),
    (t, '2026-06-30', 'ذكرى ٣٠ يونيو', 'June 30 Revolution'),
    (t, '2026-07-23', 'عيد ثورة يوليو', 'July 23 Revolution'),
    (t, '2026-08-25', 'المولد النبوي', 'Prophet''s Birthday'),
    (t, '2026-10-06', 'عيد القوات المسلحة', 'Armed Forces Day'),
    (t, '2027-01-07', 'عيد الميلاد المجيد', 'Coptic Christmas')
  on conflict (tenant_id, date) do nothing;

  -- ── leave policy (SEED ONLY — check against the labour law in force) ───────
  insert into public.leave_types (id, tenant_id, code, name_ar, name_en, paid, tracks_balance, requires_attachment,
      requires_hr_approval, accrual, carry_over_max, expires_after_months, max_days_per_request, color_role, sort_order) values
    (pg_temp.uid('lt:annual'),  t, 'annual',      'سنوية',          'Annual',      true,  true,  false, true,  '{"per_year":21,"by_service_years":[{"years":10,"days":30}],"daily":true}', 5, 3, null, 'leave', 1),
    (pg_temp.uid('lt:casual'),  t, 'casual',      'عارضة',          'Casual',      true,  true,  false, false, '{"per_year":6,"daily":false}', null, null, 2, 'leave', 2),
    (pg_temp.uid('lt:sick'),    t, 'sick',        'مرضية',          'Sick',        true,  true,  true,  false, '{"per_year":15,"daily":false}', null, null, null, 'absent', 3),
    (pg_temp.uid('lt:comp'),    t, 'comp_off',    'بديلة',          'Comp-off',    true,  true,  false, true,  '{"per_year":0,"daily":false}', null, 2, null, 'remote', 4),
    (pg_temp.uid('lt:unpaid'),  t, 'unpaid',      'بدون مرتب',      'Unpaid',      false, false, false, true,  '{"per_year":0}', null, null, null, 'holiday', 5),
    (pg_temp.uid('lt:mater'),   t, 'maternity',   'أمومة',          'Maternity',   true,  true,  true,  true,  '{"per_year":90,"daily":false}', null, null, 90, 'leave', 6),
    (pg_temp.uid('lt:bereave'), t, 'bereavement', 'وفاة',           'Bereavement', true,  true,  false, false, '{"per_year":3,"daily":false}', null, null, 3, 'holiday', 7),
    (pg_temp.uid('lt:mission'), t, 'mission',     'مأمورية',        'Mission',     true,  false, false, false, '{"per_year":0}', null, null, null, 'field', 8)
  on conflict (tenant_id, code) do nothing;
  update public.leave_types set allowed_gender = 'female' where tenant_id = t and code = 'maternity';   -- L-03
  perform public.open_leave_year(t, 2026);
  perform public._accrue_daily(t, least((now() at time zone 'Africa/Cairo')::date, '2026-12-31'));   -- annual accrues daily (L-01)
  update public.leave_balances set used = 7 where employee_id = pg_temp.uid('emp:ahmed') and leave_type_id = pg_temp.uid('lt:annual') and year = 2026 and used = 0;
  update public.leave_balances set used = 2 where employee_id = pg_temp.uid('emp:ahmed') and leave_type_id = pg_temp.uid('lt:casual') and year = 2026 and used = 0;
  update public.leave_balances set used = 2 where employee_id = pg_temp.uid('emp:ahmed') and leave_type_id = pg_temp.uid('lt:sick') and year = 2026 and used = 0;
  update public.leave_balances set adjusted = 2 where employee_id in (pg_temp.uid('emp:ahmed'), pg_temp.uid('emp:mahmoud')) and leave_type_id = pg_temp.uid('lt:comp') and year = 2026 and adjusted = 0;
  update public.leave_balances set used = 12 where employee_id = pg_temp.uid('emp:reem') and leave_type_id = pg_temp.uid('lt:annual') and year = 2026 and used = 0;

  v_today := (now() at time zone 'Africa/Cairo')::date;

  -- requests from HRLeaves / Leaves designs
  insert into public.leave_requests (id, tenant_id, employee_id, leave_type_id, start_date, end_date, working_days, reason, status, manager_id, manager_decided_at, created_at) values
    (pg_temp.uid('lr:ahmed'),   t, pg_temp.uid('emp:ahmed'),   pg_temp.uid('lt:annual'), '2026-12-13', '2026-12-15', 3, 'سفر عائلي، وسلّمت مهام الأسبوع لكريم.', 'pending_hr', pg_temp.uid('emp:mohamed'), now() - interval '1 day', now() - interval '2 days'),
    (pg_temp.uid('lr:reem'),    t, pg_temp.uid('emp:reem'),    pg_temp.uid('lt:annual'), '2026-12-27', '2026-12-31', 5, null, 'pending_hr', pg_temp.uid('emp:hala'), now() - interval '1 day', now() - interval '3 days'),
    (pg_temp.uid('lr:mahmoud'), t, pg_temp.uid('emp:mahmoud'), pg_temp.uid('lt:comp'),   '2026-12-10', '2026-12-10', 1, 'عن شغل جمعة ٢٧ نوفمبر', 'pending_hr', pg_temp.uid('emp:tarek'), now() - interval '1 day', now() - interval '2 days'),
    (pg_temp.uid('lr:karim'),   t, pg_temp.uid('emp:karim'),   pg_temp.uid('lt:casual'), '2026-12-21', '2026-12-21', 1, null, 'pending_manager', pg_temp.uid('emp:mohamed'), null, now() - interval '5 hours'),
    (pg_temp.uid('lr:ahmed-sick'), t, pg_temp.uid('emp:ahmed'), pg_temp.uid('lt:sick'), '2026-11-18', '2026-11-19', 2, 'مرفق تقرير طبي', 'approved', pg_temp.uid('emp:mohamed'), '2026-11-17', '2026-11-17'),
    (pg_temp.uid('lr:ahmed-cas'),  t, pg_temp.uid('emp:ahmed'), pg_temp.uid('lt:casual'), '2026-11-03', '2026-11-03', 1, null, 'rejected', pg_temp.uid('emp:mohamed'), '2026-11-02', '2026-11-02')
  on conflict (id) do nothing;
  update public.leave_requests set decision_note = 'تعارض مع تسليم المشروع' where id = pg_temp.uid('lr:ahmed-cas') and decision_note is null;
  -- Sara is on annual leave (TeamToday: "سنوية لحد ١٤ ديسمبر")
  insert into public.leave_requests (id, tenant_id, employee_id, leave_type_id, start_date, end_date, working_days, status, manager_id, manager_decided_at, hr_id, hr_decided_at)
  values (pg_temp.uid('lr:sara'), t, pg_temp.uid('emp:sara'), pg_temp.uid('lt:annual'), v_today - 1, greatest(v_today + 4, '2026-12-14'::date),
          public.leave_working_days(t, v_today - 1, greatest(v_today + 4, '2026-12-14'::date)), 'approved',
          pg_temp.uid('emp:mohamed'), now() - interval '10 days', pg_temp.uid('emp:hala'), now() - interval '9 days')
  on conflict (id) do nothing;
  perform public._leave_mark_days(lr) from public.leave_requests lr where lr.id in (pg_temp.uid('lr:sara'), pg_temp.uid('lr:ahmed-sick'));
  -- keep balances consistent with the seeded requests (only on first run)
  update public.leave_balances b set pending = s.p
    from (select employee_id, leave_type_id, sum(working_days) p from public.leave_requests
           where tenant_id = t and status in ('pending_manager', 'pending_hr') group by 1, 2) s
   where b.employee_id = s.employee_id and b.leave_type_id = s.leave_type_id and b.year = 2026 and b.pending = 0;
  update public.leave_balances b set used = b.used + lr.working_days
    from public.leave_requests lr
   where lr.id = pg_temp.uid('lr:sara') and b.employee_id = lr.employee_id and b.leave_type_id = lr.leave_type_id
     and b.year = 2026 and b.used = 0;

  -- ── attendance history: last 21 days before today ───────────────────────────
  for r in select p.*, e.id as emp_id from seed_people p join public.employees e on e.id = pg_temp.uid('emp:' || p.k) loop
    for d in select g::date from generate_series(v_today - 21, v_today - 1, interval '1 day') g loop
      continue when extract(dow from d) in (5, 6);
      continue when exists (select 1 from public.holidays where tenant_id = t and date = d);
      continue when exists (select 1 from public.leave_requests l where l.employee_id = r.emp_id and l.status = 'approved' and d between l.start_date and l.end_date);
      h := abs(hashtext(r.k || d::text));
      if r.k = 'islam' and h % 3 = 0 then   -- repeated absence alert
        insert into public.attendance_days (tenant_id, employee_id, work_date, shift_id, status)
        values (t, r.emp_id, d, pg_temp.uid('sh:' || r.sh), 'absent') on conflict do nothing;
        continue;
      end if;
      v_mode := public.employee_day_mode(r.emp_id, d);
      v_base := case r.sh when 'evening' then '15:00' else '09:00' end;
      v_end  := case r.sh when 'evening' then '23:00' else '17:00' end;
      v_ts_in := (d + v_base) at time zone 'Africa/Cairo'
                 + make_interval(mins => case when h % 9 = 0 then 18 + h % 20 else (h % 25) - 18 end);
      v_ts_out := (d + v_end) at time zone 'Africa/Cairo' + make_interval(mins => (h / 7) % 45 - 10);
      v_site := case when v_mode = 'remote' then null
                     when v_mode = 'field' then (select site_id from public.employee_sites where employee_id = r.emp_id order by site_id limit 1)
                     else pg_temp.uid('site:' || r.br) end;
      select extensions.st_y(s.location::extensions.geometry) + ((h % 60) + 10) / 111320.0, extensions.st_x(s.location::extensions.geometry)
        into v_lat, v_lng from public.sites s where s.id = v_site;
      if v_mode = 'remote' then v_lat := 30.0500 + (h % 50) / 10000.0; v_lng := 31.3400; end if;
      insert into public.attendance_events (tenant_id, employee_id, kind, work_date, server_time, position, accuracy_m, distance_m,
          site_id, method, device_id, idempotency_key, result)
      values
        (t, r.emp_id, 'in', d, v_ts_in, extensions.st_setsrid(extensions.st_makepoint(v_lng, v_lat), 4326)::extensions.geography,
         5 + h % 15, case when v_site is null then null else (h % 60) + 10 end, v_site, 'gps', pg_temp.uid('dev:' || r.k),
         'seed-' || r.k || '-' || d || '-in', 'accepted'),
        (t, r.emp_id, 'out', d, v_ts_out, extensions.st_setsrid(extensions.st_makepoint(v_lng, v_lat), 4326)::extensions.geography,
         5 + h % 12, case when v_site is null then null else (h % 50) + 12 end, v_site, 'gps', pg_temp.uid('dev:' || r.k),
         'seed-' || r.k || '-' || d || '-out', 'accepted')
      on conflict (employee_id, idempotency_key) do nothing;
      -- Ahmed forgot to check out once (EmployeeProfile "مفيش" → regularization)
      if r.k = 'ahmed' and d = (select max(g::date) from generate_series(v_today - 8, v_today - 4, interval '1 day') g where extract(dow from g) not in (5, 6)) then
        delete from public.attendance_events where idempotency_key = 'seed-ahmed-' || d || '-out';
        perform public.recompute_attendance_day(r.emp_id, d);
        update public.attendance_days set auto_closed = true, needs_regularization = true where employee_id = r.emp_id and work_date = d;
        continue;
      end if;
      perform public.recompute_attendance_day(r.emp_id, d);
    end loop;
  end loop;

  -- ── today (only events whose time has already passed) ──────────────────────
  if extract(dow from v_today) not in (5, 6) then
    create temp table seed_today (k text, at time, meters int, site text, result text, reason text, mock boolean, offline time) on commit drop;
    insert into seed_today values
      ('hala',     '08:40', 30, 'hq', 'accepted', null, false, null),
      ('amr',      '08:55', 25, 'hq', 'accepted', null, false, null),
      ('mohamed',  '08:35', 20, 'hq', 'accepted', null, false, null),
      ('tarek',    '08:50', 35, 'hq', 'accepted', null, false, null),
      ('hoda',     '08:45', 15, 'hq', 'accepted', null, false, null),
      ('reem',     '08:58', 45, 'hq', 'accepted', null, false, null),
      ('ahmed',    '08:42', 42, 'hq', 'accepted', null, false, null),
      ('youssefh', '08:55', 60, 'hq', 'accepted', null, false, null),
      ('karim',    '09:21', 70, 'hq', 'accepted', null, false, null),
      ('omar',     '09:04', 38, 'rokn', 'accepted', null, false, null),
      ('rana',     '09:10', 55, 'nileh', 'accepted', null, false, null),
      ('mahmoud',  '10:18', 40, 'maadi', 'accepted', null, false, null),
      ('mona',     '09:47', 380, 'rokn', 'pending_exception', 'اجتماع مع العميل في مكتبه الجديد', false, null),
      ('youssefa', '08:50', 15, 'hq', 'rejected', 'mock_location', true, null),
      ('sherif',   '09:12', 50, 'hq', 'accepted', null, false, '08:55'),
      ('laila',    '10:31', 52, 'hq', 'accepted', null, false, null),
      ('nour',     '08:58', 0, null, 'accepted', null, false, null);
    for r in select s.*, e.id as emp_id, e.work_type from seed_today s join public.employees e on e.id = pg_temp.uid('emp:' || s.k) loop
      v_ts_in := (v_today + r.at) at time zone 'Africa/Cairo';
      continue when v_ts_in > now();
      if r.site is null then
        v_lat := 30.0512; v_lng := 31.3400; v_site := null;
      else
        v_site := pg_temp.uid('site:' || r.site);
        select extensions.st_y(s.location::extensions.geometry) + r.meters / 111320.0, extensions.st_x(s.location::extensions.geometry)
          into v_lat, v_lng from public.sites s where s.id = v_site;
      end if;
      insert into public.attendance_events (tenant_id, employee_id, kind, work_date, server_time, captured_offline_at, uploaded_late,
          position, accuracy_m, distance_m, site_id, method, device_id, is_mock, idempotency_key, result, reject_reason, exception_reason)
      values (t, r.emp_id, 'in', v_today, v_ts_in,
          case when r.offline is not null then (v_today + r.offline) at time zone 'Africa/Cairo' end, r.offline is not null,
          case when r.mock then null else extensions.st_setsrid(extensions.st_makepoint(v_lng, v_lat), 4326)::extensions.geography end,
          8, case when v_site is null then null else r.meters end, v_site, 'gps', pg_temp.uid('dev:' || r.k), r.mock,
          'seed-' || r.k || '-' || v_today || '-in', r.result::public.event_result,
          case when r.result = 'rejected' then r.reason end, case when r.result = 'pending_exception' then r.reason end)
      on conflict (employee_id, idempotency_key) do nothing;
      if r.result = 'accepted' then perform public.recompute_attendance_day(r.emp_id, v_today); end if;
    end loop;
    insert into public.daily_reports (tenant_id, employee_id, work_date, plan, submitted_at)
    values (t, pg_temp.uid('emp:nour'), v_today,
      '[{"text":"مراجعة شاشات طلب الإجازة","done":true},{"text":"تسليم أيقونات الداشبورد","done":false},{"text":"اجتماع مع فريق الموبايل","done":false}]', now())
    on conflict (employee_id, work_date) do nothing;
    insert into public.presence_status (tenant_id, employee_id, status) values (t, pg_temp.uid('emp:nour'), 'available')
    on conflict (employee_id) do nothing;
  end if;

  -- ── web check-ins (D20): Nour (remote) checks in from the browser, Ahmed on his home days; Karim tried from home today ──
  update public.attendance_events ev set channel = 'web', device_id = null
   where ev.tenant_id = t and ev.idempotency_key like 'seed-%' and ev.kind = 'in' and ev.channel = 'mobile'
     and (ev.employee_id = pg_temp.uid('emp:nour')
          or (ev.employee_id = pg_temp.uid('emp:ahmed') and public.employee_day_mode(ev.employee_id, ev.work_date) = 'remote'));
  if extract(dow from v_today) not in (5, 6) and (v_today + time '09:15') at time zone 'Africa/Cairo' <= now() then
    insert into public.attendance_events (tenant_id, employee_id, kind, work_date, server_time, position, accuracy_m, distance_m,
        site_id, method, idempotency_key, result, reject_reason, channel)
    values (t, pg_temp.uid('emp:karim'), 'in', v_today, (v_today + time '09:15') at time zone 'Africa/Cairo',
        extensions.st_setsrid(extensions.st_makepoint(31.4913, pg_temp.lat(640)), 4326)::extensions.geography,
        35, 640, pg_temp.uid('site:hq'), 'gps', 'seed-karim-' || v_today || '-web', 'rejected', 'outside_zone', 'web')
    on conflict (employee_id, idempotency_key) do nothing;
  end if;

  -- a pending regularization for Ahmed's forgotten check-out
  insert into public.regularization_requests (id, tenant_id, employee_id, work_date, requested_out, reason, status)
  select pg_temp.uid('reg:ahmed'), t, d.employee_id, d.work_date, (d.work_date + time '17:05') at time zone 'Africa/Cairo',
         'نسيت أسجل انصراف، كنت في اجتماع مع العميل لحد ٥.', 'pending_manager'
    from public.attendance_days d
   where d.employee_id = pg_temp.uid('emp:ahmed') and d.needs_regularization
  order by d.work_date desc limit 1
  on conflict (id) do nothing;

  -- ── projects & timesheets ──────────────────────────────────────────────────
  insert into public.projects (id, tenant_id, name, client_name, manager_id, start_date, end_date, hours_budget, status) values
    (pg_temp.uid('pr:rokn'),    t, 'تطبيق «رُكن» للتجارة', 'رُكن ماركت',   pg_temp.uid('emp:mohamed'), '2026-09-01', '2026-12-20', 1000, 'active'),
    (pg_temp.uid('pr:nile'),    t, 'بوابة «النيل» للمرضى', 'مستشفى النيل', pg_temp.uid('emp:mohamed'), '2026-10-01', '2027-01-15', 600,  'active'),
    (pg_temp.uid('pr:pos'),     t, 'نظام نقاط البيع',      'كافيه بلدي',   pg_temp.uid('emp:mohamed'), '2026-08-01', '2026-11-28', 380,  'active'),
    (pg_temp.uid('pr:erp'),     t, 'تكامل ERP',            'داخلي',        pg_temp.uid('emp:hala'),    '2026-10-15', '2026-12-31', 200,  'active'),
    (pg_temp.uid('pr:mishwar'), t, 'تطبيق «مشوار» للتوصيل', 'مشوار',       pg_temp.uid('emp:mohamed'), '2026-03-01', '2026-08-31', 650,  'completed')
  on conflict (id) do nothing;
  update public.sites set project_id = pg_temp.uid('pr:rokn') where id = pg_temp.uid('site:rokn') and project_id is null;
  insert into public.project_members (tenant_id, project_id, employee_id, role, allocation_pct, joined_on, left_on) values
    (t, pg_temp.uid('pr:rokn'), pg_temp.uid('emp:ahmed'), 'Flutter Developer', 60, '2026-09-01', null),
    (t, pg_temp.uid('pr:nile'), pg_temp.uid('emp:ahmed'), 'Flutter Developer', 30, '2026-10-01', null),
    (t, pg_temp.uid('pr:mishwar'), pg_temp.uid('emp:ahmed'), 'Flutter Developer', 100, '2026-03-01', '2026-08-31'),
    (t, pg_temp.uid('pr:rokn'), pg_temp.uid('emp:karim'), 'Flutter Developer', 100, '2026-09-01', null),
    (t, pg_temp.uid('pr:rokn'), pg_temp.uid('emp:sara'), 'QA Engineer', 50, '2026-09-15', null),
    (t, pg_temp.uid('pr:nile'), pg_temp.uid('emp:youssefh'), 'Backend Developer', 80, '2026-10-01', null),
    (t, pg_temp.uid('pr:nile'), pg_temp.uid('emp:nour'), 'UI Designer', 40, '2026-10-01', null),
    (t, pg_temp.uid('pr:pos'), pg_temp.uid('emp:laila'), 'Product Designer', 50, '2026-08-01', null),
    (t, pg_temp.uid('pr:erp'), pg_temp.uid('emp:youssefh'), 'Backend Developer', 20, '2026-10-15', null)
  on conflict (project_id, employee_id) do nothing;
  insert into public.timesheet_entries (tenant_id, employee_id, project_id, work_date, minutes, source, status, note)
  select t, pg_temp.uid('emp:' || x.k), pg_temp.uid('pr:' || x.p), d.day, x.m, 'manual',
         case when d.day < v_today - 7 then 'approved' when d.day < v_today then 'submitted' else 'draft' end, null
    from (values ('ahmed', 'rokn', 300), ('ahmed', 'nile', 150), ('karim', 'rokn', 420), ('youssefh', 'nile', 360), ('nour', 'nile', 180)) x(k, p, m),
         (select g::date as day from generate_series(v_today - 14, v_today - 1, interval '1 day') g where extract(dow from g) not in (5, 6)) d
   where not exists (select 1 from public.timesheet_entries te where te.employee_id = pg_temp.uid('emp:' || x.k)
                       and te.project_id = pg_temp.uid('pr:' || x.p) and te.work_date = d.day);

  -- ── evaluations (Nov monthly cycle published) ──────────────────────────────
  insert into public.evaluation_criteria (id, tenant_id, name_ar, name_en, criteria_group, weight, kind, sort_order) values
    (pg_temp.uid('crit:projects'),   t, 'أداء المشاريع',   'Project performance', 'projects',   100, 'auto',   1),
    (pg_temp.uid('crit:kpis'),       t, 'مؤشرات KPIs',     'KPIs',                'kpis',       100, 'manual', 2),
    (pg_temp.uid('crit:discipline'), t, 'الانضباط',        'Discipline',          'discipline', 100, 'auto',   3),
    (pg_temp.uid('crit:behavior'),   t, 'السلوك والتعاون', 'Behaviour & teamwork', 'behavior',  100, 'manual', 4)
  on conflict (id) do nothing;
  insert into public.evaluation_cycles (id, tenant_id, type, name, period_start, period_end, stage, weights, opened_by, opened_at, published_at) values
    (pg_temp.uid('cy:2026-11'), t, 'monthly', 'تقييم نوفمبر ٢٠٢٦', '2026-11-01', '2026-11-30', 'published',
     '{"projects":40,"kpis":25,"discipline":20,"behavior":15}', pg_temp.uid('emp:hala'), '2026-11-25', '2026-12-02')
  on conflict (id) do nothing;
  insert into public.evaluation_results (tenant_id, cycle_id, employee_id, final_total, band, breakdown, manager_note, published_at)
  values (t, pg_temp.uid('cy:2026-11'), pg_temp.uid('emp:ahmed'), 87, 'excellent',
          '{"projects":35,"kpis":21,"discipline":17,"behavior":14}',
          'شغل ممتاز على «رُكن»، محتاج تركيز أكتر على مواعيد الحضور.', '2026-12-02')
  on conflict (cycle_id, employee_id) do nothing;

  -- ── salaries (B-03): compensation by role/title, Nov 2026 payroll published ─────────────────
  insert into public.employee_compensation (tenant_id, employee_id, effective_from, base_salary, housing_allowance,
                                            transport_allowance, other_allowance, note)
  select t, pg_temp.uid('emp:' || x.k), x.eff::date, x.base, x.housing, x.transport, x.other, x.note
    from (values
      ('hala',     '2015-02-01', 38000, 6000, 1500, 0,    null),
      ('amr',      '2014-06-01', 65000, 10000, 3000, 5000, 'بدل تمثيل'),
      ('mohamed',  '2016-09-01', 42000, 5000, 1500, 2000, 'بدل إدارة مشاريع'),
      ('tarek',    '2017-01-15', 30000, 4000, 2500, 0,    null),
      ('reem',     '2018-04-01', 32000, 4000, 1500, 0,    null),
      ('hoda',     '2019-03-10', 22000, 3000, 1500, 0,    null),
      ('ahmed',    '2022-03-01', 18000, 2500, 1000, 0,    null),
      ('ahmed',    '2026-01-01', 21000, 2500, 1000, 0,    'زيادة سنوية'),
      ('karim',    '2023-01-08', 17000, 2500, 1000, 0,    null),
      ('sara',     '2021-07-01', 15000, 2000, 1000, 0,    null),
      ('youssefh', '2022-10-01', 20000, 2500, 1000, 0,    null),
      ('laila',    '2024-02-01', 16000, 2000, 1000, 0,    null),
      ('mona',     '2021-05-01', 9000,  1500, 2500, 1500, 'عمولة ثابتة'),
      ('omar',     '2023-08-01', 8500,  1500, 2500, 1500, 'عمولة ثابتة'),
      ('mahmoud',  '2020-11-01', 11000, 1500, 1000, 0,    null),
      ('rana',     '2022-06-01', 10000, 1500, 2000, 0,    null),
      ('nour',     '2023-03-01', 14000, 1500, 0,    0,    null),
      ('youssefa', '2024-05-01', 8000,  1000, 1000, 500,  'بدل وردية مسائية'),
      ('islam',    '2024-09-01', 8000,  1000, 1000, 500,  'بدل وردية مسائية'),
      ('sherif',   '2025-01-15', 7500,  1000, 1000, 0,    null)
    ) x(k, eff, base, housing, transport, other, note)
   where exists (select 1 from public.employees e where e.id = pg_temp.uid('emp:' || x.k))
  on conflict (employee_id, effective_from) do nothing;
  if not exists (select 1 from public.payroll_runs where tenant_id = t and period_month = '2026-11-01') then
    -- generate + publish as Hala (HR): the RPCs read the caller from the JWT claims
    perform set_config('request.jwt.claims', (public.custom_access_token_hook(jsonb_build_object(
      'user_id', pg_temp.uid('user:hala'),
      'claims', jsonb_build_object('sub', pg_temp.uid('user:hala'), 'role', 'authenticated'))) -> 'claims')::text, true);
    perform set_config('request.jwt.claim.sub', pg_temp.uid('user:hala')::text, true);
    perform public.set_payroll_run_status((public.generate_payroll_run('2026-11-01') ->> 'run_id')::uuid, 'approved');
    perform public.set_payroll_run_status((select id from public.payroll_runs where tenant_id = t and period_month = '2026-11-01'), 'published');
    perform set_config('request.jwt.claims', '', true);
    perform set_config('request.jwt.claim.sub', '', true);
  end if;

  -- ── usage snapshots (Super Admin) ──────────────────────────────────────────
  insert into public.usage_snapshots (tenant_id, snapshot_date, employee_count, active_employee_count)
  select t, g::date, 19, 19 from generate_series(v_today - 30, v_today, interval '1 day') g
  on conflict do nothing;

  -- ── second tenant (isolation) ──────────────────────────────────────────────
  insert into public.branches (id, tenant_id, name_ar, name_en) values (pg_temp.uid('br:riyada'), tr, 'المقر · الرياض', 'HQ · Riyadh')
  on conflict (id) do nothing;
  insert into public.sites (id, tenant_id, branch_id, name_ar, kind, location, radius_m)
  values (pg_temp.uid('site:riyada'), tr, pg_temp.uid('br:riyada'), 'المقر · الرياض', 'branch', 'SRID=4326;POINT(46.6753 24.7136)', 100)
  on conflict (id) do nothing;
  insert into public.shifts (id, tenant_id, name_ar, start_time, end_time, grace_minutes) values
    (pg_temp.uid('sh:riyada'), tr, 'صباحي', '08:00', '16:00', 10) on conflict (id) do nothing;
  insert into public.employees (id, tenant_id, user_id, full_name_ar, full_name_en, email, job_title, branch_id, shift_id, status) values
    (pg_temp.uid('emp:riyada-hr'),  tr, pg_temp.mk_user('riyada-hr', 'hr@riyada.test'),  'فهد العتيبي',  'Fahad Al-Otaibi', 'hr@riyada.test',  'مدير الموارد البشرية', pg_temp.uid('br:riyada'), pg_temp.uid('sh:riyada'), 'active'),
    (pg_temp.uid('emp:riyada-emp'), tr, pg_temp.mk_user('riyada-emp', 'emp@riyada.test'), 'نورة القحطاني', 'Noura Al-Qahtani', 'emp@riyada.test', 'محاسبة', pg_temp.uid('br:riyada'), pg_temp.uid('sh:riyada'), 'active')
  on conflict (id) do nothing;
  insert into public.user_roles (tenant_id, user_id, role) values
    (tr, pg_temp.uid('user:riyada-hr'), 'hr'), (tr, pg_temp.uid('user:riyada-hr'), 'company_admin')
  on conflict do nothing;
end;
$seed$;

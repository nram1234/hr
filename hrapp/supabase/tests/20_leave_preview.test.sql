-- A-21 · Working days (weekend + holidays), preview: balance, conflicts, min presence, approval path (spec test 6).
-- December 2026: 10 = Thu, 11 = Fri, 12 = Sat, 13 = Sun, 14 = Mon, 15 = Tue. Weekend Fri+Sat.
begin;
select plan(16);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-L')), ('dep', gen_random_uuid()), ('annual', gen_random_uuid()),
  ('sick', gen_random_uuid()), ('unpaid', gen_random_uuid());
insert into public.departments (id, tenant_id, name_ar, min_presence) values (pg_temp.id('dep'), pg_temp.id('t'), 'الموبايل', 4);
insert into ids values ('mgr', tests.create_employee(pg_temp.id('t'), 'mohamed@l.com', '{team_lead}'));
insert into ids values ('ahmed', tests.create_employee(pg_temp.id('t'), 'ahmed@l.com', '{}', pg_temp.id('mgr')));
insert into ids values ('sara',  tests.create_employee(pg_temp.id('t'), 'sara@l.com', '{}', pg_temp.id('mgr')));
insert into ids values ('k1', tests.create_employee(pg_temp.id('t'), 'k1@l.com')), ('k2', tests.create_employee(pg_temp.id('t'), 'k2@l.com')),
  ('k3', tests.create_employee(pg_temp.id('t'), 'k3@l.com'));
update public.employees set department_id = pg_temp.id('dep')
 where id in (pg_temp.id('mgr'), pg_temp.id('ahmed'), pg_temp.id('sara'), pg_temp.id('k1'), pg_temp.id('k2'), pg_temp.id('k3'));
update public.employees set full_name_ar = 'سارة محمود' where id = pg_temp.id('sara');
update public.employees set full_name_ar = 'محمد علي' where id = pg_temp.id('mgr');

insert into public.leave_types (id, tenant_id, code, name_ar, requires_hr_approval) values
  (pg_temp.id('annual'), pg_temp.id('t'), 'annual', 'سنوية', true);
insert into public.leave_types (id, tenant_id, code, name_ar, max_days_per_request, allows_half_day) values
  (pg_temp.id('sick'), pg_temp.id('t'), 'sick', 'مرضية', 2, false);
insert into public.leave_types (id, tenant_id, code, name_ar, tracks_balance, paid) values
  (pg_temp.id('unpaid'), pg_temp.id('t'), 'unpaid', 'بدون مرتب', false, false);
insert into public.leave_balances (tenant_id, employee_id, leave_type_id, year, entitled, used)
values (pg_temp.id('t'), pg_temp.id('ahmed'), pg_temp.id('annual'), 2026, 21, 7),       -- available 14
       (pg_temp.id('t'), pg_temp.id('ahmed'), pg_temp.id('sick'), 2026, 15, 0);
insert into public.leave_requests (tenant_id, employee_id, leave_type_id, start_date, end_date, working_days, status)
values (pg_temp.id('t'), pg_temp.id('sara'), pg_temp.id('annual'), '2026-12-14', '2026-12-14', 1, 'approved');

-- working days
select is(public.leave_working_days(pg_temp.id('t'), '2026-12-13', '2026-12-15'), 3::numeric, 'Sun–Tue = 3 working days'); -- 1
select is(public.leave_working_days(pg_temp.id('t'), '2026-12-10', '2026-12-14'), 3::numeric, 'Thu–Mon skips Fri+Sat');     -- 2
select is(public.leave_working_days(pg_temp.id('t'), '2026-12-11', '2026-12-12'), 0::numeric, 'weekend only = 0');          -- 3
select is(public.leave_working_days(pg_temp.id('t'), '2026-12-10', '2026-12-14', false, true), 5::numeric,
  'type counting weekends = calendar days');                                                                              -- 4
insert into public.holidays (tenant_id, date, name_ar) values (pg_temp.id('t'), '2026-12-14', 'عطلة اختبار');
select is(public.leave_working_days(pg_temp.id('t'), '2026-12-10', '2026-12-14'), 2::numeric, 'holiday excluded');           -- 5
delete from public.holidays where tenant_id = pg_temp.id('t');
select is(public.leave_working_days(pg_temp.id('t'), '2026-12-13', '2026-12-13', true), 0.5::numeric, 'half day = 0.5');      -- 6

-- preview as Ahmed (design: 13–15 Dec, balance 14 → 11, Sara off on the 14th, team 4 of 6, minimum 4)
select tests.authenticate_as(pg_temp.id('ahmed'));
create temp table p as select public.leave_request_preview((select v from ids where k = 'annual'), '2026-12-13', '2026-12-15') as j;
select is((select (j ->> 'working_days')::numeric from p), 3::numeric, 'preview working days');                              -- 7
select is((select (j ->> 'balance_after')::numeric from p), 11::numeric, 'balance 14 → 11');                                 -- 8
select is((select j -> 'conflicts' -> 0 ->> 'full_name_ar' from p), 'سارة محمود', 'conflict with Sara detected');           -- 9
select is((select j -> 'team' from p) - 'department_id', '{"ok": true, "size": 6, "min_present": 4, "min_presence": 4}'::jsonb,
  'team 4 of 6 present, minimum 4 → ok');                                                                                 -- 10
select is((select jsonb_path_query_array(j -> 'approval_path', '$[*].step') from p), '["employee","manager","hr"]'::jsonb,
  'annual needs manager then HR');                                                                                        -- 11
select ok((select (j ->> 'can_submit')::boolean from p), 'preview allows submit');                                           -- 12

select is((public.leave_request_preview(pg_temp.id('annual'), '2026-12-01', '2026-12-31')) -> 'errors',
  '["insufficient_balance"]'::jsonb, 'more days than balance → insufficient_balance');                                     -- 13
select ok((public.leave_request_preview(pg_temp.id('sick'), '2026-12-13', '2026-12-17')) -> 'errors' ? 'max_days_exceeded',
  'per-request maximum enforced');                                                                                        -- 14
select ok((public.leave_request_preview(pg_temp.id('sick'), '2026-12-13', '2026-12-13', true)) -> 'errors' ? 'half_day_not_allowed',
  'half day blocked when the type disallows it');                                                                         -- 15
select is((public.leave_request_preview(pg_temp.id('unpaid'), '2026-12-13', '2026-12-15')) ->> 'balance_after', null,
  'unpaid leave has no balance');                                                                                         -- 16
select tests.clear_authentication();

select * from finish();
rollback;

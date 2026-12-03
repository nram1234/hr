-- A-27 · Super Admin RPCs: only platform admins, no employee data.
begin;
select plan(12);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into public.plans (code, name_ar, name_en, max_employees) values
  ('t_starter', 'المبتدئ', 'Starter', 20), ('t_business', 'الأعمال', 'Business', 200)
on conflict (code) do nothing;
insert into ids values ('sa', tests.create_super_admin('sa@platform.test'));
insert into ids values ('t', tests.create_tenant('T-SA'));
insert into ids values ('hr', tests.create_employee(pg_temp.id('t'), 'hr@sa.com', '{hr,company_admin}'));

select tests.authenticate_as(pg_temp.id('hr'));
select throws_ok($$select public.sa_list_tenants()$$, '42501', null, 'company admin cannot list tenants');            -- 1
select throws_ok($$select public.sa_create_tenant('x', 'X-1', 'a', 'a@x.com', p_plan_code => 't_starter')$$, '42501', null,
  'company admin cannot create tenants');                                                                              -- 2
select tests.clear_authentication();

select tests.authenticate_as_user(pg_temp.id('sa'));
create temp table c as select public.sa_create_tenant('شركة جديدة', 'new-co', 'منى أدمن', 'Admin@New.co',
  p_plan_code => 't_starter', p_trial_days => 14) j;
select is((select j ->> 'code' from c), 'NEW-CO', 'tenant created with normalised code');                             -- 3
select throws_ok($$select public.sa_create_tenant('y', 'NEW-CO', 'a', 'a@y.com', p_plan_code => 't_starter')$$, '23505', null,
  'duplicate company code rejected');                                                                                  -- 4
select throws_ok($$select public.sa_create_tenant('y', 'Y-1', 'a', 'a@y.com', p_plan_code => 'nope')$$, '22023', null,
  'unknown plan rejected');                                                                                            -- 5
create temp table l as select public.sa_list_tenants() j;
select ok((select j -> 'rows' @> '[{"code":"NEW-CO","status":"trial","seats":20,"employees_used":1}]' from l),
  'new tenant listed as trial with 20 seats and 1 (invited) employee');                                                 -- 6
select ok((select not (j::text like '%Admin@New.co%' or j::text like '%admin@new.co%') from l), 'list exposes no employee emails'); -- 7
select is((public.sa_tenant_detail((select (j ->> 'tenant_id')::uuid from c))) -> 'counts' ->> 'employees', '1',
  'detail shows counts only');                                                                                         -- 8
select is((public.sa_set_tenant_status((select (j ->> 'tenant_id')::uuid from c), 'suspended', 'عدم دفع')).status, 'suspended',
  'Super Admin suspends a tenant');                                                                                    -- 9
select throws_ok($$select public.sa_change_plan((select (j ->> 'tenant_id')::uuid from c), 't_starter', 50)$$, '22023', null,
  'seats above plan limit rejected');                                                                                  -- 10
select is((public.sa_change_plan((select (j ->> 'tenant_id')::uuid from c), 't_business', 150)) ->> 'seats', '150', 'plan upgraded'); -- 11
select is((select count(*)::int from public.sa_invitable_admins(array[(select (j ->> 'admin_employee_id')::uuid from c)])), 1,
  'tenant admin is invitable by Super Admin');                                                                         -- 12
select tests.clear_authentication();

select * from finish();
rollback;

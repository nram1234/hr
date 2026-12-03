-- A-11 · Test harness works: users per tenant/role, impersonation, back to postgres.
begin;
select plan(7);

create temp table ids as
with a as (select tests.create_tenant('T-A') id), b as (select tests.create_tenant('T-B') id)
select a.id ta, b.id tb,
       tests.create_employee(a.id, 'hr@a.com', '{hr}') hr_a,
       tests.create_employee(b.id, 'emp@b.com') emp_b
from a, b;
alter table ids add column hr_a_user uuid;
update ids set hr_a_user = tests.user_of(hr_a);
grant select on ids to authenticated;

select tests.authenticate_as((select hr_a from ids));
-- 1
select is(current_user::text, 'authenticated', 'impersonation switches to authenticated');
-- 2
select is(public.auth_tenant_id(), (select ta from ids), 'claims carry tenant A');
-- 3
select is(auth.uid(), (select hr_a_user from ids), 'auth.uid() is the impersonated user');
-- 4
select ok(public.is_hr(), 'HR role in claims');

select tests.clear_authentication();
-- 5
select is(current_user::text, 'postgres', 'clear_authentication returns to postgres');

select tests.authenticate_as((select emp_b from ids));
-- 6
select is(public.auth_roles(), '{employee}'::text[], 'plain employee gets only the employee role');
select tests.clear_authentication();

select tests.authenticate_anon();
-- 7
select ok(public.auth_tenant_id() is null, 'anon has no tenant');
select tests.clear_authentication();

select * from finish();
rollback;

-- A-12 · RLS on core tables: who sees and changes what.
begin;
select plan(20);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated, anon;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('ta', tests.create_tenant('T-A')), ('tb', tests.create_tenant('T-B'));
insert into ids values ('hr',   tests.create_employee(pg_temp.id('ta'), 'hr@a.com', '{hr}'));
insert into ids values ('lead', tests.create_employee(pg_temp.id('ta'), 'lead@a.com', '{team_lead}'));
insert into ids values ('emp',  tests.create_employee(pg_temp.id('ta'), 'emp@a.com', '{}', pg_temp.id('lead')));
insert into ids values ('emp2', tests.create_employee(pg_temp.id('ta'), 'emp2@a.com'));
insert into ids values ('exec', tests.create_employee(pg_temp.id('ta'), 'exec@a.com', '{executive}'));
insert into ids values ('admin',tests.create_employee(pg_temp.id('ta'), 'admin@a.com', '{company_admin}'));
insert into ids values ('empb', tests.create_employee(pg_temp.id('tb'), 'emp@b.com', '{hr}'));
insert into ids values ('sa',   tests.create_super_admin('sa@saas.test'));
insert into public.branches (tenant_id, name_ar) values (pg_temp.id('ta'), 'المقر');
insert into public.sites (tenant_id, branch_id, name_ar, location, qr_secret)
select pg_temp.id('ta'), id, 'المقر', 'SRID=4326;POINT(31.4913 30.0285)', 'secret' from public.branches where tenant_id = pg_temp.id('ta');

-- plain employee
select tests.authenticate_as(pg_temp.id('emp'));
select is((select count(*)::int from public.employees), 1, 'employee sees only own employee row');                 -- 1
select is((select count(*)::int from public.employee_directory), 6, 'directory lists tenant colleagues only');     -- 2
select ok(not exists (select 1 from public.employee_directory where tenant_id <> pg_temp.id('ta')), 'directory has no other tenant'); -- 3
select is((select count(*)::int from public.tenants), 1, 'employee sees own tenant only');                         -- 4
select is((select count(*)::int from public.sites), 1, 'employee reads tenant sites');                             -- 5
select throws_ok($$select qr_secret from public.sites$$, '42501', null, 'qr_secret not readable');                 -- 6
select throws_ok($$insert into public.branches (tenant_id, name_ar) values (public.auth_tenant_id(), 'x')$$,
  '42501', null, 'employee cannot create branches');                                                               -- 7
select is((select count(*)::int from public.user_roles), 0, 'employee sees own roles only (none stored)');         -- 8
select tests.clear_authentication();

-- team lead
select tests.authenticate_as(pg_temp.id('lead'));
select is((select count(*)::int from public.employees), 2, 'team lead sees self + direct report');                 -- 9
select tests.clear_authentication();

-- HR
select tests.authenticate_as(pg_temp.id('hr'));
select is((select count(*)::int from public.employees), 6, 'HR sees whole tenant');                                -- 10
select lives_ok($$insert into public.branches (tenant_id, name_ar) values (public.auth_tenant_id(), 'فرع المعادي')$$,
  'HR creates a branch');                                                                                          -- 11
select throws_ok($$insert into public.branches (tenant_id, name_ar) values ((select v from ids where k = 'tb'), 'x')$$,
  '42501', null, 'HR cannot write into another tenant');                                                           -- 12
select throws_ok($$update public.employees set user_id = gen_random_uuid()$$, '42501', null, 'user_id not client-writable'); -- 13
select is((select count(*)::int from public.user_roles), 4, 'HR reads all roles in tenant');                      -- 14
select throws_ok($$insert into public.user_roles (tenant_id, user_id, role) values (public.auth_tenant_id(), auth.uid(), 'company_admin')$$,
  '42501', null, 'HR cannot grant roles (company admin only)');                                                    -- 15
select tests.clear_authentication();

-- executive: read-only
select tests.authenticate_as(pg_temp.id('exec'));
select is((select count(*)::int from public.employees), 6, 'executive reads whole tenant');                        -- 16
update public.employees set job_title = 'x';
select is((select count(*)::int from public.employees where job_title = 'x'), 0,
  'executive updates nothing');                                                                                    -- 17
select tests.clear_authentication();

-- company admin edits the company profile but not the plan/status
select tests.authenticate_as(pg_temp.id('admin'));
select throws_ok($$update public.tenants set status = 'active'$$, '42501', null, 'tenant status not client-writable'); -- 18
select tests.clear_authentication();

-- Super Admin: tenants yes, employees no
select tests.authenticate_as_user(pg_temp.id('sa'));
select ok((select count(*)::int from public.tenants) >= 2, 'Super Admin reads tenants');                           -- 19
select is((select count(*)::int from public.employees), 0, 'Super Admin reads no employees without a grant');      -- 20
select tests.clear_authentication();

select * from finish();
rollback;

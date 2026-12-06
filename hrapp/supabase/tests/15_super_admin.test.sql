-- A-15 · Super Admin isolation + audited support access (spec test 3), comms RLS.
begin;
select plan(13);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('ta', tests.create_tenant('T-A'));
insert into ids values ('admin', tests.create_employee(pg_temp.id('ta'), 'admin@a.com', '{company_admin}'));
insert into ids values ('emp',   tests.create_employee(pg_temp.id('ta'), 'emp@a.com'));
insert into ids values ('sa',    tests.create_super_admin('sa@saas.test'));
insert into public.notifications (tenant_id, user_id, type, title_ar)
select pg_temp.id('ta'), user_id, 'test', 'إشعار' from public.employees
 where tenant_id = pg_temp.id('ta') and user_id is not null;

-- Super Admin without grant
select tests.authenticate_as_user(pg_temp.id('sa'));
select is((select count(*)::int from public.employees), 0, 'Super Admin: no direct employee reads');                 -- 1
select throws_ok($$select public.support_read((select v from ids where k = 'ta'), 'employees')$$,
  '42501', null, 'support_read refused without a grant');                                                          -- 2
select is((select count(*)::int from public.notifications), 0, 'Super Admin reads no notifications');               -- 3
select tests.clear_authentication();

-- company admin grants 2 days, employees scope only
select tests.authenticate_as(pg_temp.id('admin'));
select lives_ok($$insert into public.support_access_grants (tenant_id, granted_by, granted_to, scope, reason, expires_at)
                  values (public.auth_tenant_id(), public.auth_employee_id(), (select v from ids where k = 'sa'),
                          '{employees}', 'تذكرة #42', now() + interval '2 days')$$, 'company admin grants support access'); -- 4
select is((select count(*)::int from public.notifications), 1, 'user sees only own notifications');                  -- 5
select tests.clear_authentication();

select tests.authenticate_as(pg_temp.id('emp'));
select throws_ok($$insert into public.support_access_grants (tenant_id, granted_by, granted_to, scope, reason, expires_at)
                   values (public.auth_tenant_id(), public.auth_employee_id(), (select v from ids where k = 'sa'),
                           '{employees}', 'x', now() + interval '1 day')$$, '42501', null, 'employee cannot grant support access'); -- 6
select lives_ok($$update public.notifications set read_at = now()$$, 'user marks own notification read');            -- 7
select throws_ok($$update public.notifications set title_ar = 'x'$$, '42501', null, 'notification content not client-writable'); -- 8
select tests.clear_authentication();

-- Super Admin with grant
select tests.authenticate_as_user(pg_temp.id('sa'));
select is(jsonb_array_length(public.support_read(pg_temp.id('ta'), 'employees')), 2, 'support_read returns employees with grant'); -- 9
select throws_ok($$select public.support_read((select v from ids where k = 'ta'), 'attendance')$$,
  '42501', null, 'scope outside the grant refused');                                                               -- 10
select is((select count(*)::int from public.employees), 0, 'grant still does not open direct table reads');          -- 11
select tests.clear_authentication();

select is((select count(*)::int from public.audit_log where action = 'support_read' and entity = 'employees'
            and actor_user_id = pg_temp.id('sa')), 1, 'support read is audited');                                 -- 12

-- revoked grant stops access
update public.support_access_grants set revoked_at = now(), revoked_by = pg_temp.id('admin') where tenant_id = pg_temp.id('ta');
select tests.authenticate_as_user(pg_temp.id('sa'));
select throws_ok($$select public.support_read((select v from ids where k = 'ta'), 'employees')$$,
  '42501', null, 'revoked grant refused');                                                                         -- 13
select tests.clear_authentication();

select * from finish();
rollback;

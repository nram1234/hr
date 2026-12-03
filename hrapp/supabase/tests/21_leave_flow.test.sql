-- A-22 · Leave flow: submit, manager → HR, balances, cancel, bulk, attendance marking.
begin;
select plan(20);

create temp table ids (k text primary key, v uuid);
grant select, insert on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;
create function pg_temp.bal(emp text, typ text) returns public.leave_balances language sql as
  $$ select * from public.leave_balances where employee_id = pg_temp.id(emp) and leave_type_id = pg_temp.id(typ) $$;

insert into ids values ('t', tests.create_tenant('T-F')), ('annual', gen_random_uuid()), ('casual', gen_random_uuid()), ('sick', gen_random_uuid());
insert into ids values ('hr',   tests.create_employee(pg_temp.id('t'), 'hr@f.com', '{hr}'));
insert into ids values ('mgr',  tests.create_employee(pg_temp.id('t'), 'mgr@f.com', '{team_lead}'));
insert into ids values ('emp',  tests.create_employee(pg_temp.id('t'), 'emp@f.com', '{}', pg_temp.id('mgr')));
insert into ids values ('emp2', tests.create_employee(pg_temp.id('t'), 'emp2@f.com', '{}', pg_temp.id('mgr')));
insert into ids values ('peer', tests.create_employee(pg_temp.id('t'), 'peer@f.com'));
insert into public.leave_types (id, tenant_id, code, name_ar, requires_hr_approval) values
  (pg_temp.id('annual'), pg_temp.id('t'), 'annual', 'سنوية', true),
  (pg_temp.id('casual'), pg_temp.id('t'), 'casual', 'عارضة', false);
insert into public.leave_types (id, tenant_id, code, name_ar, requires_attachment) values
  (pg_temp.id('sick'), pg_temp.id('t'), 'sick', 'مرضية', true);
insert into public.leave_balances (tenant_id, employee_id, leave_type_id, year, entitled)
select pg_temp.id('t'), e, l, 2026, d
from (values (pg_temp.id('emp')), (pg_temp.id('emp2'))) es(e),
     (values (pg_temp.id('annual'), 21), (pg_temp.id('casual'), 6), (pg_temp.id('sick'), 15)) ls(l, d);

-- submit annual 13–15 Dec (3 days)
select tests.authenticate_as(pg_temp.id('emp'));
create temp table r as select * from public.submit_leave_request((select v from ids where k = 'annual'), '2026-12-13', '2026-12-15',
  false, null, 'سفر عائلي');
grant select on r to authenticated;
select is((select status::text from r), 'pending_manager', 'submitted to manager');                                      -- 1
select is((select working_days from r), 3.0::numeric, 'working days computed server-side');                              -- 2
select throws_ok($$select public.submit_leave_request((select v from ids where k = 'sick'), '2026-12-20', '2026-12-20')$$,
  '22023', 'attachment_required', 'sick leave needs an attachment');                                                     -- 3
select throws_ok($$select public.submit_leave_request((select v from ids where k = 'casual'), '2026-12-01', '2026-12-31')$$,
  '22023', 'insufficient_balance', 'cannot request more than the balance');                                              -- 4
select throws_ok($$select public.decide_leave_request((select id from r), true)$$, '42501', null, 'cannot approve own request'); -- 5
select tests.clear_authentication();
insert into ids select 'req', id from r;
select is((pg_temp.bal('emp', 'annual')).pending, 3.00::numeric, 'pending balance reserved');                            -- 6

select tests.authenticate_as(pg_temp.id('peer'));
select throws_ok($$select public.decide_leave_request((select v from ids where k = 'req'), true)$$, '42501', null,
  'non-manager cannot decide');                                                                                          -- 7
select tests.clear_authentication();

-- manager approves → HR still needed (annual)
select tests.authenticate_as(pg_temp.id('mgr'));
select is((public.decide_leave_request(pg_temp.id('req'), true)).status::text, 'pending_hr', 'manager approval → pending_hr'); -- 8
select throws_ok($$select public.decide_leave_request((select v from ids where k = 'req'), true)$$, '42501', 'waiting for HR',
  'manager cannot finish an HR step');                                                                                   -- 9
select tests.clear_authentication();

-- second request (casual, no HR) approved by manager directly
select tests.authenticate_as(pg_temp.id('emp2'));
insert into ids select 'req2', (public.submit_leave_request((select v from ids where k = 'casual'), '2026-12-17', '2026-12-17')).id;
select tests.clear_authentication();
select tests.authenticate_as(pg_temp.id('mgr'));
select is((public.decide_leave_request(pg_temp.id('req2'), true)).status::text, 'approved', 'casual: manager approval is final'); -- 10
select tests.clear_authentication();

-- HR bulk: only pending_hr items are decided
select tests.authenticate_as(pg_temp.id('hr'));
create temp table b as select public.hr_bulk_decide_leaves(array[(select v from ids where k = 'req'), (select v from ids where k = 'req2')], true) j;
select tests.clear_authentication();
select is((select j -> 'decided' from b), to_jsonb(array[pg_temp.id('req')]), 'bulk decided the pending_hr request');    -- 11
select is((select j -> 'skipped' from b), to_jsonb(array[pg_temp.id('req2')]), 'bulk skipped the already-approved one'); -- 12
select is((select status::text from public.leave_requests where id = pg_temp.id('req')), 'approved', 'request approved');   -- 13
select is(((pg_temp.bal('emp', 'annual')).pending, (pg_temp.bal('emp', 'annual')).used, (pg_temp.bal('emp', 'annual')).available),
  (0.00::numeric, 3.00::numeric, 18.00::numeric), 'pending → used, available 21 → 18');                                    -- 14
select is((select count(*)::int from public.attendance_days where employee_id = pg_temp.id('emp') and status = 'leave'), 3,
  'three working days marked as leave');                                                                                 -- 15

-- cancel while pending; not after approval
select tests.authenticate_as(pg_temp.id('emp'));
insert into ids select 'req3', (public.submit_leave_request((select v from ids where k = 'casual'), '2026-12-22', '2026-12-23')).id;
select is((public.cancel_leave_request((select v from ids where k = 'req3'))).status::text, 'cancelled', 'pending request cancelled'); -- 16
select throws_ok($$select public.cancel_leave_request((select v from ids where k = 'req'))$$, '22023', null,
  'approved request cannot be cancelled');                                                                               -- 17
select tests.clear_authentication();
select is((pg_temp.bal('emp', 'casual')).pending, 0.00::numeric, 'cancel releases the pending days');                     -- 18

-- reject releases pending
select tests.authenticate_as(pg_temp.id('emp'));
insert into ids select 'req4', (public.submit_leave_request((select v from ids where k = 'casual'), '2026-12-24', '2026-12-24')).id;
select tests.clear_authentication();
select tests.authenticate_as(pg_temp.id('mgr'));
select is((public.decide_leave_request(pg_temp.id('req4'), false, 'تسليم المشروع')).status::text, 'rejected', 'manager rejects'); -- 19
select tests.clear_authentication();
select is((pg_temp.bal('emp', 'casual')).pending, 0.00::numeric, 'rejection releases the pending days');                  -- 20

select * from finish();
rollback;

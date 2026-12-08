-- L-01 · Daily leave accrual: existing employee, mid-year hire, last day of the year (+ leap year), service tier,
-- request above the accrued balance, recalculation that leaves a balance below zero, audit noise.
-- Weekend Fri+Sat. 2027-03-07 = Sunday.
begin;
select plan(22);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;
create function pg_temp.lt() returns public.leave_types language sql as $$
  select * from public.leave_types where id = pg_temp.id('annual') $$;
create function pg_temp.bal(text, text, int) returns public.leave_balances language sql as $$
  select * from public.leave_balances where employee_id = pg_temp.id($1) and leave_type_id = pg_temp.id($2) and year = $3 $$;

insert into ids values ('t', tests.create_tenant('T-ACC')), ('annual', gen_random_uuid()), ('casual', gen_random_uuid());
insert into ids values ('vet', tests.create_employee(pg_temp.id('t'), 'vet@acc.com')),      -- hired 2020 → 21 days
                       ('old', tests.create_employee(pg_temp.id('t'), 'old@acc.com')),      -- hired 2014 → 30 days (10+ years)
                       ('mid', tests.create_employee(pg_temp.id('t'), 'mid@acc.com')),      -- hired 16 March 2026
                       ('nohire', tests.create_employee(pg_temp.id('t'), 'nohire@acc.com'));
update public.employees set status = 'active';
update public.employees set hired_at = '2020-03-01' where id = pg_temp.id('vet');
update public.employees set hired_at = '2014-06-01' where id = pg_temp.id('old');
update public.employees set hired_at = '2026-03-16' where id = pg_temp.id('mid');

insert into public.leave_types (id, tenant_id, code, name_ar, accrual, requires_hr_approval) values
  (pg_temp.id('annual'), pg_temp.id('t'), 'annual', 'سنوية', '{"per_year":21,"by_service_years":[{"years":10,"days":30}],"daily":true}', true),
  (pg_temp.id('casual'), pg_temp.id('t'), 'casual', 'عارضة', '{"per_year":6,"daily":false}', false);

-- ── the formula ──────────────────────────────────────────────────────────────
select is(public.leave_accrued(pg_temp.lt(), '2020-03-01', 2026, '2026-01-01'), 0.06, 'existing employee: Jan 1 = 1 day = 21/365');   -- 1
select is(public.leave_accrued(pg_temp.lt(), '2020-03-01', 2026, '2026-01-31'), 1.78, 'end of January ≈ one month, fraction kept');  -- 2
select is(public.leave_accrued(pg_temp.lt(), '2020-03-01', 2026, '2026-07-01'), 10.47, 'existing employee: 182 days → 10.47');       -- 3
select is(public.leave_accrued(pg_temp.lt(), '2014-06-01', 2026, '2026-07-01'), 14.96, '10+ years: 30-day tier accrues pro rata');   -- 4
select is(public.leave_accrued(pg_temp.lt(), '2026-03-16', 2026, '2026-03-15'), 0.00, 'mid-year hire: nothing before the hire date'); -- 5
select is(public.leave_accrued(pg_temp.lt(), '2026-03-16', 2026, '2026-03-16'), 0.06, 'mid-year hire: accrues from the hire day');   -- 6
select is(public.leave_accrued(pg_temp.lt(), '2026-03-16', 2026, '2026-12-31'), 16.74, 'mid-year hire: 291 of 365 days by Dec 31');  -- 7
select is(public.leave_accrued(pg_temp.lt(), '2020-03-01', 2026, '2026-12-31'), 21.00, 'last day of the year = full entitlement');   -- 8
select is(public.leave_accrued(pg_temp.lt(), '2020-03-01', 2028, '2028-12-31'), 21.00, 'leap year: Dec 31 = full entitlement');      -- 9
select is(public.leave_accrued(pg_temp.lt(), '2020-03-01', 2028, '2028-02-29'), 3.44, 'leap year: 60 of 366 days');                  -- 10
select is(public.leave_accrued(pg_temp.lt(), null, 2026, '2026-07-01'), 10.47, 'no hire date → counted from Jan 1');                -- 11

-- ── the job ──────────────────────────────────────────────────────────────────
select ok(public.accrue_daily(pg_temp.id('t'), '2026-07-01') > 0, 'accrue_daily updates balances');                                   -- 12
select is((pg_temp.bal('vet', 'annual', 2026)).entitled, 10.47, 'existing employee balance on 1 July');                              -- 13
select is((pg_temp.bal('mid', 'annual', 2026)).entitled, 6.21, 'mid-year hire balance on 1 July (108 days)');                        -- 14
select is((pg_temp.bal('vet', 'casual', 2026)).entitled, 6.00, 'non-daily type keeps the full grant');                               -- 15
select is(public.accrue_daily(pg_temp.id('t'), '2026-07-01'), 0, 'idempotent on the same day');                                      -- 16
select public.accrue_daily(pg_temp.id('t'), '2026-12-31');
select is((pg_temp.bal('vet', 'annual', 2026)).entitled, 21.00, 'Dec 31: full 21 days');                                             -- 17
select is((select count(*)::int from public.audit_log where tenant_id = pg_temp.id('t') and entity = 'leave_balances' and action = 'update'),
  0, 'routine daily accrual is not written to audit_log');                                                                          -- 18

-- ── request above what has accrued so far (15 Feb 2027: 46 days → 2.65) ──────
select public.accrue_daily(pg_temp.id('t'), '2027-02-15');
select tests.authenticate_as(pg_temp.id('vet'));
select ok((public.leave_request_preview(pg_temp.id('annual'), '2027-03-07', '2027-03-08') ->> 'can_submit')::boolean,
  '2 working days ≤ 2.65 accrued → allowed');                                                                                        -- 19
select throws_ok($$ select public.submit_leave_request((select v from ids where k = 'annual'), '2027-03-07', '2027-03-09') $$,
  '22023', 'insufficient_balance', '3 working days > 2.65 accrued → refused by the server');                                         -- 20
select tests.clear_authentication();

-- ── recalculation below zero: leave already taken is kept, nothing new can be taken ──
update public.leave_balances set entitled = 21, used = 5
 where employee_id = pg_temp.id('mid') and leave_type_id = pg_temp.id('annual') and year = 2027;   -- old full grant, 5 taken
select public._accrue_daily(pg_temp.id('t'), '2027-02-15');                                          -- mid: 46 days → 2.65
select is(((pg_temp.bal('mid', 'annual', 2027)).used, (pg_temp.bal('mid', 'annual', 2027)).available)::text, '(5.00,-2.35)',
  'used days kept; balance may go below zero');                                                                                     -- 21
select throws_ok($$ update public.leave_balances set pending = pending + 0.5
                     where employee_id = (select v from ids where k = 'mid') and year = 2027
                       and leave_type_id = (select v from ids where k = 'annual') $$,
  '22023', 'insufficient_balance', 'no new consumption from a negative balance');                                                    -- 22

select * from finish();
rollback;

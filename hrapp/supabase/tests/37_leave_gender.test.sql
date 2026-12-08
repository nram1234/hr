-- L-03 · Leave types by gender: preview + submit refuse a restricted type unless the gender matches (unknown gender
-- included), only HR sets gender, import reads an optional gender column.
-- Weekend Fri+Sat. 2027-03-07 = Sunday.
begin;
select plan(16);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('T-GEN')), ('mat', gen_random_uuid()), ('pat', gen_random_uuid()),
                       ('unpaid', gen_random_uuid());
insert into ids values ('hr',    tests.create_employee(pg_temp.id('t'), 'hr@gen.com', '{hr}')),
                       ('man',   tests.create_employee(pg_temp.id('t'), 'man@gen.com')),
                       ('woman', tests.create_employee(pg_temp.id('t'), 'woman@gen.com')),
                       ('unset', tests.create_employee(pg_temp.id('t'), 'unset@gen.com'));
update public.employees set gender = 'male'   where id = pg_temp.id('man');
update public.employees set gender = 'female' where id = pg_temp.id('woman');
-- types without a balance so only the gender rule can refuse them
insert into public.leave_types (id, tenant_id, code, name_ar, tracks_balance, allowed_gender) values
  (pg_temp.id('mat'),    pg_temp.id('t'), 'maternity', 'أمومة',     false, 'female'),
  (pg_temp.id('pat'),    pg_temp.id('t'), 'paternity', 'أبوة',      false, 'male'),
  (pg_temp.id('unpaid'), pg_temp.id('t'), 'unpaid',    'بدون مرتب', false, default);

select throws_ok($$ update public.employees set gender = 'x' where id = (select v from ids where k = 'man') $$,
  '23514', null, 'gender is female / male only');                                                                     -- 1
select throws_ok($$ update public.leave_types set allowed_gender = 'x' where id = (select v from ids where k = 'mat') $$,
  '23514', null, 'allowed_gender is female / male / all only');                                                       -- 2
select is((select allowed_gender from public.leave_types where id = pg_temp.id('unpaid')), 'all', 'new types default to all'); -- 3

-- male employee
select tests.authenticate_as(pg_temp.id('man'));
select is(public.leave_request_preview(pg_temp.id('mat'), '2027-03-07', '2027-03-08') -> 'errors' -> 0, '"gender_not_allowed"'::jsonb,
  'male: maternity refused in the preview');                                                                          -- 4
select is((public.leave_request_preview(pg_temp.id('mat'), '2027-03-07', '2027-03-08') ->> 'can_submit')::boolean, false,
  'male: maternity cannot be submitted');                                                                             -- 5
select throws_ok($$ select public.submit_leave_request((select v from ids where k = 'mat'), '2027-03-07', '2027-03-08') $$,
  '22023', 'gender_not_allowed', 'male: maternity refused by the server even when called directly');                  -- 6
select ok((public.leave_request_preview(pg_temp.id('pat'), '2027-03-07', '2027-03-08') ->> 'can_submit')::boolean,
  'male: paternity allowed');                                                                                         -- 7
select ok((public.leave_request_preview(pg_temp.id('unpaid'), '2027-03-07', '2027-03-08') ->> 'can_submit')::boolean,
  'male: types for all allowed');                                                                                     -- 8
-- an employee can't change their own gender (RLS: HR only)
update public.employees set gender = 'female' where id = pg_temp.id('man');
select tests.clear_authentication();
select is((select gender from public.employees where id = pg_temp.id('man')), 'male', 'employee cannot set their own gender'); -- 9

-- female employee
select tests.authenticate_as(pg_temp.id('woman'));
select ok((public.leave_request_preview(pg_temp.id('mat'), '2027-03-07', '2027-03-08') ->> 'can_submit')::boolean,
  'female: maternity allowed');                                                                                       -- 10
select lives_ok($$ select public.submit_leave_request((select v from ids where k = 'mat'), '2027-03-07', '2027-03-08') $$,
  'female: maternity submitted');                                                                                     -- 11
select throws_ok($$ select public.submit_leave_request((select v from ids where k = 'pat'), '2027-03-14', '2027-03-15') $$,
  '22023', 'gender_not_allowed', 'female: paternity refused');                                                        -- 12
select tests.clear_authentication();

-- gender not set yet
select tests.authenticate_as(pg_temp.id('unset'));
select is(public.leave_request_preview(pg_temp.id('mat'), '2027-03-07', '2027-03-08') -> 'errors' -> 0, '"gender_not_allowed"'::jsonb,
  'gender not set: restricted types refused');                                                                        -- 13
select tests.clear_authentication();

-- HR sets gender; import reads it
select tests.authenticate_as(pg_temp.id('hr'));
update public.employees set gender = 'female' where id = pg_temp.id('unset');
select is((select gender from public.employees where id = pg_temp.id('unset')), 'female', 'HR sets gender');           -- 14
select is(public.import_employees('[{"full_name_ar":"منى","email":"mona@gen.com","gender":"ذكري"}]', true) -> 'errors' -> 0 ->> 'field',
  'gender', 'import: unknown gender value reported');                                                                 -- 15
select public.import_employees('[{"full_name_ar":"منى","email":"mona@gen.com","gender":"أنثى"},
                                  {"full_name_ar":"عمر","email":"omar@gen.com","gender":"Male"},
                                  {"full_name_ar":"بدون","email":"none@gen.com"}]', false);
select tests.clear_authentication();
select is((select array_agg(coalesce(gender, '-') order by email) from public.employees where email in ('mona@gen.com', 'omar@gen.com', 'none@gen.com')),
  array['female', '-', 'male'], 'import: أنثى → female, Male → male, empty → not set');                              -- 16

select * from finish();
rollback;

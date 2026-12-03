-- A-26 · tenant_by_code + import_employees (dry run, errors, commit, manager links).
begin;
select plan(13);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated, anon;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

insert into ids values ('t', tests.create_tenant('NILE-IMP')), ('dep', gen_random_uuid()), ('br', gen_random_uuid()), ('sh', gen_random_uuid());
insert into public.departments (id, tenant_id, name_ar, name_en) values (pg_temp.id('dep'), pg_temp.id('t'), 'الموبايل', 'Mobile');
insert into public.branches (id, tenant_id, name_ar) values (pg_temp.id('br'), pg_temp.id('t'), 'المقر');
insert into public.shifts (id, tenant_id, name_ar, start_time, end_time) values (pg_temp.id('sh'), pg_temp.id('t'), 'صباحي', '09:00', '17:00');
insert into ids values ('hr',  tests.create_employee(pg_temp.id('t'), 'hr@imp.com', '{hr}'));
insert into ids values ('emp', tests.create_employee(pg_temp.id('t'), 'emp@imp.com'));

-- lookup (anon)
select tests.authenticate_anon();
select is(public.tenant_by_code(' nile-imp ') ->> 'code', 'NILE-IMP', 'company code lookup is case/space tolerant');   -- 1
select is(public.tenant_by_code('NOPE'), null, 'unknown code → null');                                                -- 2
select throws_ok($$select public.import_employees('[]', true)$$, '42501', null, 'anon cannot import');               -- 3
select tests.clear_authentication();

create temp table rows_ok as select '[
  {"employee_no":"E-100","full_name_ar":"محمد علي","email":"Mohamed@Imp.com","department":"Mobile","branch":"المقر","shift":"صباحي","work_type":"مكتبي","hired_at":"2022-03-01"},
  {"employee_no":"E-101","full_name_ar":"أحمد سمير","email":"ahmed@imp.com","phone":"+20 100 123 4567","department":"الموبايل","manager":"mohamed@imp.com","work_type":"hybrid"},
  {"employee_no":"E-102","full_name_ar":"كريم مجدي","email":"karim@imp.com","manager":"E-100"}
]'::jsonb as j;
create temp table rows_bad as select '[
  {"full_name_ar":"","email":"x@imp.com"},
  {"full_name_ar":"بدون تواصل"},
  {"full_name_ar":"مكرر","email":"emp@imp.com"},
  {"full_name_ar":"قسم غلط","email":"d@imp.com","department":"المريخ"},
  {"full_name_ar":"نوع غلط","email":"w@imp.com","work_type":"part-time"},
  {"full_name_ar":"مدير غلط","email":"m@imp.com","manager":"ghost@imp.com"},
  {"full_name_ar":"تكرار في الملف","email":"same@imp.com"},
  {"full_name_ar":"تكرار في الملف ٢","email":"SAME@imp.com"}
]'::jsonb as j;
grant select on rows_ok, rows_bad to authenticated;

select tests.authenticate_as(pg_temp.id('emp'));
select throws_ok($$select public.import_employees((select j from rows_ok), true)$$, '42501', null, 'employee cannot import'); -- 4
select tests.clear_authentication();

select tests.authenticate_as(pg_temp.id('hr'));
create temp table dry as select public.import_employees((select j from rows_bad), true) j;
select is((select (j ->> 'ok')::boolean from dry), false, 'dry run reports errors');                                  -- 5
select is((select jsonb_path_query_array(j -> 'errors', '$[*].code') from dry),
  '["required","email_or_phone_required","duplicate","not_found","invalid","not_found","duplicate"]'::jsonb,
  'each bad row gets the right error code');                                                                          -- 6
select is((select jsonb_path_query_array(j -> 'errors', '$[*].row') from dry), '[1,2,3,4,5,6,8]'::jsonb, 'errors point at rows'); -- 7
select throws_ok($$select public.import_employees((select j from rows_bad), false)$$, '22023', null,
  'commit with errors writes nothing');                                                                              -- 8
select is((public.import_employees((select j from rows_ok), true)) ->> 'valid', '3', 'valid file: 3 valid rows');    -- 9
create temp table done as select public.import_employees((select j from rows_ok), false) j;
select tests.clear_authentication();

select is((select jsonb_array_length(j -> 'inserted') from done), 3, 'three employees inserted');                     -- 10
select is((select m.email from public.employees e join public.employees m on m.id = e.manager_id where e.email = 'ahmed@imp.com'),
  'mohamed@imp.com', 'manager linked by email to a row in the same file');                                             -- 11
select is((select m.employee_no from public.employees e join public.employees m on m.id = e.manager_id where e.email = 'karim@imp.com'),
  'E-100', 'manager linked by employee number');                                                                      -- 12
select is((select row(status, work_type::text, phone, department_id = pg_temp.id('dep')) from public.employees where email = 'ahmed@imp.com')::text,
  row('invited', 'hybrid', '+201001234567', true)::text, 'row normalised: status invited, work type, phone, department'); -- 13

select * from finish();
rollback;

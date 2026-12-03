-- A-04 · Shifts, sites, devices constraints.
begin;
select plan(16);

select has_table('public', t, t || ' exists')
from unnest(array['shifts','employee_shifts','sites','employee_sites','devices','location_consents']) t;
select has_column('public', 'employees', 'shift_id', 'employees.shift_id exists');

insert into public.tenants (id, name, code) values
  ('00000000-0000-0000-0000-00000000000a', 'Tenant A', 'T-A'),
  ('00000000-0000-0000-0000-00000000000b', 'Tenant B', 'T-B');
insert into public.branches (id, tenant_id, name_ar) values
  ('00000000-0000-0000-0000-0000000000b1', '00000000-0000-0000-0000-00000000000a', 'المقر'),
  ('00000000-0000-0000-0000-0000000000b2', '00000000-0000-0000-0000-00000000000b', 'فرع ب');
insert into public.shifts (id, tenant_id, name_ar, start_time, end_time, grace_minutes) values
  ('00000000-0000-0000-0000-0000000000c1', '00000000-0000-0000-0000-00000000000a', 'صباحي', '09:00', '17:00', 15),
  ('00000000-0000-0000-0000-0000000000c2', '00000000-0000-0000-0000-00000000000a', 'ليلي',  '22:00', '06:00', 15);
insert into public.employees (id, tenant_id, full_name_ar, email, shift_id) values
  ('00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-00000000000a', 'أحمد', 'ahmed@a.com',
   '00000000-0000-0000-0000-0000000000c1');

select is((select crosses_midnight from public.shifts where name_ar = 'صباحي' and tenant_id = '00000000-0000-0000-0000-00000000000a'), false, 'day shift does not cross midnight');
select is((select crosses_midnight from public.shifts where name_ar = 'ليلي' and tenant_id = '00000000-0000-0000-0000-00000000000a'),  true,  'night shift crosses midnight');

select throws_ok(
  $$insert into public.shifts (tenant_id, name_ar, flexible) values ('00000000-0000-0000-0000-00000000000a', 'مرن', true)$$,
  '23514', null, 'flexible shift needs required_minutes');

-- sites
select throws_ok(
  $$insert into public.sites (tenant_id, branch_id, name_ar, location, radius_m)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000b1', 'x',
            'SRID=4326;POINT(31.4913 30.0285)', 400)$$,
  '23514', null, 'radius above 300 m rejected');
select throws_ok(
  $$insert into public.sites (tenant_id, branch_id, name_ar, location)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000b2', 'x',
            'SRID=4326;POINT(31.4913 30.0285)')$$,
  '23503', null, 'site cannot point at another tenant''s branch');
select lives_ok(
  $$insert into public.sites (tenant_id, branch_id, name_ar, location)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000b1', 'المقر · القاهرة الجديدة',
            'SRID=4326;POINT(31.4913 30.0285)')$$,
  'valid branch site accepted');

-- employee_shifts: no overlapping ranges
insert into public.employee_shifts (tenant_id, employee_id, shift_id, effective_from, effective_to) values
  ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000c1', '2026-01-01', '2026-06-30');
select throws_ok(
  $$insert into public.employee_shifts (tenant_id, employee_id, shift_id, effective_from)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000c2', '2026-06-01')$$,
  '23P01', null, 'overlapping shift ranges rejected');

-- devices: one active per employee
insert into public.devices (tenant_id, employee_id, device_hash, platform, status) values
  ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', 'hash-aaaaaaaaaaaaaaaa', 'ios', 'active');
select throws_ok(
  $$insert into public.devices (tenant_id, employee_id, device_hash, platform, status)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', 'hash-bbbbbbbbbbbbbbbb', 'android', 'active')$$,
  '23505', null, 'second active device rejected');
select lives_ok(
  $$insert into public.devices (tenant_id, employee_id, device_hash, platform)
    values ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-0000000000e1', 'hash-bbbbbbbbbbbbbbbb', 'android')$$,
  'pending device for HR approval accepted');

select * from finish();
rollback;

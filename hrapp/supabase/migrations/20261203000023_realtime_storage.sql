-- A-30 · Realtime publication + private Storage buckets and path policies.

-- ── Realtime (LiveAttendance / Overview). RLS still applies to subscribers.
-- attendance_events is published with a column list that excludes raw coordinates (position):
-- clients fetch lat/lng from attendance_event_locations when they need them.
alter publication supabase_realtime add table public.attendance_events
  (id, tenant_id, employee_id, kind, work_date, server_time, captured_offline_at, uploaded_late, accuracy_m, distance_m,
   site_id, method, is_mock, result, reject_reason, exception_reason, decided_by, decided_at, created_at);
alter publication supabase_realtime add table public.attendance_days;
alter publication supabase_realtime add table public.notifications;

-- ── Storage buckets (all private; signed URLs only)
-- Path convention: <tenant_id>/<employee_id>/<file>   (tenant-assets: <tenant_id>/<file>)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types) values
  ('attachments',   'attachments',   false, 10485760, array['application/pdf', 'image/jpeg', 'image/png', 'image/heic', 'image/webp']),
  ('visit-photos',  'visit-photos',  false, 1048576,  array['image/jpeg', 'image/png', 'image/webp']),
  ('signatures',    'signatures',    false, 524288,   array['image/png', 'image/svg+xml']),
  ('avatars',       'avatars',       false, 2097152,  array['image/jpeg', 'image/png', 'image/webp']),
  ('tenant-assets', 'tenant-assets', false, 2097152,  array['image/jpeg', 'image/png', 'image/svg+xml', 'image/webp'])
on conflict (id) do nothing;

-- helpers over the object path
create or replace function public.storage_tenant(p_name text)
returns uuid language sql immutable set search_path = '' as $$
  select case when (storage.foldername(p_name))[1] ~ '^[0-9a-f-]{36}$' then (storage.foldername(p_name))[1]::uuid end
$$;
create or replace function public.storage_employee(p_name text)
returns uuid language sql immutable set search_path = '' as $$
  select case when (storage.foldername(p_name))[2] ~ '^[0-9a-f-]{36}$' then (storage.foldername(p_name))[2]::uuid end
$$;
grant execute on function public.storage_tenant(text) to authenticated;
grant execute on function public.storage_employee(text) to authenticated;

-- employee files: read = owner, direct manager, HR; write = owner (HR may also manage)
create policy hr_files_select on storage.objects for select to authenticated
  using (bucket_id in ('attachments', 'visit-photos', 'signatures', 'avatars')
         and public.storage_tenant(name) = (select public.auth_tenant_id())
         and (public.storage_employee(name) = (select public.auth_employee_id())
              or (select public.is_hr())
              or public.is_manager_of(public.storage_employee(name))
              or (bucket_id = 'avatars')));          -- avatars visible to colleagues in the tenant
create policy hr_files_insert on storage.objects for insert to authenticated
  with check (bucket_id in ('attachments', 'visit-photos', 'signatures', 'avatars')
              and public.storage_tenant(name) = (select public.auth_tenant_id())
              and (public.storage_employee(name) = (select public.auth_employee_id()) or (select public.is_hr())));
create policy hr_files_update on storage.objects for update to authenticated
  using (bucket_id in ('attachments', 'visit-photos', 'signatures', 'avatars')
         and public.storage_tenant(name) = (select public.auth_tenant_id())
         and (public.storage_employee(name) = (select public.auth_employee_id()) or (select public.is_hr())));
create policy hr_files_delete on storage.objects for delete to authenticated
  using (bucket_id in ('attachments', 'visit-photos', 'signatures', 'avatars')
         and public.storage_tenant(name) = (select public.auth_tenant_id())
         and (public.storage_employee(name) = (select public.auth_employee_id()) or (select public.is_hr())));

-- tenant assets (logo): tenant reads, company admin / HR writes
create policy tenant_assets_select on storage.objects for select to authenticated
  using (bucket_id = 'tenant-assets' and public.storage_tenant(name) = (select public.auth_tenant_id()));
create policy tenant_assets_write on storage.objects for all to authenticated
  using (bucket_id = 'tenant-assets' and public.storage_tenant(name) = (select public.auth_tenant_id()) and (select public.is_hr()))
  with check (bucket_id = 'tenant-assets' and public.storage_tenant(name) = (select public.auth_tenant_id()) and (select public.is_hr()));

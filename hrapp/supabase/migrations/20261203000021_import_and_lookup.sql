-- A-26 · Company-code lookup (login) + employee import (validation + commit). Invites are sent by the
-- `invite-employees` Edge Function (needs the service role), which links employees.user_id.

-- Public: resolve a company code at login (no auth). Returns only branding needed by the login screen.
create or replace function public.tenant_by_code(p_code text)
returns jsonb
language sql stable
security definer
set search_path = ''
as $$
  select jsonb_build_object('id', t.id, 'code', t.code, 'name', t.name, 'name_en', t.name_en,
                            'logo_path', t.logo_path, 'brand_color', t.brand_color, 'default_locale', t.default_locale)
  from public.tenants t
  where t.code = upper(trim(p_code)) and t.status in ('trial', 'active', 'past_due')
$$;
revoke execute on function public.tenant_by_code(text) from public;
grant execute on function public.tenant_by_code(text) to anon, authenticated;

-- Import rows (HR). Row keys (all strings, as parsed from the Excel template):
--   employee_no, full_name_ar*, full_name_en, email, phone (email or phone required), job_title,
--   department (name_ar/name_en), branch (name_ar/name_en), shift (name_ar/name_en), manager (email or employee_no,
--   may refer to another row in the same file), work_type (office|remote|field|hybrid, Arabic labels accepted),
--   hired_at (YYYY-MM-DD). Roles are not imported (granting roles is a company-admin action in Settings).
-- p_dry_run = true  → {ok, total, valid, errors:[{row, field, code, value}]} without writing
-- p_dry_run = false → same validation; if any error nothing is written (22023), else {ok, inserted:[{row, employee_id}]}
create or replace function public.import_employees(p_rows jsonb, p_dry_run boolean default true)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_t       uuid := public.auth_tenant_id();
  v_errors  jsonb := '[]';
  v_row     jsonb;
  v_i       int := 0;
  v_email   text;
  v_phone   text;
  v_no      text;
  v_wt      text;
  v_ids     jsonb := '[]';
  v_id      uuid;
  v_seen_e  text[] := '{}';
  v_seen_p  text[] := '{}';
  v_seen_n  text[] := '{}';
begin
  if v_t is null or not public.is_hr() then raise exception 'not allowed' using errcode = '42501'; end if;
  if jsonb_typeof(p_rows) <> 'array' then raise exception 'rows must be an array' using errcode = '22023'; end if;
  if jsonb_array_length(p_rows) > 2000 then raise exception 'max 2000 rows per import' using errcode = '22023'; end if;

  -- pass 1: validate
  for v_row in select * from jsonb_array_elements(p_rows) loop
    v_i := v_i + 1;
    v_email := nullif(lower(trim(v_row ->> 'email')), '');
    v_phone := nullif(regexp_replace(coalesce(v_row ->> 'phone', ''), '[\s\-()]', '', 'g'), '');
    v_no    := nullif(trim(v_row ->> 'employee_no'), '');

    if nullif(trim(v_row ->> 'full_name_ar'), '') is null then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'full_name_ar', 'code', 'required');
    end if;
    if v_email is null and v_phone is null then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'email', 'code', 'email_or_phone_required');
    end if;
    if v_email is not null and v_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'email', 'code', 'invalid', 'value', v_email);
    end if;
    if v_phone is not null and v_phone !~ '^\+?[0-9]{7,15}$' then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'phone', 'code', 'invalid', 'value', v_phone);
    end if;
    if v_email is not null and (v_email = any(v_seen_e)
        or exists (select 1 from public.employees where tenant_id = v_t and lower(email) = v_email)) then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'email', 'code', 'duplicate', 'value', v_email);
    end if;
    if v_phone is not null and (v_phone = any(v_seen_p)
        or exists (select 1 from public.employees where tenant_id = v_t and phone = v_phone)) then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'phone', 'code', 'duplicate', 'value', v_phone);
    end if;
    if v_no is not null and (v_no = any(v_seen_n)
        or exists (select 1 from public.employees where tenant_id = v_t and employee_no = v_no)) then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'employee_no', 'code', 'duplicate', 'value', v_no);
    end if;
    v_seen_e := array_append(v_seen_e, v_email);
    v_seen_p := array_append(v_seen_p, v_phone);
    v_seen_n := array_append(v_seen_n, v_no);

    if nullif(trim(v_row ->> 'department'), '') is not null and not exists (
        select 1 from public.departments where tenant_id = v_t and trim(v_row ->> 'department') in (name_ar, name_en)) then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'department', 'code', 'not_found', 'value', v_row ->> 'department');
    end if;
    if nullif(trim(v_row ->> 'branch'), '') is not null and not exists (
        select 1 from public.branches where tenant_id = v_t and trim(v_row ->> 'branch') in (name_ar, name_en)) then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'branch', 'code', 'not_found', 'value', v_row ->> 'branch');
    end if;
    if nullif(trim(v_row ->> 'shift'), '') is not null and not exists (
        select 1 from public.shifts where tenant_id = v_t and trim(v_row ->> 'shift') in (name_ar, name_en)) then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'shift', 'code', 'not_found', 'value', v_row ->> 'shift');
    end if;
    v_wt := public._import_work_type(v_row ->> 'work_type');
    if nullif(trim(v_row ->> 'work_type'), '') is not null and v_wt is null then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'work_type', 'code', 'invalid', 'value', v_row ->> 'work_type');
    end if;
    if nullif(trim(v_row ->> 'hired_at'), '') is not null and (v_row ->> 'hired_at') !~ '^\d{4}-\d{2}-\d{2}$' then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'hired_at', 'code', 'invalid', 'value', v_row ->> 'hired_at');
    end if;
    if nullif(trim(v_row ->> 'manager'), '') is not null
       and not exists (select 1 from public.employees where tenant_id = v_t
                        and (lower(email) = lower(trim(v_row ->> 'manager')) or employee_no = trim(v_row ->> 'manager')))
       and not exists (select 1 from jsonb_array_elements(p_rows) o
                        where lower(trim(o ->> 'email')) = lower(trim(v_row ->> 'manager'))
                           or trim(o ->> 'employee_no') = trim(v_row ->> 'manager')) then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'manager', 'code', 'not_found', 'value', v_row ->> 'manager');
    end if;
  end loop;

  if p_dry_run or jsonb_array_length(v_errors) > 0 then
    if not p_dry_run then
      raise exception 'import has % errors', jsonb_array_length(v_errors) using errcode = '22023', detail = v_errors::text;
    end if;
    return jsonb_build_object('ok', jsonb_array_length(v_errors) = 0, 'total', v_i,
      'valid', v_i - (select count(distinct (e ->> 'row')) from jsonb_array_elements(v_errors) e), 'errors', v_errors);
  end if;

  -- pass 2: insert (without managers), then link managers (rows may reference each other)
  v_i := 0;
  for v_row in select * from jsonb_array_elements(p_rows) loop
    v_i := v_i + 1;
    insert into public.employees (tenant_id, employee_no, full_name_ar, full_name_en, email, phone, job_title,
        department_id, branch_id, shift_id, work_type, hired_at, status)
    values (v_t, nullif(trim(v_row ->> 'employee_no'), ''), trim(v_row ->> 'full_name_ar'), nullif(trim(v_row ->> 'full_name_en'), ''),
        nullif(lower(trim(v_row ->> 'email')), ''),
        nullif(regexp_replace(coalesce(v_row ->> 'phone', ''), '[\s\-()]', '', 'g'), ''),
        nullif(trim(v_row ->> 'job_title'), ''),
        (select id from public.departments where tenant_id = v_t and trim(v_row ->> 'department') in (name_ar, name_en) limit 1),
        (select id from public.branches where tenant_id = v_t and trim(v_row ->> 'branch') in (name_ar, name_en) limit 1),
        (select id from public.shifts where tenant_id = v_t and trim(v_row ->> 'shift') in (name_ar, name_en) limit 1),
        coalesce(public._import_work_type(v_row ->> 'work_type'), 'office')::public.work_type,
        nullif(trim(v_row ->> 'hired_at'), '')::date, 'invited')
    returning id into v_id;
    v_ids := v_ids || jsonb_build_object('row', v_i, 'employee_id', v_id);
  end loop;

  update public.employees e set manager_id = m.id
    from jsonb_array_elements(p_rows) with ordinality r(row, n)
    join jsonb_array_elements(v_ids) x on (x ->> 'row')::int = r.n
    join public.employees m on m.tenant_id = v_t
         and (lower(m.email) = lower(trim(r.row ->> 'manager')) or m.employee_no = trim(r.row ->> 'manager'))
   where e.id = (x ->> 'employee_id')::uuid and nullif(trim(r.row ->> 'manager'), '') is not null;

  return jsonb_build_object('ok', true, 'inserted', v_ids);
end;
$$;

create or replace function public._import_work_type(p text)
returns text
language sql immutable
set search_path = ''
as $$
  select case lower(trim(coalesce(p, '')))
    when 'office' then 'office' when 'مكتبي' then 'office'
    when 'remote' then 'remote' when 'عن بعد' then 'remote'
    when 'field'  then 'field'  when 'ميداني' then 'field'
    when 'hybrid' then 'hybrid' when 'هجين' then 'hybrid'
    else null end
$$;

-- invite-employees helper: which employees can be invited by the caller (HR, same tenant, not yet linked)
create or replace function public.invitable_employees(p_ids uuid[])
returns table (employee_id uuid, tenant_id uuid, email text, phone text, full_name_ar text)
language sql stable
security definer
set search_path = ''
as $$
  select e.id, e.tenant_id, e.email, e.phone, e.full_name_ar
  from public.employees e
  where public.is_hr() and e.tenant_id = public.auth_tenant_id() and e.id = any(p_ids)
    and e.user_id is null and e.status in ('invited', 'active')
$$;

revoke execute on function public.import_employees(jsonb, boolean) from public, anon;
revoke execute on function public._import_work_type(text) from public, anon;
revoke execute on function public.invitable_employees(uuid[]) from public, anon;
grant execute on function public.import_employees(jsonb, boolean) to authenticated;
grant execute on function public._import_work_type(text) to authenticated;
grant execute on function public.invitable_employees(uuid[]) to authenticated;

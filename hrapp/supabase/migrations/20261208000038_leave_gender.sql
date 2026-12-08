-- L-03 · Leave types by gender (owner decision L8-3 — 8 Dec 2026).
--
-- employees.gender (female / male; HR sets it on the hire form, null = not set yet).
-- leave_types.allowed_gender (female / male / all). Maternity / childbirth → female, paternity → male, the rest all.
-- A restricted type is refused unless the employee's gender matches — an employee whose gender isn't set yet
-- can't use one. Checked in _leave_request_preview, so leave_request_preview and submit_leave_request both refuse
-- it (`gender_not_allowed`). Existing requests are never touched.

alter table public.employees add column gender text check (gender in ('female', 'male'));
grant insert (gender), update (gender) on public.employees to authenticated;   -- RLS: HR only (employees_write)

alter table public.leave_types add column allowed_gender text not null default 'all'
  check (allowed_gender in ('female', 'male', 'all'));
update public.leave_types set allowed_gender = 'female' where code ~ '^(maternity|childbirth)';
update public.leave_types set allowed_gender = 'male'   where code ~ '^paternity';

-- ── preview: the old function becomes the base; the wrapper adds the gender rule ─
alter function public._leave_request_preview(uuid, uuid, date, date, boolean, uuid)
  rename to _leave_request_preview_base;

create function public._leave_request_preview(p_employee uuid, p_type uuid, p_start date, p_end date,
  p_half_day boolean default false, p_exclude_request uuid default null)
returns jsonb
language plpgsql stable
security definer
set search_path = ''
as $$
declare
  v_res     jsonb;
  v_allowed text;
  v_gender  text;
begin
  v_res := public._leave_request_preview_base(p_employee, p_type, p_start, p_end, p_half_day, p_exclude_request);
  select lt.allowed_gender, e.gender into v_allowed, v_gender
    from public.leave_types lt join public.employees e on e.tenant_id = lt.tenant_id
   where lt.id = p_type and e.id = p_employee;
  if v_allowed <> 'all' and v_gender is distinct from v_allowed then
    -- first in the list: submit_leave_request raises errors[0]
    v_res := jsonb_set(v_res, '{errors}', '["gender_not_allowed"]'::jsonb || (v_res -> 'errors'));
    v_res := jsonb_set(v_res, '{can_submit}', 'false'::jsonb);
  end if;
  return v_res;
end;
$$;

-- ── import: optional gender column (female / male / أنثى / ذكر …) ────────────
create or replace function public._import_gender(p text)
returns text
language sql immutable
set search_path = ''
as $$
  select case
    when lower(trim(coalesce(p, ''))) in ('female', 'f', 'woman', 'أنثى', 'انثى', 'أنثي', 'انثي') then 'female'
    when lower(trim(coalesce(p, ''))) in ('male', 'm', 'man', 'ذكر') then 'male'
  end
$$;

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
    if nullif(trim(v_row ->> 'gender'), '') is not null and public._import_gender(v_row ->> 'gender') is null then
      v_errors := v_errors || jsonb_build_object('row', v_i, 'field', 'gender', 'code', 'invalid', 'value', v_row ->> 'gender');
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
        department_id, branch_id, shift_id, work_type, hired_at, gender, status)
    values (v_t, nullif(trim(v_row ->> 'employee_no'), ''), trim(v_row ->> 'full_name_ar'), nullif(trim(v_row ->> 'full_name_en'), ''),
        nullif(lower(trim(v_row ->> 'email')), ''),
        nullif(regexp_replace(coalesce(v_row ->> 'phone', ''), '[\s\-()]', '', 'g'), ''),
        nullif(trim(v_row ->> 'job_title'), ''),
        (select id from public.departments where tenant_id = v_t and trim(v_row ->> 'department') in (name_ar, name_en) limit 1),
        (select id from public.branches where tenant_id = v_t and trim(v_row ->> 'branch') in (name_ar, name_en) limit 1),
        (select id from public.shifts where tenant_id = v_t and trim(v_row ->> 'shift') in (name_ar, name_en) limit 1),
        coalesce(public._import_work_type(v_row ->> 'work_type'), 'office')::public.work_type,
        nullif(trim(v_row ->> 'hired_at'), '')::date, public._import_gender(v_row ->> 'gender'), 'invited')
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

revoke execute on function public._leave_request_preview(uuid, uuid, date, date, boolean, uuid) from public, anon, authenticated;
revoke execute on function public._leave_request_preview_base(uuid, uuid, date, date, boolean, uuid) from public, anon, authenticated;
revoke execute on function public._import_gender(text) from public, anon, authenticated;

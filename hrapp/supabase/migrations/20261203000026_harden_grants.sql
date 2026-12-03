-- A-32 (hardening) · Internal helpers that take another employee/tenant id must not be callable by clients
-- (security definer → would bypass tenant isolation for shift/timezone lookups).
revoke execute on function public.employee_shift_on(uuid, date) from authenticated;
revoke execute on function public.employee_day_mode(uuid, date) from authenticated;
revoke execute on function public.tenant_local_date(uuid) from authenticated;
revoke execute on function public.shift_window(public.shifts, date, text) from public, anon, authenticated;
revoke execute on function public._import_work_type(text) from authenticated;
revoke execute on function public.storage_tenant(text) from public, anon;
revoke execute on function public.storage_employee(text) from public, anon;

-- A-16 · audit_log triggers on sensitive tables.
-- Stores actor (auth.uid()), action, entity, entity_id, before/after jsonb.
-- Never copies raw coordinates or secrets into the log (position, qr_secret are stripped) — the location
-- retention purge must not be bypassed through the audit trail.
-- attendance_events: only updates are audited (exception decisions); inserts are the attendance itself.

create or replace function public.audit_row()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_before jsonb;
  v_after  jsonb;
  v_row    jsonb;
  v_tenant uuid;
begin
  if tg_op in ('UPDATE', 'DELETE') then v_before := to_jsonb(old) - 'position' - 'qr_secret' - 'updated_at'; end if;
  if tg_op in ('INSERT', 'UPDATE') then v_after  := to_jsonb(new) - 'position' - 'qr_secret' - 'updated_at'; end if;
  if tg_op = 'UPDATE' and v_before = v_after then
    return null;                                     -- nothing meaningful changed
  end if;

  v_row := coalesce(v_after, v_before);
  v_tenant := case when tg_table_name = 'tenants' then (v_row ->> 'id')::uuid
                   else (v_row ->> 'tenant_id')::uuid end;

  insert into public.audit_log (tenant_id, actor_user_id, action, entity, entity_id, before, after)
  values (v_tenant, auth.uid(), lower(tg_op), tg_table_name, (v_row ->> 'id')::uuid, v_before, v_after);
  return null;
end;
$$;
revoke execute on function public.audit_row() from public, anon, authenticated;

do $$
declare
  t text;
begin
  foreach t in array array[
    'tenants', 'employees', 'user_roles', 'devices',
    'shifts', 'sites', 'employee_shifts', 'employee_sites',
    'regularization_requests',
    'leave_types', 'leave_balances', 'leave_requests', 'holidays',
    'evaluation_criteria', 'evaluation_cycles', 'evaluations', 'evaluation_results',
    'support_access_grants', 'subscriptions'
  ] loop
    execute format(
      'create trigger %I after insert or update or delete on public.%I for each row execute function public.audit_row()',
      t || '_audit', t);
  end loop;
end;
$$;

create trigger attendance_events_audit after update on public.attendance_events
  for each row execute function public.audit_row();

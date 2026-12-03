-- Fix for 0027: computed fields lat(sites)/lng(sites) take the whole row, which needs SELECT on every column
-- (incl. the hidden qr_secret) → clients got 42501. Replace them with a security-invoker view: RLS and column
-- privileges of the caller apply, and it exposes lat/lng. Writes still go to `sites`.
drop function if exists public.lat(public.sites);
drop function if exists public.lng(public.sites);

create view public.site_list
with (security_invoker = true)
as
select s.id, s.tenant_id, s.branch_id, s.name_ar, s.name_en, s.kind, s.radius_m, s.address, s.client_name, s.project_id,
       s.allowed_methods, s.out_of_zone_policy, s.accuracy_limit_m, s.wifi_bssids, s.active, s.created_at, s.updated_at,
       extensions.st_y(s.location::extensions.geometry) as lat,
       extensions.st_x(s.location::extensions.geometry) as lng
from public.sites s;
revoke all on public.site_list from anon, public;
grant select on public.site_list to authenticated;

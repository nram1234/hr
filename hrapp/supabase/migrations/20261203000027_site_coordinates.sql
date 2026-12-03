-- D-05 support · PostgREST returns geography as WKB hex; expose lat/lng as computed fields:
--   GET /sites?select=id,name_ar,radius_m,lat,lng
create or replace function public.lat(s public.sites) returns double precision
language sql stable set search_path = '' as $$ select extensions.st_y(s.location::extensions.geometry) $$;
create or replace function public.lng(s public.sites) returns double precision
language sql stable set search_path = '' as $$ select extensions.st_x(s.location::extensions.geometry) $$;
revoke execute on function public.lat(public.sites) from public, anon;
revoke execute on function public.lng(public.sites) from public, anon;
grant execute on function public.lat(public.sites) to authenticated;
grant execute on function public.lng(public.sites) to authenticated;

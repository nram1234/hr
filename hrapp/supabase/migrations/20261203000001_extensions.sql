-- A-01 · Extensions used by the HR SaaS backend.
-- Supabase convention: extensions live in the `extensions` schema; pg_cron must be in pg_catalog.

create schema if not exists extensions;

create extension if not exists pgcrypto with schema extensions;   -- gen_random_uuid(), digest() for device/QR hashes
create extension if not exists postgis  with schema extensions;   -- geography points, ST_DWithin / ST_Distance geofence
create extension if not exists pg_net   with schema extensions;   -- HTTP from SQL (cron → Edge Functions)
create extension if not exists pg_cron  with schema pg_catalog;   -- scheduled jobs (auto-close, accrual, retention purge)
create extension if not exists pgtap    with schema extensions;   -- database tests (supabase/tests)

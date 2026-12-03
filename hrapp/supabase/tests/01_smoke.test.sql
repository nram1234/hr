-- A-01 · Smoke test: required extensions are installed.
begin;
select plan(5);

select has_extension('pgcrypto', 'pgcrypto installed');
select has_extension('postgis', 'postgis installed');
select has_extension('pg_net', 'pg_net installed');
select has_extension('pg_cron', 'pg_cron installed');
select has_extension('pgtap', 'pgtap installed');

select * from finish();
rollback;

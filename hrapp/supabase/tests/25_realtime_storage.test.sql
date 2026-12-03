-- A-30 · Realtime publication + storage policies.
begin;
select plan(11);

create temp table ids (k text primary key, v uuid);
grant select on ids to authenticated;
create function pg_temp.id(text) returns uuid language sql as $$ select v from ids where k = $1 $$;

-- 1–2 publication
select ok(exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and tablename = 'attendance_days'),
  'attendance_days published');
select ok((select not ('position' = any(attnames)) from pg_publication_tables
            where pubname = 'supabase_realtime' and tablename = 'attendance_events'),
  'attendance_events published without coordinates');
-- 3 buckets private
select is((select count(*)::int from storage.buckets where id in ('attachments','visit-photos','signatures','avatars','tenant-assets') and not public),
  5, 'five private buckets');

insert into ids values ('ta', tests.create_tenant('T-ST')), ('tb', tests.create_tenant('T-SB'));
insert into ids values ('hr',   tests.create_employee(pg_temp.id('ta'), 'hr@st.com', '{hr}'));
insert into ids values ('mgr',  tests.create_employee(pg_temp.id('ta'), 'mgr@st.com', '{team_lead}'));
insert into ids values ('emp',  tests.create_employee(pg_temp.id('ta'), 'emp@st.com', '{}', pg_temp.id('mgr')));
insert into ids values ('peer', tests.create_employee(pg_temp.id('ta'), 'peer@st.com'));
insert into ids values ('empb', tests.create_employee(pg_temp.id('tb'), 'emp@sb.com', '{hr}'));
insert into storage.objects (bucket_id, name, owner) values
  ('attachments', pg_temp.id('ta') || '/' || pg_temp.id('emp') || '/sick-note.pdf', tests.user_of(pg_temp.id('emp')));

-- owner
select tests.authenticate_as(pg_temp.id('emp'));
select is((select count(*)::int from storage.objects where bucket_id = 'attachments'), 1, 'owner reads own attachment');     -- 4
select lives_ok($$insert into storage.objects (bucket_id, name) values ('attachments',
  public.auth_tenant_id() || '/' || public.auth_employee_id() || '/x.pdf')$$, 'owner uploads into own folder');            -- 5
select throws_ok($$insert into storage.objects (bucket_id, name) values ('attachments',
  public.auth_tenant_id() || '/' || (select v from ids where k = 'peer') || '/x.pdf')$$, '42501', null,
  'cannot upload into a colleague''s folder');                                                                            -- 6
select tests.clear_authentication();

select tests.authenticate_as(pg_temp.id('peer'));
select is((select count(*)::int from storage.objects where bucket_id = 'attachments'), 0, 'colleague cannot read it');    -- 7
select tests.clear_authentication();
select tests.authenticate_as(pg_temp.id('mgr'));
select ok((select count(*)::int from storage.objects where bucket_id = 'attachments') >= 1, 'direct manager can read it'); -- 8
select tests.clear_authentication();
select tests.authenticate_as(pg_temp.id('hr'));
select ok((select count(*)::int from storage.objects where bucket_id = 'attachments') >= 1, 'HR can read it');            -- 9
select lives_ok($$insert into storage.objects (bucket_id, name) values ('tenant-assets', public.auth_tenant_id() || '/logo.png')$$,
  'HR uploads the tenant logo');                                                                                          -- 10
select tests.clear_authentication();
select tests.authenticate_as(pg_temp.id('empb'));
select is((select count(*)::int from storage.objects where bucket_id in ('attachments', 'tenant-assets')), 0,
  'other tenant sees no files');                                                                                          -- 11
select tests.clear_authentication();

select * from finish();
rollback;
